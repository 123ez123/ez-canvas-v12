; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_catalog
; NOT original source code.

0000000100897d88 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog>:
100897d88:     	sub	sp, sp, #0x1a0
100897d8c:     	stp	x28, x27, [sp, #0x140]
100897d90:     	stp	x26, x25, [sp, #0x150]
100897d94:     	stp	x24, x23, [sp, #0x160]
100897d98:     	stp	x22, x21, [sp, #0x170]
100897d9c:     	stp	x20, x19, [sp, #0x180]
100897da0:     	stp	x29, x30, [sp, #0x190]
100897da4:     	add	x29, sp, #0x190
100897da8:     	mov	x24, x0
100897dac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100897db0:     	ldr	x8, [x8, #0x10]
100897db4:     	ldr	x8, [x8]
100897db8:     	stur	x8, [x29, #-0x60]
100897dbc:     	ldp	x28, x23, [x2]
100897dc0:     	ldp	x26, x8, [x2, #0x10]
100897dc4:     	str	x8, [sp, #0x78]
100897dc8:     	ldp	x27, x20, [x2, #0x20]
100897dcc:     	stp	xzr, xzr, [sp, #0xc0]
100897dd0:     	str	xzr, [sp, #0xd0]
100897dd4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100897dd8:     	ldr	x25, [x8, #0x770]
100897ddc:     	cbz	x25, 0x100897e1c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94>
100897de0:     	ldr	x8, [x25]
100897de4:     	cmp	x8, #0x2
100897de8:     	b.lt	0x100897df8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x70>
100897dec:     	sub	x8, x8, #0x1
100897df0:     	str	x8, [x25]
100897df4:     	b	0x100897e1c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94>
100897df8:     	ldr	x9, [x25, #0x10]
100897dfc:     	cbz	x9, 0x100897e44 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xbc>
100897e00:     	subs	x8, x8, #0x1
100897e04:     	str	x8, [x25]
100897e08:     	b.ne	0x100897e1c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94>
100897e0c:     	ldr	x8, [x25, #0x8]
100897e10:     	ldr	x8, [x8, #0x30]
100897e14:     	mov	x0, x25
100897e18:     	blr	x8
100897e1c:     	adrp	x19, 0x102607000 <_mod_consts+0x980>
100897e20:     	add	x19, x19, #0x768
100897e24:     	ldr	x1, [x19]
100897e28:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100897e2c:     	ldr	x2, [x8, #0xb40]
100897e30:     	mov	x0, x24
100897e34:     	mov	w3, #0x60               ; =96
100897e38:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100897e3c:     	mov	x25, x0
100897e40:     	str	x0, [x19, #0x8]
100897e44:     	ldr	x9, [x24, #0x38]
100897e48:     	add	x10, x25, #0x58
100897e4c:     	ldr	x8, [x9, #0x8]
100897e50:     	str	x8, [x25, #0x88]
100897e54:     	str	x10, [x9, #0x8]
100897e58:     	cbz	x8, 0x100897ea4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11c>
100897e5c:     	ldrb	w9, [x8, #0x45]
100897e60:     	cmp	w9, #0x1
100897e64:     	b.eq	0x100897e84 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xfc>
100897e68:     	ldr	x9, [x8, #0x38]
100897e6c:     	ldr	x10, [x8, #0x20]
100897e70:     	ldrsw	x11, [x10, #0xa8]
100897e74:     	add	x10, x10, x11, lsl #1
100897e78:     	add	x10, x10, #0xb8
100897e7c:     	cmp	x9, x10
100897e80:     	b.lo	0x100897ea4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11c>
100897e84:     	ldr	x9, [x25, #0x80]
100897e88:     	cbz	x9, 0x100897ea4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11c>
100897e8c:     	ldr	x8, [x8, #0x28]
100897e90:     	str	x8, [x9, #0x10]
100897e94:     	cbz	x8, 0x100897ea4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11c>
100897e98:     	ldr	x9, [x8]
100897e9c:     	add	x9, x9, #0x1
100897ea0:     	str	x9, [x8]
100897ea4:     	str	wzr, [x25, #0x40]
100897ea8:     	ldr	x8, [x25]
100897eac:     	add	x8, x8, #0x1
100897eb0:     	str	x8, [x25]
100897eb4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100897eb8:     	ldr	x0, [x8, #0xb48]
100897ebc:     	ldr	x19, [x0, #0x20]
100897ec0:     	ldrb	w8, [x19, #0xa]
100897ec4:     	str	x27, [sp, #0x70]
100897ec8:     	stp	x28, x26, [sp, #0x80]
100897ecc:     	cbz	w8, 0x100898a1c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc94>
100897ed0:     	ldr	w8, [x19, #0xc]
100897ed4:     	cbz	w8, 0x100897ef8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x170>
100897ed8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100897edc:     	ldr	w10, [x9, #0xb4c]
100897ee0:     	cmp	w8, w10
100897ee4:     	b.ne	0x100897f1c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x194>
100897ee8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100897eec:     	ldr	x0, [x8, #0x778]
100897ef0:     	tbz	x0, #0x3f, 0x100897f40 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1b8>
100897ef4:     	b	0x100898a5c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xcd4>
100897ef8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100897efc:     	ldr	w8, [x9, #0xb50]
100897f00:     	add	w10, w8, #0x1
100897f04:     	str	w10, [x9, #0xb50]
100897f08:     	str	w8, [x19, #0xc]
100897f0c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100897f10:     	ldr	w10, [x9, #0xb4c]
100897f14:     	cmp	w8, w10
100897f18:     	b.eq	0x100897ee8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x160>
100897f1c:     	str	w8, [x9, #0xb4c]
100897f20:     	adrp	x21, 0x102607000 <_mod_consts+0x980>
100897f24:     	add	x21, x21, #0x778
100897f28:     	ldr	x1, [x21, #0x30]
100897f2c:     	ldr	x2, [x1, #0x18]
100897f30:     	mov	x0, x19
100897f34:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100897f38:     	str	x0, [x21]
100897f3c:     	tbnz	x0, #0x3f, 0x100898a5c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xcd4>
100897f40:     	ldrb	w8, [x19, #0x9]
100897f44:     	mov	w9, #0x1                ; =1
100897f48:     	lsl	x8, x9, x8
100897f4c:     	add	x8, x19, x8
100897f50:     	add	x21, x8, #0x20
100897f54:     	add	x8, x21, x0, lsl #4
100897f58:     	ldr	x1, [x8, #0x8]
100897f5c:     	cbz	x1, 0x100898a30 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xca8>
100897f60:     	mov	w8, #0x9                ; =9
100897f64:     	str	w8, [x25, #0x28]
100897f68:     	stp	x28, x23, [x29, #-0xb0]
100897f6c:     	stur	x26, [x29, #-0xa0]
100897f70:     	sub	x2, x29, #0xb0
100897f74:     	mov	x0, x24
100897f78:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100897f7c:     	cbz	x0, 0x100898368 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x5e0>
100897f80:     	mov	x21, x0
100897f84:     	ldr	x8, [x0, #0x8]
100897f88:     	ldr	x8, [x8, #0xd8]
100897f8c:     	cbz	x8, 0x1008988e0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xb58>
100897f90:     	mov	x0, x21
100897f94:     	blr	x8
100897f98:     	mov	x19, x0
100897f9c:     	cbz	x0, 0x100897fc0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x238>
100897fa0:     	ldr	x8, [x19, #0x8]
100897fa4:     	ldr	x9, [x8, #0xe0]
100897fa8:     	adrp	x10, 0x1025d3000 <_module_requests$packages>
100897fac:     	add	x10, x10, #0x498
100897fb0:     	ldr	x10, [x10]
100897fb4:     	cmp	x9, #0x0
100897fb8:     	ccmp	x10, x9, #0x4, ne
100897fbc:     	b.eq	0x100898a78 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xcf0>
100897fc0:     	ldr	x8, [x21]
100897fc4:     	subs	x8, x8, #0x1
100897fc8:     	str	x8, [x21]
100897fcc:     	b.eq	0x100898354 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x5cc>
100897fd0:     	cbz	x19, 0x100898368 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x5e0>
100897fd4:     	ldr	x8, [x19, #0x8]
100897fd8:     	ldr	x8, [x8, #0xe0]
100897fdc:     	mov	x0, x19
100897fe0:     	blr	x8
100897fe4:     	mov	x22, x0
100897fe8:     	cbz	x0, 0x100898c30 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xea8>
100897fec:     	ldr	x8, [x19, #0x8]
100897ff0:     	ldr	x8, [x8, #0xe0]
100897ff4:     	mov	x0, x19
100897ff8:     	blr	x8
100897ffc:     	str	x0, [sp, #0x98]
100898000:     	cbz	x0, 0x100898c48 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xec0>
100898004:     	ldr	x8, [x19, #0x8]
100898008:     	ldr	x8, [x8, #0xe0]
10089800c:     	mov	x0, x19
100898010:     	blr	x8
100898014:     	str	x0, [sp, #0x90]
100898018:     	add	x1, sp, #0xc0
10089801c:     	cbz	x0, 0x100898c60 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xed8>
100898020:     	mov	x0, x24
100898024:     	mov	x2, x19
100898028:     	bl	0x1008997f8 <_UNPACK_ITERATOR_CHECK>
10089802c:     	tbz	w0, #0x0, 0x100898c80 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xef8>
100898030:     	ldr	x8, [x19]
100898034:     	subs	x8, x8, #0x1
100898038:     	str	x8, [x19]
10089803c:     	b.ne	0x100898050 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x2c8>
100898040:     	ldr	x8, [x19, #0x8]
100898044:     	ldr	x8, [x8, #0x30]
100898048:     	mov	x0, x19
10089804c:     	blr	x8
100898050:     	ldr	x8, [x22]
100898054:     	add	x8, x8, #0x1
100898058:     	str	x8, [x22]
10089805c:     	ldr	x8, [x23]
100898060:     	subs	x8, x8, #0x1
100898064:     	str	x8, [x23]
100898068:     	b.eq	0x1008987e4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa5c>
10089806c:     	ldr	x8, [x22]
100898070:     	subs	x8, x8, #0x1
100898074:     	str	x8, [x22]
100898078:     	b.eq	0x100898804 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa7c>
10089807c:     	ldp	x21, x19, [sp, #0x90]
100898080:     	ldr	x8, [x19]
100898084:     	cbz	x8, 0x100898820 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa98>
100898088:     	ldr	x8, [x21]
10089808c:     	cbz	x8, 0x100898838 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xab0>
100898090:     	bl	0x100899984 <_module_var_accessor_backend$services$custom_provider_catalog$load_video_catalog>
100898094:     	cbz	x0, 0x100898850 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xac8>
100898098:     	mov	x1, x0
10089809c:     	mov	w8, #0xa                ; =10
1008980a0:     	str	w8, [x25, #0x28]
1008980a4:     	stp	x28, x22, [x29, #-0xb0]
1008980a8:     	ldr	x8, [sp, #0x78]
1008980ac:     	stp	x26, x8, [x29, #-0xa0]
1008980b0:     	stp	x27, x19, [x29, #-0x90]
1008980b4:     	sub	x2, x29, #0xb0
1008980b8:     	mov	x0, x24
1008980bc:     	bl	0x10256c144 <_CALL_FUNCTION_WITH_ARGS6>
1008980c0:     	mov	x28, x0
1008980c4:     	cbz	x0, 0x100898880 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xaf8>
1008980c8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008980cc:     	ldr	x2, [x8, #0x7b8]
1008980d0:     	mov	x0, x24
1008980d4:     	mov	x1, x28
1008980d8:     	mov	x3, x22
1008980dc:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
1008980e0:     	tbz	w0, #0x0, 0x1008988b0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xb28>
1008980e4:     	mov	x0, x24
1008980e8:     	mov	w1, #0x2                ; =2
1008980ec:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008980f0:     	mov	x19, x0
1008980f4:     	ldr	x8, [x21]
1008980f8:     	add	x8, x8, #0x1
1008980fc:     	str	x8, [x21]
100898100:     	str	x21, [x0, #0x18]
100898104:     	adrp	x26, 0x102607000 <_mod_consts+0x980>
100898108:     	ldr	x2, [x26, #0x7c0]
10089810c:     	mov	x0, x24
100898110:     	mov	x1, x28
100898114:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
100898118:     	cbz	x0, 0x100898908 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xb80>
10089811c:     	str	x0, [x19, #0x20]
100898120:     	stur	x19, [x29, #-0xb0]
100898124:     	sub	x1, x29, #0xb0
100898128:     	mov	x0, x24
10089812c:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
100898130:     	mov	x19, x0
100898134:     	cbz	x0, 0x1008988f8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xb70>
100898138:     	mov	w8, #0xc                ; =12
10089813c:     	str	w8, [x25, #0x28]
100898140:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100898144:     	add	x8, x8, #0x300
100898148:     	ldr	x1, [x8]
10089814c:     	mov	x0, x24
100898150:     	mov	x2, x19
100898154:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100898158:     	mov	x21, x0
10089815c:     	ldr	x8, [x19]
100898160:     	subs	x8, x8, #0x1
100898164:     	str	x8, [x19]
100898168:     	b.ne	0x10089817c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x3f4>
10089816c:     	ldr	x8, [x19, #0x8]
100898170:     	ldr	x8, [x8, #0x30]
100898174:     	mov	x0, x19
100898178:     	blr	x8
10089817c:     	mov	x0, x24
100898180:     	mov	x1, x21
100898184:     	bl	0x102412794 <_MAKE_LIST>
100898188:     	mov	x19, x0
10089818c:     	ldr	x8, [x21]
100898190:     	subs	x8, x8, #0x1
100898194:     	str	x8, [x21]
100898198:     	b.ne	0x1008981ac <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x424>
10089819c:     	ldr	x8, [x21, #0x8]
1008981a0:     	ldr	x8, [x8, #0x30]
1008981a4:     	mov	x0, x21
1008981a8:     	blr	x8
1008981ac:     	cbz	x19, 0x1008988f8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xb70>
1008981b0:     	ldr	x2, [x26, #0x7c0]
1008981b4:     	mov	x0, x24
1008981b8:     	mov	x1, x28
1008981bc:     	mov	x3, x19
1008981c0:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
1008981c4:     	mov	x21, x0
1008981c8:     	ldr	x8, [x19]
1008981cc:     	subs	x8, x8, #0x1
1008981d0:     	str	x8, [x19]
1008981d4:     	b.ne	0x1008981e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x460>
1008981d8:     	ldr	x8, [x19, #0x8]
1008981dc:     	ldr	x8, [x8, #0x30]
1008981e0:     	mov	x0, x19
1008981e4:     	blr	x8
1008981e8:     	tbz	w21, #0x0, 0x100898958 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xbd0>
1008981ec:     	bl	0x100899e34 <_module_var_accessor_backend$services$custom_provider_catalog$documented_image_models>
1008981f0:     	mov	x19, x0
1008981f4:     	cbz	x0, 0x1008994c0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1738>
1008981f8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008981fc:     	ldr	x2, [x8, #0x7d0]
100898200:     	mov	x0, x24
100898204:     	mov	x1, x28
100898208:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089820c:     	mov	x21, x0
100898210:     	cbz	x0, 0x100898988 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc00>
100898214:     	mov	w8, #0xd                ; =13
100898218:     	str	w8, [x25, #0x28]
10089821c:     	mov	x0, x24
100898220:     	mov	x1, x19
100898224:     	mov	x2, x21
100898228:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089822c:     	mov	x19, x0
100898230:     	ldr	x8, [x21]
100898234:     	subs	x8, x8, #0x1
100898238:     	str	x8, [x21]
10089823c:     	b.ne	0x100898250 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x4c8>
100898240:     	ldr	x8, [x21, #0x8]
100898244:     	ldr	x8, [x8, #0x30]
100898248:     	mov	x0, x21
10089824c:     	blr	x8
100898250:     	mov	x27, x22
100898254:     	cbz	x19, 0x1008989b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc2c>
100898258:     	adrp	x22, 0x102607000 <_mod_consts+0x980>
10089825c:     	ldr	x2, [x22, #0x7d8]
100898260:     	mov	x0, x24
100898264:     	mov	x1, x28
100898268:     	mov	x3, x19
10089826c:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
100898270:     	mov	x21, x0
100898274:     	ldr	x8, [x19]
100898278:     	subs	x8, x8, #0x1
10089827c:     	str	x8, [x19]
100898280:     	b.ne	0x100898294 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x50c>
100898284:     	ldr	x8, [x19, #0x8]
100898288:     	ldr	x8, [x8, #0x30]
10089828c:     	mov	x0, x19
100898290:     	blr	x8
100898294:     	tbz	w21, #0x0, 0x1008989c0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc38>
100898298:     	mov	x0, x24
10089829c:     	mov	x1, #0x0                ; =0
1008982a0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1008982a4:     	mov	x19, x0
1008982a8:     	adrp	x23, 0x102607000 <_mod_consts+0x980>
1008982ac:     	ldr	x2, [x23, #0x7e0]
1008982b0:     	mov	x0, x24
1008982b4:     	mov	x1, x28
1008982b8:     	mov	x3, x19
1008982bc:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
1008982c0:     	ldr	x9, [x19]
1008982c4:     	subs	x9, x9, #0x1
1008982c8:     	str	x9, [x19]
1008982cc:     	ldr	x21, [sp, #0x78]
1008982d0:     	b.ne	0x1008982f0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x568>
1008982d4:     	mov	x8, x19
1008982d8:     	ldr	x9, [x19, #0x8]
1008982dc:     	ldr	x9, [x9, #0x30]
1008982e0:     	mov	x19, x0
1008982e4:     	mov	x0, x8
1008982e8:     	blr	x9
1008982ec:     	mov	x0, x19
1008982f0:     	tbz	w0, #0x0, 0x1008989f0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc68>
1008982f4:     	ldr	x8, [x20]
1008982f8:     	add	x8, x8, #0x1
1008982fc:     	str	x8, [x20]
100898300:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100898304:     	ldr	x8, [x8, #0x388]
100898308:     	mov	x19, x20
10089830c:     	cmp	x20, x8
100898310:     	b.eq	0x100898ab0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xd28>
100898314:     	mov	x0, x24
100898318:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10089831c:     	mov	x21, x0
100898320:     	mov	x0, x19
100898324:     	bl	0x100899f58 <_CHECK_IF_TRUE>
100898328:     	cmn	w0, #0x1
10089832c:     	b.ne	0x100898d88 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1000>
100898330:     	mov	x22, #0x0               ; =0
100898334:     	ldr	q0, [x24, #0x60]
100898338:     	str	q0, [sp, #0xc0]
10089833c:     	ldr	x8, [x24, #0x70]
100898340:     	str	x8, [sp, #0xd0]
100898344:     	stp	xzr, xzr, [x24, #0x68]
100898348:     	str	xzr, [x24, #0x60]
10089834c:     	mov	w26, #0x16              ; =22
100898350:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
100898354:     	ldr	x8, [x21, #0x8]
100898358:     	ldr	x8, [x8, #0x30]
10089835c:     	mov	x0, x21
100898360:     	blr	x8
100898364:     	cbnz	x19, 0x100897fd4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x24c>
100898368:     	mov	x8, x24
10089836c:     	ldr	q0, [x8, #0x60]!
100898370:     	str	q0, [sp, #0xc0]
100898374:     	ldr	x9, [x24, #0x70]
100898378:     	str	x9, [sp, #0xd0]
10089837c:     	stp	xzr, xzr, [x8]
100898380:     	str	xzr, [x8, #0x10]
100898384:     	ldr	q0, [sp, #0xc0]
100898388:     	stur	q0, [x29, #-0x80]
10089838c:     	ldr	x8, [sp, #0xd0]
100898390:     	stur	x8, [x29, #-0x70]
100898394:     	mov	x22, #0x0               ; =0
100898398:     	mov	x21, #0x0               ; =0
10089839c:     	mov	x19, #0x0               ; =0
1008983a0:     	mov	x28, #0x0               ; =0
1008983a4:     	stp	xzr, xzr, [sp, #0x90]
1008983a8:     	ldur	q0, [x29, #-0x80]
1008983ac:     	str	q0, [sp, #0xc0]
1008983b0:     	ldur	x8, [x29, #-0x70]
1008983b4:     	str	x8, [sp, #0xd0]
1008983b8:     	mov	w26, #0x9               ; =9
1008983bc:     	ldr	x27, [sp, #0xd0]
1008983c0:     	cbz	x27, 0x1008983f8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x670>
1008983c4:     	ldr	x8, [x27, #0x18]
1008983c8:     	cmp	x8, x25
1008983cc:     	b.eq	0x100898438 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x6b0>
1008983d0:     	mov	x0, x25
1008983d4:     	mov	x1, x26
1008983d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008983dc:     	str	x27, [x0, #0x10]
1008983e0:     	ldr	x8, [x27]
1008983e4:     	add	x8, x8, #0x1
1008983e8:     	str	x8, [x27]
1008983ec:     	ldr	x8, [sp, #0xd0]
1008983f0:     	cbnz	x8, 0x10089840c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x684>
1008983f4:     	b	0x100898434 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x6ac>
1008983f8:     	mov	x0, x25
1008983fc:     	mov	x1, x26
100898400:     	bl	0x102443930 <_MAKE_TRACEBACK>
100898404:     	ldr	x8, [sp, #0xd0]
100898408:     	cbz	x8, 0x100898434 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x6ac>
10089840c:     	ldr	x9, [x8]
100898410:     	subs	x9, x9, #0x1
100898414:     	str	x9, [x8]
100898418:     	b.ne	0x100898434 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x6ac>
10089841c:     	ldr	x9, [x8, #0x8]
100898420:     	ldr	x9, [x9, #0x30]
100898424:     	mov	x26, x0
100898428:     	mov	x0, x8
10089842c:     	blr	x9
100898430:     	mov	x0, x26
100898434:     	str	x0, [sp, #0xd0]
100898438:     	stp	x21, x22, [sp, #0x50]
10089843c:     	stp	x28, x19, [sp, #0x40]
100898440:     	ldp	x9, x8, [sp, #0x90]
100898444:     	stp	x8, x9, [sp, #0x30]
100898448:     	ldp	x26, x27, [sp, #0x70]
10089844c:     	stp	x26, x20, [sp, #0x20]
100898450:     	ldp	x8, x9, [sp, #0x80]
100898454:     	stp	x9, x27, [sp, #0x10]
100898458:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10089845c:     	add	x1, x1, #0xd3d
100898460:     	stp	x8, x23, [sp]
100898464:     	mov	x0, x25
100898468:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10089846c:     	adrp	x9, 0x102607000 <_mod_consts+0x980>
100898470:     	ldr	x0, [x9, #0x770]
100898474:     	cmp	x25, x0
100898478:     	b.ne	0x1008984a0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x718>
10089847c:     	ldr	x8, [x0]
100898480:     	subs	x8, x8, #0x1
100898484:     	str	x8, [x0]
100898488:     	b.ne	0x10089849c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x714>
10089848c:     	ldr	x8, [x0, #0x8]
100898490:     	ldr	x8, [x8, #0x30]
100898494:     	blr	x8
100898498:     	adrp	x9, 0x102607000 <_mod_consts+0x980>
10089849c:     	str	xzr, [x9, #0x770]
1008984a0:     	ldr	x8, [x24, #0x38]
1008984a4:     	ldr	x9, [x8, #0x8]
1008984a8:     	ldp	x25, x9, [x9, #0x28]
1008984ac:     	str	x9, [x8, #0x8]
1008984b0:     	mov	w8, #-0x1               ; =-1
1008984b4:     	str	w8, [x25, #0x40]
1008984b8:     	ldr	x0, [x25, #0x10]
1008984bc:     	cbz	x0, 0x1008984d4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x74c>
1008984c0:     	str	xzr, [x25, #0x10]
1008984c4:     	ldr	x8, [x0]
1008984c8:     	subs	x8, x8, #0x1
1008984cc:     	str	x8, [x0]
1008984d0:     	b.eq	0x1008987c4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa3c>
1008984d4:     	ldr	x8, [x25]
1008984d8:     	subs	x8, x8, #0x1
1008984dc:     	str	x8, [x25]
1008984e0:     	b.ne	0x1008984f4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x76c>
1008984e4:     	ldr	x8, [x25, #0x8]
1008984e8:     	ldr	x8, [x8, #0x30]
1008984ec:     	mov	x0, x25
1008984f0:     	blr	x8
1008984f4:     	str	xzr, [x25, #0x88]
1008984f8:     	ldr	q0, [sp, #0xc0]
1008984fc:     	str	q0, [sp, #0xa0]
100898500:     	ldr	x8, [sp, #0xd0]
100898504:     	str	x8, [sp, #0xb0]
100898508:     	stp	xzr, xzr, [sp, #0xc0]
10089850c:     	str	xzr, [sp, #0xd0]
100898510:     	cbz	x23, 0x100898534 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7ac>
100898514:     	ldr	x8, [x23]
100898518:     	subs	x8, x8, #0x1
10089851c:     	str	x8, [x23]
100898520:     	b.ne	0x100898534 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7ac>
100898524:     	ldr	x8, [x23, #0x8]
100898528:     	ldr	x8, [x8, #0x30]
10089852c:     	mov	x0, x23
100898530:     	blr	x8
100898534:     	ldr	x0, [sp, #0x98]
100898538:     	cbz	x0, 0x100898558 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7d0>
10089853c:     	ldr	x8, [x0]
100898540:     	subs	x8, x8, #0x1
100898544:     	str	x8, [x0]
100898548:     	b.ne	0x100898558 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7d0>
10089854c:     	ldr	x8, [x0, #0x8]
100898550:     	ldr	x8, [x8, #0x30]
100898554:     	blr	x8
100898558:     	ldr	x0, [sp, #0x90]
10089855c:     	cbz	x0, 0x10089857c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7f4>
100898560:     	ldr	x8, [x0]
100898564:     	subs	x8, x8, #0x1
100898568:     	str	x8, [x0]
10089856c:     	b.ne	0x10089857c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x7f4>
100898570:     	ldr	x8, [x0, #0x8]
100898574:     	ldr	x8, [x8, #0x30]
100898578:     	blr	x8
10089857c:     	cbz	x28, 0x1008985a0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x818>
100898580:     	ldr	x8, [x28]
100898584:     	subs	x8, x8, #0x1
100898588:     	str	x8, [x28]
10089858c:     	b.ne	0x1008985a0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x818>
100898590:     	ldr	x8, [x28, #0x8]
100898594:     	ldr	x8, [x8, #0x30]
100898598:     	mov	x0, x28
10089859c:     	blr	x8
1008985a0:     	cbz	x19, 0x1008985c4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x83c>
1008985a4:     	ldr	x8, [x19]
1008985a8:     	subs	x8, x8, #0x1
1008985ac:     	str	x8, [x19]
1008985b0:     	b.ne	0x1008985c4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x83c>
1008985b4:     	ldr	x8, [x19, #0x8]
1008985b8:     	ldr	x8, [x8, #0x30]
1008985bc:     	mov	x0, x19
1008985c0:     	blr	x8
1008985c4:     	ldp	x23, x19, [sp, #0x80]
1008985c8:     	cbz	x21, 0x1008985ec <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x864>
1008985cc:     	ldr	x8, [x21]
1008985d0:     	subs	x8, x8, #0x1
1008985d4:     	str	x8, [x21]
1008985d8:     	b.ne	0x1008985ec <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x864>
1008985dc:     	ldr	x8, [x21, #0x8]
1008985e0:     	ldr	x8, [x8, #0x30]
1008985e4:     	mov	x0, x21
1008985e8:     	blr	x8
1008985ec:     	cbz	x22, 0x100898610 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x888>
1008985f0:     	ldr	x8, [x22]
1008985f4:     	subs	x8, x8, #0x1
1008985f8:     	str	x8, [x22]
1008985fc:     	b.ne	0x100898610 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x888>
100898600:     	ldr	x8, [x22, #0x8]
100898604:     	ldr	x8, [x8, #0x30]
100898608:     	mov	x0, x22
10089860c:     	blr	x8
100898610:     	ldr	q0, [sp, #0xa0]
100898614:     	str	q0, [sp, #0xc0]
100898618:     	ldr	x8, [sp, #0xb0]
10089861c:     	str	x8, [sp, #0xd0]
100898620:     	ldr	x8, [x23]
100898624:     	subs	x8, x8, #0x1
100898628:     	str	x8, [x23]
10089862c:     	b.eq	0x100898730 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x9a8>
100898630:     	ldr	x8, [x19]
100898634:     	subs	x8, x8, #0x1
100898638:     	str	x8, [x19]
10089863c:     	b.eq	0x100898750 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x9c8>
100898640:     	ldr	x8, [x27]
100898644:     	subs	x8, x8, #0x1
100898648:     	str	x8, [x27]
10089864c:     	b.eq	0x100898770 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x9e8>
100898650:     	ldr	x8, [x26]
100898654:     	subs	x8, x8, #0x1
100898658:     	str	x8, [x26]
10089865c:     	b.eq	0x100898790 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa08>
100898660:     	ldr	x8, [x20]
100898664:     	subs	x8, x8, #0x1
100898668:     	str	x8, [x20]
10089866c:     	b.eq	0x1008987b0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xa28>
100898670:     	ldr	x8, [sp, #0xd0]
100898674:     	ldp	x0, x19, [x24, #0x60]
100898678:     	ldr	x20, [x24, #0x70]
10089867c:     	ldr	q0, [sp, #0xc0]
100898680:     	str	q0, [x24, #0x60]
100898684:     	str	x8, [x24, #0x70]
100898688:     	cbz	x0, 0x1008986a8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x920>
10089868c:     	ldr	x8, [x0]
100898690:     	subs	x8, x8, #0x1
100898694:     	str	x8, [x0]
100898698:     	b.ne	0x1008986a8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x920>
10089869c:     	ldr	x8, [x0, #0x8]
1008986a0:     	ldr	x8, [x8, #0x30]
1008986a4:     	blr	x8
1008986a8:     	cbz	x19, 0x1008986cc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x944>
1008986ac:     	ldr	x8, [x19]
1008986b0:     	subs	x8, x8, #0x1
1008986b4:     	str	x8, [x19]
1008986b8:     	b.ne	0x1008986cc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x944>
1008986bc:     	ldr	x8, [x19, #0x8]
1008986c0:     	ldr	x8, [x8, #0x30]
1008986c4:     	mov	x0, x19
1008986c8:     	blr	x8
1008986cc:     	mov	x28, #0x0               ; =0
1008986d0:     	cbz	x20, 0x1008986f4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x96c>
1008986d4:     	ldr	x8, [x20]
1008986d8:     	subs	x8, x8, #0x1
1008986dc:     	str	x8, [x20]
1008986e0:     	b.ne	0x1008986f4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x96c>
1008986e4:     	ldr	x8, [x20, #0x8]
1008986e8:     	ldr	x8, [x8, #0x30]
1008986ec:     	mov	x0, x20
1008986f0:     	blr	x8
1008986f4:     	ldur	x8, [x29, #-0x60]
1008986f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008986fc:     	ldr	x9, [x9, #0x10]
100898700:     	ldr	x9, [x9]
100898704:     	cmp	x9, x8
100898708:     	b.ne	0x100899564 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x17dc>
10089870c:     	mov	x0, x28
100898710:     	ldp	x29, x30, [sp, #0x190]
100898714:     	ldp	x20, x19, [sp, #0x180]
100898718:     	ldp	x22, x21, [sp, #0x170]
10089871c:     	ldp	x24, x23, [sp, #0x160]
100898720:     	ldp	x26, x25, [sp, #0x150]
100898724:     	ldp	x28, x27, [sp, #0x140]
100898728:     	add	sp, sp, #0x1a0
10089872c:     	ret
100898730:     	ldr	x8, [x23, #0x8]
100898734:     	ldr	x8, [x8, #0x30]
100898738:     	mov	x0, x23
10089873c:     	blr	x8
100898740:     	ldr	x8, [x19]
100898744:     	subs	x8, x8, #0x1
100898748:     	str	x8, [x19]
10089874c:     	b.ne	0x100898640 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x8b8>
100898750:     	ldr	x8, [x19, #0x8]
100898754:     	ldr	x8, [x8, #0x30]
100898758:     	mov	x0, x19
10089875c:     	blr	x8
100898760:     	ldr	x8, [x27]
100898764:     	subs	x8, x8, #0x1
100898768:     	str	x8, [x27]
10089876c:     	b.ne	0x100898650 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x8c8>
100898770:     	ldr	x8, [x27, #0x8]
100898774:     	ldr	x8, [x8, #0x30]
100898778:     	mov	x0, x27
10089877c:     	blr	x8
100898780:     	ldr	x8, [x26]
100898784:     	subs	x8, x8, #0x1
100898788:     	str	x8, [x26]
10089878c:     	b.ne	0x100898660 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x8d8>
100898790:     	ldr	x8, [x26, #0x8]
100898794:     	ldr	x8, [x8, #0x30]
100898798:     	mov	x0, x26
10089879c:     	blr	x8
1008987a0:     	ldr	x8, [x20]
1008987a4:     	subs	x8, x8, #0x1
1008987a8:     	str	x8, [x20]
1008987ac:     	b.ne	0x100898670 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x8e8>
1008987b0:     	ldr	x8, [x20, #0x8]
1008987b4:     	ldr	x8, [x8, #0x30]
1008987b8:     	mov	x0, x20
1008987bc:     	blr	x8
1008987c0:     	b	0x100898670 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x8e8>
1008987c4:     	ldr	x8, [x0, #0x8]
1008987c8:     	ldr	x8, [x8, #0x30]
1008987cc:     	blr	x8
1008987d0:     	ldr	x8, [x25]
1008987d4:     	subs	x8, x8, #0x1
1008987d8:     	str	x8, [x25]
1008987dc:     	b.ne	0x1008984f4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x76c>
1008987e0:     	b	0x1008984e4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x75c>
1008987e4:     	ldr	x8, [x23, #0x8]
1008987e8:     	ldr	x8, [x8, #0x30]
1008987ec:     	mov	x0, x23
1008987f0:     	blr	x8
1008987f4:     	ldr	x8, [x22]
1008987f8:     	subs	x8, x8, #0x1
1008987fc:     	str	x8, [x22]
100898800:     	b.ne	0x10089807c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x2f4>
100898804:     	ldr	x8, [x22, #0x8]
100898808:     	ldr	x8, [x8, #0x30]
10089880c:     	mov	x0, x22
100898810:     	blr	x8
100898814:     	ldp	x21, x19, [sp, #0x90]
100898818:     	ldr	x8, [x19]
10089881c:     	cbnz	x8, 0x100898088 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x300>
100898820:     	ldr	x8, [x19, #0x8]
100898824:     	ldr	x8, [x8, #0x30]
100898828:     	mov	x0, x19
10089882c:     	blr	x8
100898830:     	ldr	x8, [x21]
100898834:     	cbnz	x8, 0x100898090 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x308>
100898838:     	ldr	x8, [x21, #0x8]
10089883c:     	ldr	x8, [x8, #0x30]
100898840:     	mov	x0, x21
100898844:     	blr	x8
100898848:     	bl	0x100899984 <_module_var_accessor_backend$services$custom_provider_catalog$load_video_catalog>
10089884c:     	cbnz	x0, 0x100898098 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x310>
100898850:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898854:     	ldr	x2, [x8, #0x7b0]
100898858:     	add	x1, sp, #0xc0
10089885c:     	mov	x0, x24
100898860:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100898864:     	mov	x23, x22
100898868:     	mov	x22, #0x0               ; =0
10089886c:     	mov	x21, #0x0               ; =0
100898870:     	mov	x19, #0x0               ; =0
100898874:     	mov	x28, #0x0               ; =0
100898878:     	mov	w26, #0xa               ; =10
10089887c:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
100898880:     	mov	x23, x22
100898884:     	mov	x22, #0x0               ; =0
100898888:     	mov	x21, #0x0               ; =0
10089888c:     	mov	x19, #0x0               ; =0
100898890:     	ldr	q0, [x24, #0x60]
100898894:     	str	q0, [sp, #0xc0]
100898898:     	ldr	x8, [x24, #0x70]
10089889c:     	str	x8, [sp, #0xd0]
1008988a0:     	stp	xzr, xzr, [x24, #0x68]
1008988a4:     	str	xzr, [x24, #0x60]
1008988a8:     	mov	w26, #0xa               ; =10
1008988ac:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
1008988b0:     	mov	x23, x22
1008988b4:     	mov	x22, #0x0               ; =0
1008988b8:     	mov	x21, #0x0               ; =0
1008988bc:     	mov	x19, #0x0               ; =0
1008988c0:     	ldr	q0, [x24, #0x60]
1008988c4:     	str	q0, [sp, #0xc0]
1008988c8:     	ldr	x8, [x24, #0x70]
1008988cc:     	str	x8, [sp, #0xd0]
1008988d0:     	stp	xzr, xzr, [x24, #0x68]
1008988d4:     	str	xzr, [x24, #0x60]
1008988d8:     	mov	w26, #0xb               ; =11
1008988dc:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
1008988e0:     	add	x1, x21, #0x8
1008988e4:     	sub	x2, x29, #0xb0
1008988e8:     	mov	x0, x21
1008988ec:     	bl	0x1024a2410 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.2>
1008988f0:     	ldur	x19, [x29, #-0xb0]
1008988f4:     	b	0x100897fc0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x238>
1008988f8:     	mov	x23, x22
1008988fc:     	mov	x22, #0x0               ; =0
100898900:     	mov	x21, #0x0               ; =0
100898904:     	b	0x100898968 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xbe0>
100898908:     	mov	x23, x22
10089890c:     	ldr	q0, [x24, #0x60]
100898910:     	str	q0, [sp, #0xc0]
100898914:     	ldr	x8, [x24, #0x70]
100898918:     	str	x8, [sp, #0xd0]
10089891c:     	stp	xzr, xzr, [x24, #0x68]
100898920:     	str	xzr, [x24, #0x60]
100898924:     	ldr	x8, [x19]
100898928:     	subs	x8, x8, #0x1
10089892c:     	str	x8, [x19]
100898930:     	b.ne	0x100898944 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xbbc>
100898934:     	ldr	x8, [x19, #0x8]
100898938:     	ldr	x8, [x8, #0x30]
10089893c:     	mov	x0, x19
100898940:     	blr	x8
100898944:     	mov	x22, #0x0               ; =0
100898948:     	mov	x21, #0x0               ; =0
10089894c:     	mov	x19, #0x0               ; =0
100898950:     	mov	w26, #0xc               ; =12
100898954:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
100898958:     	mov	x23, x22
10089895c:     	mov	x22, #0x0               ; =0
100898960:     	mov	x21, #0x0               ; =0
100898964:     	mov	x19, #0x0               ; =0
100898968:     	ldr	q0, [x24, #0x60]
10089896c:     	str	q0, [sp, #0xc0]
100898970:     	ldr	x8, [x24, #0x70]
100898974:     	str	x8, [sp, #0xd0]
100898978:     	stp	xzr, xzr, [x24, #0x68]
10089897c:     	str	xzr, [x24, #0x60]
100898980:     	mov	w26, #0xc               ; =12
100898984:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
100898988:     	mov	x23, x22
10089898c:     	mov	x22, #0x0               ; =0
100898990:     	mov	x19, #0x0               ; =0
100898994:     	ldr	q0, [x24, #0x60]
100898998:     	str	q0, [sp, #0xc0]
10089899c:     	ldr	x8, [x24, #0x70]
1008989a0:     	str	x8, [sp, #0xd0]
1008989a4:     	stp	xzr, xzr, [x24, #0x68]
1008989a8:     	str	xzr, [x24, #0x60]
1008989ac:     	mov	w26, #0xd               ; =13
1008989b0:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
1008989b4:     	mov	x22, #0x0               ; =0
1008989b8:     	mov	x21, #0x0               ; =0
1008989bc:     	b	0x1008989cc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc44>
1008989c0:     	mov	x22, #0x0               ; =0
1008989c4:     	mov	x21, #0x0               ; =0
1008989c8:     	mov	x19, #0x0               ; =0
1008989cc:     	ldr	q0, [x24, #0x60]
1008989d0:     	str	q0, [sp, #0xc0]
1008989d4:     	ldr	x8, [x24, #0x70]
1008989d8:     	str	x8, [sp, #0xd0]
1008989dc:     	stp	xzr, xzr, [x24, #0x68]
1008989e0:     	str	xzr, [x24, #0x60]
1008989e4:     	mov	w26, #0xd               ; =13
1008989e8:     	mov	x23, x27
1008989ec:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
1008989f0:     	mov	x22, #0x0               ; =0
1008989f4:     	mov	x21, #0x0               ; =0
1008989f8:     	mov	x19, #0x0               ; =0
1008989fc:     	ldr	q0, [x24, #0x60]
100898a00:     	str	q0, [sp, #0xc0]
100898a04:     	ldr	x8, [x24, #0x70]
100898a08:     	str	x8, [sp, #0xd0]
100898a0c:     	stp	xzr, xzr, [x24, #0x68]
100898a10:     	str	xzr, [x24, #0x60]
100898a14:     	mov	w26, #0xe               ; =14
100898a18:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
100898a1c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898a20:     	ldr	x1, [x8, #0x7a8]
100898a24:     	bl	0x100897a94 <_GET_STRING_DICT_VALUE>
100898a28:     	mov	x1, x0
100898a2c:     	b	0x100898a58 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xcd0>
100898a30:     	adrp	x22, 0x102607000 <_mod_consts+0x980>
100898a34:     	add	x22, x22, #0x778
100898a38:     	ldr	x1, [x22, #0x30]
100898a3c:     	ldr	x2, [x1, #0x18]
100898a40:     	mov	x0, x19
100898a44:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100898a48:     	str	x0, [x22]
100898a4c:     	tbnz	x0, #0x3f, 0x100898a5c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xcd4>
100898a50:     	add	x8, x21, x0, lsl #4
100898a54:     	ldr	x1, [x8, #0x8]
100898a58:     	cbnz	x1, 0x100897f60 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1d8>
100898a5c:     	add	x1, sp, #0xc0
100898a60:     	sub	x2, x29, #0xb0
100898a64:     	mov	x0, x24
100898a68:     	bl	0x1024a233c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1>
100898a6c:     	tbnz	w0, #0x0, 0x100898384 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x5fc>
100898a70:     	ldur	x1, [x29, #-0xb0]
100898a74:     	b	0x100897f60 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1d8>
100898a78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100898a7c:     	ldr	x9, [x9, #0x1c0]
100898a80:     	ldr	x0, [x9]
100898a84:     	ldr	x8, [x8, #0x18]
100898a88:     	str	x8, [sp]
100898a8c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100898a90:     	add	x1, x1, #0x981
100898a94:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
100898a98:     	ldr	x8, [x19]
100898a9c:     	subs	x8, x8, #0x1
100898aa0:     	str	x8, [x19]
100898aa4:     	b.eq	0x100898d70 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xfe8>
100898aa8:     	mov	x19, #0x0               ; =0
100898aac:     	b	0x100897fc0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x238>
100898ab0:     	mov	x0, x21
100898ab4:     	bl	0x100899f58 <_CHECK_IF_TRUE>
100898ab8:     	cbz	w0, 0x1008992e4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x155c>
100898abc:     	cmn	w0, #0x1
100898ac0:     	b.eq	0x100898d40 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xfb8>
100898ac4:     	ldr	x2, [x22, #0x7d8]
100898ac8:     	mov	x0, x24
100898acc:     	mov	x1, x28
100898ad0:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
100898ad4:     	cbz	x0, 0x100898d40 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xfb8>
100898ad8:     	mov	x19, x0
100898adc:     	bl	0x100899f58 <_CHECK_IF_TRUE>
100898ae0:     	cmn	w0, #0x1
100898ae4:     	b.eq	0x100898fb8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1230>
100898ae8:     	mov	x22, x0
100898aec:     	ldr	x8, [x19]
100898af0:     	subs	x8, x8, #0x1
100898af4:     	str	x8, [x19]
100898af8:     	b.ne	0x100898b0c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xd84>
100898afc:     	ldr	x8, [x19, #0x8]
100898b00:     	ldr	x8, [x8, #0x30]
100898b04:     	mov	x0, x19
100898b08:     	blr	x8
100898b0c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100898b10:     	ldr	x21, [x21, #0x388]
100898b14:     	cbz	w22, 0x1008991d4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x144c>
100898b18:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898b1c:     	ldr	x2, [x8, #0x7e8]
100898b20:     	mov	x0, x24
100898b24:     	ldr	x1, [sp, #0x88]
100898b28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100898b2c:     	cbz	x0, 0x100898ffc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1274>
100898b30:     	mov	x19, x0
100898b34:     	mov	w8, #0x12               ; =18
100898b38:     	str	w8, [x25, #0x28]
100898b3c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898b40:     	ldr	x2, [x8, #0x7f0]
100898b44:     	mov	x0, x24
100898b48:     	mov	x1, x19
100898b4c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100898b50:     	mov	x22, x0
100898b54:     	ldr	x8, [x19]
100898b58:     	subs	x8, x8, #0x1
100898b5c:     	str	x8, [x19]
100898b60:     	b.ne	0x100898b74 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xdec>
100898b64:     	ldr	x8, [x19, #0x8]
100898b68:     	ldr	x8, [x8, #0x30]
100898b6c:     	mov	x0, x19
100898b70:     	blr	x8
100898b74:     	cbz	x22, 0x100898ffc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1274>
100898b78:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898b7c:     	ldr	x1, [x8, #0x7f8]
100898b80:     	mov	x0, x22
100898b84:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100898b88:     	mov	x19, x0
100898b8c:     	ldr	x8, [x22]
100898b90:     	subs	x8, x8, #0x1
100898b94:     	str	x8, [x22]
100898b98:     	b.ne	0x100898bac <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xe24>
100898b9c:     	ldr	x8, [x22, #0x8]
100898ba0:     	ldr	x8, [x8, #0x30]
100898ba4:     	mov	x0, x22
100898ba8:     	blr	x8
100898bac:     	cbz	x19, 0x100898ffc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1274>
100898bb0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100898bb4:     	ldr	x8, [x8, #0x800]
100898bb8:     	mov	w9, #0x12               ; =18
100898bbc:     	str	w9, [x25, #0x28]
100898bc0:     	ldp	x1, x9, [sp, #0x70]
100898bc4:     	stp	x19, x9, [x29, #-0xb0]
100898bc8:     	stur	x8, [x29, #-0xa0]
100898bcc:     	sub	x2, x29, #0xb0
100898bd0:     	mov	x0, x24
100898bd4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100898bd8:     	mov	x22, x0
100898bdc:     	ldr	x8, [x19]
100898be0:     	subs	x8, x8, #0x1
100898be4:     	str	x8, [x19]
100898be8:     	b.ne	0x100898bfc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xe74>
100898bec:     	ldr	x8, [x19, #0x8]
100898bf0:     	ldr	x8, [x8, #0x30]
100898bf4:     	mov	x0, x19
100898bf8:     	blr	x8
100898bfc:     	cbz	x22, 0x100898ffc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1274>
100898c00:     	mov	x0, x24
100898c04:     	mov	w1, #0x1                ; =1
100898c08:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100898c0c:     	mov	x19, x0
100898c10:     	ldr	x8, [x0, #0x18]
100898c14:     	str	x22, [x8]
100898c18:     	ldr	x9, [x21]
100898c1c:     	mov	x8, x21
100898c20:     	subs	x9, x9, #0x1
100898c24:     	str	x9, [x8], #0x8
100898c28:     	b.ne	0x100898314 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x58c>
100898c2c:     	b	0x100899574 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x17ec>
100898c30:     	add	x1, sp, #0xc0
100898c34:     	sub	x2, x29, #0x80
100898c38:     	sub	x3, x29, #0xb0
100898c3c:     	mov	x0, x24
100898c40:     	bl	0x1024a2644 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.5>
100898c44:     	b	0x100898c74 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xeec>
100898c48:     	add	x1, sp, #0xc0
100898c4c:     	sub	x2, x29, #0x80
100898c50:     	sub	x3, x29, #0xb0
100898c54:     	mov	x0, x24
100898c58:     	bl	0x1024a25c0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.4>
100898c5c:     	b	0x100898c74 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xeec>
100898c60:     	sub	x3, x29, #0x80
100898c64:     	sub	x4, x29, #0xb0
100898c68:     	mov	x0, x24
100898c6c:     	ldr	x2, [sp, #0x98]
100898c70:     	bl	0x1024a2510 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.3>
100898c74:     	ldur	x9, [x29, #-0x80]
100898c78:     	ldur	x8, [x29, #-0xb0]
100898c7c:     	stp	x9, x8, [sp, #0x90]
100898c80:     	ldr	q0, [sp, #0xc0]
100898c84:     	stur	q0, [x29, #-0xb0]
100898c88:     	ldr	x8, [sp, #0xd0]
100898c8c:     	stur	x8, [x29, #-0xa0]
100898c90:     	stp	xzr, xzr, [sp, #0xc8]
100898c94:     	str	xzr, [sp, #0xc0]
100898c98:     	ldr	x8, [x19]
100898c9c:     	subs	x8, x8, #0x1
100898ca0:     	str	x8, [x19]
100898ca4:     	b.ne	0x100898cb8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xf30>
100898ca8:     	ldr	x8, [x19, #0x8]
100898cac:     	ldr	x8, [x8, #0x30]
100898cb0:     	mov	x0, x19
100898cb4:     	blr	x8
100898cb8:     	ldur	q0, [x29, #-0xb0]
100898cbc:     	stur	q0, [x29, #-0x80]
100898cc0:     	ldur	x8, [x29, #-0xa0]
100898cc4:     	stur	x8, [x29, #-0x70]
100898cc8:     	stp	xzr, xzr, [sp, #0xc8]
100898ccc:     	str	xzr, [sp, #0xc0]
100898cd0:     	cbz	x22, 0x100898cf4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xf6c>
100898cd4:     	ldr	x8, [x22]
100898cd8:     	subs	x8, x8, #0x1
100898cdc:     	str	x8, [x22]
100898ce0:     	b.ne	0x100898cf4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xf6c>
100898ce4:     	ldr	x8, [x22, #0x8]
100898ce8:     	ldr	x8, [x8, #0x30]
100898cec:     	mov	x0, x22
100898cf0:     	blr	x8
100898cf4:     	ldr	x0, [sp, #0x98]
100898cf8:     	cbz	x0, 0x100898d18 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xf90>
100898cfc:     	ldr	x8, [x0]
100898d00:     	subs	x8, x8, #0x1
100898d04:     	str	x8, [x0]
100898d08:     	b.ne	0x100898d18 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xf90>
100898d0c:     	ldr	x8, [x0, #0x8]
100898d10:     	ldr	x8, [x8, #0x30]
100898d14:     	blr	x8
100898d18:     	ldr	x0, [sp, #0x90]
100898d1c:     	cbz	x0, 0x100898394 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x60c>
100898d20:     	ldr	x8, [x0]
100898d24:     	subs	x8, x8, #0x1
100898d28:     	str	x8, [x0]
100898d2c:     	b.ne	0x100898394 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x60c>
100898d30:     	ldr	x8, [x0, #0x8]
100898d34:     	ldr	x8, [x8, #0x30]
100898d38:     	blr	x8
100898d3c:     	b	0x100898394 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x60c>
100898d40:     	mov	x22, #0x0               ; =0
100898d44:     	mov	x21, #0x0               ; =0
100898d48:     	ldr	q0, [x24, #0x60]
100898d4c:     	str	q0, [sp, #0xc0]
100898d50:     	ldr	x8, [x24, #0x70]
100898d54:     	str	x8, [sp, #0xd0]
100898d58:     	stp	xzr, xzr, [x24, #0x68]
100898d5c:     	str	xzr, [x24, #0x60]
100898d60:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100898d64:     	ldr	x19, [x19, #0x388]
100898d68:     	mov	w26, #0x10              ; =16
100898d6c:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
100898d70:     	ldr	x8, [x19, #0x8]
100898d74:     	ldr	x8, [x8, #0x30]
100898d78:     	mov	x0, x19
100898d7c:     	blr	x8
100898d80:     	mov	x19, #0x0               ; =0
100898d84:     	b	0x100897fc0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x238>
100898d88:     	cmp	w0, #0x1
100898d8c:     	b.ne	0x100898da4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x101c>
100898d90:     	ldr	x8, [x19]
100898d94:     	add	x8, x8, #0x1
100898d98:     	str	x8, [x19]
100898d9c:     	mov	x22, x19
100898da0:     	b	0x100898db4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x102c>
100898da4:     	mov	x0, x24
100898da8:     	mov	x1, #0x0                ; =0
100898dac:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100898db0:     	mov	x22, x0
100898db4:     	mov	x0, x22
100898db8:     	bl	0x1024a20b4 <_MAKE_ITERATOR>
100898dbc:     	str	x0, [sp, #0x68]
100898dc0:     	ldr	x8, [x22]
100898dc4:     	subs	x8, x8, #0x1
100898dc8:     	str	x8, [x22]
100898dcc:     	b.ne	0x100898de0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1058>
100898dd0:     	ldr	x8, [x22, #0x8]
100898dd4:     	ldr	x8, [x8, #0x30]
100898dd8:     	mov	x0, x22
100898ddc:     	blr	x8
100898de0:     	ldr	x8, [sp, #0x68]
100898de4:     	cbz	x8, 0x100898330 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x5a8>
100898de8:     	cbz	x21, 0x1008990dc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1354>
100898dec:     	mov	x22, #0x0               ; =0
100898df0:     	ldr	x8, [sp, #0x68]
100898df4:     	ldr	x8, [x8, #0x8]
100898df8:     	ldr	x8, [x8, #0xe0]
100898dfc:     	cbz	x8, 0x100899758 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x19d0>
100898e00:     	ldr	x0, [sp, #0x68]
100898e04:     	blr	x8
100898e08:     	str	x0, [sp, #0x60]
100898e0c:     	cbz	x0, 0x100899768 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x19e0>
100898e10:     	cbz	x22, 0x100898e68 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x10e0>
100898e14:     	ldr	x8, [x22]
100898e18:     	subs	x8, x8, #0x1
100898e1c:     	str	x8, [x22]
100898e20:     	b.ne	0x100898e34 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x10ac>
100898e24:     	ldr	x8, [x22, #0x8]
100898e28:     	ldr	x8, [x8, #0x30]
100898e2c:     	mov	x0, x22
100898e30:     	blr	x8
100898e34:     	ldr	x9, [sp, #0x60]
100898e38:     	ldr	x8, [x9]
100898e3c:     	add	x8, x8, #0x1
100898e40:     	str	x8, [x9]
100898e44:     	ldr	x8, [x22]
100898e48:     	subs	x8, x8, #0x1
100898e4c:     	str	x8, [x22]
100898e50:     	b.ne	0x100898e78 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x10f0>
100898e54:     	ldr	x8, [x22, #0x8]
100898e58:     	ldr	x8, [x8, #0x30]
100898e5c:     	mov	x0, x22
100898e60:     	blr	x8
100898e64:     	b	0x100898e78 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x10f0>
100898e68:     	ldr	x9, [sp, #0x60]
100898e6c:     	ldr	x8, [x9]
100898e70:     	add	x8, x8, #0x1
100898e74:     	str	x8, [x9]
100898e78:     	bl	0x10089a464 <_module_var_accessor_backend$services$custom_provider_catalog$image_capabilities>
100898e7c:     	cbz	x0, 0x10089973c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x19b4>
100898e80:     	mov	x1, x0
100898e84:     	mov	w8, #0x17               ; =23
100898e88:     	str	w8, [x25, #0x28]
100898e8c:     	mov	x0, x24
100898e90:     	ldr	x2, [sp, #0x60]
100898e94:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100898e98:     	cbz	x0, 0x100898f9c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1214>
100898e9c:     	mov	x22, x0
100898ea0:     	bl	0x1024a20b4 <_MAKE_ITERATOR>
100898ea4:     	mov	x26, x0
100898ea8:     	ldr	x8, [x22]
100898eac:     	subs	x8, x8, #0x1
100898eb0:     	str	x8, [x22]
100898eb4:     	b.ne	0x100898ec8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1140>
100898eb8:     	ldr	x8, [x22, #0x8]
100898ebc:     	ldr	x8, [x8, #0x30]
100898ec0:     	mov	x0, x22
100898ec4:     	blr	x8
100898ec8:     	cbz	x26, 0x100898f9c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1214>
100898ecc:     	mov	x0, x26
100898ed0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100898ed4:     	stur	x0, [x29, #-0x80]
100898ed8:     	sub	x0, x29, #0x80
100898edc:     	bl	0x10089a588 <_MAKE_GENERATOR_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog$$$genexpr__1_genexpr>
100898ee0:     	mov	x22, x0
100898ee4:     	ldr	x8, [x26]
100898ee8:     	subs	x8, x8, #0x1
100898eec:     	str	x8, [x26]
100898ef0:     	b.ne	0x100898f04 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x117c>
100898ef4:     	ldr	x8, [x26, #0x8]
100898ef8:     	ldr	x8, [x8, #0x30]
100898efc:     	mov	x0, x26
100898f00:     	blr	x8
100898f04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100898f08:     	add	x8, x8, #0xf78
100898f0c:     	ldr	x2, [x8, #0x158]
100898f10:     	mov	x0, x24
100898f14:     	mov	x1, x22
100898f18:     	bl	0x10240d074 <_HAS_ATTR_BOOL>
100898f1c:     	cbz	w0, 0x100898f34 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11ac>
100898f20:     	mov	x0, x21
100898f24:     	mov	x1, x22
100898f28:     	mov	w2, #0x1                ; =1
100898f2c:     	bl	0x1025928e0 <dyld_stub_binder+0x1025928e0>
100898f30:     	b	0x100898f44 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11bc>
100898f34:     	mov	x0, x21
100898f38:     	mov	x1, x22
100898f3c:     	mov	w2, #0x1                ; =1
100898f40:     	bl	0x1025928ec <dyld_stub_binder+0x1025928ec>
100898f44:     	mov	x26, x0
100898f48:     	ldr	x8, [x22]
100898f4c:     	subs	x8, x8, #0x1
100898f50:     	str	x8, [x22]
100898f54:     	b.ne	0x100898f68 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x11e0>
100898f58:     	ldr	x8, [x22, #0x8]
100898f5c:     	ldr	x8, [x8, #0x30]
100898f60:     	mov	x0, x22
100898f64:     	blr	x8
100898f68:     	cbnz	w26, 0x100898f9c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1214>
100898f6c:     	mov	x0, x24
100898f70:     	bl	0x10089a5b8 <_CONSIDER_THREADING>
100898f74:     	ldr	x22, [sp, #0x60]
100898f78:     	tbnz	w0, #0x0, 0x100898df0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1068>
100898f7c:     	ldr	q0, [x24, #0x60]
100898f80:     	str	q0, [sp, #0xc0]
100898f84:     	ldr	x8, [x24, #0x70]
100898f88:     	str	x8, [sp, #0xd0]
100898f8c:     	stp	xzr, xzr, [x24, #0x68]
100898f90:     	str	xzr, [x24, #0x60]
100898f94:     	mov	w26, #0x16              ; =22
100898f98:     	b	0x100899160 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13d8>
100898f9c:     	ldr	q0, [x24, #0x60]
100898fa0:     	str	q0, [sp, #0xc0]
100898fa4:     	ldr	x8, [x24, #0x70]
100898fa8:     	str	x8, [sp, #0xd0]
100898fac:     	stp	xzr, xzr, [x24, #0x68]
100898fb0:     	str	xzr, [x24, #0x60]
100898fb4:     	b	0x10089915c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13d4>
100898fb8:     	ldr	q0, [x24, #0x60]
100898fbc:     	str	q0, [sp, #0xc0]
100898fc0:     	ldr	x8, [x24, #0x70]
100898fc4:     	str	x8, [sp, #0xd0]
100898fc8:     	stp	xzr, xzr, [x24, #0x68]
100898fcc:     	str	xzr, [x24, #0x60]
100898fd0:     	ldr	x8, [x19]
100898fd4:     	subs	x8, x8, #0x1
100898fd8:     	str	x8, [x19]
100898fdc:     	b.ne	0x100898ff0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1268>
100898fe0:     	ldr	x8, [x19, #0x8]
100898fe4:     	ldr	x8, [x8, #0x30]
100898fe8:     	mov	x0, x19
100898fec:     	blr	x8
100898ff0:     	mov	x22, #0x0               ; =0
100898ff4:     	mov	x21, #0x0               ; =0
100898ff8:     	b	0x100898d60 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xfd8>
100898ffc:     	mov	x8, x24
100899000:     	ldr	x11, [x8, #0x60]!
100899004:     	ldp	x9, x10, [x24, #0x68]
100899008:     	stp	xzr, xzr, [x8, #0x8]
10089900c:     	str	xzr, [x8]
100899010:     	stur	x10, [x29, #-0xa0]
100899014:     	stp	x11, x9, [sp, #0xc0]
100899018:     	ldr	q0, [sp, #0xc0]
10089901c:     	stur	q0, [x29, #-0xb0]
100899020:     	stp	xzr, xzr, [sp, #0xc8]
100899024:     	str	xzr, [sp, #0xc0]
100899028:     	ldr	x22, [x24, #0x140]
10089902c:     	cbz	x22, 0x10089903c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x12b4>
100899030:     	ldr	x8, [x22]
100899034:     	add	x8, x8, #0x1
100899038:     	str	x8, [x22]
10089903c:     	ldur	x21, [x29, #-0xa0]
100899040:     	mov	x0, x25
100899044:     	mov	w1, #0x12               ; =18
100899048:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089904c:     	mov	x19, x0
100899050:     	cbz	x21, 0x100899064 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x12dc>
100899054:     	str	x21, [x19, #0x10]
100899058:     	ldr	x8, [x21]
10089905c:     	add	x8, x8, #0x1
100899060:     	str	x8, [x21]
100899064:     	ldur	x0, [x29, #-0xa0]
100899068:     	cbz	x0, 0x100899088 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1300>
10089906c:     	ldr	x8, [x0]
100899070:     	subs	x8, x8, #0x1
100899074:     	str	x8, [x0]
100899078:     	b.ne	0x100899088 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1300>
10089907c:     	ldr	x8, [x0, #0x8]
100899080:     	ldr	x8, [x8, #0x30]
100899084:     	blr	x8
100899088:     	stur	x19, [x29, #-0xa0]
10089908c:     	sub	x1, x29, #0xb0
100899090:     	mov	x0, x24
100899094:     	bl	0x10089a018 <_PUBLISH_CURRENT_EXCEPTION>
100899098:     	ldr	x8, [x24, #0x140]
10089909c:     	ldr	x1, [x8, #0x8]
1008990a0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008990a4:     	ldr	x2, [x8, #0x808]
1008990a8:     	mov	x0, x24
1008990ac:     	bl	0x10089a158 <_EXCEPTION_MATCH_BOOL>
1008990b0:     	cbz	w0, 0x1008991dc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1454>
1008990b4:     	cmn	w0, #0x1
1008990b8:     	b.ne	0x100899210 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1488>
1008990bc:     	ldr	q0, [x24, #0x60]
1008990c0:     	str	q0, [sp, #0xc0]
1008990c4:     	ldr	x8, [x24, #0x70]
1008990c8:     	str	x8, [sp, #0xd0]
1008990cc:     	stp	xzr, xzr, [x24, #0x68]
1008990d0:     	str	xzr, [x24, #0x60]
1008990d4:     	mov	w26, #0x13              ; =19
1008990d8:     	b	0x10089945c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16d4>
1008990dc:     	ldr	x8, [sp, #0x68]
1008990e0:     	ldr	x8, [x8, #0x8]
1008990e4:     	ldr	x8, [x8, #0xe0]
1008990e8:     	cbz	x8, 0x100899754 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x19cc>
1008990ec:     	ldr	x0, [sp, #0x68]
1008990f0:     	blr	x8
1008990f4:     	str	x0, [sp, #0x60]
1008990f8:     	cbz	x0, 0x1008992f0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1568>
1008990fc:     	ldr	x9, [sp, #0x60]
100899100:     	ldr	x8, [x9]
100899104:     	add	x8, x8, #0x1
100899108:     	str	x8, [x9]
10089910c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100899110:     	ldr	x2, [x8, #0x820]
100899114:     	add	x1, sp, #0xc0
100899118:     	mov	x0, x24
10089911c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100899120:     	ldr	x8, [sp, #0xc0]
100899124:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100899128:     	ldr	x9, [x9, #0x388]
10089912c:     	cmp	x8, x9
100899130:     	b.eq	0x100899150 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13c8>
100899134:     	cbz	x8, 0x100899150 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13c8>
100899138:     	add	x8, sp, #0xc0
10089913c:     	add	x1, sp, #0xc0
100899140:     	orr	x2, x8, #0x8
100899144:     	add	x3, x8, #0x10
100899148:     	mov	x0, x24
10089914c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100899150:     	ldr	x1, [sp, #0xc8]
100899154:     	ldr	x0, [x24, #0x140]
100899158:     	bl	0x10089a394 <_CHAIN_EXCEPTION>
10089915c:     	mov	w26, #0x17              ; =23
100899160:     	ldr	q0, [sp, #0xc0]
100899164:     	stur	q0, [x29, #-0x80]
100899168:     	ldr	x8, [sp, #0xd0]
10089916c:     	stur	x8, [x29, #-0x70]
100899170:     	stp	xzr, xzr, [sp, #0xc8]
100899174:     	str	xzr, [sp, #0xc0]
100899178:     	ldr	x22, [sp, #0x60]
10089917c:     	ldr	x8, [x22]
100899180:     	subs	x8, x8, #0x1
100899184:     	str	x8, [x22]
100899188:     	b.ne	0x10089919c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1414>
10089918c:     	ldr	x8, [x22, #0x8]
100899190:     	ldr	x8, [x8, #0x30]
100899194:     	mov	x0, x22
100899198:     	blr	x8
10089919c:     	ldr	x9, [sp, #0x68]
1008991a0:     	ldr	x8, [x9]
1008991a4:     	subs	x8, x8, #0x1
1008991a8:     	str	x8, [x9]
1008991ac:     	b.ne	0x1008991c0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1438>
1008991b0:     	ldr	x0, [sp, #0x68]
1008991b4:     	ldr	x8, [x0, #0x8]
1008991b8:     	ldr	x8, [x8, #0x30]
1008991bc:     	blr	x8
1008991c0:     	ldur	q0, [x29, #-0x80]
1008991c4:     	str	q0, [sp, #0xc0]
1008991c8:     	ldur	x8, [x29, #-0x70]
1008991cc:     	str	x8, [sp, #0xd0]
1008991d0:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
1008991d4:     	mov	x19, x21
1008991d8:     	b	0x100898314 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x58c>
1008991dc:     	add	x1, sp, #0xc0
1008991e0:     	mov	x0, x24
1008991e4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1008991e8:     	tbz	w0, #0x0, 0x1008997e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1a60>
1008991ec:     	mov	w26, #0x0               ; =0
1008991f0:     	ldr	x8, [sp, #0xd0]
1008991f4:     	cbz	x8, 0x10089945c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16d4>
1008991f8:     	ldr	x9, [x8, #0x18]
1008991fc:     	cmp	x9, x25
100899200:     	b.ne	0x10089945c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16d4>
100899204:     	ldr	w8, [x8, #0x24]
100899208:     	str	w8, [x25, #0x28]
10089920c:     	b	0x10089945c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16d4>
100899210:     	ldr	x2, [x26, #0x7c0]
100899214:     	mov	x0, x24
100899218:     	mov	x1, x28
10089921c:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
100899220:     	cbz	x0, 0x100899440 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16b8>
100899224:     	mov	x21, x0
100899228:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089922c:     	ldr	x2, [x8, #0x810]
100899230:     	mov	x0, x24
100899234:     	mov	x1, x21
100899238:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089923c:     	mov	x19, x0
100899240:     	ldr	x8, [x21]
100899244:     	subs	x8, x8, #0x1
100899248:     	str	x8, [x21]
10089924c:     	b.ne	0x100899260 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x14d8>
100899250:     	ldr	x8, [x21, #0x8]
100899254:     	ldr	x8, [x8, #0x30]
100899258:     	mov	x0, x21
10089925c:     	blr	x8
100899260:     	cbz	x19, 0x100899440 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16b8>
100899264:     	mov	w8, #0x14               ; =20
100899268:     	str	w8, [x25, #0x28]
10089926c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100899270:     	ldr	x2, [x8, #0x818]
100899274:     	mov	x0, x24
100899278:     	mov	x1, x19
10089927c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100899280:     	mov	x21, x0
100899284:     	ldr	x8, [x19]
100899288:     	subs	x8, x8, #0x1
10089928c:     	str	x8, [x19]
100899290:     	b.ne	0x1008992a4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x151c>
100899294:     	ldr	x8, [x19, #0x8]
100899298:     	ldr	x8, [x8, #0x30]
10089929c:     	mov	x0, x19
1008992a0:     	blr	x8
1008992a4:     	cbz	x21, 0x100899440 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16b8>
1008992a8:     	ldr	x8, [x21]
1008992ac:     	subs	x8, x8, #0x1
1008992b0:     	str	x8, [x21]
1008992b4:     	b.ne	0x1008992c8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1540>
1008992b8:     	ldr	x8, [x21, #0x8]
1008992bc:     	ldr	x8, [x8, #0x30]
1008992c0:     	mov	x0, x21
1008992c4:     	blr	x8
1008992c8:     	ldr	x21, [x24, #0x140]
1008992cc:     	str	x22, [x24, #0x140]
1008992d0:     	cbz	x21, 0x1008992e4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x155c>
1008992d4:     	ldr	x8, [x21]
1008992d8:     	subs	x8, x8, #0x1
1008992dc:     	str	x8, [x21]
1008992e0:     	b.eq	0x100899568 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x17e0>
1008992e4:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008992e8:     	ldr	x19, [x19, #0x388]
1008992ec:     	b	0x100898314 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x58c>
1008992f0:     	mov	x0, x24
1008992f4:     	bl	0x10089a27c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008992f8:     	mov	x22, #0x0               ; =0
1008992fc:     	tbz	w0, #0x0, 0x1008997b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1a2c>
100899300:     	mov	w8, #0x1                ; =1
100899304:     	str	w8, [sp, #0x60]
100899308:     	ldr	x9, [sp, #0x68]
10089930c:     	ldr	x8, [x9]
100899310:     	subs	x8, x8, #0x1
100899314:     	str	x8, [x9]
100899318:     	b.ne	0x10089932c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x15a4>
10089931c:     	ldr	x0, [sp, #0x68]
100899320:     	ldr	x8, [x0, #0x8]
100899324:     	ldr	x8, [x8, #0x30]
100899328:     	blr	x8
10089932c:     	cbz	x21, 0x100899508 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1780>
100899330:     	mov	x0, x24
100899334:     	mov	x1, x21
100899338:     	bl	0x10240df2c <_DICT_ITERVALUES>
10089933c:     	mov	x26, x0
100899340:     	mov	x0, x24
100899344:     	mov	x1, x26
100899348:     	bl	0x102412794 <_MAKE_LIST>
10089934c:     	str	x0, [sp, #0x68]
100899350:     	ldr	x8, [x26]
100899354:     	subs	x8, x8, #0x1
100899358:     	str	x8, [x26]
10089935c:     	b.ne	0x100899370 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x15e8>
100899360:     	ldr	x8, [x26, #0x8]
100899364:     	ldr	x8, [x8, #0x30]
100899368:     	mov	x0, x26
10089936c:     	blr	x8
100899370:     	ldr	x8, [sp, #0x68]
100899374:     	cbz	x8, 0x1008994e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1760>
100899378:     	ldr	x2, [x23, #0x7e0]
10089937c:     	mov	x0, x24
100899380:     	mov	x1, x28
100899384:     	ldr	x23, [sp, #0x68]
100899388:     	mov	x3, x23
10089938c:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
100899390:     	mov	x26, x0
100899394:     	ldr	x8, [x23]
100899398:     	subs	x8, x8, #0x1
10089939c:     	str	x8, [x23]
1008993a0:     	b.ne	0x1008993b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x162c>
1008993a4:     	ldr	x0, [sp, #0x68]
1008993a8:     	ldr	x8, [x0, #0x8]
1008993ac:     	ldr	x8, [x8, #0x30]
1008993b0:     	blr	x8
1008993b4:     	tbz	w26, #0x0, 0x1008994e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1760>
1008993b8:     	ldr	x0, [x24, #0x38]
1008993bc:     	bl	0x100897c48 <_popFrameStack>
1008993c0:     	ldr	x8, [x28]
1008993c4:     	add	x8, x8, #0x1
1008993c8:     	str	x8, [x28]
1008993cc:     	ldr	x8, [x27]
1008993d0:     	subs	x8, x8, #0x1
1008993d4:     	str	x8, [x27]
1008993d8:     	b.eq	0x100899588 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1800>
1008993dc:     	ldr	x9, [sp, #0x98]
1008993e0:     	ldr	x8, [x9]
1008993e4:     	subs	x8, x8, #0x1
1008993e8:     	str	x8, [x9]
1008993ec:     	b.eq	0x1008995ac <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1824>
1008993f0:     	ldr	x9, [sp, #0x90]
1008993f4:     	ldr	x8, [x9]
1008993f8:     	subs	x8, x8, #0x1
1008993fc:     	str	x8, [x9]
100899400:     	b.eq	0x1008995d0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1848>
100899404:     	ldr	x8, [x28]
100899408:     	subs	x8, x8, #0x1
10089940c:     	str	x8, [x28]
100899410:     	b.eq	0x1008995f0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1868>
100899414:     	ldr	x8, [x19]
100899418:     	subs	x8, x8, #0x1
10089941c:     	str	x8, [x19]
100899420:     	b.eq	0x100899610 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1888>
100899424:     	ldr	x8, [x21]
100899428:     	subs	x8, x8, #0x1
10089942c:     	str	x8, [x21]
100899430:     	b.eq	0x100899630 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x18a8>
100899434:     	ldr	w8, [sp, #0x60]
100899438:     	tbz	w8, #0x0, 0x100899648 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x18c0>
10089943c:     	b	0x100899668 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x18e0>
100899440:     	ldr	q0, [x24, #0x60]
100899444:     	str	q0, [sp, #0xc0]
100899448:     	ldr	x8, [x24, #0x70]
10089944c:     	str	x8, [sp, #0xd0]
100899450:     	stp	xzr, xzr, [x24, #0x68]
100899454:     	str	xzr, [x24, #0x60]
100899458:     	mov	w26, #0x14              ; =20
10089945c:     	ldr	q0, [sp, #0xc0]
100899460:     	stur	q0, [x29, #-0x80]
100899464:     	ldr	x8, [sp, #0xd0]
100899468:     	stur	x8, [x29, #-0x70]
10089946c:     	stp	xzr, xzr, [sp, #0xc8]
100899470:     	str	xzr, [sp, #0xc0]
100899474:     	ldr	x0, [x24, #0x140]
100899478:     	str	x22, [x24, #0x140]
10089947c:     	cbz	x0, 0x10089949c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1714>
100899480:     	ldr	x8, [x0]
100899484:     	subs	x8, x8, #0x1
100899488:     	str	x8, [x0]
10089948c:     	b.ne	0x10089949c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1714>
100899490:     	ldr	x8, [x0, #0x8]
100899494:     	ldr	x8, [x8, #0x30]
100899498:     	blr	x8
10089949c:     	mov	x22, #0x0               ; =0
1008994a0:     	mov	x21, #0x0               ; =0
1008994a4:     	ldur	q0, [x29, #-0x80]
1008994a8:     	str	q0, [sp, #0xc0]
1008994ac:     	ldur	x8, [x29, #-0x70]
1008994b0:     	str	x8, [sp, #0xd0]
1008994b4:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008994b8:     	ldr	x19, [x19, #0x388]
1008994bc:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
1008994c0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008994c4:     	ldr	x2, [x8, #0x7c8]
1008994c8:     	add	x1, sp, #0xc0
1008994cc:     	mov	x0, x24
1008994d0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008994d4:     	mov	x23, x22
1008994d8:     	mov	x22, #0x0               ; =0
1008994dc:     	mov	x21, #0x0               ; =0
1008994e0:     	mov	w26, #0xd               ; =13
1008994e4:     	b	0x1008983bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x634>
1008994e8:     	ldr	q0, [x24, #0x60]
1008994ec:     	str	q0, [sp, #0xc0]
1008994f0:     	ldr	x8, [x24, #0x70]
1008994f4:     	str	x8, [sp, #0xd0]
1008994f8:     	stp	xzr, xzr, [x24, #0x68]
1008994fc:     	str	xzr, [x24, #0x60]
100899500:     	mov	w26, #0x18              ; =24
100899504:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
100899508:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089950c:     	ldr	x2, [x8, #0x820]
100899510:     	add	x1, sp, #0xc0
100899514:     	mov	x0, x24
100899518:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089951c:     	ldr	x8, [sp, #0xc0]
100899520:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100899524:     	ldr	x9, [x9, #0x388]
100899528:     	cmp	x8, x9
10089952c:     	b.eq	0x10089954c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x17c4>
100899530:     	cbz	x8, 0x10089954c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x17c4>
100899534:     	add	x8, sp, #0xc0
100899538:     	add	x1, sp, #0xc0
10089953c:     	orr	x2, x8, #0x8
100899540:     	add	x3, x8, #0x10
100899544:     	mov	x0, x24
100899548:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089954c:     	ldr	x1, [sp, #0xc8]
100899550:     	ldr	x0, [x24, #0x140]
100899554:     	bl	0x10089a394 <_CHAIN_EXCEPTION>
100899558:     	mov	x21, #0x0               ; =0
10089955c:     	mov	w26, #0x18              ; =24
100899560:     	b	0x1008989e8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0xc60>
100899564:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100899568:     	add	x8, x21, #0x8
10089956c:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100899570:     	ldr	x19, [x19, #0x388]
100899574:     	ldr	x8, [x8]
100899578:     	ldr	x8, [x8, #0x30]
10089957c:     	mov	x0, x21
100899580:     	blr	x8
100899584:     	b	0x100898314 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x58c>
100899588:     	mov	x0, x27
10089958c:     	ldr	x8, [x27, #0x8]
100899590:     	ldr	x8, [x8, #0x30]
100899594:     	blr	x8
100899598:     	ldr	x9, [sp, #0x98]
10089959c:     	ldr	x8, [x9]
1008995a0:     	subs	x8, x8, #0x1
1008995a4:     	str	x8, [x9]
1008995a8:     	b.ne	0x1008993f0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1668>
1008995ac:     	ldr	x0, [sp, #0x98]
1008995b0:     	ldr	x8, [x0, #0x8]
1008995b4:     	ldr	x8, [x8, #0x30]
1008995b8:     	blr	x8
1008995bc:     	ldr	x9, [sp, #0x90]
1008995c0:     	ldr	x8, [x9]
1008995c4:     	subs	x8, x8, #0x1
1008995c8:     	str	x8, [x9]
1008995cc:     	b.ne	0x100899404 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x167c>
1008995d0:     	ldr	x0, [sp, #0x90]
1008995d4:     	ldr	x8, [x0, #0x8]
1008995d8:     	ldr	x8, [x8, #0x30]
1008995dc:     	blr	x8
1008995e0:     	ldr	x8, [x28]
1008995e4:     	subs	x8, x8, #0x1
1008995e8:     	str	x8, [x28]
1008995ec:     	b.ne	0x100899414 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x168c>
1008995f0:     	ldr	x8, [x28, #0x8]
1008995f4:     	ldr	x8, [x8, #0x30]
1008995f8:     	mov	x0, x28
1008995fc:     	blr	x8
100899600:     	ldr	x8, [x19]
100899604:     	subs	x8, x8, #0x1
100899608:     	str	x8, [x19]
10089960c:     	b.ne	0x100899424 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x169c>
100899610:     	ldr	x8, [x19, #0x8]
100899614:     	ldr	x8, [x8, #0x30]
100899618:     	mov	x0, x19
10089961c:     	blr	x8
100899620:     	ldr	x8, [x21]
100899624:     	subs	x8, x8, #0x1
100899628:     	str	x8, [x21]
10089962c:     	b.ne	0x100899434 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16ac>
100899630:     	ldr	x8, [x21, #0x8]
100899634:     	ldr	x8, [x8, #0x30]
100899638:     	mov	x0, x21
10089963c:     	blr	x8
100899640:     	ldr	w8, [sp, #0x60]
100899644:     	tbnz	w8, #0x0, 0x100899668 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x18e0>
100899648:     	ldr	x8, [x22]
10089964c:     	subs	x8, x8, #0x1
100899650:     	str	x8, [x22]
100899654:     	b.ne	0x100899668 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x18e0>
100899658:     	ldr	x8, [x22, #0x8]
10089965c:     	ldr	x8, [x8, #0x30]
100899660:     	mov	x0, x22
100899664:     	blr	x8
100899668:     	ldr	x9, [sp, #0x80]
10089966c:     	ldr	x8, [x9]
100899670:     	subs	x8, x8, #0x1
100899674:     	str	x8, [x9]
100899678:     	b.eq	0x1008996bc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1934>
10089967c:     	ldr	x9, [sp, #0x88]
100899680:     	ldr	x8, [x9]
100899684:     	subs	x8, x8, #0x1
100899688:     	str	x8, [x9]
10089968c:     	b.eq	0x1008996e0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1958>
100899690:     	ldr	x9, [sp, #0x78]
100899694:     	ldr	x8, [x9]
100899698:     	subs	x8, x8, #0x1
10089969c:     	str	x8, [x9]
1008996a0:     	b.eq	0x100899704 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x197c>
1008996a4:     	ldr	x9, [sp, #0x70]
1008996a8:     	ldr	x8, [x9]
1008996ac:     	subs	x8, x8, #0x1
1008996b0:     	str	x8, [x9]
1008996b4:     	b.ne	0x1008986d4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94c>
1008996b8:     	b	0x100899728 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x19a0>
1008996bc:     	ldr	x0, [sp, #0x80]
1008996c0:     	ldr	x8, [x0, #0x8]
1008996c4:     	ldr	x8, [x8, #0x30]
1008996c8:     	blr	x8
1008996cc:     	ldr	x9, [sp, #0x88]
1008996d0:     	ldr	x8, [x9]
1008996d4:     	subs	x8, x8, #0x1
1008996d8:     	str	x8, [x9]
1008996dc:     	b.ne	0x100899690 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1908>
1008996e0:     	ldr	x0, [sp, #0x88]
1008996e4:     	ldr	x8, [x0, #0x8]
1008996e8:     	ldr	x8, [x8, #0x30]
1008996ec:     	blr	x8
1008996f0:     	ldr	x9, [sp, #0x78]
1008996f4:     	ldr	x8, [x9]
1008996f8:     	subs	x8, x8, #0x1
1008996fc:     	str	x8, [x9]
100899700:     	b.ne	0x1008996a4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x191c>
100899704:     	ldr	x0, [sp, #0x78]
100899708:     	ldr	x8, [x0, #0x8]
10089970c:     	ldr	x8, [x8, #0x30]
100899710:     	blr	x8
100899714:     	ldr	x9, [sp, #0x70]
100899718:     	ldr	x8, [x9]
10089971c:     	subs	x8, x8, #0x1
100899720:     	str	x8, [x9]
100899724:     	b.ne	0x1008986d4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94c>
100899728:     	ldr	x0, [sp, #0x70]
10089972c:     	ldr	x8, [x0, #0x8]
100899730:     	ldr	x8, [x8, #0x30]
100899734:     	blr	x8
100899738:     	b	0x1008986d4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x94c>
10089973c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
100899740:     	ldr	x2, [x8, #0x828]
100899744:     	add	x1, sp, #0xc0
100899748:     	mov	x0, x24
10089974c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100899750:     	b	0x10089915c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13d4>
100899754:     	mov	x22, #0x0               ; =0
100899758:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10089975c:     	add	x0, x0, #0x9c7
100899760:     	ldr	x1, [sp, #0x68]
100899764:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100899768:     	mov	x0, x24
10089976c:     	bl	0x10089a27c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100899770:     	tbz	w0, #0x0, 0x1008997b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1a2c>
100899774:     	cbz	x22, 0x100899300 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1578>
100899778:     	ldr	x8, [x22]
10089977c:     	subs	x8, x8, #0x1
100899780:     	str	x8, [x22]
100899784:     	b.ne	0x100899798 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1a10>
100899788:     	ldr	x8, [x22, #0x8]
10089978c:     	ldr	x8, [x8, #0x30]
100899790:     	mov	x0, x22
100899794:     	blr	x8
100899798:     	str	wzr, [sp, #0x60]
10089979c:     	ldr	x9, [sp, #0x68]
1008997a0:     	ldr	x8, [x9]
1008997a4:     	subs	x8, x8, #0x1
1008997a8:     	str	x8, [x9]
1008997ac:     	b.ne	0x10089932c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x15a4>
1008997b0:     	b	0x10089931c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1594>
1008997b4:     	ldr	q0, [x24, #0x60]
1008997b8:     	str	q0, [sp, #0xc0]
1008997bc:     	ldr	x8, [x24, #0x70]
1008997c0:     	stp	xzr, xzr, [x24, #0x68]
1008997c4:     	str	xzr, [x24, #0x60]
1008997c8:     	stur	x8, [x29, #-0x70]
1008997cc:     	ldr	q0, [sp, #0xc0]
1008997d0:     	stur	q0, [x29, #-0x80]
1008997d4:     	stp	xzr, xzr, [sp, #0xc8]
1008997d8:     	str	xzr, [sp, #0xc0]
1008997dc:     	mov	w26, #0x16              ; =22
1008997e0:     	cbnz	x22, 0x10089917c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x13f4>
1008997e4:     	b	0x10089919c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1414>
1008997e8:     	mov	w26, #0x11              ; =17
1008997ec:     	ldr	x8, [sp, #0xd0]
1008997f0:     	cbnz	x8, 0x1008991f8 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x1470>
1008997f4:     	b	0x10089945c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog+0x16d4>

000000010089b064 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates>:
10089b064:     	sub	sp, sp, #0xd0
10089b068:     	stp	x28, x27, [sp, #0x70]
10089b06c:     	stp	x26, x25, [sp, #0x80]
10089b070:     	stp	x24, x23, [sp, #0x90]
10089b074:     	stp	x22, x21, [sp, #0xa0]
10089b078:     	stp	x20, x19, [sp, #0xb0]
10089b07c:     	stp	x29, x30, [sp, #0xc0]
10089b080:     	add	x29, sp, #0xc0
10089b084:     	mov	x20, x0
10089b088:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089b08c:     	ldr	x8, [x8, #0x10]
10089b090:     	ldr	x8, [x8]
10089b094:     	stur	x8, [x29, #-0x58]
10089b098:     	ldr	x19, [x2]
10089b09c:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089b0a0:     	ldr	x22, [x28, #0x7a0]
10089b0a4:     	cbz	x22, 0x10089b0e4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x80>
10089b0a8:     	ldr	x8, [x22]
10089b0ac:     	cmp	x8, #0x2
10089b0b0:     	b.lt	0x10089b0c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x5c>
10089b0b4:     	sub	x8, x8, #0x1
10089b0b8:     	str	x8, [x22]
10089b0bc:     	b	0x10089b0e4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x80>
10089b0c0:     	ldr	x9, [x22, #0x10]
10089b0c4:     	cbz	x9, 0x10089b10c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xa8>
10089b0c8:     	subs	x8, x8, #0x1
10089b0cc:     	str	x8, [x22]
10089b0d0:     	b.ne	0x10089b0e4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x80>
10089b0d4:     	ldr	x8, [x22, #0x8]
10089b0d8:     	ldr	x8, [x8, #0x30]
10089b0dc:     	mov	x0, x22
10089b0e0:     	blr	x8
10089b0e4:     	adrp	x21, 0x102607000 <_mod_consts+0x980>
10089b0e8:     	add	x21, x21, #0x760
10089b0ec:     	ldr	x1, [x21]
10089b0f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10089b0f4:     	ldr	x2, [x8, #0xb40]
10089b0f8:     	mov	x0, x20
10089b0fc:     	mov	w3, #0x28               ; =40
10089b100:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10089b104:     	mov	x22, x0
10089b108:     	str	x0, [x21, #0x40]
10089b10c:     	ldr	x9, [x20, #0x38]
10089b110:     	add	x10, x22, #0x58
10089b114:     	ldr	x8, [x9, #0x8]
10089b118:     	str	x8, [x22, #0x88]
10089b11c:     	str	x10, [x9, #0x8]
10089b120:     	cbz	x8, 0x10089b16c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x108>
10089b124:     	ldrb	w9, [x8, #0x45]
10089b128:     	cmp	w9, #0x1
10089b12c:     	b.eq	0x10089b14c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xe8>
10089b130:     	ldr	x9, [x8, #0x38]
10089b134:     	ldr	x10, [x8, #0x20]
10089b138:     	ldrsw	x11, [x10, #0xa8]
10089b13c:     	add	x10, x10, x11, lsl #1
10089b140:     	add	x10, x10, #0xb8
10089b144:     	cmp	x9, x10
10089b148:     	b.lo	0x10089b16c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x108>
10089b14c:     	ldr	x9, [x22, #0x80]
10089b150:     	cbz	x9, 0x10089b16c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x108>
10089b154:     	ldr	x8, [x8, #0x28]
10089b158:     	str	x8, [x9, #0x10]
10089b15c:     	cbz	x8, 0x10089b16c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x108>
10089b160:     	ldr	x9, [x8]
10089b164:     	add	x9, x9, #0x1
10089b168:     	str	x9, [x8]
10089b16c:     	str	wzr, [x22, #0x40]
10089b170:     	ldr	x8, [x22]
10089b174:     	add	x8, x8, #0x1
10089b178:     	str	x8, [x22]
10089b17c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089b180:     	add	x8, x8, #0xf78
10089b184:     	ldr	x2, [x8, #0x160]
10089b188:     	mov	x0, x20
10089b18c:     	mov	x1, x19
10089b190:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089b194:     	mov	x24, x0
10089b198:     	cbz	x0, 0x10089b230 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1cc>
10089b19c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089b1a0:     	ldr	x21, [x8, #0x848]
10089b1a4:     	mov	x0, #0x0                ; =0
10089b1a8:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10089b1ac:     	mov	x23, x0
10089b1b0:     	mov	w8, #0x1d               ; =29
10089b1b4:     	str	w8, [x22, #0x28]
10089b1b8:     	stp	x21, x0, [sp, #0x58]
10089b1bc:     	add	x2, sp, #0x58
10089b1c0:     	mov	x0, x20
10089b1c4:     	mov	x1, x24
10089b1c8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089b1cc:     	mov	x21, x0
10089b1d0:     	ldr	x8, [x24]
10089b1d4:     	subs	x8, x8, #0x1
10089b1d8:     	str	x8, [x24]
10089b1dc:     	b.eq	0x10089b238 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1d4>
10089b1e0:     	ldr	x8, [x23]
10089b1e4:     	subs	x8, x8, #0x1
10089b1e8:     	str	x8, [x23]
10089b1ec:     	b.eq	0x10089b258 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1f4>
10089b1f0:     	cbz	x21, 0x10089b26c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x208>
10089b1f4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089b1f8:     	ldr	x2, [x8, #0x820]
10089b1fc:     	mov	x0, x20
10089b200:     	mov	x1, x19
10089b204:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089b208:     	cbnz	x0, 0x10089b528 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x4c4>
10089b20c:     	mov	x24, #0x0               ; =0
10089b210:     	mov	x26, #0x0               ; =0
10089b214:     	mov	x23, #0x0               ; =0
10089b218:     	ldr	q0, [x20, #0x60]
10089b21c:     	str	q0, [sp, #0x40]
10089b220:     	ldr	x25, [x20, #0x70]
10089b224:     	str	xzr, [x20, #0x70]
10089b228:     	mov	w1, #0x1e               ; =30
10089b22c:     	b	0x10089b28c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x228>
10089b230:     	mov	x21, #0x0               ; =0
10089b234:     	b	0x10089b270 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x20c>
10089b238:     	ldr	x8, [x24, #0x8]
10089b23c:     	ldr	x8, [x8, #0x30]
10089b240:     	mov	x0, x24
10089b244:     	blr	x8
10089b248:     	ldr	x8, [x23]
10089b24c:     	subs	x8, x8, #0x1
10089b250:     	str	x8, [x23]
10089b254:     	b.ne	0x10089b1f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x18c>
10089b258:     	ldr	x8, [x23, #0x8]
10089b25c:     	ldr	x8, [x8, #0x30]
10089b260:     	mov	x0, x23
10089b264:     	blr	x8
10089b268:     	cbnz	x21, 0x10089b1f4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x190>
10089b26c:     	mov	x24, #0x0               ; =0
10089b270:     	mov	x26, #0x0               ; =0
10089b274:     	mov	x23, #0x0               ; =0
10089b278:     	ldr	q0, [x20, #0x60]
10089b27c:     	str	q0, [sp, #0x40]
10089b280:     	ldr	x25, [x20, #0x70]
10089b284:     	str	xzr, [x20, #0x70]
10089b288:     	mov	w1, #0x1d               ; =29
10089b28c:     	stp	xzr, xzr, [x20, #0x60]
10089b290:     	cbz	x25, 0x10089b2cc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x268>
10089b294:     	ldr	x8, [x25, #0x18]
10089b298:     	cmp	x8, x22
10089b29c:     	b.eq	0x10089b2dc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x278>
10089b2a0:     	mov	x0, x22
10089b2a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089b2a8:     	mov	x27, x0
10089b2ac:     	str	x25, [x0, #0x10]
10089b2b0:     	ldr	x8, [x25]
10089b2b4:     	cbnz	x8, 0x10089b2e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x27c>
10089b2b8:     	ldr	x8, [x25, #0x8]
10089b2bc:     	ldr	x8, [x8, #0x30]
10089b2c0:     	mov	x0, x25
10089b2c4:     	blr	x8
10089b2c8:     	b	0x10089b2e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x27c>
10089b2cc:     	mov	x0, x22
10089b2d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089b2d4:     	mov	x27, x0
10089b2d8:     	b	0x10089b2e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x27c>
10089b2dc:     	mov	x27, x25
10089b2e0:     	stp	x26, x24, [sp, #0x18]
10089b2e4:     	stp	x21, x23, [sp, #0x8]
10089b2e8:     	str	x19, [sp]
10089b2ec:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10089b2f0:     	add	x1, x1, #0xbcc
10089b2f4:     	mov	x0, x22
10089b2f8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10089b2fc:     	ldr	x0, [x28, #0x7a0]
10089b300:     	cmp	x22, x0
10089b304:     	b.ne	0x10089b328 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x2c4>
10089b308:     	ldr	x8, [x0]
10089b30c:     	subs	x8, x8, #0x1
10089b310:     	str	x8, [x0]
10089b314:     	b.ne	0x10089b324 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x2c0>
10089b318:     	ldr	x8, [x0, #0x8]
10089b31c:     	ldr	x8, [x8, #0x30]
10089b320:     	blr	x8
10089b324:     	str	xzr, [x28, #0x7a0]
10089b328:     	ldr	x8, [x20, #0x38]
10089b32c:     	ldr	x9, [x8, #0x8]
10089b330:     	ldp	x22, x9, [x9, #0x28]
10089b334:     	str	x9, [x8, #0x8]
10089b338:     	mov	w8, #-0x1               ; =-1
10089b33c:     	str	w8, [x22, #0x40]
10089b340:     	ldr	x0, [x22, #0x10]
10089b344:     	cbz	x0, 0x10089b35c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x2f8>
10089b348:     	str	xzr, [x22, #0x10]
10089b34c:     	ldr	x8, [x0]
10089b350:     	subs	x8, x8, #0x1
10089b354:     	str	x8, [x0]
10089b358:     	b.eq	0x10089b4cc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x468>
10089b35c:     	ldr	x8, [x22]
10089b360:     	subs	x8, x8, #0x1
10089b364:     	str	x8, [x22]
10089b368:     	b.ne	0x10089b37c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x318>
10089b36c:     	ldr	x8, [x22, #0x8]
10089b370:     	ldr	x8, [x8, #0x30]
10089b374:     	mov	x0, x22
10089b378:     	blr	x8
10089b37c:     	str	xzr, [x22, #0x88]
10089b380:     	cbz	x21, 0x10089b3a4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x340>
10089b384:     	ldr	x8, [x21]
10089b388:     	subs	x8, x8, #0x1
10089b38c:     	str	x8, [x21]
10089b390:     	b.ne	0x10089b3a4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x340>
10089b394:     	ldr	x8, [x21, #0x8]
10089b398:     	ldr	x8, [x8, #0x30]
10089b39c:     	mov	x0, x21
10089b3a0:     	blr	x8
10089b3a4:     	cbz	x23, 0x10089b3c8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x364>
10089b3a8:     	ldr	x8, [x23]
10089b3ac:     	subs	x8, x8, #0x1
10089b3b0:     	str	x8, [x23]
10089b3b4:     	b.ne	0x10089b3c8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x364>
10089b3b8:     	ldr	x8, [x23, #0x8]
10089b3bc:     	ldr	x8, [x8, #0x30]
10089b3c0:     	mov	x0, x23
10089b3c4:     	blr	x8
10089b3c8:     	cbz	x26, 0x10089b3dc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x378>
10089b3cc:     	ldr	x8, [x26]
10089b3d0:     	subs	x8, x8, #0x1
10089b3d4:     	str	x8, [x26]
10089b3d8:     	b.eq	0x10089b4ec <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x488>
10089b3dc:     	cbz	x24, 0x10089b3f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x38c>
10089b3e0:     	ldr	x8, [x24]
10089b3e4:     	subs	x8, x8, #0x1
10089b3e8:     	str	x8, [x24]
10089b3ec:     	b.eq	0x10089b504 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x4a0>
10089b3f0:     	ldr	x8, [x19]
10089b3f4:     	subs	x8, x8, #0x1
10089b3f8:     	str	x8, [x19]
10089b3fc:     	b.ne	0x10089b410 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x3ac>
10089b400:     	ldr	x8, [x19, #0x8]
10089b404:     	ldr	x8, [x8, #0x30]
10089b408:     	mov	x0, x19
10089b40c:     	blr	x8
10089b410:     	ldp	x0, x21, [x20, #0x60]
10089b414:     	ldr	x19, [x20, #0x70]
10089b418:     	ldr	q0, [sp, #0x40]
10089b41c:     	str	q0, [x20, #0x60]
10089b420:     	str	x27, [x20, #0x70]
10089b424:     	cbz	x0, 0x10089b444 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x3e0>
10089b428:     	ldr	x8, [x0]
10089b42c:     	subs	x8, x8, #0x1
10089b430:     	str	x8, [x0]
10089b434:     	b.ne	0x10089b444 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x3e0>
10089b438:     	ldr	x8, [x0, #0x8]
10089b43c:     	ldr	x8, [x8, #0x30]
10089b440:     	blr	x8
10089b444:     	cbz	x21, 0x10089b468 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x404>
10089b448:     	ldr	x8, [x21]
10089b44c:     	subs	x8, x8, #0x1
10089b450:     	str	x8, [x21]
10089b454:     	b.ne	0x10089b468 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x404>
10089b458:     	ldr	x8, [x21, #0x8]
10089b45c:     	ldr	x8, [x8, #0x30]
10089b460:     	mov	x0, x21
10089b464:     	blr	x8
10089b468:     	mov	x23, #0x0               ; =0
10089b46c:     	cbz	x19, 0x10089b490 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x42c>
10089b470:     	ldr	x8, [x19]
10089b474:     	subs	x8, x8, #0x1
10089b478:     	str	x8, [x19]
10089b47c:     	b.ne	0x10089b490 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x42c>
10089b480:     	ldr	x8, [x19, #0x8]
10089b484:     	ldr	x8, [x8, #0x30]
10089b488:     	mov	x0, x19
10089b48c:     	blr	x8
10089b490:     	ldur	x8, [x29, #-0x58]
10089b494:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089b498:     	ldr	x9, [x9, #0x10]
10089b49c:     	ldr	x9, [x9]
10089b4a0:     	cmp	x9, x8
10089b4a4:     	b.ne	0x10089be14 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xdb0>
10089b4a8:     	mov	x0, x23
10089b4ac:     	ldp	x29, x30, [sp, #0xc0]
10089b4b0:     	ldp	x20, x19, [sp, #0xb0]
10089b4b4:     	ldp	x22, x21, [sp, #0xa0]
10089b4b8:     	ldp	x24, x23, [sp, #0x90]
10089b4bc:     	ldp	x26, x25, [sp, #0x80]
10089b4c0:     	ldp	x28, x27, [sp, #0x70]
10089b4c4:     	add	sp, sp, #0xd0
10089b4c8:     	ret
10089b4cc:     	ldr	x8, [x0, #0x8]
10089b4d0:     	ldr	x8, [x8, #0x30]
10089b4d4:     	blr	x8
10089b4d8:     	ldr	x8, [x22]
10089b4dc:     	subs	x8, x8, #0x1
10089b4e0:     	str	x8, [x22]
10089b4e4:     	b.ne	0x10089b37c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x318>
10089b4e8:     	b	0x10089b36c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x308>
10089b4ec:     	ldr	x8, [x26, #0x8]
10089b4f0:     	ldr	x8, [x8, #0x30]
10089b4f4:     	mov	x0, x26
10089b4f8:     	blr	x8
10089b4fc:     	cbnz	x24, 0x10089b3e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x37c>
10089b500:     	b	0x10089b3f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x38c>
10089b504:     	ldr	x8, [x24, #0x8]
10089b508:     	ldr	x8, [x8, #0x30]
10089b50c:     	mov	x0, x24
10089b510:     	blr	x8
10089b514:     	ldr	x8, [x19]
10089b518:     	subs	x8, x8, #0x1
10089b51c:     	str	x8, [x19]
10089b520:     	b.ne	0x10089b410 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x3ac>
10089b524:     	b	0x10089b400 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x39c>
10089b528:     	mov	x23, x0
10089b52c:     	bl	0x1024a20b4 <_MAKE_ITERATOR>
10089b530:     	mov	x26, x0
10089b534:     	ldr	x8, [x23]
10089b538:     	subs	x8, x8, #0x1
10089b53c:     	str	x8, [x23]
10089b540:     	b.ne	0x10089b554 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x4f0>
10089b544:     	ldr	x8, [x23, #0x8]
10089b548:     	ldr	x8, [x8, #0x30]
10089b54c:     	mov	x0, x23
10089b550:     	blr	x8
10089b554:     	cbz	x26, 0x10089b7c8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x764>
10089b558:     	mov	x0, x20
10089b55c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10089b560:     	mov	x23, x0
10089b564:     	mov	x27, #0x0               ; =0
10089b568:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089b56c:     	str	x26, [sp, #0x30]
10089b570:     	b	0x10089b580 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x51c>
10089b574:     	ldr	x1, [x20, #0x90]
10089b578:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089b57c:     	cbnz	x1, 0x10089bd4c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xce8>
10089b580:     	ldr	x8, [x26, #0x8]
10089b584:     	ldr	x8, [x8, #0xe0]
10089b588:     	cbz	x8, 0x10089b970 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x90c>
10089b58c:     	mov	x0, x26
10089b590:     	blr	x8
10089b594:     	cbz	x0, 0x10089b980 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x91c>
10089b598:     	mov	x25, x0
10089b59c:     	cbz	x27, 0x10089b5f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x58c>
10089b5a0:     	ldr	x8, [x27]
10089b5a4:     	subs	x8, x8, #0x1
10089b5a8:     	str	x8, [x27]
10089b5ac:     	b.ne	0x10089b5c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x55c>
10089b5b0:     	ldr	x8, [x27, #0x8]
10089b5b4:     	ldr	x8, [x8, #0x30]
10089b5b8:     	mov	x0, x27
10089b5bc:     	blr	x8
10089b5c0:     	ldr	x8, [x25]
10089b5c4:     	add	x8, x8, #0x1
10089b5c8:     	str	x8, [x25]
10089b5cc:     	ldr	x8, [x27]
10089b5d0:     	subs	x8, x8, #0x1
10089b5d4:     	str	x8, [x27]
10089b5d8:     	b.ne	0x10089b5fc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x598>
10089b5dc:     	ldr	x8, [x27, #0x8]
10089b5e0:     	ldr	x8, [x8, #0x30]
10089b5e4:     	mov	x0, x27
10089b5e8:     	blr	x8
10089b5ec:     	b	0x10089b5fc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x598>
10089b5f0:     	ldr	x8, [x25]
10089b5f4:     	add	x8, x8, #0x1
10089b5f8:     	str	x8, [x25]
10089b5fc:     	ldr	x2, [x24, #0x830]
10089b600:     	mov	x0, x20
10089b604:     	mov	x1, x25
10089b608:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089b60c:     	str	x25, [sp, #0x38]
10089b610:     	cbz	x0, 0x10089b7d0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x76c>
10089b614:     	mov	x27, x0
10089b618:     	ldr	x24, [x24, #0x830]
10089b61c:     	mov	x0, x20
10089b620:     	mov	x1, x25
10089b624:     	mov	x2, x24
10089b628:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089b62c:     	cbz	x0, 0x10089b8ac <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x848>
10089b630:     	mov	x25, x0
10089b634:     	mov	w0, #0x3                ; =3
10089b638:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10089b63c:     	mov	x28, x0
10089b640:     	mov	x1, x24
10089b644:     	mov	x2, x25
10089b648:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089b64c:     	ldr	x8, [x25]
10089b650:     	subs	x8, x8, #0x1
10089b654:     	str	x8, [x25]
10089b658:     	b.ne	0x10089b66c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x608>
10089b65c:     	ldr	x8, [x25, #0x8]
10089b660:     	ldr	x8, [x8, #0x30]
10089b664:     	mov	x0, x25
10089b668:     	blr	x8
10089b66c:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089b670:     	add	x24, x24, #0x830
10089b674:     	ldp	x1, x2, [x24, #0x20]
10089b678:     	mov	x0, x28
10089b67c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089b680:     	ldr	x25, [x24, #0x30]
10089b684:     	ldr	x2, [x24]
10089b688:     	mov	x0, x20
10089b68c:     	ldr	x1, [sp, #0x38]
10089b690:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089b694:     	cbz	x0, 0x10089b83c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x7d8>
10089b698:     	mov	x24, x0
10089b69c:     	mov	x0, x21
10089b6a0:     	mov	x1, x24
10089b6a4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10089b6a8:     	mov	x26, x0
10089b6ac:     	ldr	x8, [x24]
10089b6b0:     	subs	x8, x8, #0x1
10089b6b4:     	str	x8, [x24]
10089b6b8:     	b.ne	0x10089b6cc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x668>
10089b6bc:     	ldr	x8, [x24, #0x8]
10089b6c0:     	ldr	x8, [x8, #0x30]
10089b6c4:     	mov	x0, x24
10089b6c8:     	blr	x8
10089b6cc:     	cmn	w26, #0x1
10089b6d0:     	b.eq	0x10089b83c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x7d8>
10089b6d4:     	cmp	w26, #0x1
10089b6d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089b6dc:     	ldr	x8, [x8, #0x380]
10089b6e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089b6e4:     	ldr	x9, [x9, #0x3a0]
10089b6e8:     	csel	x2, x9, x8, eq
10089b6ec:     	mov	x0, x28
10089b6f0:     	mov	x1, x25
10089b6f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089b6f8:     	mov	x0, x23
10089b6fc:     	mov	x1, x27
10089b700:     	mov	x2, x28
10089b704:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089b708:     	mov	x25, x0
10089b70c:     	ldr	x8, [x28]
10089b710:     	subs	x8, x8, #0x1
10089b714:     	str	x8, [x28]
10089b718:     	b.eq	0x10089b73c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x6d8>
10089b71c:     	ldr	x8, [x27]
10089b720:     	subs	x8, x8, #0x1
10089b724:     	str	x8, [x27]
10089b728:     	ldr	x26, [sp, #0x30]
10089b72c:     	b.eq	0x10089b760 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x6fc>
10089b730:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089b734:     	cbz	w25, 0x10089b778 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x714>
10089b738:     	b	0x10089b7d0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x76c>
10089b73c:     	ldr	x8, [x28, #0x8]
10089b740:     	ldr	x8, [x8, #0x30]
10089b744:     	mov	x0, x28
10089b748:     	blr	x8
10089b74c:     	ldr	x8, [x27]
10089b750:     	subs	x8, x8, #0x1
10089b754:     	str	x8, [x27]
10089b758:     	ldr	x26, [sp, #0x30]
10089b75c:     	b.ne	0x10089b730 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x6cc>
10089b760:     	ldr	x8, [x27, #0x8]
10089b764:     	ldr	x8, [x8, #0x30]
10089b768:     	mov	x0, x27
10089b76c:     	blr	x8
10089b770:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089b774:     	cbnz	w25, 0x10089b7d0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x76c>
10089b778:     	ldr	x24, [x20, #0x10]
10089b77c:     	ldr	x8, [x24, #0x28]
10089b780:     	add	x8, x8, #0x160
10089b784:     	ldar	w8, [x8]
10089b788:     	cbnz	w8, 0x10089b798 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x734>
10089b78c:     	add	x8, x24, #0x78
10089b790:     	ldar	w8, [x8]
10089b794:     	cbz	w8, 0x10089b7a8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x744>
10089b798:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10089b79c:     	tbz	w0, #0x1f, 0x10089b7a8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x744>
10089b7a0:     	ldur	x8, [x20, #0x60]
10089b7a4:     	cbnz	x8, 0x10089bd5c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xcf8>
10089b7a8:     	add	x8, x24, #0x68
10089b7ac:     	ldar	w8, [x8]
10089b7b0:     	ldr	x27, [sp, #0x38]
10089b7b4:     	cbz	w8, 0x10089b574 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x510>
10089b7b8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10089b7bc:     	mov	x0, x20
10089b7c0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10089b7c4:     	b	0x10089b574 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x510>
10089b7c8:     	mov	x24, #0x0               ; =0
10089b7cc:     	b	0x10089b214 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1b0>
10089b7d0:     	ldr	q0, [x20, #0x60]
10089b7d4:     	str	q0, [sp, #0x40]
10089b7d8:     	ldr	x25, [x20, #0x70]
10089b7dc:     	stp	xzr, xzr, [x20, #0x60]
10089b7e0:     	stur	xzr, [x20, #0x70]
10089b7e4:     	ldr	x8, [x26]
10089b7e8:     	subs	x8, x8, #0x1
10089b7ec:     	str	x8, [x26]
10089b7f0:     	b.ne	0x10089b8e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x87c>
10089b7f4:     	ldr	x8, [x26, #0x8]
10089b7f8:     	ldr	x8, [x8, #0x30]
10089b7fc:     	mov	x0, x26
10089b800:     	blr	x8
10089b804:     	ldr	x8, [x23]
10089b808:     	subs	x8, x8, #0x1
10089b80c:     	str	x8, [x23]
10089b810:     	b.ne	0x10089b8f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x88c>
10089b814:     	ldr	x8, [x23, #0x8]
10089b818:     	ldr	x8, [x8, #0x30]
10089b81c:     	mov	x0, x23
10089b820:     	blr	x8
10089b824:     	ldr	x23, [sp, #0x38]
10089b828:     	cbnz	x23, 0x10089b8f8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x894>
10089b82c:     	mov	x24, #0x0               ; =0
10089b830:     	mov	x26, #0x0               ; =0
10089b834:     	mov	w1, #0x1e               ; =30
10089b838:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089b83c:     	ldr	q0, [x20, #0x60]
10089b840:     	str	q0, [sp, #0x40]
10089b844:     	ldr	x25, [x20, #0x70]
10089b848:     	stp	xzr, xzr, [x20, #0x60]
10089b84c:     	stur	xzr, [x20, #0x70]
10089b850:     	ldr	x8, [x27]
10089b854:     	subs	x8, x8, #0x1
10089b858:     	str	x8, [x27]
10089b85c:     	b.ne	0x10089b870 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x80c>
10089b860:     	ldr	x8, [x27, #0x8]
10089b864:     	ldr	x8, [x8, #0x30]
10089b868:     	mov	x0, x27
10089b86c:     	blr	x8
10089b870:     	ldr	x8, [x28]
10089b874:     	subs	x8, x8, #0x1
10089b878:     	str	x8, [x28]
10089b87c:     	ldr	x26, [sp, #0x30]
10089b880:     	b.ne	0x10089b894 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x830>
10089b884:     	ldr	x8, [x28, #0x8]
10089b888:     	ldr	x8, [x8, #0x30]
10089b88c:     	mov	x0, x28
10089b890:     	blr	x8
10089b894:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089b898:     	ldr	x8, [x26]
10089b89c:     	subs	x8, x8, #0x1
10089b8a0:     	str	x8, [x26]
10089b8a4:     	b.ne	0x10089b8e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x87c>
10089b8a8:     	b	0x10089b7f4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x790>
10089b8ac:     	ldr	q0, [x20, #0x60]
10089b8b0:     	str	q0, [sp, #0x40]
10089b8b4:     	ldr	x25, [x20, #0x70]
10089b8b8:     	stp	xzr, xzr, [x20, #0x60]
10089b8bc:     	stur	xzr, [x20, #0x70]
10089b8c0:     	ldr	x8, [x27]
10089b8c4:     	subs	x8, x8, #0x1
10089b8c8:     	str	x8, [x27]
10089b8cc:     	b.eq	0x10089b94c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x8e8>
10089b8d0:     	ldr	x8, [x26]
10089b8d4:     	subs	x8, x8, #0x1
10089b8d8:     	str	x8, [x26]
10089b8dc:     	b.eq	0x10089b7f4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x790>
10089b8e0:     	ldr	x8, [x23]
10089b8e4:     	subs	x8, x8, #0x1
10089b8e8:     	str	x8, [x23]
10089b8ec:     	b.eq	0x10089b814 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x7b0>
10089b8f0:     	ldr	x23, [sp, #0x38]
10089b8f4:     	cbz	x23, 0x10089b82c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x7c8>
10089b8f8:     	ldr	x8, [x23]
10089b8fc:     	subs	x8, x8, #0x1
10089b900:     	str	x8, [x23]
10089b904:     	b.ne	0x10089b918 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x8b4>
10089b908:     	ldr	x8, [x23, #0x8]
10089b90c:     	ldr	x8, [x8, #0x30]
10089b910:     	mov	x0, x23
10089b914:     	blr	x8
10089b918:     	ldr	x8, [x23]
10089b91c:     	subs	x8, x8, #0x1
10089b920:     	str	x8, [x23]
10089b924:     	b.ne	0x10089b938 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x8d4>
10089b928:     	ldr	x8, [x23, #0x8]
10089b92c:     	ldr	x8, [x8, #0x30]
10089b930:     	mov	x0, x23
10089b934:     	blr	x8
10089b938:     	mov	x24, #0x0               ; =0
10089b93c:     	mov	x26, #0x0               ; =0
10089b940:     	mov	x23, #0x0               ; =0
10089b944:     	mov	w1, #0x1e               ; =30
10089b948:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089b94c:     	ldr	x8, [x27, #0x8]
10089b950:     	ldr	x8, [x8, #0x30]
10089b954:     	mov	x0, x27
10089b958:     	blr	x8
10089b95c:     	ldr	x8, [x26]
10089b960:     	subs	x8, x8, #0x1
10089b964:     	str	x8, [x26]
10089b968:     	b.ne	0x10089b8e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x87c>
10089b96c:     	b	0x10089b7f4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x790>
10089b970:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10089b974:     	add	x0, x0, #0x9c7
10089b978:     	mov	x1, x26
10089b97c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10089b980:     	mov	x0, x20
10089b984:     	bl	0x10089a27c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10089b988:     	tbz	w0, #0x0, 0x10089b9c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x95c>
10089b98c:     	ldr	x8, [x23]
10089b990:     	add	x8, x8, #0x1
10089b994:     	str	x8, [x23]
10089b998:     	ldr	x8, [x26]
10089b99c:     	subs	x8, x8, #0x1
10089b9a0:     	str	x8, [x26]
10089b9a4:     	b.eq	0x10089b9ec <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x988>
10089b9a8:     	ldr	x8, [x23]
10089b9ac:     	subs	x8, x8, #0x1
10089b9b0:     	str	x8, [x23]
10089b9b4:     	b.eq	0x10089ba0c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9a8>
10089b9b8:     	cbnz	x27, 0x10089ba20 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9bc>
10089b9bc:     	b	0x10089ba60 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9fc>
10089b9c0:     	ldr	q0, [x20, #0x60]
10089b9c4:     	str	q0, [sp, #0x40]
10089b9c8:     	ldr	x25, [x20, #0x70]
10089b9cc:     	stp	xzr, xzr, [x20, #0x60]
10089b9d0:     	str	x27, [sp, #0x38]
10089b9d4:     	stur	xzr, [x20, #0x70]
10089b9d8:     	ldr	x8, [x26]
10089b9dc:     	subs	x8, x8, #0x1
10089b9e0:     	str	x8, [x26]
10089b9e4:     	b.ne	0x10089b8e0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x87c>
10089b9e8:     	b	0x10089b7f4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x790>
10089b9ec:     	ldr	x8, [x26, #0x8]
10089b9f0:     	ldr	x8, [x8, #0x30]
10089b9f4:     	mov	x0, x26
10089b9f8:     	blr	x8
10089b9fc:     	ldr	x8, [x23]
10089ba00:     	subs	x8, x8, #0x1
10089ba04:     	str	x8, [x23]
10089ba08:     	b.ne	0x10089b9b8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x954>
10089ba0c:     	ldr	x8, [x23, #0x8]
10089ba10:     	ldr	x8, [x8, #0x30]
10089ba14:     	mov	x0, x23
10089ba18:     	blr	x8
10089ba1c:     	cbz	x27, 0x10089ba60 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9fc>
10089ba20:     	ldr	x8, [x27]
10089ba24:     	subs	x8, x8, #0x1
10089ba28:     	str	x8, [x27]
10089ba2c:     	b.ne	0x10089ba44 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9e0>
10089ba30:     	ldr	x8, [x27, #0x8]
10089ba34:     	ldr	x8, [x8, #0x30]
10089ba38:     	mov	x0, x27
10089ba3c:     	blr	x8
10089ba40:     	ldr	x8, [x27]
10089ba44:     	subs	x8, x8, #0x1
10089ba48:     	str	x8, [x27]
10089ba4c:     	b.ne	0x10089ba60 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x9fc>
10089ba50:     	ldr	x8, [x27, #0x8]
10089ba54:     	ldr	x8, [x8, #0x30]
10089ba58:     	mov	x0, x27
10089ba5c:     	blr	x8
10089ba60:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089ba64:     	add	x8, x8, #0xf78
10089ba68:     	ldr	x2, [x8, #0x160]
10089ba6c:     	mov	x0, x20
10089ba70:     	mov	x1, x19
10089ba74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089ba78:     	mov	x26, x0
10089ba7c:     	cbz	x0, 0x10089bae8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xa84>
10089ba80:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089ba84:     	ldr	x25, [x8, #0x7d8]
10089ba88:     	mov	x0, x20
10089ba8c:     	mov	x1, #0x0                ; =0
10089ba90:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089ba94:     	mov	x24, x0
10089ba98:     	mov	w8, #0x20               ; =32
10089ba9c:     	str	w8, [x22, #0x28]
10089baa0:     	stp	x25, x0, [sp, #0x58]
10089baa4:     	add	x2, sp, #0x58
10089baa8:     	mov	x0, x20
10089baac:     	mov	x1, x26
10089bab0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089bab4:     	mov	x25, x0
10089bab8:     	ldr	x8, [x26]
10089babc:     	subs	x8, x8, #0x1
10089bac0:     	str	x8, [x26]
10089bac4:     	b.eq	0x10089bb08 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xaa4>
10089bac8:     	ldr	x8, [x24]
10089bacc:     	subs	x8, x8, #0x1
10089bad0:     	str	x8, [x24]
10089bad4:     	b.eq	0x10089bb28 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xac4>
10089bad8:     	cbnz	x25, 0x10089bb3c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xad8>
10089badc:     	mov	x24, #0x0               ; =0
10089bae0:     	mov	x26, #0x0               ; =0
10089bae4:     	b	0x10089baec <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xa88>
10089bae8:     	mov	x24, #0x0               ; =0
10089baec:     	ldr	q0, [x20, #0x60]
10089baf0:     	str	q0, [sp, #0x40]
10089baf4:     	ldr	x25, [x20, #0x70]
10089baf8:     	stp	xzr, xzr, [x20, #0x60]
10089bafc:     	mov	w1, #0x20               ; =32
10089bb00:     	stur	xzr, [x20, #0x70]
10089bb04:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089bb08:     	ldr	x8, [x26, #0x8]
10089bb0c:     	ldr	x8, [x8, #0x30]
10089bb10:     	mov	x0, x26
10089bb14:     	blr	x8
10089bb18:     	ldr	x8, [x24]
10089bb1c:     	subs	x8, x8, #0x1
10089bb20:     	str	x8, [x24]
10089bb24:     	b.ne	0x10089bad8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xa74>
10089bb28:     	ldr	x8, [x24, #0x8]
10089bb2c:     	ldr	x8, [x8, #0x30]
10089bb30:     	mov	x0, x24
10089bb34:     	blr	x8
10089bb38:     	cbz	x25, 0x10089badc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xa78>
10089bb3c:     	mov	x0, x25
10089bb40:     	bl	0x1024a20b4 <_MAKE_ITERATOR>
10089bb44:     	str	x0, [sp, #0x38]
10089bb48:     	ldr	x8, [x25]
10089bb4c:     	subs	x8, x8, #0x1
10089bb50:     	str	x8, [x25]
10089bb54:     	b.ne	0x10089bb68 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb04>
10089bb58:     	ldr	x8, [x25, #0x8]
10089bb5c:     	ldr	x8, [x8, #0x30]
10089bb60:     	mov	x0, x25
10089bb64:     	blr	x8
10089bb68:     	ldr	x8, [sp, #0x38]
10089bb6c:     	cbz	x8, 0x10089bd74 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd10>
10089bb70:     	mov	x27, #0x0               ; =0
10089bb74:     	b	0x10089bb84 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb20>
10089bb78:     	ldr	x1, [x20, #0x90]
10089bb7c:     	mov	x27, x26
10089bb80:     	cbnz	x1, 0x10089c1c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x115c>
10089bb84:     	ldr	x0, [sp, #0x38]
10089bb88:     	ldr	x8, [x0, #0x8]
10089bb8c:     	ldr	x8, [x8, #0xe0]
10089bb90:     	cbz	x8, 0x10089be18 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xdb4>
10089bb94:     	blr	x8
10089bb98:     	cbz	x0, 0x10089be28 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xdc4>
10089bb9c:     	mov	x26, x0
10089bba0:     	cbz	x27, 0x10089bbf4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb90>
10089bba4:     	ldr	x8, [x27]
10089bba8:     	subs	x8, x8, #0x1
10089bbac:     	str	x8, [x27]
10089bbb0:     	b.ne	0x10089bbc4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb60>
10089bbb4:     	ldr	x8, [x27, #0x8]
10089bbb8:     	ldr	x8, [x8, #0x30]
10089bbbc:     	mov	x0, x27
10089bbc0:     	blr	x8
10089bbc4:     	ldr	x8, [x26]
10089bbc8:     	add	x8, x8, #0x1
10089bbcc:     	str	x8, [x26]
10089bbd0:     	ldr	x8, [x27]
10089bbd4:     	subs	x8, x8, #0x1
10089bbd8:     	str	x8, [x27]
10089bbdc:     	b.ne	0x10089bc00 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb9c>
10089bbe0:     	ldr	x8, [x27, #0x8]
10089bbe4:     	ldr	x8, [x8, #0x30]
10089bbe8:     	mov	x0, x27
10089bbec:     	blr	x8
10089bbf0:     	b	0x10089bc00 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb9c>
10089bbf4:     	ldr	x8, [x26]
10089bbf8:     	add	x8, x8, #0x1
10089bbfc:     	str	x8, [x26]
10089bc00:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089bc04:     	ldr	x2, [x8, #0x868]
10089bc08:     	mov	x0, x20
10089bc0c:     	mov	x1, x23
10089bc10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089bc14:     	cbz	x0, 0x10089bd94 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd30>
10089bc18:     	mov	x28, x0
10089bc1c:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089bc20:     	add	x24, x24, #0x830
10089bc24:     	ldr	x25, [x24]
10089bc28:     	mov	w0, #0x3                ; =3
10089bc2c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10089bc30:     	mov	x27, x0
10089bc34:     	mov	x1, x25
10089bc38:     	mov	x2, x26
10089bc3c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089bc40:     	ldr	x1, [x24, #0x20]
10089bc44:     	ldr	x2, [x24, #0x40]
10089bc48:     	mov	x0, x27
10089bc4c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089bc50:     	ldr	x1, [x24, #0x30]
10089bc54:     	mov	x0, x27
10089bc58:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089bc5c:     	ldr	x2, [x2, #0x380]
10089bc60:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089bc64:     	mov	w8, #0x21               ; =33
10089bc68:     	str	w8, [x22, #0x28]
10089bc6c:     	stp	x26, x27, [sp, #0x58]
10089bc70:     	add	x2, sp, #0x58
10089bc74:     	mov	x0, x20
10089bc78:     	mov	x1, x28
10089bc7c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089bc80:     	mov	x25, x0
10089bc84:     	ldr	x8, [x28]
10089bc88:     	subs	x8, x8, #0x1
10089bc8c:     	str	x8, [x28]
10089bc90:     	b.eq	0x10089bcac <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xc48>
10089bc94:     	ldr	x8, [x27]
10089bc98:     	subs	x8, x8, #0x1
10089bc9c:     	str	x8, [x27]
10089bca0:     	b.eq	0x10089bccc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xc68>
10089bca4:     	cbnz	x25, 0x10089bce0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xc7c>
10089bca8:     	b	0x10089bd94 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd30>
10089bcac:     	ldr	x8, [x28, #0x8]
10089bcb0:     	ldr	x8, [x8, #0x30]
10089bcb4:     	mov	x0, x28
10089bcb8:     	blr	x8
10089bcbc:     	ldr	x8, [x27]
10089bcc0:     	subs	x8, x8, #0x1
10089bcc4:     	str	x8, [x27]
10089bcc8:     	b.ne	0x10089bca4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xc40>
10089bccc:     	ldr	x8, [x27, #0x8]
10089bcd0:     	ldr	x8, [x8, #0x30]
10089bcd4:     	mov	x0, x27
10089bcd8:     	blr	x8
10089bcdc:     	cbz	x25, 0x10089bd94 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd30>
10089bce0:     	ldr	x8, [x25]
10089bce4:     	subs	x8, x8, #0x1
10089bce8:     	str	x8, [x25]
10089bcec:     	b.ne	0x10089bd00 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xc9c>
10089bcf0:     	ldr	x8, [x25, #0x8]
10089bcf4:     	ldr	x8, [x8, #0x30]
10089bcf8:     	mov	x0, x25
10089bcfc:     	blr	x8
10089bd00:     	ldr	x25, [x20, #0x10]
10089bd04:     	ldr	x8, [x25, #0x28]
10089bd08:     	add	x8, x8, #0x160
10089bd0c:     	ldar	w8, [x8]
10089bd10:     	cbnz	w8, 0x10089bd20 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xcbc>
10089bd14:     	add	x8, x25, #0x78
10089bd18:     	ldar	w8, [x8]
10089bd1c:     	cbz	w8, 0x10089bd30 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xccc>
10089bd20:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10089bd24:     	tbz	w0, #0x1f, 0x10089bd30 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xccc>
10089bd28:     	ldur	x8, [x20, #0x60]
10089bd2c:     	cbnz	x8, 0x10089be0c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xda8>
10089bd30:     	add	x8, x25, #0x68
10089bd34:     	ldar	w8, [x8]
10089bd38:     	cbz	w8, 0x10089bb78 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb14>
10089bd3c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10089bd40:     	mov	x0, x20
10089bd44:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10089bd48:     	b	0x10089bb78 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xb14>
10089bd4c:     	str	xzr, [x20, #0x90]
10089bd50:     	mov	x0, x20
10089bd54:     	bl	0x10089afb4 <_SET_CURRENT_EXCEPTION_TYPE0>
10089bd58:     	ldr	x8, [x20, #0x60]
10089bd5c:     	add	x9, x20, #0x68
10089bd60:     	ldr	x25, [x20, #0x70]
10089bd64:     	fmov	d0, x8
10089bd68:     	ld1.d	{ v0 }[1], [x9]
10089bd6c:     	str	q0, [sp, #0x40]
10089bd70:     	b	0x10089b7dc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x778>
10089bd74:     	mov	x24, #0x0               ; =0
10089bd78:     	mov	x26, #0x0               ; =0
10089bd7c:     	ldr	q0, [x20, #0x60]
10089bd80:     	str	q0, [sp, #0x40]
10089bd84:     	ldr	x25, [x20, #0x70]
10089bd88:     	stp	xzr, xzr, [x20, #0x60]
10089bd8c:     	mov	w1, #0x20               ; =32
10089bd90:     	b	0x10089bfd0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf6c>
10089bd94:     	mov	w27, #0x21              ; =33
10089bd98:     	ldur	x8, [x20, #0x60]
10089bd9c:     	add	x9, x20, #0x68
10089bda0:     	ldr	x25, [x20, #0x70]
10089bda4:     	fmov	d0, x8
10089bda8:     	ld1.d	{ v0 }[1], [x9]
10089bdac:     	str	q0, [sp, #0x40]
10089bdb0:     	stp	xzr, xzr, [x20, #0x60]
10089bdb4:     	stur	xzr, [x20, #0x70]
10089bdb8:     	ldr	x8, [x26]
10089bdbc:     	subs	x8, x8, #0x1
10089bdc0:     	str	x8, [x26]
10089bdc4:     	b.ne	0x10089bdd8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd74>
10089bdc8:     	ldr	x8, [x26, #0x8]
10089bdcc:     	ldr	x8, [x8, #0x30]
10089bdd0:     	mov	x0, x26
10089bdd4:     	blr	x8
10089bdd8:     	ldr	x9, [sp, #0x38]
10089bddc:     	ldr	x8, [x9]
10089bde0:     	subs	x8, x8, #0x1
10089bde4:     	str	x8, [x9]
10089bde8:     	b.ne	0x10089bdfc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd98>
10089bdec:     	ldr	x0, [sp, #0x38]
10089bdf0:     	ldr	x8, [x0, #0x8]
10089bdf4:     	ldr	x8, [x8, #0x30]
10089bdf8:     	blr	x8
10089bdfc:     	mov	x24, #0x0               ; =0
10089be00:     	mov	x1, x27
10089be04:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089be08:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089be0c:     	mov	w27, #0x20              ; =32
10089be10:     	b	0x10089bd9c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd38>
10089be14:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10089be18:     	mov	x1, x0
10089be1c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10089be20:     	add	x0, x0, #0x9c7
10089be24:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10089be28:     	str	x27, [sp, #0x30]
10089be2c:     	mov	x0, x20
10089be30:     	bl	0x10089a27c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10089be34:     	tbz	w0, #0x0, 0x10089bf08 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xea4>
10089be38:     	ldr	x8, [sp, #0x30]
10089be3c:     	cbz	x8, 0x10089be64 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xe00>
10089be40:     	ldr	x8, [sp, #0x30]
10089be44:     	ldr	x9, [x8]
10089be48:     	subs	x9, x9, #0x1
10089be4c:     	str	x9, [x8]
10089be50:     	b.ne	0x10089be64 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xe00>
10089be54:     	ldr	x0, [sp, #0x30]
10089be58:     	ldr	x8, [x0, #0x8]
10089be5c:     	ldr	x8, [x8, #0x30]
10089be60:     	blr	x8
10089be64:     	ldr	x9, [sp, #0x38]
10089be68:     	ldr	x8, [x9]
10089be6c:     	subs	x8, x8, #0x1
10089be70:     	str	x8, [x9]
10089be74:     	b.ne	0x10089be88 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xe24>
10089be78:     	ldr	x0, [sp, #0x38]
10089be7c:     	ldr	x8, [x0, #0x8]
10089be80:     	ldr	x8, [x8, #0x30]
10089be84:     	blr	x8
10089be88:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089be8c:     	add	x8, x8, #0xf78
10089be90:     	ldr	x2, [x8, #0x160]
10089be94:     	mov	x0, x20
10089be98:     	mov	x1, x19
10089be9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089bea0:     	cbz	x0, 0x10089bfb4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf50>
10089bea4:     	mov	x26, x0
10089bea8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089beac:     	ldr	x24, [x8, #0x7e0]
10089beb0:     	mov	x0, x20
10089beb4:     	mov	x1, #0x0                ; =0
10089beb8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089bebc:     	mov	x25, x0
10089bec0:     	mov	w8, #0x22               ; =34
10089bec4:     	str	w8, [x22, #0x28]
10089bec8:     	stp	x24, x0, [sp, #0x58]
10089becc:     	add	x2, sp, #0x58
10089bed0:     	mov	x0, x20
10089bed4:     	mov	x1, x26
10089bed8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089bedc:     	mov	x24, x0
10089bee0:     	ldr	x8, [x26]
10089bee4:     	subs	x8, x8, #0x1
10089bee8:     	str	x8, [x26]
10089beec:     	b.eq	0x10089bf48 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xee4>
10089bef0:     	ldr	x8, [x25]
10089bef4:     	subs	x8, x8, #0x1
10089bef8:     	str	x8, [x25]
10089befc:     	b.eq	0x10089bf68 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf04>
10089bf00:     	cbz	x24, 0x10089bfb8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf54>
10089bf04:     	b	0x10089bf7c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf18>
10089bf08:     	ldr	q0, [x20, #0x60]
10089bf0c:     	str	q0, [sp, #0x40]
10089bf10:     	ldr	x25, [x20, #0x70]
10089bf14:     	stp	xzr, xzr, [x20, #0x60]
10089bf18:     	mov	w27, #0x20              ; =32
10089bf1c:     	stur	xzr, [x20, #0x70]
10089bf20:     	ldr	x8, [sp, #0x30]
10089bf24:     	cbz	x8, 0x10089bf40 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xedc>
10089bf28:     	ldr	x26, [sp, #0x30]
10089bf2c:     	ldr	x8, [x26]
10089bf30:     	subs	x8, x8, #0x1
10089bf34:     	str	x8, [x26]
10089bf38:     	b.ne	0x10089bdd8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd74>
10089bf3c:     	b	0x10089bdc8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd64>
10089bf40:     	mov	x26, #0x0               ; =0
10089bf44:     	b	0x10089bdd8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd74>
10089bf48:     	ldr	x8, [x26, #0x8]
10089bf4c:     	ldr	x8, [x8, #0x30]
10089bf50:     	mov	x0, x26
10089bf54:     	blr	x8
10089bf58:     	ldr	x8, [x25]
10089bf5c:     	subs	x8, x8, #0x1
10089bf60:     	str	x8, [x25]
10089bf64:     	b.ne	0x10089bf00 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xe9c>
10089bf68:     	ldr	x8, [x25, #0x8]
10089bf6c:     	ldr	x8, [x8, #0x30]
10089bf70:     	mov	x0, x25
10089bf74:     	blr	x8
10089bf78:     	cbz	x24, 0x10089bfb8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf54>
10089bf7c:     	mov	x0, x24
10089bf80:     	bl	0x1024a20b4 <_MAKE_ITERATOR>
10089bf84:     	mov	x26, x0
10089bf88:     	ldr	x8, [x24]
10089bf8c:     	subs	x8, x8, #0x1
10089bf90:     	str	x8, [x24]
10089bf94:     	b.ne	0x10089bfa8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf44>
10089bf98:     	ldr	x8, [x24, #0x8]
10089bf9c:     	ldr	x8, [x8, #0x30]
10089bfa0:     	mov	x0, x24
10089bfa4:     	blr	x8
10089bfa8:     	cbz	x26, 0x10089bfb4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf50>
10089bfac:     	mov	x27, #0x0               ; =0
10089bfb0:     	b	0x10089bfe8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf84>
10089bfb4:     	mov	x24, #0x0               ; =0
10089bfb8:     	ldr	q0, [x20, #0x60]
10089bfbc:     	str	q0, [sp, #0x40]
10089bfc0:     	ldr	x25, [x20, #0x70]
10089bfc4:     	stp	xzr, xzr, [x20, #0x60]
10089bfc8:     	mov	w1, #0x22               ; =34
10089bfcc:     	ldr	x26, [sp, #0x30]
10089bfd0:     	stur	xzr, [x20, #0x70]
10089bfd4:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089bfd8:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089bfdc:     	ldr	x1, [x20, #0x90]
10089bfe0:     	mov	x27, x24
10089bfe4:     	cbnz	x1, 0x10089c3d8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1374>
10089bfe8:     	ldr	x8, [x26, #0x8]
10089bfec:     	ldr	x8, [x8, #0xe0]
10089bff0:     	cbz	x8, 0x10089c22c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x11c8>
10089bff4:     	mov	x0, x26
10089bff8:     	blr	x8
10089bffc:     	cbz	x0, 0x10089c23c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x11d8>
10089c000:     	mov	x24, x0
10089c004:     	cbz	x27, 0x10089c058 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xff4>
10089c008:     	ldr	x8, [x27]
10089c00c:     	subs	x8, x8, #0x1
10089c010:     	str	x8, [x27]
10089c014:     	b.ne	0x10089c028 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xfc4>
10089c018:     	ldr	x8, [x27, #0x8]
10089c01c:     	ldr	x8, [x8, #0x30]
10089c020:     	mov	x0, x27
10089c024:     	blr	x8
10089c028:     	ldr	x8, [x24]
10089c02c:     	add	x8, x8, #0x1
10089c030:     	str	x8, [x24]
10089c034:     	ldr	x8, [x27]
10089c038:     	subs	x8, x8, #0x1
10089c03c:     	str	x8, [x27]
10089c040:     	b.ne	0x10089c064 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1000>
10089c044:     	ldr	x8, [x27, #0x8]
10089c048:     	ldr	x8, [x8, #0x30]
10089c04c:     	mov	x0, x27
10089c050:     	blr	x8
10089c054:     	b	0x10089c064 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1000>
10089c058:     	ldr	x8, [x24]
10089c05c:     	add	x8, x8, #0x1
10089c060:     	str	x8, [x24]
10089c064:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089c068:     	ldr	x25, [x8, #0x830]
10089c06c:     	mov	x0, x20
10089c070:     	mov	x1, x24
10089c074:     	mov	x2, x25
10089c078:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089c07c:     	cbz	x0, 0x10089c1d4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1170>
10089c080:     	mov	x28, x0
10089c084:     	mov	w0, #0x3                ; =3
10089c088:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10089c08c:     	mov	x27, x0
10089c090:     	mov	x1, x25
10089c094:     	mov	x2, x28
10089c098:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089c09c:     	ldr	x8, [x28]
10089c0a0:     	subs	x8, x8, #0x1
10089c0a4:     	str	x8, [x28]
10089c0a8:     	b.ne	0x10089c0bc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1058>
10089c0ac:     	ldr	x8, [x28, #0x8]
10089c0b0:     	ldr	x8, [x8, #0x30]
10089c0b4:     	mov	x0, x28
10089c0b8:     	blr	x8
10089c0bc:     	adrp	x25, 0x102607000 <_mod_consts+0x980>
10089c0c0:     	add	x25, x25, #0x830
10089c0c4:     	ldr	x1, [x25, #0x20]
10089c0c8:     	ldr	x2, [x25, #0x40]
10089c0cc:     	mov	x0, x27
10089c0d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089c0d4:     	ldr	x1, [x25, #0x30]
10089c0d8:     	mov	x0, x27
10089c0dc:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089c0e0:     	ldr	x2, [x2, #0x3a0]
10089c0e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089c0e8:     	ldr	x2, [x25]
10089c0ec:     	mov	x0, x20
10089c0f0:     	mov	x1, x24
10089c0f4:     	bl	0x100899bcc <_LOOKUP_SUBSCRIPT>
10089c0f8:     	cbz	x0, 0x10089c1f0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x118c>
10089c0fc:     	mov	x25, x0
10089c100:     	mov	x0, x20
10089c104:     	mov	x1, x23
10089c108:     	mov	x2, x25
10089c10c:     	mov	x3, x27
10089c110:     	bl	0x100899aa8 <_SET_SUBSCRIPT>
10089c114:     	mov	x28, x0
10089c118:     	ldr	x8, [x25]
10089c11c:     	subs	x8, x8, #0x1
10089c120:     	str	x8, [x25]
10089c124:     	b.eq	0x10089c140 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x10dc>
10089c128:     	ldr	x8, [x27]
10089c12c:     	subs	x8, x8, #0x1
10089c130:     	str	x8, [x27]
10089c134:     	b.eq	0x10089c160 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x10fc>
10089c138:     	tbnz	w28, #0x0, 0x10089c174 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1110>
10089c13c:     	b	0x10089c1d4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1170>
10089c140:     	ldr	x8, [x25, #0x8]
10089c144:     	ldr	x8, [x8, #0x30]
10089c148:     	mov	x0, x25
10089c14c:     	blr	x8
10089c150:     	ldr	x8, [x27]
10089c154:     	subs	x8, x8, #0x1
10089c158:     	str	x8, [x27]
10089c15c:     	b.ne	0x10089c138 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x10d4>
10089c160:     	ldr	x8, [x27, #0x8]
10089c164:     	ldr	x8, [x8, #0x30]
10089c168:     	mov	x0, x27
10089c16c:     	blr	x8
10089c170:     	tbz	w28, #0x0, 0x10089c1d4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1170>
10089c174:     	ldr	x25, [x20, #0x10]
10089c178:     	ldr	x8, [x25, #0x28]
10089c17c:     	add	x8, x8, #0x160
10089c180:     	ldar	w8, [x8]
10089c184:     	cbnz	w8, 0x10089c194 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1130>
10089c188:     	add	x8, x25, #0x78
10089c18c:     	ldar	w8, [x8]
10089c190:     	cbz	w8, 0x10089c1a4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1140>
10089c194:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10089c198:     	tbz	w0, #0x1f, 0x10089c1a4 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1140>
10089c19c:     	ldur	x8, [x20, #0x60]
10089c1a0:     	cbnz	x8, 0x10089c3e8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1384>
10089c1a4:     	add	x8, x25, #0x68
10089c1a8:     	ldar	w8, [x8]
10089c1ac:     	cbz	w8, 0x10089bfdc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf78>
10089c1b0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10089c1b4:     	mov	x0, x20
10089c1b8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10089c1bc:     	b	0x10089bfdc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xf78>
10089c1c0:     	str	xzr, [x20, #0x90]
10089c1c4:     	mov	x0, x20
10089c1c8:     	bl	0x10089afb4 <_SET_CURRENT_EXCEPTION_TYPE0>
10089c1cc:     	mov	w27, #0x20              ; =32
10089c1d0:     	b	0x10089bd98 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0xd34>
10089c1d4:     	ldr	q0, [x20, #0x60]
10089c1d8:     	str	q0, [sp, #0x40]
10089c1dc:     	ldr	x25, [x20, #0x70]
10089c1e0:     	stp	xzr, xzr, [x20, #0x60]
10089c1e4:     	mov	w28, #0x23              ; =35
10089c1e8:     	stur	xzr, [x20, #0x70]
10089c1ec:     	b	0x10089c2ec <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1288>
10089c1f0:     	ldr	q0, [x20, #0x60]
10089c1f4:     	str	q0, [sp, #0x40]
10089c1f8:     	ldr	x25, [x20, #0x70]
10089c1fc:     	stp	xzr, xzr, [x20, #0x60]
10089c200:     	stur	xzr, [x20, #0x70]
10089c204:     	ldr	x8, [x27]
10089c208:     	subs	x8, x8, #0x1
10089c20c:     	str	x8, [x27]
10089c210:     	b.ne	0x10089c224 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x11c0>
10089c214:     	ldr	x8, [x27, #0x8]
10089c218:     	ldr	x8, [x8, #0x30]
10089c21c:     	mov	x0, x27
10089c220:     	blr	x8
10089c224:     	mov	w28, #0x23              ; =35
10089c228:     	b	0x10089c2ec <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1288>
10089c22c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10089c230:     	add	x0, x0, #0x9c7
10089c234:     	mov	x1, x26
10089c238:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10089c23c:     	mov	x0, x20
10089c240:     	bl	0x10089a27c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10089c244:     	tbz	w0, #0x0, 0x10089c2cc <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1268>
10089c248:     	cbz	x27, 0x10089c26c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1208>
10089c24c:     	ldr	x8, [x27]
10089c250:     	subs	x8, x8, #0x1
10089c254:     	str	x8, [x27]
10089c258:     	b.ne	0x10089c26c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1208>
10089c25c:     	ldr	x8, [x27, #0x8]
10089c260:     	ldr	x8, [x8, #0x30]
10089c264:     	mov	x0, x27
10089c268:     	blr	x8
10089c26c:     	ldr	x8, [x26]
10089c270:     	subs	x8, x8, #0x1
10089c274:     	str	x8, [x26]
10089c278:     	b.ne	0x10089c28c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1228>
10089c27c:     	ldr	x8, [x26, #0x8]
10089c280:     	ldr	x8, [x8, #0x30]
10089c284:     	mov	x0, x26
10089c288:     	blr	x8
10089c28c:     	ldr	x8, [x23]
10089c290:     	add	x8, x8, #0x1
10089c294:     	str	x8, [x23]
10089c298:     	ldr	x0, [x20, #0x38]
10089c29c:     	bl	0x100897c48 <_popFrameStack>
10089c2a0:     	ldr	x8, [x21]
10089c2a4:     	subs	x8, x8, #0x1
10089c2a8:     	str	x8, [x21]
10089c2ac:     	b.eq	0x10089c33c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12d8>
10089c2b0:     	ldr	x8, [x23]
10089c2b4:     	subs	x8, x8, #0x1
10089c2b8:     	str	x8, [x23]
10089c2bc:     	b.eq	0x10089c35c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12f8>
10089c2c0:     	ldr	x8, [sp, #0x30]
10089c2c4:     	cbnz	x8, 0x10089c374 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1310>
10089c2c8:     	b	0x10089c398 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1334>
10089c2cc:     	ldr	q0, [x20, #0x60]
10089c2d0:     	str	q0, [sp, #0x40]
10089c2d4:     	ldr	x25, [x20, #0x70]
10089c2d8:     	stp	xzr, xzr, [x20, #0x60]
10089c2dc:     	mov	w28, #0x22              ; =34
10089c2e0:     	stur	xzr, [x20, #0x70]
10089c2e4:     	cbz	x27, 0x10089c3c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x135c>
10089c2e8:     	mov	x24, x27
10089c2ec:     	ldr	x8, [x24]
10089c2f0:     	subs	x8, x8, #0x1
10089c2f4:     	str	x8, [x24]
10089c2f8:     	b.ne	0x10089c30c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12a8>
10089c2fc:     	ldr	x8, [x24, #0x8]
10089c300:     	ldr	x8, [x8, #0x30]
10089c304:     	mov	x0, x24
10089c308:     	blr	x8
10089c30c:     	ldr	x8, [x26]
10089c310:     	subs	x8, x8, #0x1
10089c314:     	str	x8, [x26]
10089c318:     	b.ne	0x10089c32c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12c8>
10089c31c:     	ldr	x8, [x26, #0x8]
10089c320:     	ldr	x8, [x8, #0x30]
10089c324:     	mov	x0, x26
10089c328:     	blr	x8
10089c32c:     	ldr	x26, [sp, #0x30]
10089c330:     	mov	x1, x28
10089c334:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089c338:     	b	0x10089b290 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x22c>
10089c33c:     	ldr	x8, [x21, #0x8]
10089c340:     	ldr	x8, [x8, #0x30]
10089c344:     	mov	x0, x21
10089c348:     	blr	x8
10089c34c:     	ldr	x8, [x23]
10089c350:     	subs	x8, x8, #0x1
10089c354:     	str	x8, [x23]
10089c358:     	b.ne	0x10089c2c0 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x125c>
10089c35c:     	ldr	x8, [x23, #0x8]
10089c360:     	ldr	x8, [x8, #0x30]
10089c364:     	mov	x0, x23
10089c368:     	blr	x8
10089c36c:     	ldr	x8, [sp, #0x30]
10089c370:     	cbz	x8, 0x10089c398 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1334>
10089c374:     	ldr	x8, [sp, #0x30]
10089c378:     	ldr	x9, [x8]
10089c37c:     	subs	x9, x9, #0x1
10089c380:     	str	x9, [x8]
10089c384:     	b.ne	0x10089c398 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1334>
10089c388:     	ldr	x0, [sp, #0x30]
10089c38c:     	ldr	x8, [x0, #0x8]
10089c390:     	ldr	x8, [x8, #0x30]
10089c394:     	blr	x8
10089c398:     	cbz	x27, 0x10089b470 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x40c>
10089c39c:     	ldr	x8, [x27]
10089c3a0:     	subs	x8, x8, #0x1
10089c3a4:     	str	x8, [x27]
10089c3a8:     	b.ne	0x10089b470 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x40c>
10089c3ac:     	ldr	x8, [x27, #0x8]
10089c3b0:     	ldr	x8, [x8, #0x30]
10089c3b4:     	mov	x0, x27
10089c3b8:     	blr	x8
10089c3bc:     	b	0x10089b470 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x40c>
10089c3c0:     	mov	x24, #0x0               ; =0
10089c3c4:     	ldr	x8, [x26]
10089c3c8:     	subs	x8, x8, #0x1
10089c3cc:     	str	x8, [x26]
10089c3d0:     	b.ne	0x10089c32c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12c8>
10089c3d4:     	b	0x10089c31c <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x12b8>
10089c3d8:     	str	xzr, [x20, #0x90]
10089c3dc:     	mov	x0, x20
10089c3e0:     	bl	0x10089afb4 <_SET_CURRENT_EXCEPTION_TYPE0>
10089c3e4:     	ldr	x8, [x20, #0x60]
10089c3e8:     	add	x9, x20, #0x68
10089c3ec:     	ldr	x25, [x20, #0x70]
10089c3f0:     	fmov	d0, x8
10089c3f4:     	ld1.d	{ v0 }[1], [x9]
10089c3f8:     	str	q0, [sp, #0x40]
10089c3fc:     	stp	xzr, xzr, [x20, #0x60]
10089c400:     	mov	w28, #0x22              ; =34
10089c404:     	b	0x10089c1e8 <_impl_backend$services$custom_provider_catalog$$$function__2_catalog_candidates+0x1184>

00000001024a233c <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1>:
1024a233c:     	sub	sp, sp, #0x50
1024a2340:     	stp	x24, x23, [sp, #0x10]
1024a2344:     	stp	x22, x21, [sp, #0x20]
1024a2348:     	stp	x20, x19, [sp, #0x30]
1024a234c:     	stp	x29, x30, [sp, #0x40]
1024a2350:     	add	x29, sp, #0x40
1024a2354:     	mov	x21, x2
1024a2358:     	mov	x19, x1
1024a235c:     	mov	x20, x0
1024a2360:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a2364:     	add	x8, x8, #0x390
1024a2368:     	ldr	x22, [x8]
1024a236c:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
1024a2370:     	ldr	x23, [x24, #0x7a8]
1024a2374:     	ldr	x2, [x23, #0x18]
1024a2378:     	cmn	x2, #0x1
1024a237c:     	b.ne	0x1024a2398 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0x5c>
1024a2380:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a2384:     	ldr	x8, [x8, #0x2c0]
1024a2388:     	ldr	x8, [x8, #0x78]
1024a238c:     	mov	x0, x23
1024a2390:     	blr	x8
1024a2394:     	mov	x2, x0
1024a2398:     	ldr	x8, [x22, #0x20]
1024a239c:     	ldrb	w8, [x8, #0xa]
1024a23a0:     	cbz	w8, 0x1024a23fc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0xc0>
1024a23a4:     	add	x3, sp, #0x8
1024a23a8:     	mov	x0, x22
1024a23ac:     	mov	x1, x23
1024a23b0:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a23b4:     	ldr	x8, [sp, #0x8]
1024a23b8:     	cbz	x8, 0x1024a23d0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0x94>
1024a23bc:     	ldr	x8, [x8]
1024a23c0:     	str	x8, [x21]
1024a23c4:     	cbz	x8, 0x1024a23d0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0x94>
1024a23c8:     	mov	w0, #0x0                ; =0
1024a23cc:     	b	0x1024a23e4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0xa8>
1024a23d0:     	ldr	x2, [x24, #0x7a8]
1024a23d4:     	mov	x0, x20
1024a23d8:     	mov	x1, x19
1024a23dc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024a23e0:     	mov	w0, #0x1                ; =1
1024a23e4:     	ldp	x29, x30, [sp, #0x40]
1024a23e8:     	ldp	x20, x19, [sp, #0x30]
1024a23ec:     	ldp	x22, x21, [sp, #0x20]
1024a23f0:     	ldp	x24, x23, [sp, #0x10]
1024a23f4:     	add	sp, sp, #0x50
1024a23f8:     	ret
1024a23fc:     	add	x3, sp, #0x8
1024a2400:     	mov	x0, x22
1024a2404:     	mov	x1, x23
1024a2408:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a240c:     	b	0x1024a23b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.1+0x78>

00000001024a2410 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.2>:
1024a2410:     	sub	sp, sp, #0x40
1024a2414:     	stp	x22, x21, [sp, #0x10]
1024a2418:     	stp	x20, x19, [sp, #0x20]
1024a241c:     	stp	x29, x30, [sp, #0x30]
1024a2420:     	add	x29, sp, #0x30
1024a2424:     	mov	x19, x2
1024a2428:     	mov	x21, x1
1024a242c:     	mov	x20, x0
1024a2430:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
1024a2434:     	cbz	w0, 0x1024a24dc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.2+0xcc>
1024a2438:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a243c:     	ldr	x22, [x22, #0x288]
1024a2440:     	ldr	x8, [x22, #0xa8]
1024a2444:     	lsr	x9, x8, #10
1024a2448:     	and	x9, x9, #0x10
1024a244c:     	and	x8, x8, #0x10
1024a2450:     	add	x21, x9, x8
1024a2454:     	ldr	x8, [x22, #0x20]
1024a2458:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1024a245c:     	add	x9, x9, #0x308
1024a2460:     	ldr	x9, [x9]
1024a2464:     	add	x1, x21, x8
1024a2468:     	mov	x0, #0x0                ; =0
1024a246c:     	blr	x9
1024a2470:     	add	x21, x0, x21
1024a2474:     	stp	xzr, xzr, [x0]
1024a2478:     	mov	x0, x21
1024a247c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1024a2480:     	str	x22, [x21, #0x8]
1024a2484:     	ldrb	w8, [x22, #0xa9]
1024a2488:     	tbz	w8, #0x1, 0x1024a2498 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.2+0x88>
1024a248c:     	ldr	x8, [x22]
1024a2490:     	add	x8, x8, #0x1
1024a2494:     	str	x8, [x22]
1024a2498:     	mov	w8, #0x1                ; =1
1024a249c:     	str	x8, [x21]
1024a24a0:     	ldr	x8, [x20]
1024a24a4:     	add	x8, x8, #0x1
1024a24a8:     	str	x8, [x20]
1024a24ac:     	stp	xzr, x20, [x21, #0x10]
1024a24b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a24b4:     	ldr	x8, [x8, #0x358]
1024a24b8:     	sub	x9, x21, #0x10
1024a24bc:     	ldr	x8, [x8, #0x270]
1024a24c0:     	bl	0x10089c484 <_OUTLINED_FUNCTION_6>
1024a24c4:     	ldur	x11, [x21, #-0x8]
1024a24c8:     	and	x11, x11, #0x3
1024a24cc:     	orr	x10, x11, x10
1024a24d0:     	stp	x8, x10, [x21, #-0x10]
1024a24d4:     	str	x9, [x8, #0x8]
1024a24d8:     	b	0x1024a2504 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.2+0xf4>
1024a24dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a24e0:     	ldr	x8, [x8, #0x1c0]
1024a24e4:     	ldr	x0, [x8]
1024a24e8:     	ldr	x8, [x21]
1024a24ec:     	ldr	x8, [x8, #0x18]
1024a24f0:     	str	x8, [sp]
1024a24f4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1024a24f8:     	add	x1, x1, #0xa73
1024a24fc:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1024a2500:     	mov	x21, #0x0               ; =0
1024a2504:     	str	x21, [x19]
1024a2508:     	ldp	x29, x30, [sp, #0x30]
1024a250c:     	b	0x10089c41c <_OUTLINED_FUNCTION_1>

00000001024a2510 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.3>:
1024a2510:     	sub	sp, sp, #0x50
1024a2514:     	stp	x24, x23, [sp, #0x10]
1024a2518:     	stp	x22, x21, [sp, #0x20]
1024a251c:     	stp	x20, x19, [sp, #0x30]
1024a2520:     	stp	x29, x30, [sp, #0x40]
1024a2524:     	add	x29, sp, #0x40
1024a2528:     	mov	x20, x4
1024a252c:     	mov	x19, x3
1024a2530:     	mov	x21, x2
1024a2534:     	mov	x22, x1
1024a2538:     	mov	x23, x0
1024a253c:     	mov	x24, x0
1024a2540:     	ldr	x0, [x24, #0x60]!
1024a2544:     	cbz	x0, 0x1024a2564 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.3+0x54>
1024a2548:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a254c:     	ldr	x8, [x8, #0x198]
1024a2550:     	ldr	x1, [x8]
1024a2554:     	bl	0x10089a654 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a2558:     	cbz	w0, 0x1024a2598 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.3+0x88>
1024a255c:     	mov	x0, x23
1024a2560:     	bl	0x10089a694 <_CLEAR_ERROR_OCCURRED>
1024a2564:     	mov	w8, #0x2                ; =2
1024a2568:     	mov	w9, #0x3                ; =3
1024a256c:     	stp	x9, x8, [sp]
1024a2570:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a2574:     	add	x0, x0, #0xa98
1024a2578:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a257c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a2580:     	ldr	x8, [x8, #0x1e8]
1024a2584:     	ldr	x8, [x8]
1024a2588:     	bl	0x10089c43c <_OUTLINED_FUNCTION_3>
1024a258c:     	stp	x8, x0, [x22]
1024a2590:     	str	xzr, [x22, #0x10]
1024a2594:     	b	0x1024a25b0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.3+0xa0>
1024a2598:     	ldr	q0, [x23, #0x60]
1024a259c:     	str	q0, [x22]
1024a25a0:     	ldr	x8, [x23, #0x70]
1024a25a4:     	str	x8, [x22, #0x10]
1024a25a8:     	stp	xzr, xzr, [x24]
1024a25ac:     	str	xzr, [x24, #0x10]
1024a25b0:     	str	x21, [x20]
1024a25b4:     	str	xzr, [x19]
1024a25b8:     	ldp	x29, x30, [sp, #0x40]
1024a25bc:     	b	0x10089c408 <_OUTLINED_FUNCTION_0>

00000001024a25c0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.4>:
1024a25c0:     	sub	sp, sp, #0x50
1024a25c4:     	stp	x24, x23, [sp, #0x10]
1024a25c8:     	stp	x22, x21, [sp, #0x20]
1024a25cc:     	stp	x20, x19, [sp, #0x30]
1024a25d0:     	stp	x29, x30, [sp, #0x40]
1024a25d4:     	add	x29, sp, #0x40
1024a25d8:     	bl	0x10089c468 <_OUTLINED_FUNCTION_5>
1024a25dc:     	cbz	x0, 0x1024a25fc <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.4+0x3c>
1024a25e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a25e4:     	ldr	x8, [x8, #0x198]
1024a25e8:     	ldr	x1, [x8]
1024a25ec:     	bl	0x10089a654 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a25f0:     	cbz	w0, 0x1024a2630 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.4+0x70>
1024a25f4:     	mov	x0, x22
1024a25f8:     	bl	0x10089a694 <_CLEAR_ERROR_OCCURRED>
1024a25fc:     	mov	w8, #0x1                ; =1
1024a2600:     	mov	w9, #0x3                ; =3
1024a2604:     	stp	x9, x8, [sp]
1024a2608:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a260c:     	add	x0, x0, #0xa98
1024a2610:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a2614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a2618:     	ldr	x8, [x8, #0x1e8]
1024a261c:     	ldr	x8, [x8]
1024a2620:     	bl	0x10089c43c <_OUTLINED_FUNCTION_3>
1024a2624:     	stp	x8, x0, [x21]
1024a2628:     	str	xzr, [x21, #0x10]
1024a262c:     	b	0x1024a2634 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.4+0x74>
1024a2630:     	bl	0x10089c44c <_OUTLINED_FUNCTION_4>
1024a2634:     	str	xzr, [x20]
1024a2638:     	str	xzr, [x19]
1024a263c:     	ldp	x29, x30, [sp, #0x40]
1024a2640:     	b	0x10089c408 <_OUTLINED_FUNCTION_0>

00000001024a2644 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.5>:
1024a2644:     	sub	sp, sp, #0x50
1024a2648:     	stp	x24, x23, [sp, #0x10]
1024a264c:     	stp	x22, x21, [sp, #0x20]
1024a2650:     	stp	x20, x19, [sp, #0x30]
1024a2654:     	stp	x29, x30, [sp, #0x40]
1024a2658:     	add	x29, sp, #0x40
1024a265c:     	bl	0x10089c468 <_OUTLINED_FUNCTION_5>
1024a2660:     	cbz	x0, 0x1024a2680 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.5+0x3c>
1024a2664:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a2668:     	ldr	x8, [x8, #0x198]
1024a266c:     	ldr	x1, [x8]
1024a2670:     	bl	0x10089a654 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a2674:     	cbz	w0, 0x1024a26b0 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.5+0x6c>
1024a2678:     	mov	x0, x22
1024a267c:     	bl	0x10089a694 <_CLEAR_ERROR_OCCURRED>
1024a2680:     	mov	w8, #0x3                ; =3
1024a2684:     	stp	x8, xzr, [sp]
1024a2688:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a268c:     	add	x0, x0, #0xa98
1024a2690:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a2694:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a2698:     	ldr	x8, [x8, #0x1e8]
1024a269c:     	ldr	x8, [x8]
1024a26a0:     	bl	0x10089c43c <_OUTLINED_FUNCTION_3>
1024a26a4:     	stp	x8, x0, [x21]
1024a26a8:     	str	xzr, [x21, #0x10]
1024a26ac:     	b	0x1024a26b4 <_impl_backend$services$custom_provider_catalog$$$function__1_load_provider_catalog.cold.5+0x70>
1024a26b0:     	bl	0x10089c44c <_OUTLINED_FUNCTION_4>
1024a26b4:     	str	xzr, [x20]
1024a26b8:     	str	xzr, [x19]
1024a26bc:     	ldp	x29, x30, [sp, #0x40]
1024a26c0:     	b	0x10089c408 <_OUTLINED_FUNCTION_0>

