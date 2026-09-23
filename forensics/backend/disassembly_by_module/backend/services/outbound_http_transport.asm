; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.outbound_http_transport
; NOT original source code.

0000000100ceeae8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle>:
100ceeae8:     	sub	sp, sp, #0xe0
100ceeaec:     	stp	x26, x25, [sp, #0x90]
100ceeaf0:     	stp	x24, x23, [sp, #0xa0]
100ceeaf4:     	stp	x22, x21, [sp, #0xb0]
100ceeaf8:     	stp	x20, x19, [sp, #0xc0]
100ceeafc:     	stp	x29, x30, [sp, #0xd0]
100ceeb00:     	add	x29, sp, #0xd0
100ceeb04:     	mov	x19, x0
100ceeb08:     	stp	xzr, xzr, [x29, #-0x60]
100ceeb0c:     	stur	xzr, [x29, #-0x50]
100ceeb10:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceeb14:     	ldr	x20, [x24, #0x7a0]
100ceeb18:     	cbz	x20, 0x100ceeb58 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x70>
100ceeb1c:     	ldr	x8, [x20]
100ceeb20:     	cmp	x8, #0x2
100ceeb24:     	b.lt	0x100ceeb34 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4c>
100ceeb28:     	sub	x8, x8, #0x1
100ceeb2c:     	str	x8, [x20]
100ceeb30:     	b	0x100ceeb58 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x70>
100ceeb34:     	ldr	x9, [x20, #0x10]
100ceeb38:     	cbz	x9, 0x100ceeb80 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x98>
100ceeb3c:     	subs	x8, x8, #0x1
100ceeb40:     	str	x8, [x20]
100ceeb44:     	b.ne	0x100ceeb58 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x70>
100ceeb48:     	ldr	x8, [x20, #0x8]
100ceeb4c:     	ldr	x8, [x8, #0x30]
100ceeb50:     	mov	x0, x20
100ceeb54:     	blr	x8
100ceeb58:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceeb5c:     	add	x21, x21, #0x6f8
100ceeb60:     	ldr	x1, [x21]
100ceeb64:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ceeb68:     	ldr	x2, [x8, #0xd10]
100ceeb6c:     	mov	x0, x19
100ceeb70:     	mov	w3, #0x8                ; =8
100ceeb74:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ceeb78:     	mov	x20, x0
100ceeb7c:     	str	x0, [x21, #0xa8]
100ceeb80:     	ldr	x9, [x19, #0x38]
100ceeb84:     	add	x10, x20, #0x58
100ceeb88:     	ldr	x8, [x9, #0x8]
100ceeb8c:     	str	x8, [x20, #0x88]
100ceeb90:     	str	x10, [x9, #0x8]
100ceeb94:     	cbz	x8, 0x100ceebe0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0xf8>
100ceeb98:     	ldrb	w9, [x8, #0x45]
100ceeb9c:     	cmp	w9, #0x1
100ceeba0:     	b.eq	0x100ceebc0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0xd8>
100ceeba4:     	ldr	x9, [x8, #0x38]
100ceeba8:     	ldr	x10, [x8, #0x20]
100ceebac:     	ldrsw	x11, [x10, #0xa8]
100ceebb0:     	add	x10, x10, x11, lsl #1
100ceebb4:     	add	x10, x10, #0xb8
100ceebb8:     	cmp	x9, x10
100ceebbc:     	b.lo	0x100ceebe0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0xf8>
100ceebc0:     	ldr	x9, [x20, #0x80]
100ceebc4:     	cbz	x9, 0x100ceebe0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0xf8>
100ceebc8:     	ldr	x8, [x8, #0x28]
100ceebcc:     	str	x8, [x9, #0x10]
100ceebd0:     	cbz	x8, 0x100ceebe0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0xf8>
100ceebd4:     	ldr	x9, [x8]
100ceebd8:     	add	x9, x9, #0x1
100ceebdc:     	str	x9, [x8]
100ceebe0:     	str	wzr, [x20, #0x40]
100ceebe4:     	ldr	x8, [x20]
100ceebe8:     	add	x8, x8, #0x1
100ceebec:     	str	x8, [x20]
100ceebf0:     	bl	0x100cef44c <_module_var_accessor_backend$services$outbound_http_transport$certifi>
100ceebf4:     	cbz	x0, 0x100cef404 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x91c>
100ceebf8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ceebfc:     	ldr	x25, [x25, #0x388]
100ceec00:     	cmp	x0, x25
100ceec04:     	b.eq	0x100ceec88 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1a0>
100ceec08:     	bl	0x100cef44c <_module_var_accessor_backend$services$outbound_http_transport$certifi>
100ceec0c:     	cbz	x0, 0x100cef424 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x93c>
100ceec10:     	mov	x1, x0
100ceec14:     	mov	w8, #0x25               ; =37
100ceec18:     	str	w8, [x20, #0x28]
100ceec1c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceec20:     	ldr	x2, [x8, #0x918]
100ceec24:     	mov	x0, x19
100ceec28:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ceec2c:     	cbz	x0, 0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceec30:     	mov	x21, x0
100ceec34:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ceec38:     	ldr	x26, [x26, #0x3a0]
100ceec3c:     	cmp	x0, x26
100ceec40:     	b.eq	0x100ceeca8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1c0>
100ceec44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ceec48:     	ldr	x8, [x8, #0x380]
100ceec4c:     	cmp	x21, x8
100ceec50:     	b.eq	0x100ceed34 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x24c>
100ceec54:     	cmp	x21, x25
100ceec58:     	b.eq	0x100ceed34 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x24c>
100ceec5c:     	ldr	x8, [x21, #0x8]
100ceec60:     	ldr	x9, [x8, #0x60]
100ceec64:     	cbz	x9, 0x100ceecb0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1c8>
100ceec68:     	ldr	x9, [x9, #0x48]
100ceec6c:     	cbz	x9, 0x100ceecb0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1c8>
100ceec70:     	mov	x0, x21
100ceec74:     	blr	x9
100ceec78:     	sxtw	x0, w0
100ceec7c:     	cmp	x0, #0x0
100ceec80:     	b.gt	0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceec84:     	b	0x100ceecf4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x20c>
100ceec88:     	mov	x21, #0x0               ; =0
100ceec8c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ceec90:     	add	x8, x8, #0xf78
100ceec94:     	ldr	x20, [x8, #0x48]
100ceec98:     	ldr	x8, [x20]
100ceec9c:     	add	x8, x8, #0x1
100ceeca0:     	str	x8, [x20]
100ceeca4:     	b	0x100ceef78 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x490>
100ceeca8:     	mov	x21, x26
100ceecac:     	b	0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceecb0:     	ldr	x9, [x8, #0x70]
100ceecb4:     	cbz	x9, 0x100ceecd4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1ec>
100ceecb8:     	ldr	x9, [x9]
100ceecbc:     	cbz	x9, 0x100ceecd4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1ec>
100ceecc0:     	mov	x0, x21
100ceecc4:     	blr	x9
100ceecc8:     	cmp	x0, #0x0
100ceeccc:     	b.gt	0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceecd0:     	b	0x100ceecf4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x20c>
100ceecd4:     	ldr	x8, [x8, #0x68]
100ceecd8:     	cbz	x8, 0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceecdc:     	ldr	x8, [x8]
100ceece0:     	cbz	x8, 0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceece4:     	mov	x0, x21
100ceece8:     	blr	x8
100ceecec:     	cmp	x0, #0x0
100ceecf0:     	b.gt	0x100ceed6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x284>
100ceecf4:     	cbz	x0, 0x100ceed34 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x24c>
100ceecf8:     	ldr	q0, [x19, #0x60]
100ceecfc:     	stur	q0, [x29, #-0x60]
100ceed00:     	ldr	x8, [x19, #0x70]
100ceed04:     	stur	x8, [x29, #-0x50]
100ceed08:     	stp	xzr, xzr, [x19, #0x68]
100ceed0c:     	str	xzr, [x19, #0x60]
100ceed10:     	ldr	x8, [x21]
100ceed14:     	subs	x8, x8, #0x1
100ceed18:     	str	x8, [x21]
100ceed1c:     	b.ne	0x100ceee84 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x39c>
100ceed20:     	ldr	x8, [x21, #0x8]
100ceed24:     	ldr	x8, [x8, #0x30]
100ceed28:     	mov	x0, x21
100ceed2c:     	blr	x8
100ceed30:     	b	0x100ceee84 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x39c>
100ceed34:     	ldr	x8, [x21]
100ceed38:     	subs	x8, x8, #0x1
100ceed3c:     	str	x8, [x21]
100ceed40:     	b.ne	0x100ceed54 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x26c>
100ceed44:     	ldr	x8, [x21, #0x8]
100ceed48:     	ldr	x8, [x8, #0x30]
100ceed4c:     	mov	x0, x21
100ceed50:     	blr	x8
100ceed54:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ceed58:     	add	x8, x8, #0xf78
100ceed5c:     	ldr	x21, [x8, #0x48]
100ceed60:     	ldr	x8, [x21]
100ceed64:     	add	x8, x8, #0x1
100ceed68:     	str	x8, [x21]
100ceed6c:     	mov	x0, x21
100ceed70:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ceed74:     	mov	x22, x0
100ceed78:     	ldr	x8, [x21]
100ceed7c:     	subs	x8, x8, #0x1
100ceed80:     	str	x8, [x21]
100ceed84:     	b.eq	0x100ceed90 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x2a8>
100ceed88:     	cbnz	x22, 0x100ceeda4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x2bc>
100ceed8c:     	b	0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceed90:     	ldr	x8, [x21, #0x8]
100ceed94:     	ldr	x8, [x8, #0x30]
100ceed98:     	mov	x0, x21
100ceed9c:     	blr	x8
100ceeda0:     	cbz	x22, 0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceeda4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceeda8:     	ldr	x2, [x8, #0x920]
100ceedac:     	mov	x0, x19
100ceedb0:     	mov	x1, x22
100ceedb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ceedb8:     	mov	x23, x0
100ceedbc:     	ldr	x8, [x22]
100ceedc0:     	subs	x8, x8, #0x1
100ceedc4:     	str	x8, [x22]
100ceedc8:     	b.eq	0x100ceedd4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x2ec>
100ceedcc:     	cbnz	x23, 0x100ceede8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x300>
100ceedd0:     	b	0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceedd4:     	ldr	x8, [x22, #0x8]
100ceedd8:     	ldr	x8, [x8, #0x30]
100ceeddc:     	mov	x0, x22
100ceede0:     	blr	x8
100ceede4:     	cbz	x23, 0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceede8:     	mov	w8, #0x25               ; =37
100ceedec:     	str	w8, [x20, #0x28]
100ceedf0:     	mov	x0, x19
100ceedf4:     	mov	x1, x23
100ceedf8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100ceedfc:     	mov	x21, x0
100ceee00:     	ldr	x8, [x23]
100ceee04:     	subs	x8, x8, #0x1
100ceee08:     	str	x8, [x23]
100ceee0c:     	b.eq	0x100ceee58 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x370>
100ceee10:     	cbz	x21, 0x100ceee6c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x384>
100ceee14:     	cmp	x21, x26
100ceee18:     	b.eq	0x100cef2c4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7dc>
100ceee1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ceee20:     	ldr	x8, [x8, #0x380]
100ceee24:     	cmp	x21, x8
100ceee28:     	b.eq	0x100ceec8c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1a4>
100ceee2c:     	cmp	x21, x25
100ceee30:     	b.eq	0x100ceec8c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1a4>
100ceee34:     	ldr	x8, [x21, #0x8]
100ceee38:     	ldr	x9, [x8, #0x60]
100ceee3c:     	cbz	x9, 0x100cef288 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7a0>
100ceee40:     	ldr	x9, [x9, #0x48]
100ceee44:     	cbz	x9, 0x100cef288 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7a0>
100ceee48:     	mov	x0, x21
100ceee4c:     	blr	x9
100ceee50:     	sxtw	x0, w0
100ceee54:     	b	0x100cef2bc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7d4>
100ceee58:     	ldr	x8, [x23, #0x8]
100ceee5c:     	ldr	x8, [x8, #0x30]
100ceee60:     	mov	x0, x23
100ceee64:     	blr	x8
100ceee68:     	cbnz	x21, 0x100ceee14 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x32c>
100ceee6c:     	ldr	q0, [x19, #0x60]
100ceee70:     	stur	q0, [x29, #-0x60]
100ceee74:     	ldr	x8, [x19, #0x70]
100ceee78:     	stur	x8, [x29, #-0x50]
100ceee7c:     	stp	xzr, xzr, [x19, #0x68]
100ceee80:     	str	xzr, [x19, #0x60]
100ceee84:     	ldur	q0, [x29, #-0x60]
100ceee88:     	str	q0, [sp, #0x50]
100ceee8c:     	ldur	x8, [x29, #-0x50]
100ceee90:     	str	x8, [sp, #0x60]
100ceee94:     	stp	xzr, xzr, [x29, #-0x58]
100ceee98:     	stur	xzr, [x29, #-0x60]
100ceee9c:     	ldr	x21, [x19, #0x140]
100ceeea0:     	cbz	x21, 0x100ceeeb0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x3c8>
100ceeea4:     	ldr	x8, [x21]
100ceeea8:     	add	x8, x8, #0x1
100ceeeac:     	str	x8, [x21]
100ceeeb0:     	ldr	x22, [sp, #0x60]
100ceeeb4:     	mov	x0, x20
100ceeeb8:     	mov	w1, #0x25               ; =37
100ceeebc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ceeec0:     	cbz	x22, 0x100ceeed4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x3ec>
100ceeec4:     	str	x22, [x0, #0x10]
100ceeec8:     	ldr	x8, [x22]
100ceeecc:     	add	x8, x8, #0x1
100ceeed0:     	str	x8, [x22]
100ceeed4:     	ldr	x8, [sp, #0x60]
100ceeed8:     	cbz	x8, 0x100ceef04 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x41c>
100ceeedc:     	ldr	x9, [x8]
100ceeee0:     	subs	x9, x9, #0x1
100ceeee4:     	str	x9, [x8]
100ceeee8:     	b.ne	0x100ceef04 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x41c>
100ceeeec:     	ldr	x9, [x8, #0x8]
100ceeef0:     	ldr	x9, [x9, #0x30]
100ceeef4:     	mov	x22, x0
100ceeef8:     	mov	x0, x8
100ceeefc:     	blr	x9
100ceef00:     	mov	x0, x22
100ceef04:     	str	x0, [sp, #0x60]
100ceef08:     	add	x1, sp, #0x50
100ceef0c:     	mov	x0, x19
100ceef10:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100ceef14:     	ldr	x8, [x19, #0x140]
100ceef18:     	ldr	x1, [x8, #0x8]
100ceef1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ceef20:     	ldr	x8, [x8, #0xe0]
100ceef24:     	ldr	x2, [x8]
100ceef28:     	mov	x0, x19
100ceef2c:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100ceef30:     	cbz	w0, 0x100ceefd8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4f0>
100ceef34:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ceef38:     	add	x8, x8, #0xf78
100ceef3c:     	ldr	x20, [x8, #0x48]
100ceef40:     	ldr	x8, [x20]
100ceef44:     	add	x8, x8, #0x1
100ceef48:     	str	x8, [x20]
100ceef4c:     	ldr	x0, [x19, #0x140]
100ceef50:     	str	x21, [x19, #0x140]
100ceef54:     	cbz	x0, 0x100ceef74 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x48c>
100ceef58:     	ldr	x8, [x0]
100ceef5c:     	subs	x8, x8, #0x1
100ceef60:     	str	x8, [x0]
100ceef64:     	b.ne	0x100ceef74 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x48c>
100ceef68:     	ldr	x8, [x0, #0x8]
100ceef6c:     	ldr	x8, [x8, #0x30]
100ceef70:     	blr	x8
100ceef74:     	mov	x21, #0x0               ; =0
100ceef78:     	ldr	x8, [x19, #0x38]
100ceef7c:     	ldr	x9, [x8, #0x8]
100ceef80:     	ldp	x19, x9, [x9, #0x28]
100ceef84:     	str	x9, [x8, #0x8]
100ceef88:     	mov	w8, #-0x1               ; =-1
100ceef8c:     	str	w8, [x19, #0x40]
100ceef90:     	ldr	x0, [x19, #0x10]
100ceef94:     	cbz	x0, 0x100ceefac <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4c4>
100ceef98:     	str	xzr, [x19, #0x10]
100ceef9c:     	ldr	x8, [x0]
100ceefa0:     	subs	x8, x8, #0x1
100ceefa4:     	str	x8, [x0]
100ceefa8:     	b.eq	0x100cef09c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x5b4>
100ceefac:     	ldr	x8, [x19]
100ceefb0:     	subs	x8, x8, #0x1
100ceefb4:     	str	x8, [x19]
100ceefb8:     	b.ne	0x100ceefcc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4e4>
100ceefbc:     	ldr	x8, [x19, #0x8]
100ceefc0:     	ldr	x8, [x8, #0x30]
100ceefc4:     	mov	x0, x19
100ceefc8:     	blr	x8
100ceefcc:     	str	xzr, [x19, #0x88]
100ceefd0:     	cbnz	x21, 0x100cef248 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x760>
100ceefd4:     	b	0x100cef268 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x780>
100ceefd8:     	sub	x1, x29, #0x60
100ceefdc:     	mov	x0, x19
100ceefe0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100ceefe4:     	tbz	w0, #0x0, 0x100cef43c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x954>
100ceefe8:     	mov	w1, #0x0                ; =0
100ceefec:     	ldur	x8, [x29, #-0x50]
100ceeff0:     	cbz	x8, 0x100cef008 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x520>
100ceeff4:     	ldr	x9, [x8, #0x18]
100ceeff8:     	cmp	x9, x20
100ceeffc:     	b.ne	0x100cef008 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x520>
100cef000:     	ldr	w8, [x8, #0x24]
100cef004:     	str	w8, [x20, #0x28]
100cef008:     	ldur	q0, [x29, #-0x60]
100cef00c:     	str	q0, [sp, #0x30]
100cef010:     	ldur	x8, [x29, #-0x50]
100cef014:     	str	x8, [sp, #0x40]
100cef018:     	stp	xzr, xzr, [x29, #-0x58]
100cef01c:     	stur	xzr, [x29, #-0x60]
100cef020:     	ldr	x0, [x19, #0x140]
100cef024:     	str	x21, [x19, #0x140]
100cef028:     	cbz	x0, 0x100cef050 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x568>
100cef02c:     	ldr	x8, [x0]
100cef030:     	subs	x8, x8, #0x1
100cef034:     	str	x8, [x0]
100cef038:     	b.ne	0x100cef050 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x568>
100cef03c:     	ldr	x8, [x0, #0x8]
100cef040:     	ldr	x8, [x8, #0x30]
100cef044:     	mov	x21, x1
100cef048:     	blr	x8
100cef04c:     	mov	x1, x21
100cef050:     	mov	x21, #0x0               ; =0
100cef054:     	ldr	q0, [sp, #0x30]
100cef058:     	stur	q0, [x29, #-0x60]
100cef05c:     	ldr	x8, [sp, #0x40]
100cef060:     	stur	x8, [x29, #-0x50]
100cef064:     	ldur	x22, [x29, #-0x50]
100cef068:     	cbz	x22, 0x100cef0bc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x5d4>
100cef06c:     	ldr	x8, [x22, #0x18]
100cef070:     	cmp	x8, x20
100cef074:     	b.eq	0x100cef0f8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x610>
100cef078:     	mov	x0, x20
100cef07c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cef080:     	str	x22, [x0, #0x10]
100cef084:     	ldr	x8, [x22]
100cef088:     	add	x8, x8, #0x1
100cef08c:     	str	x8, [x22]
100cef090:     	ldur	x8, [x29, #-0x50]
100cef094:     	cbnz	x8, 0x100cef0cc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x5e4>
100cef098:     	b	0x100cef0f4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x60c>
100cef09c:     	ldr	x8, [x0, #0x8]
100cef0a0:     	ldr	x8, [x8, #0x30]
100cef0a4:     	blr	x8
100cef0a8:     	ldr	x8, [x19]
100cef0ac:     	subs	x8, x8, #0x1
100cef0b0:     	str	x8, [x19]
100cef0b4:     	b.ne	0x100ceefcc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4e4>
100cef0b8:     	b	0x100ceefbc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x4d4>
100cef0bc:     	mov	x0, x20
100cef0c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cef0c4:     	ldur	x8, [x29, #-0x50]
100cef0c8:     	cbz	x8, 0x100cef0f4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x60c>
100cef0cc:     	ldr	x9, [x8]
100cef0d0:     	subs	x9, x9, #0x1
100cef0d4:     	str	x9, [x8]
100cef0d8:     	b.ne	0x100cef0f4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x60c>
100cef0dc:     	ldr	x9, [x8, #0x8]
100cef0e0:     	ldr	x9, [x9, #0x30]
100cef0e4:     	mov	x22, x0
100cef0e8:     	mov	x0, x8
100cef0ec:     	blr	x9
100cef0f0:     	mov	x0, x22
100cef0f4:     	stur	x0, [x29, #-0x50]
100cef0f8:     	str	x21, [sp]
100cef0fc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cef100:     	add	x1, x1, #0xb26
100cef104:     	mov	x0, x20
100cef108:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cef10c:     	ldr	x0, [x24, #0x7a0]
100cef110:     	cmp	x20, x0
100cef114:     	b.ne	0x100cef138 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x650>
100cef118:     	ldr	x8, [x0]
100cef11c:     	subs	x8, x8, #0x1
100cef120:     	str	x8, [x0]
100cef124:     	b.ne	0x100cef134 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x64c>
100cef128:     	ldr	x8, [x0, #0x8]
100cef12c:     	ldr	x8, [x8, #0x30]
100cef130:     	blr	x8
100cef134:     	str	xzr, [x24, #0x7a0]
100cef138:     	ldr	x8, [x19, #0x38]
100cef13c:     	ldr	x9, [x8, #0x8]
100cef140:     	ldp	x20, x9, [x9, #0x28]
100cef144:     	str	x9, [x8, #0x8]
100cef148:     	mov	w8, #-0x1               ; =-1
100cef14c:     	str	w8, [x20, #0x40]
100cef150:     	ldr	x0, [x20, #0x10]
100cef154:     	cbz	x0, 0x100cef178 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x690>
100cef158:     	str	xzr, [x20, #0x10]
100cef15c:     	ldr	x8, [x0]
100cef160:     	subs	x8, x8, #0x1
100cef164:     	str	x8, [x0]
100cef168:     	b.ne	0x100cef178 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x690>
100cef16c:     	ldr	x8, [x0, #0x8]
100cef170:     	ldr	x8, [x8, #0x30]
100cef174:     	blr	x8
100cef178:     	ldr	x8, [x20]
100cef17c:     	subs	x8, x8, #0x1
100cef180:     	str	x8, [x20]
100cef184:     	b.ne	0x100cef198 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x6b0>
100cef188:     	ldr	x8, [x20, #0x8]
100cef18c:     	ldr	x8, [x8, #0x30]
100cef190:     	mov	x0, x20
100cef194:     	blr	x8
100cef198:     	str	xzr, [x20, #0x88]
100cef19c:     	ldur	q0, [x29, #-0x60]
100cef1a0:     	str	q0, [sp, #0x10]
100cef1a4:     	ldur	x8, [x29, #-0x50]
100cef1a8:     	str	x8, [sp, #0x20]
100cef1ac:     	stp	xzr, xzr, [x29, #-0x60]
100cef1b0:     	stur	xzr, [x29, #-0x50]
100cef1b4:     	cbz	x21, 0x100cef1d8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x6f0>
100cef1b8:     	ldr	x8, [x21]
100cef1bc:     	subs	x8, x8, #0x1
100cef1c0:     	str	x8, [x21]
100cef1c4:     	b.ne	0x100cef1d8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x6f0>
100cef1c8:     	ldr	x8, [x21, #0x8]
100cef1cc:     	ldr	x8, [x8, #0x30]
100cef1d0:     	mov	x0, x21
100cef1d4:     	blr	x8
100cef1d8:     	ldr	q0, [sp, #0x10]
100cef1dc:     	stur	q0, [x29, #-0x60]
100cef1e0:     	ldr	x8, [sp, #0x20]
100cef1e4:     	stur	x8, [x29, #-0x50]
100cef1e8:     	ldp	x0, x20, [x19, #0x60]
100cef1ec:     	ldr	x21, [x19, #0x70]
100cef1f0:     	ldur	q0, [x29, #-0x60]
100cef1f4:     	str	q0, [x19, #0x60]
100cef1f8:     	str	x8, [x19, #0x70]
100cef1fc:     	cbz	x0, 0x100cef21c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x734>
100cef200:     	ldr	x8, [x0]
100cef204:     	subs	x8, x8, #0x1
100cef208:     	str	x8, [x0]
100cef20c:     	b.ne	0x100cef21c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x734>
100cef210:     	ldr	x8, [x0, #0x8]
100cef214:     	ldr	x8, [x8, #0x30]
100cef218:     	blr	x8
100cef21c:     	cbz	x20, 0x100cef240 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x758>
100cef220:     	ldr	x8, [x20]
100cef224:     	subs	x8, x8, #0x1
100cef228:     	str	x8, [x20]
100cef22c:     	b.ne	0x100cef240 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x758>
100cef230:     	ldr	x8, [x20, #0x8]
100cef234:     	ldr	x8, [x8, #0x30]
100cef238:     	mov	x0, x20
100cef23c:     	blr	x8
100cef240:     	mov	x20, #0x0               ; =0
100cef244:     	cbz	x21, 0x100cef268 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x780>
100cef248:     	ldr	x8, [x21]
100cef24c:     	subs	x8, x8, #0x1
100cef250:     	str	x8, [x21]
100cef254:     	b.ne	0x100cef268 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x780>
100cef258:     	ldr	x8, [x21, #0x8]
100cef25c:     	ldr	x8, [x8, #0x30]
100cef260:     	mov	x0, x21
100cef264:     	blr	x8
100cef268:     	mov	x0, x20
100cef26c:     	ldp	x29, x30, [sp, #0xd0]
100cef270:     	ldp	x20, x19, [sp, #0xc0]
100cef274:     	ldp	x22, x21, [sp, #0xb0]
100cef278:     	ldp	x24, x23, [sp, #0xa0]
100cef27c:     	ldp	x26, x25, [sp, #0x90]
100cef280:     	add	sp, sp, #0xe0
100cef284:     	ret
100cef288:     	ldr	x9, [x8, #0x70]
100cef28c:     	cbz	x9, 0x100cef2a4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7bc>
100cef290:     	ldr	x9, [x9]
100cef294:     	cbz	x9, 0x100cef2a4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7bc>
100cef298:     	mov	x0, x21
100cef29c:     	blr	x9
100cef2a0:     	b	0x100cef2bc <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7d4>
100cef2a4:     	ldr	x8, [x8, #0x68]
100cef2a8:     	cbz	x8, 0x100cef2c4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7dc>
100cef2ac:     	ldr	x8, [x8]
100cef2b0:     	cbz	x8, 0x100cef2c4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x7dc>
100cef2b4:     	mov	x0, x21
100cef2b8:     	blr	x8
100cef2bc:     	cmp	x0, #0x0
100cef2c0:     	b.le	0x100cef31c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x834>
100cef2c4:     	mov	x0, x19
100cef2c8:     	mov	x1, x21
100cef2cc:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100cef2d0:     	cbz	x0, 0x100cef320 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x838>
100cef2d4:     	cmp	x0, x26
100cef2d8:     	b.eq	0x100cef38c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a4>
100cef2dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef2e0:     	ldr	x8, [x8, #0x380]
100cef2e4:     	mov	w22, #0x1               ; =1
100cef2e8:     	cmp	x0, x8
100cef2ec:     	b.eq	0x100cef390 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a8>
100cef2f0:     	cmp	x0, x25
100cef2f4:     	b.eq	0x100cef390 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a8>
100cef2f8:     	ldr	x8, [x0, #0x8]
100cef2fc:     	ldr	x9, [x8, #0x60]
100cef300:     	cbz	x9, 0x100cef340 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x858>
100cef304:     	ldr	x9, [x9, #0x48]
100cef308:     	cbz	x9, 0x100cef340 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x858>
100cef30c:     	mov	x23, x0
100cef310:     	blr	x9
100cef314:     	sxtw	x8, w0
100cef318:     	b	0x100cef378 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x890>
100cef31c:     	cbz	x0, 0x100ceec8c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1a4>
100cef320:     	ldr	q0, [x19, #0x60]
100cef324:     	stur	q0, [x29, #-0x60]
100cef328:     	ldr	x8, [x19, #0x70]
100cef32c:     	stur	x8, [x29, #-0x50]
100cef330:     	stp	xzr, xzr, [x19, #0x68]
100cef334:     	str	xzr, [x19, #0x60]
100cef338:     	mov	w1, #0x28               ; =40
100cef33c:     	b	0x100cef064 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x57c>
100cef340:     	ldr	x9, [x8, #0x70]
100cef344:     	cbz	x9, 0x100cef35c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x874>
100cef348:     	ldr	x9, [x9]
100cef34c:     	cbz	x9, 0x100cef35c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x874>
100cef350:     	mov	x23, x0
100cef354:     	blr	x9
100cef358:     	b	0x100cef374 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x88c>
100cef35c:     	ldr	x8, [x8, #0x68]
100cef360:     	cbz	x8, 0x100cef38c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a4>
100cef364:     	ldr	x8, [x8]
100cef368:     	cbz	x8, 0x100cef38c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a4>
100cef36c:     	mov	x23, x0
100cef370:     	blr	x8
100cef374:     	mov	x8, x0
100cef378:     	cmp	x8, #0x0
100cef37c:     	b.le	0x100cef3b8 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8d0>
100cef380:     	mov	w22, #0x0               ; =0
100cef384:     	mov	x0, x23
100cef388:     	b	0x100cef390 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a8>
100cef38c:     	mov	w22, #0x0               ; =0
100cef390:     	ldr	x8, [x0]
100cef394:     	subs	x8, x8, #0x1
100cef398:     	str	x8, [x0]
100cef39c:     	b.ne	0x100cef3ac <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8c4>
100cef3a0:     	ldr	x8, [x0, #0x8]
100cef3a4:     	ldr	x8, [x8, #0x30]
100cef3a8:     	blr	x8
100cef3ac:     	mov	x20, x21
100cef3b0:     	cbnz	w22, 0x100ceec8c <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1a4>
100cef3b4:     	b	0x100ceec98 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x1b0>
100cef3b8:     	mov	x0, x23
100cef3bc:     	cbz	x8, 0x100cef390 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x8a8>
100cef3c0:     	ldr	q0, [x19, #0x60]
100cef3c4:     	stur	q0, [x29, #-0x60]
100cef3c8:     	ldr	x8, [x19, #0x70]
100cef3cc:     	stur	x8, [x29, #-0x50]
100cef3d0:     	stp	xzr, xzr, [x19, #0x68]
100cef3d4:     	str	xzr, [x19, #0x60]
100cef3d8:     	ldr	x8, [x0]
100cef3dc:     	subs	x8, x8, #0x1
100cef3e0:     	str	x8, [x0]
100cef3e4:     	b.eq	0x100cef3f0 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x908>
100cef3e8:     	mov	w1, #0x28               ; =40
100cef3ec:     	b	0x100cef064 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x57c>
100cef3f0:     	ldr	x8, [x0, #0x8]
100cef3f4:     	ldr	x8, [x8, #0x30]
100cef3f8:     	blr	x8
100cef3fc:     	mov	w1, #0x28               ; =40
100cef400:     	b	0x100cef064 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x57c>
100cef404:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef408:     	ldr	x2, [x8, #0x910]
100cef40c:     	sub	x1, x29, #0x60
100cef410:     	mov	x0, x19
100cef414:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cef418:     	mov	x21, #0x0               ; =0
100cef41c:     	mov	w1, #0x22               ; =34
100cef420:     	b	0x100cef064 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x57c>
100cef424:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef428:     	ldr	x2, [x8, #0x910]
100cef42c:     	sub	x1, x29, #0x60
100cef430:     	mov	x0, x19
100cef434:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cef438:     	b	0x100ceee84 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x39c>
100cef43c:     	mov	w1, #0x24               ; =36
100cef440:     	ldur	x8, [x29, #-0x50]
100cef444:     	cbnz	x8, 0x100ceeff4 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x50c>
100cef448:     	b	0x100cef008 <_impl_backend$services$outbound_http_transport$$$function__1__resolve_certifi_ca_bundle+0x520>

0000000100cef570 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles>:
100cef570:     	sub	sp, sp, #0xe0
100cef574:     	stp	x28, x27, [sp, #0x80]
100cef578:     	stp	x26, x25, [sp, #0x90]
100cef57c:     	stp	x24, x23, [sp, #0xa0]
100cef580:     	stp	x22, x21, [sp, #0xb0]
100cef584:     	stp	x20, x19, [sp, #0xc0]
100cef588:     	stp	x29, x30, [sp, #0xd0]
100cef58c:     	add	x29, sp, #0xd0
100cef590:     	mov	x20, x0
100cef594:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef598:     	ldr	x8, [x8, #0x10]
100cef59c:     	ldr	x8, [x8]
100cef5a0:     	stur	x8, [x29, #-0x58]
100cef5a4:     	stp	xzr, xzr, [sp, #0x40]
100cef5a8:     	str	xzr, [sp, #0x50]
100cef5ac:     	mov	x1, #0x0                ; =0
100cef5b0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100cef5b4:     	mov	x27, x0
100cef5b8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef5bc:     	ldr	x21, [x8, #0x928]
100cef5c0:     	ldr	x8, [x21, #0x8]
100cef5c4:     	ldr	x8, [x8, #0xd8]
100cef5c8:     	cbz	x8, 0x100cef5e8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x78>
100cef5cc:     	mov	x0, x21
100cef5d0:     	blr	x8
100cef5d4:     	mov	x23, x0
100cef5d8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef5dc:     	ldr	x21, [x8, #0x7b0]
100cef5e0:     	cbnz	x21, 0x100cef6a4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x134>
100cef5e4:     	b	0x100cef6e0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x170>
100cef5e8:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef5ec:     	ldr	x19, [x19, #0x288]
100cef5f0:     	ldr	x8, [x19, #0xa8]
100cef5f4:     	lsr	x9, x8, #10
100cef5f8:     	and	x9, x9, #0x10
100cef5fc:     	and	x8, x8, #0x10
100cef600:     	add	x22, x9, x8
100cef604:     	ldr	x8, [x19, #0x20]
100cef608:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100cef60c:     	add	x9, x9, #0x308
100cef610:     	ldr	x9, [x9]
100cef614:     	add	x1, x22, x8
100cef618:     	mov	x0, #0x0                ; =0
100cef61c:     	blr	x9
100cef620:     	add	x23, x0, x22
100cef624:     	stp	xzr, xzr, [x0]
100cef628:     	mov	x0, x23
100cef62c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100cef630:     	str	x19, [x23, #0x8]
100cef634:     	ldrb	w8, [x19, #0xa9]
100cef638:     	tbz	w8, #0x1, 0x100cef648 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xd8>
100cef63c:     	ldr	x8, [x19]
100cef640:     	add	x8, x8, #0x1
100cef644:     	str	x8, [x19]
100cef648:     	mov	w8, #0x1                ; =1
100cef64c:     	str	x8, [x23]
100cef650:     	str	xzr, [x23, #0x10]
100cef654:     	ldr	x8, [x21]
100cef658:     	add	x8, x8, #0x1
100cef65c:     	str	x8, [x21]
100cef660:     	str	x21, [x23, #0x18]
100cef664:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef668:     	ldr	x8, [x8, #0x358]
100cef66c:     	sub	x9, x23, #0x10
100cef670:     	ldr	x8, [x8, #0x270]
100cef674:     	ldr	x8, [x8, #0x10]
100cef678:     	ldr	x8, [x8, #0x2e8]
100cef67c:     	ldr	x10, [x8, #0x8]
100cef680:     	str	x9, [x10]
100cef684:     	ldur	x11, [x23, #-0x8]
100cef688:     	and	x11, x11, #0x3
100cef68c:     	orr	x10, x11, x10
100cef690:     	stp	x8, x10, [x23, #-0x10]
100cef694:     	str	x9, [x8, #0x8]
100cef698:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef69c:     	ldr	x21, [x8, #0x7b0]
100cef6a0:     	cbz	x21, 0x100cef6e0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x170>
100cef6a4:     	ldr	x8, [x21]
100cef6a8:     	cmp	x8, #0x2
100cef6ac:     	b.lt	0x100cef6bc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x14c>
100cef6b0:     	sub	x8, x8, #0x1
100cef6b4:     	str	x8, [x21]
100cef6b8:     	b	0x100cef6e0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x170>
100cef6bc:     	ldr	x9, [x21, #0x10]
100cef6c0:     	cbz	x9, 0x100cef708 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x198>
100cef6c4:     	subs	x8, x8, #0x1
100cef6c8:     	str	x8, [x21]
100cef6cc:     	b.ne	0x100cef6e0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x170>
100cef6d0:     	ldr	x8, [x21, #0x8]
100cef6d4:     	ldr	x8, [x8, #0x30]
100cef6d8:     	mov	x0, x21
100cef6dc:     	blr	x8
100cef6e0:     	adrp	x19, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef6e4:     	add	x19, x19, #0x700
100cef6e8:     	ldr	x1, [x19]
100cef6ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cef6f0:     	ldr	x2, [x8, #0xd10]
100cef6f4:     	mov	x0, x20
100cef6f8:     	mov	w3, #0x18               ; =24
100cef6fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cef700:     	mov	x21, x0
100cef704:     	str	x0, [x19, #0xb0]
100cef708:     	ldr	x9, [x20, #0x38]
100cef70c:     	add	x10, x21, #0x58
100cef710:     	ldr	x8, [x9, #0x8]
100cef714:     	str	x8, [x21, #0x88]
100cef718:     	str	x10, [x9, #0x8]
100cef71c:     	cbz	x8, 0x100cef768 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x1f8>
100cef720:     	ldrb	w9, [x8, #0x45]
100cef724:     	cmp	w9, #0x1
100cef728:     	b.eq	0x100cef748 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x1d8>
100cef72c:     	ldr	x9, [x8, #0x38]
100cef730:     	ldr	x10, [x8, #0x20]
100cef734:     	ldrsw	x11, [x10, #0xa8]
100cef738:     	add	x10, x10, x11, lsl #1
100cef73c:     	add	x10, x10, #0xb8
100cef740:     	cmp	x9, x10
100cef744:     	b.lo	0x100cef768 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x1f8>
100cef748:     	ldr	x9, [x21, #0x80]
100cef74c:     	cbz	x9, 0x100cef768 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x1f8>
100cef750:     	ldr	x8, [x8, #0x28]
100cef754:     	str	x8, [x9, #0x10]
100cef758:     	cbz	x8, 0x100cef768 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x1f8>
100cef75c:     	ldr	x9, [x8]
100cef760:     	add	x9, x9, #0x1
100cef764:     	str	x9, [x8]
100cef768:     	mov	x22, #0x0               ; =0
100cef76c:     	mov	x26, #0x0               ; =0
100cef770:     	str	wzr, [x21, #0x40]
100cef774:     	ldr	x8, [x21]
100cef778:     	add	x8, x8, #0x1
100cef77c:     	str	x8, [x21]
100cef780:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cef784:     	add	x28, x28, #0xf78
100cef788:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef78c:     	ldr	x19, [x19, #0x3a0]
100cef790:     	str	x27, [sp, #0x18]
100cef794:     	b	0x100cef7a8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x238>
100cef798:     	ldr	x1, [x20, #0x90]
100cef79c:     	mov	x22, x25
100cef7a0:     	mov	x26, x24
100cef7a4:     	cbnz	x1, 0x100cf0298 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xd28>
100cef7a8:     	ldr	x8, [x23, #0x8]
100cef7ac:     	ldr	x8, [x8, #0xe0]
100cef7b0:     	mov	x0, x23
100cef7b4:     	blr	x8
100cef7b8:     	cbz	x0, 0x100cefc88 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x718>
100cef7bc:     	mov	x24, x0
100cef7c0:     	cbz	x26, 0x100cef814 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x2a4>
100cef7c4:     	ldr	x8, [x26]
100cef7c8:     	subs	x8, x8, #0x1
100cef7cc:     	str	x8, [x26]
100cef7d0:     	b.ne	0x100cef7e4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x274>
100cef7d4:     	ldr	x8, [x26, #0x8]
100cef7d8:     	ldr	x8, [x8, #0x30]
100cef7dc:     	mov	x0, x26
100cef7e0:     	blr	x8
100cef7e4:     	ldr	x8, [x24]
100cef7e8:     	add	x8, x8, #0x1
100cef7ec:     	str	x8, [x24]
100cef7f0:     	ldr	x8, [x26]
100cef7f4:     	subs	x8, x8, #0x1
100cef7f8:     	str	x8, [x26]
100cef7fc:     	b.ne	0x100cef820 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x2b0>
100cef800:     	ldr	x8, [x26, #0x8]
100cef804:     	ldr	x8, [x8, #0x30]
100cef808:     	mov	x0, x26
100cef80c:     	blr	x8
100cef810:     	b	0x100cef820 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x2b0>
100cef814:     	ldr	x8, [x24]
100cef818:     	add	x8, x8, #0x1
100cef81c:     	str	x8, [x24]
100cef820:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100cef824:     	mov	x1, x0
100cef828:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef82c:     	ldr	x2, [x8, #0x930]
100cef830:     	mov	x0, x20
100cef834:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cef838:     	cbz	x0, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cef83c:     	mov	x25, x0
100cef840:     	ldr	x2, [x28, #0x160]
100cef844:     	mov	x0, x20
100cef848:     	mov	x1, x25
100cef84c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cef850:     	mov	x26, x0
100cef854:     	ldr	x8, [x25]
100cef858:     	subs	x8, x8, #0x1
100cef85c:     	str	x8, [x25]
100cef860:     	b.ne	0x100cef874 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x304>
100cef864:     	ldr	x8, [x25, #0x8]
100cef868:     	ldr	x8, [x8, #0x30]
100cef86c:     	mov	x0, x25
100cef870:     	blr	x8
100cef874:     	cbz	x26, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cef878:     	ldr	x8, [x28, #0x48]
100cef87c:     	mov	w9, #0x2e               ; =46
100cef880:     	str	w9, [x21, #0x28]
100cef884:     	stp	x24, x8, [sp, #0x60]
100cef888:     	add	x2, sp, #0x60
100cef88c:     	mov	x0, x20
100cef890:     	mov	x1, x26
100cef894:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100cef898:     	mov	x25, x0
100cef89c:     	ldr	x8, [x26]
100cef8a0:     	subs	x8, x8, #0x1
100cef8a4:     	str	x8, [x26]
100cef8a8:     	b.ne	0x100cef8bc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x34c>
100cef8ac:     	ldr	x8, [x26, #0x8]
100cef8b0:     	ldr	x8, [x8, #0x30]
100cef8b4:     	mov	x0, x26
100cef8b8:     	blr	x8
100cef8bc:     	cbz	x25, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cef8c0:     	cmp	x25, x19
100cef8c4:     	b.eq	0x100cef914 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3a4>
100cef8c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef8cc:     	ldr	x8, [x8, #0x380]
100cef8d0:     	cmp	x25, x8
100cef8d4:     	b.eq	0x100cef964 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3f4>
100cef8d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cef8dc:     	ldr	x8, [x8, #0x388]
100cef8e0:     	cmp	x25, x8
100cef8e4:     	b.eq	0x100cef964 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3f4>
100cef8e8:     	ldr	x8, [x25, #0x8]
100cef8ec:     	ldr	x9, [x8, #0x60]
100cef8f0:     	cbz	x9, 0x100cef91c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3ac>
100cef8f4:     	ldr	x9, [x9, #0x48]
100cef8f8:     	cbz	x9, 0x100cef91c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3ac>
100cef8fc:     	mov	x0, x25
100cef900:     	blr	x9
100cef904:     	sxtw	x0, w0
100cef908:     	cmp	x0, #0x0
100cef90c:     	b.gt	0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef910:     	b	0x100cef960 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3f0>
100cef914:     	mov	x25, x19
100cef918:     	b	0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef91c:     	ldr	x9, [x8, #0x70]
100cef920:     	cbz	x9, 0x100cef940 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3d0>
100cef924:     	ldr	x9, [x9]
100cef928:     	cbz	x9, 0x100cef940 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3d0>
100cef92c:     	mov	x0, x25
100cef930:     	blr	x9
100cef934:     	cmp	x0, #0x0
100cef938:     	b.gt	0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef93c:     	b	0x100cef960 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x3f0>
100cef940:     	ldr	x8, [x8, #0x68]
100cef944:     	cbz	x8, 0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef948:     	ldr	x8, [x8]
100cef94c:     	cbz	x8, 0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef950:     	mov	x0, x25
100cef954:     	blr	x8
100cef958:     	cmp	x0, #0x0
100cef95c:     	b.gt	0x100cef994 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x424>
100cef960:     	cbnz	x0, 0x100cf0244 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xcd4>
100cef964:     	ldr	x8, [x25]
100cef968:     	subs	x8, x8, #0x1
100cef96c:     	str	x8, [x25]
100cef970:     	b.ne	0x100cef984 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x414>
100cef974:     	ldr	x8, [x25, #0x8]
100cef978:     	ldr	x8, [x8, #0x30]
100cef97c:     	mov	x0, x25
100cef980:     	blr	x8
100cef984:     	ldr	x25, [x28, #0x48]
100cef988:     	ldr	x8, [x25]
100cef98c:     	add	x8, x8, #0x1
100cef990:     	str	x8, [x25]
100cef994:     	mov	x0, x25
100cef998:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cef99c:     	mov	x26, x0
100cef9a0:     	ldr	x8, [x25]
100cef9a4:     	subs	x8, x8, #0x1
100cef9a8:     	str	x8, [x25]
100cef9ac:     	b.ne	0x100cef9c0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x450>
100cef9b0:     	ldr	x8, [x25, #0x8]
100cef9b4:     	ldr	x8, [x8, #0x30]
100cef9b8:     	mov	x0, x25
100cef9bc:     	blr	x8
100cef9c0:     	cbz	x26, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cef9c4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cef9c8:     	ldr	x2, [x8, #0x920]
100cef9cc:     	mov	x0, x20
100cef9d0:     	mov	x1, x26
100cef9d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cef9d8:     	mov	x27, x0
100cef9dc:     	ldr	x8, [x26]
100cef9e0:     	subs	x8, x8, #0x1
100cef9e4:     	str	x8, [x26]
100cef9e8:     	b.ne	0x100cef9fc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x48c>
100cef9ec:     	ldr	x8, [x26, #0x8]
100cef9f0:     	ldr	x8, [x8, #0x30]
100cef9f4:     	mov	x0, x26
100cef9f8:     	blr	x8
100cef9fc:     	cbz	x27, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cefa00:     	mov	w8, #0x2e               ; =46
100cefa04:     	str	w8, [x21, #0x28]
100cefa08:     	mov	x0, x20
100cefa0c:     	mov	x1, x27
100cefa10:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cefa14:     	mov	x25, x0
100cefa18:     	ldr	x8, [x27]
100cefa1c:     	subs	x8, x8, #0x1
100cefa20:     	str	x8, [x27]
100cefa24:     	b.ne	0x100cefa38 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x4c8>
100cefa28:     	ldr	x8, [x27, #0x8]
100cefa2c:     	ldr	x8, [x8, #0x30]
100cefa30:     	mov	x0, x27
100cefa34:     	blr	x8
100cefa38:     	cbz	x25, 0x100cefbbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x64c>
100cefa3c:     	cbz	x22, 0x100cefa50 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x4e0>
100cefa40:     	ldr	x8, [x22]
100cefa44:     	subs	x8, x8, #0x1
100cefa48:     	str	x8, [x22]
100cefa4c:     	b.eq	0x100cefaa8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x538>
100cefa50:     	cmp	x25, x19
100cefa54:     	ldr	x27, [sp, #0x18]
100cefa58:     	b.eq	0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefa5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefa60:     	ldr	x8, [x8, #0x380]
100cefa64:     	cmp	x25, x8
100cefa68:     	b.eq	0x100cefb28 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5b8>
100cefa6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefa70:     	ldr	x8, [x8, #0x388]
100cefa74:     	cmp	x25, x8
100cefa78:     	b.eq	0x100cefb28 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5b8>
100cefa7c:     	ldr	x8, [x25, #0x8]
100cefa80:     	ldr	x9, [x8, #0x60]
100cefa84:     	cbz	x9, 0x100cefac8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x558>
100cefa88:     	ldr	x9, [x9, #0x48]
100cefa8c:     	cbz	x9, 0x100cefac8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x558>
100cefa90:     	mov	x0, x25
100cefa94:     	blr	x9
100cefa98:     	sxtw	x0, w0
100cefa9c:     	cmp	x0, #0x0
100cefaa0:     	b.gt	0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefaa4:     	b	0x100cefb98 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x628>
100cefaa8:     	ldr	x8, [x22, #0x8]
100cefaac:     	ldr	x8, [x8, #0x30]
100cefab0:     	mov	x0, x22
100cefab4:     	blr	x8
100cefab8:     	cmp	x25, x19
100cefabc:     	ldr	x27, [sp, #0x18]
100cefac0:     	b.ne	0x100cefa5c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x4ec>
100cefac4:     	b	0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefac8:     	ldr	x9, [x8, #0x70]
100cefacc:     	cbz	x9, 0x100cefaec <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x57c>
100cefad0:     	ldr	x9, [x9]
100cefad4:     	cbz	x9, 0x100cefaec <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x57c>
100cefad8:     	mov	x0, x25
100cefadc:     	blr	x9
100cefae0:     	cmp	x0, #0x0
100cefae4:     	b.gt	0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefae8:     	b	0x100cefb98 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x628>
100cefaec:     	ldr	x8, [x8, #0x68]
100cefaf0:     	cbz	x8, 0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefaf4:     	ldr	x8, [x8]
100cefaf8:     	cbz	x8, 0x100cefb0c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x59c>
100cefafc:     	mov	x0, x25
100cefb00:     	blr	x8
100cefb04:     	cmp	x0, #0x0
100cefb08:     	b.le	0x100cefb98 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x628>
100cefb0c:     	cbz	x27, 0x100cefd74 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x804>
100cefb10:     	mov	x0, x27
100cefb14:     	mov	x1, x25
100cefb18:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100cefb1c:     	cbz	w0, 0x100cefb40 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5d0>
100cefb20:     	cmn	w0, #0x1
100cefb24:     	b.eq	0x100cefb9c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x62c>
100cefb28:     	ldr	x22, [x20, #0x10]
100cefb2c:     	ldr	x8, [x22, #0x28]
100cefb30:     	add	x8, x8, #0x160
100cefb34:     	ldar	w8, [x8]
100cefb38:     	cbnz	w8, 0x100cefb6c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5fc>
100cefb3c:     	b	0x100cefb60 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5f0>
100cefb40:     	mov	x0, x27
100cefb44:     	mov	x1, x25
100cefb48:     	bl	0x102411a30 <_LIST_APPEND0>
100cefb4c:     	ldr	x22, [x20, #0x10]
100cefb50:     	ldr	x8, [x22, #0x28]
100cefb54:     	add	x8, x8, #0x160
100cefb58:     	ldar	w8, [x8]
100cefb5c:     	cbnz	w8, 0x100cefb6c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5fc>
100cefb60:     	add	x8, x22, #0x78
100cefb64:     	ldar	w8, [x8]
100cefb68:     	cbz	w8, 0x100cefb7c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x60c>
100cefb6c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100cefb70:     	tbz	w0, #0x1f, 0x100cefb7c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x60c>
100cefb74:     	ldur	x8, [x20, #0x60]
100cefb78:     	cbnz	x8, 0x100cf02a8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xd38>
100cefb7c:     	add	x8, x22, #0x68
100cefb80:     	ldar	w8, [x8]
100cefb84:     	cbz	w8, 0x100cef798 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x228>
100cefb88:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100cefb8c:     	mov	x0, x20
100cefb90:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100cefb94:     	b	0x100cef798 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x228>
100cefb98:     	cbz	x0, 0x100cefb28 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x5b8>
100cefb9c:     	ldr	q0, [x20, #0x60]
100cefba0:     	str	q0, [sp, #0x40]
100cefba4:     	ldr	x8, [x20, #0x70]
100cefba8:     	str	x8, [sp, #0x50]
100cefbac:     	stp	xzr, xzr, [x20, #0x68]
100cefbb0:     	stur	xzr, [x20, #0x60]
100cefbb4:     	mov	w27, #0x2f              ; =47
100cefbb8:     	b	0x100cefbdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x66c>
100cefbbc:     	ldr	q0, [x20, #0x60]
100cefbc0:     	str	q0, [sp, #0x40]
100cefbc4:     	ldr	x8, [x20, #0x70]
100cefbc8:     	str	x8, [sp, #0x50]
100cefbcc:     	stp	xzr, xzr, [x20, #0x68]
100cefbd0:     	stur	xzr, [x20, #0x60]
100cefbd4:     	mov	w27, #0x2e              ; =46
100cefbd8:     	mov	x25, x22
100cefbdc:     	ldr	q0, [sp, #0x40]
100cefbe0:     	str	q0, [sp, #0x60]
100cefbe4:     	ldr	x8, [sp, #0x50]
100cefbe8:     	str	x8, [sp, #0x70]
100cefbec:     	stp	xzr, xzr, [sp, #0x48]
100cefbf0:     	str	xzr, [sp, #0x40]
100cefbf4:     	mov	x22, x25
100cefbf8:     	ldr	x8, [x24]
100cefbfc:     	subs	x8, x8, #0x1
100cefc00:     	str	x8, [x24]
100cefc04:     	b.ne	0x100cefc18 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6a8>
100cefc08:     	ldr	x8, [x24, #0x8]
100cefc0c:     	ldr	x8, [x8, #0x30]
100cefc10:     	mov	x0, x24
100cefc14:     	blr	x8
100cefc18:     	ldr	x8, [x23]
100cefc1c:     	subs	x8, x8, #0x1
100cefc20:     	str	x8, [x23]
100cefc24:     	b.ne	0x100cefc38 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6c8>
100cefc28:     	ldr	x8, [x23, #0x8]
100cefc2c:     	ldr	x8, [x8, #0x30]
100cefc30:     	mov	x0, x23
100cefc34:     	blr	x8
100cefc38:     	ldr	q0, [sp, #0x60]
100cefc3c:     	str	q0, [sp, #0x40]
100cefc40:     	ldr	x8, [sp, #0x70]
100cefc44:     	str	x8, [sp, #0x50]
100cefc48:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cefc4c:     	mov	x19, x8
100cefc50:     	cbz	x8, 0x100cefff4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa84>
100cefc54:     	ldr	x8, [x19, #0x18]
100cefc58:     	cmp	x8, x21
100cefc5c:     	b.eq	0x100cf0034 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xac4>
100cefc60:     	mov	x0, x21
100cefc64:     	mov	x1, x27
100cefc68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cefc6c:     	str	x19, [x0, #0x10]
100cefc70:     	ldr	x8, [x19]
100cefc74:     	add	x8, x8, #0x1
100cefc78:     	str	x8, [x19]
100cefc7c:     	ldr	x8, [sp, #0x50]
100cefc80:     	cbnz	x8, 0x100cf0008 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa98>
100cefc84:     	b	0x100cf0030 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xac0>
100cefc88:     	mov	x0, x20
100cefc8c:     	bl	0x100cf02c8 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100cefc90:     	tbz	w0, #0x0, 0x100cefd54 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x7e4>
100cefc94:     	cbz	x26, 0x100cefcb8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x748>
100cefc98:     	ldr	x8, [x26]
100cefc9c:     	subs	x8, x8, #0x1
100cefca0:     	str	x8, [x26]
100cefca4:     	b.ne	0x100cefcb8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x748>
100cefca8:     	ldr	x8, [x26, #0x8]
100cefcac:     	ldr	x8, [x8, #0x30]
100cefcb0:     	mov	x0, x26
100cefcb4:     	blr	x8
100cefcb8:     	ldr	x8, [x23]
100cefcbc:     	subs	x8, x8, #0x1
100cefcc0:     	str	x8, [x23]
100cefcc4:     	b.ne	0x100cefcd8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x768>
100cefcc8:     	ldr	x8, [x23, #0x8]
100cefccc:     	ldr	x8, [x8, #0x30]
100cefcd0:     	mov	x0, x23
100cefcd4:     	blr	x8
100cefcd8:     	cbz	x27, 0x100cefe94 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x924>
100cefcdc:     	ldr	x8, [x27]
100cefce0:     	add	x8, x8, #0x1
100cefce4:     	str	x8, [x27]
100cefce8:     	ldr	x8, [x20, #0x38]
100cefcec:     	ldr	x9, [x8, #0x8]
100cefcf0:     	ldp	x20, x9, [x9, #0x28]
100cefcf4:     	str	x9, [x8, #0x8]
100cefcf8:     	mov	w8, #-0x1               ; =-1
100cefcfc:     	str	w8, [x20, #0x40]
100cefd00:     	ldr	x0, [x20, #0x10]
100cefd04:     	cbz	x0, 0x100cefd28 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x7b8>
100cefd08:     	str	xzr, [x20, #0x10]
100cefd0c:     	ldr	x8, [x0]
100cefd10:     	subs	x8, x8, #0x1
100cefd14:     	str	x8, [x0]
100cefd18:     	b.ne	0x100cefd28 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x7b8>
100cefd1c:     	ldr	x8, [x0, #0x8]
100cefd20:     	ldr	x8, [x8, #0x30]
100cefd24:     	blr	x8
100cefd28:     	ldr	x8, [x20]
100cefd2c:     	subs	x8, x8, #0x1
100cefd30:     	str	x8, [x20]
100cefd34:     	b.eq	0x100ceff84 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa14>
100cefd38:     	str	xzr, [x20, #0x88]
100cefd3c:     	ldr	x8, [x27]
100cefd40:     	subs	x8, x8, #0x1
100cefd44:     	str	x8, [x27]
100cefd48:     	b.eq	0x100ceffa8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa38>
100cefd4c:     	cbnz	x26, 0x100ceffbc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa4c>
100cefd50:     	b	0x100ceffdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa6c>
100cefd54:     	ldr	q0, [x20, #0x60]
100cefd58:     	str	q0, [sp, #0x40]
100cefd5c:     	ldr	x8, [x20, #0x70]
100cefd60:     	str	x8, [sp, #0x50]
100cefd64:     	stp	xzr, xzr, [x20, #0x68]
100cefd68:     	stur	xzr, [x20, #0x60]
100cefd6c:     	mov	w27, #0x2d              ; =45
100cefd70:     	b	0x100cefe58 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x8e8>
100cefd74:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cefd78:     	ldr	x2, [x8, #0x938]
100cefd7c:     	add	x1, sp, #0x40
100cefd80:     	mov	x0, x20
100cefd84:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cefd88:     	ldr	x8, [sp, #0x40]
100cefd8c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefd90:     	ldr	x9, [x9, #0x388]
100cefd94:     	cmp	x8, x9
100cefd98:     	b.eq	0x100cefdb8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x848>
100cefd9c:     	cbz	x8, 0x100cefdb8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x848>
100cefda0:     	add	x8, sp, #0x40
100cefda4:     	add	x1, sp, #0x40
100cefda8:     	orr	x2, x8, #0x8
100cefdac:     	add	x3, x8, #0x10
100cefdb0:     	mov	x0, x20
100cefdb4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cefdb8:     	ldr	x19, [sp, #0x48]
100cefdbc:     	ldr	x22, [x20, #0x140]
100cefdc0:     	mov	w27, #0x2f              ; =47
100cefdc4:     	cmp	x22, x19
100cefdc8:     	b.eq	0x100cefbdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x66c>
100cefdcc:     	cbz	x22, 0x100cefbdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x66c>
100cefdd0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefdd4:     	ldr	x8, [x8, #0x388]
100cefdd8:     	cmp	x22, x8
100cefddc:     	b.eq	0x100cefbdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x66c>
100cefde0:     	mov	x0, x22
100cefde4:     	mov	x8, x0
100cefde8:     	ldr	x0, [x0, #0x30]
100cefdec:     	cbz	x0, 0x100cefe18 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x8a8>
100cefdf0:     	cmp	x0, x19
100cefdf4:     	b.ne	0x100cefde4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x874>
100cefdf8:     	str	xzr, [x8, #0x30]
100cefdfc:     	ldr	x8, [x0]
100cefe00:     	subs	x8, x8, #0x1
100cefe04:     	str	x8, [x0]
100cefe08:     	b.ne	0x100cefe18 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x8a8>
100cefe0c:     	ldr	x8, [x0, #0x8]
100cefe10:     	ldr	x8, [x8, #0x30]
100cefe14:     	blr	x8
100cefe18:     	ldr	x8, [x22]
100cefe1c:     	add	x8, x8, #0x1
100cefe20:     	str	x8, [x22]
100cefe24:     	ldr	x0, [x19, #0x30]
100cefe28:     	str	x22, [x19, #0x30]
100cefe2c:     	cbz	x0, 0x100cefe4c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x8dc>
100cefe30:     	ldr	x8, [x0]
100cefe34:     	subs	x8, x8, #0x1
100cefe38:     	str	x8, [x0]
100cefe3c:     	b.ne	0x100cefe4c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x8dc>
100cefe40:     	ldr	x8, [x0, #0x8]
100cefe44:     	ldr	x8, [x8, #0x30]
100cefe48:     	blr	x8
100cefe4c:     	mov	w27, #0x2f              ; =47
100cefe50:     	mov	x26, x24
100cefe54:     	mov	x22, x25
100cefe58:     	ldr	q0, [sp, #0x40]
100cefe5c:     	str	q0, [sp, #0x60]
100cefe60:     	ldr	x8, [sp, #0x50]
100cefe64:     	str	x8, [sp, #0x70]
100cefe68:     	stp	xzr, xzr, [sp, #0x48]
100cefe6c:     	str	xzr, [sp, #0x40]
100cefe70:     	cbz	x26, 0x100cefe8c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x91c>
100cefe74:     	mov	x24, x26
100cefe78:     	ldr	x8, [x26]
100cefe7c:     	subs	x8, x8, #0x1
100cefe80:     	str	x8, [x26]
100cefe84:     	b.ne	0x100cefc18 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6a8>
100cefe88:     	b	0x100cefc08 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x698>
100cefe8c:     	mov	x24, #0x0               ; =0
100cefe90:     	b	0x100cefc18 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6a8>
100cefe94:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cefe98:     	ldr	x2, [x8, #0x938]
100cefe9c:     	add	x1, sp, #0x40
100cefea0:     	mov	x0, x20
100cefea4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cefea8:     	ldr	x8, [sp, #0x40]
100cefeac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefeb0:     	ldr	x9, [x9, #0x388]
100cefeb4:     	cmp	x8, x9
100cefeb8:     	b.eq	0x100cefed8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x968>
100cefebc:     	cbz	x8, 0x100cefed8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x968>
100cefec0:     	add	x8, sp, #0x40
100cefec4:     	add	x1, sp, #0x40
100cefec8:     	orr	x2, x8, #0x8
100cefecc:     	add	x3, x8, #0x10
100cefed0:     	mov	x0, x20
100cefed4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cefed8:     	ldr	x19, [sp, #0x48]
100cefedc:     	ldr	x23, [x20, #0x140]
100cefee0:     	mov	w27, #0x31              ; =49
100cefee4:     	cmp	x23, x19
100cefee8:     	b.eq	0x100ceffe4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa74>
100cefeec:     	cbz	x23, 0x100ceffe4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa74>
100cefef0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cefef4:     	ldr	x8, [x8, #0x388]
100cefef8:     	cmp	x23, x8
100cefefc:     	b.eq	0x100ceffe4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa74>
100ceff00:     	mov	x0, x23
100ceff04:     	mov	x8, x0
100ceff08:     	ldr	x0, [x0, #0x30]
100ceff0c:     	cbz	x0, 0x100ceff38 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x9c8>
100ceff10:     	cmp	x0, x19
100ceff14:     	b.ne	0x100ceff04 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x994>
100ceff18:     	str	xzr, [x8, #0x30]
100ceff1c:     	ldr	x8, [x0]
100ceff20:     	subs	x8, x8, #0x1
100ceff24:     	str	x8, [x0]
100ceff28:     	b.ne	0x100ceff38 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x9c8>
100ceff2c:     	ldr	x8, [x0, #0x8]
100ceff30:     	ldr	x8, [x8, #0x30]
100ceff34:     	blr	x8
100ceff38:     	ldr	x8, [x23]
100ceff3c:     	add	x8, x8, #0x1
100ceff40:     	str	x8, [x23]
100ceff44:     	ldr	x0, [x19, #0x30]
100ceff48:     	str	x23, [x19, #0x30]
100ceff4c:     	cbz	x0, 0x100cf0280 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xd10>
100ceff50:     	ldr	x8, [x0]
100ceff54:     	subs	x8, x8, #0x1
100ceff58:     	str	x8, [x0]
100ceff5c:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceff60:     	b.ne	0x100ceff70 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa00>
100ceff64:     	ldr	x8, [x0, #0x8]
100ceff68:     	ldr	x8, [x8, #0x30]
100ceff6c:     	blr	x8
100ceff70:     	mov	w27, #0x31              ; =49
100ceff74:     	mov	x24, x26
100ceff78:     	ldr	x19, [sp, #0x50]
100ceff7c:     	cbnz	x19, 0x100cefc54 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6e4>
100ceff80:     	b	0x100cefff4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa84>
100ceff84:     	ldr	x8, [x20, #0x8]
100ceff88:     	ldr	x8, [x8, #0x30]
100ceff8c:     	mov	x0, x20
100ceff90:     	blr	x8
100ceff94:     	str	xzr, [x20, #0x88]
100ceff98:     	ldr	x8, [x27]
100ceff9c:     	subs	x8, x8, #0x1
100ceffa0:     	str	x8, [x27]
100ceffa4:     	b.ne	0x100cefd4c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x7dc>
100ceffa8:     	ldr	x8, [x27, #0x8]
100ceffac:     	ldr	x8, [x8, #0x30]
100ceffb0:     	mov	x0, x27
100ceffb4:     	blr	x8
100ceffb8:     	cbz	x26, 0x100ceffdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa6c>
100ceffbc:     	ldr	x8, [x26]
100ceffc0:     	subs	x8, x8, #0x1
100ceffc4:     	str	x8, [x26]
100ceffc8:     	b.ne	0x100ceffdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa6c>
100ceffcc:     	ldr	x8, [x26, #0x8]
100ceffd0:     	ldr	x8, [x8, #0x30]
100ceffd4:     	mov	x0, x26
100ceffd8:     	blr	x8
100ceffdc:     	cbnz	x22, 0x100cf01c8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc58>
100ceffe0:     	b	0x100cf01e8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc78>
100ceffe4:     	mov	x24, x26
100ceffe8:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100ceffec:     	ldr	x19, [sp, #0x50]
100cefff0:     	cbnz	x19, 0x100cefc54 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6e4>
100cefff4:     	mov	x0, x21
100cefff8:     	mov	x1, x27
100cefffc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf0000:     	ldr	x8, [sp, #0x50]
100cf0004:     	cbz	x8, 0x100cf0030 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xac0>
100cf0008:     	ldr	x9, [x8]
100cf000c:     	subs	x9, x9, #0x1
100cf0010:     	str	x9, [x8]
100cf0014:     	b.ne	0x100cf0030 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xac0>
100cf0018:     	ldr	x9, [x8, #0x8]
100cf001c:     	ldr	x9, [x9, #0x30]
100cf0020:     	mov	x19, x0
100cf0024:     	mov	x0, x8
100cf0028:     	blr	x9
100cf002c:     	mov	x0, x19
100cf0030:     	str	x0, [sp, #0x50]
100cf0034:     	stp	x24, x22, [sp, #0x8]
100cf0038:     	ldr	x19, [sp, #0x18]
100cf003c:     	str	x19, [sp]
100cf0040:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf0044:     	add	x1, x1, #0x97d
100cf0048:     	mov	x0, x21
100cf004c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf0050:     	ldr	x0, [x23, #0x7b0]
100cf0054:     	cmp	x21, x0
100cf0058:     	b.ne	0x100cf007c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb0c>
100cf005c:     	ldr	x8, [x0]
100cf0060:     	subs	x8, x8, #0x1
100cf0064:     	str	x8, [x0]
100cf0068:     	b.ne	0x100cf0078 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb08>
100cf006c:     	ldr	x8, [x0, #0x8]
100cf0070:     	ldr	x8, [x8, #0x30]
100cf0074:     	blr	x8
100cf0078:     	str	xzr, [x23, #0x7b0]
100cf007c:     	ldr	x8, [x20, #0x38]
100cf0080:     	ldr	x9, [x8, #0x8]
100cf0084:     	ldp	x21, x9, [x9, #0x28]
100cf0088:     	str	x9, [x8, #0x8]
100cf008c:     	mov	w8, #-0x1               ; =-1
100cf0090:     	str	w8, [x21, #0x40]
100cf0094:     	ldr	x0, [x21, #0x10]
100cf0098:     	cbz	x0, 0x100cf00b0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb40>
100cf009c:     	str	xzr, [x21, #0x10]
100cf00a0:     	ldr	x8, [x0]
100cf00a4:     	subs	x8, x8, #0x1
100cf00a8:     	str	x8, [x0]
100cf00ac:     	b.eq	0x100cf0224 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xcb4>
100cf00b0:     	ldr	x8, [x21]
100cf00b4:     	subs	x8, x8, #0x1
100cf00b8:     	str	x8, [x21]
100cf00bc:     	b.ne	0x100cf00d0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb60>
100cf00c0:     	ldr	x8, [x21, #0x8]
100cf00c4:     	ldr	x8, [x8, #0x30]
100cf00c8:     	mov	x0, x21
100cf00cc:     	blr	x8
100cf00d0:     	str	xzr, [x21, #0x88]
100cf00d4:     	ldr	q0, [sp, #0x40]
100cf00d8:     	str	q0, [sp, #0x20]
100cf00dc:     	ldr	x8, [sp, #0x50]
100cf00e0:     	str	x8, [sp, #0x30]
100cf00e4:     	stp	xzr, xzr, [sp, #0x40]
100cf00e8:     	str	xzr, [sp, #0x50]
100cf00ec:     	cbz	x19, 0x100cf0110 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xba0>
100cf00f0:     	ldr	x8, [x19]
100cf00f4:     	subs	x8, x8, #0x1
100cf00f8:     	str	x8, [x19]
100cf00fc:     	b.ne	0x100cf0110 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xba0>
100cf0100:     	ldr	x8, [x19, #0x8]
100cf0104:     	ldr	x8, [x8, #0x30]
100cf0108:     	mov	x0, x19
100cf010c:     	blr	x8
100cf0110:     	cbz	x24, 0x100cf0134 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xbc4>
100cf0114:     	ldr	x8, [x24]
100cf0118:     	subs	x8, x8, #0x1
100cf011c:     	str	x8, [x24]
100cf0120:     	b.ne	0x100cf0134 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xbc4>
100cf0124:     	ldr	x8, [x24, #0x8]
100cf0128:     	ldr	x8, [x8, #0x30]
100cf012c:     	mov	x0, x24
100cf0130:     	blr	x8
100cf0134:     	cbz	x22, 0x100cf0158 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xbe8>
100cf0138:     	ldr	x8, [x22]
100cf013c:     	subs	x8, x8, #0x1
100cf0140:     	str	x8, [x22]
100cf0144:     	b.ne	0x100cf0158 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xbe8>
100cf0148:     	ldr	x8, [x22, #0x8]
100cf014c:     	ldr	x8, [x8, #0x30]
100cf0150:     	mov	x0, x22
100cf0154:     	blr	x8
100cf0158:     	ldr	q0, [sp, #0x20]
100cf015c:     	str	q0, [sp, #0x40]
100cf0160:     	ldr	x8, [sp, #0x30]
100cf0164:     	str	x8, [sp, #0x50]
100cf0168:     	ldp	x0, x19, [x20, #0x60]
100cf016c:     	ldr	x22, [x20, #0x70]
100cf0170:     	ldr	q0, [sp, #0x40]
100cf0174:     	str	q0, [x20, #0x60]
100cf0178:     	str	x8, [x20, #0x70]
100cf017c:     	cbz	x0, 0x100cf019c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc2c>
100cf0180:     	ldr	x8, [x0]
100cf0184:     	subs	x8, x8, #0x1
100cf0188:     	str	x8, [x0]
100cf018c:     	b.ne	0x100cf019c <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc2c>
100cf0190:     	ldr	x8, [x0, #0x8]
100cf0194:     	ldr	x8, [x8, #0x30]
100cf0198:     	blr	x8
100cf019c:     	cbz	x19, 0x100cf01c0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc50>
100cf01a0:     	ldr	x8, [x19]
100cf01a4:     	subs	x8, x8, #0x1
100cf01a8:     	str	x8, [x19]
100cf01ac:     	b.ne	0x100cf01c0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc50>
100cf01b0:     	ldr	x8, [x19, #0x8]
100cf01b4:     	ldr	x8, [x8, #0x30]
100cf01b8:     	mov	x0, x19
100cf01bc:     	blr	x8
100cf01c0:     	mov	x27, #0x0               ; =0
100cf01c4:     	cbz	x22, 0x100cf01e8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc78>
100cf01c8:     	ldr	x8, [x22]
100cf01cc:     	subs	x8, x8, #0x1
100cf01d0:     	str	x8, [x22]
100cf01d4:     	b.ne	0x100cf01e8 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xc78>
100cf01d8:     	ldr	x8, [x22, #0x8]
100cf01dc:     	ldr	x8, [x8, #0x30]
100cf01e0:     	mov	x0, x22
100cf01e4:     	blr	x8
100cf01e8:     	ldur	x8, [x29, #-0x58]
100cf01ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf01f0:     	ldr	x9, [x9, #0x10]
100cf01f4:     	ldr	x9, [x9]
100cf01f8:     	cmp	x9, x8
100cf01fc:     	b.ne	0x100cf02c4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xd54>
100cf0200:     	mov	x0, x27
100cf0204:     	ldp	x29, x30, [sp, #0xd0]
100cf0208:     	ldp	x20, x19, [sp, #0xc0]
100cf020c:     	ldp	x22, x21, [sp, #0xb0]
100cf0210:     	ldp	x24, x23, [sp, #0xa0]
100cf0214:     	ldp	x26, x25, [sp, #0x90]
100cf0218:     	ldp	x28, x27, [sp, #0x80]
100cf021c:     	add	sp, sp, #0xe0
100cf0220:     	ret
100cf0224:     	ldr	x8, [x0, #0x8]
100cf0228:     	ldr	x8, [x8, #0x30]
100cf022c:     	blr	x8
100cf0230:     	ldr	x8, [x21]
100cf0234:     	subs	x8, x8, #0x1
100cf0238:     	str	x8, [x21]
100cf023c:     	b.ne	0x100cf00d0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb60>
100cf0240:     	b	0x100cf00c0 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xb50>
100cf0244:     	ldr	q0, [x20, #0x60]
100cf0248:     	str	q0, [sp, #0x40]
100cf024c:     	ldr	x8, [x20, #0x70]
100cf0250:     	str	x8, [sp, #0x50]
100cf0254:     	stp	xzr, xzr, [x20, #0x68]
100cf0258:     	stur	xzr, [x20, #0x60]
100cf025c:     	ldr	x8, [x25]
100cf0260:     	subs	x8, x8, #0x1
100cf0264:     	str	x8, [x25]
100cf0268:     	b.ne	0x100cefbd4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x664>
100cf026c:     	ldr	x8, [x25, #0x8]
100cf0270:     	ldr	x8, [x8, #0x30]
100cf0274:     	mov	x0, x25
100cf0278:     	blr	x8
100cf027c:     	b	0x100cefbd4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x664>
100cf0280:     	mov	w27, #0x31              ; =49
100cf0284:     	mov	x24, x26
100cf0288:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf028c:     	ldr	x19, [sp, #0x50]
100cf0290:     	cbnz	x19, 0x100cefc54 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x6e4>
100cf0294:     	b	0x100cefff4 <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0xa84>
100cf0298:     	str	xzr, [x20, #0x90]
100cf029c:     	mov	x0, x20
100cf02a0:     	bl	0x100cf058c <_SET_CURRENT_EXCEPTION_TYPE0>
100cf02a4:     	ldr	x8, [x20, #0x60]
100cf02a8:     	str	x8, [sp, #0x40]
100cf02ac:     	ldur	q0, [x20, #0x68]
100cf02b0:     	stur	q0, [sp, #0x48]
100cf02b4:     	stp	xzr, xzr, [x20, #0x60]
100cf02b8:     	stur	xzr, [x20, #0x70]
100cf02bc:     	mov	w27, #0x2d              ; =45
100cf02c0:     	b	0x100cefbdc <_impl_backend$services$outbound_http_transport$$$function__2__resolve_environment_ca_bundles+0x66c>
100cf02c4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf063c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context>:
100cf063c:     	stp	x28, x27, [sp, #-0x60]!
100cf0640:     	stp	x26, x25, [sp, #0x10]
100cf0644:     	stp	x24, x23, [sp, #0x20]
100cf0648:     	stp	x22, x21, [sp, #0x30]
100cf064c:     	stp	x20, x19, [sp, #0x40]
100cf0650:     	stp	x29, x30, [sp, #0x50]
100cf0654:     	add	x29, sp, #0x50
100cf0658:     	sub	sp, sp, #0x1a0
100cf065c:     	mov	x19, x0
100cf0660:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf0664:     	ldr	x8, [x8, #0x10]
100cf0668:     	ldr	x8, [x8]
100cf066c:     	stur	x8, [x29, #-0x60]
100cf0670:     	stp	xzr, xzr, [x29, #-0xc0]
100cf0674:     	stur	xzr, [x29, #-0xb0]
100cf0678:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf067c:     	ldr	x20, [x8, #0x7b8]
100cf0680:     	cbz	x20, 0x100cf06c0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x84>
100cf0684:     	ldr	x8, [x20]
100cf0688:     	cmp	x8, #0x2
100cf068c:     	b.lt	0x100cf069c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x60>
100cf0690:     	sub	x8, x8, #0x1
100cf0694:     	str	x8, [x20]
100cf0698:     	b	0x100cf06c0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x84>
100cf069c:     	ldr	x9, [x20, #0x10]
100cf06a0:     	cbz	x9, 0x100cf06e8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xac>
100cf06a4:     	subs	x8, x8, #0x1
100cf06a8:     	str	x8, [x20]
100cf06ac:     	b.ne	0x100cf06c0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x84>
100cf06b0:     	ldr	x8, [x20, #0x8]
100cf06b4:     	ldr	x8, [x8, #0x30]
100cf06b8:     	mov	x0, x20
100cf06bc:     	blr	x8
100cf06c0:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf06c4:     	add	x21, x21, #0x6e0
100cf06c8:     	ldr	x1, [x21]
100cf06cc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf06d0:     	ldr	x2, [x8, #0xd10]
100cf06d4:     	mov	x0, x19
100cf06d8:     	mov	w3, #0x48               ; =72
100cf06dc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf06e0:     	mov	x20, x0
100cf06e4:     	str	x0, [x21, #0xd8]
100cf06e8:     	ldr	x9, [x19, #0x38]
100cf06ec:     	add	x10, x20, #0x58
100cf06f0:     	ldr	x8, [x9, #0x8]
100cf06f4:     	str	x8, [x20, #0x88]
100cf06f8:     	str	x10, [x9, #0x8]
100cf06fc:     	cbz	x8, 0x100cf0748 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10c>
100cf0700:     	ldrb	w9, [x8, #0x45]
100cf0704:     	cmp	w9, #0x1
100cf0708:     	b.eq	0x100cf0728 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xec>
100cf070c:     	ldr	x9, [x8, #0x38]
100cf0710:     	ldr	x10, [x8, #0x20]
100cf0714:     	ldrsw	x11, [x10, #0xa8]
100cf0718:     	add	x10, x10, x11, lsl #1
100cf071c:     	add	x10, x10, #0xb8
100cf0720:     	cmp	x9, x10
100cf0724:     	b.lo	0x100cf0748 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10c>
100cf0728:     	ldr	x9, [x20, #0x80]
100cf072c:     	cbz	x9, 0x100cf0748 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10c>
100cf0730:     	ldr	x8, [x8, #0x28]
100cf0734:     	str	x8, [x9, #0x10]
100cf0738:     	cbz	x8, 0x100cf0748 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10c>
100cf073c:     	ldr	x9, [x8]
100cf0740:     	add	x9, x9, #0x1
100cf0744:     	str	x9, [x8]
100cf0748:     	str	wzr, [x20, #0x40]
100cf074c:     	ldr	x8, [x20]
100cf0750:     	add	x8, x8, #0x1
100cf0754:     	str	x8, [x20]
100cf0758:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf075c:     	cbz	x0, 0x100cf0f98 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x95c>
100cf0760:     	mov	x1, x0
100cf0764:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0768:     	ldr	x2, [x8, #0x948]
100cf076c:     	mov	x0, x19
100cf0770:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf0774:     	cbz	x0, 0x100cf093c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x300>
100cf0778:     	mov	x22, x0
100cf077c:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf0780:     	cbz	x0, 0x100cf0fb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x974>
100cf0784:     	mov	x1, x0
100cf0788:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf078c:     	ldr	x2, [x8, #0x950]
100cf0790:     	mov	x0, x19
100cf0794:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf0798:     	cbz	x0, 0x100cf08a4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x268>
100cf079c:     	mov	x23, x0
100cf07a0:     	mov	w8, #0x36               ; =54
100cf07a4:     	str	w8, [x20, #0x28]
100cf07a8:     	mov	x0, x19
100cf07ac:     	mov	x1, x22
100cf07b0:     	mov	x2, x23
100cf07b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf07b8:     	ldr	x8, [x22]
100cf07bc:     	subs	x8, x8, #0x1
100cf07c0:     	str	x8, [x22]
100cf07c4:     	str	x0, [sp, #0x68]
100cf07c8:     	b.eq	0x100cf0900 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c4>
100cf07cc:     	ldr	x8, [x23]
100cf07d0:     	subs	x8, x8, #0x1
100cf07d4:     	str	x8, [x23]
100cf07d8:     	b.eq	0x100cf0924 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2e8>
100cf07dc:     	cbz	x0, 0x100cf093c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x300>
100cf07e0:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf07e4:     	cbz	x0, 0x100cf0fd8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x99c>
100cf07e8:     	mov	x1, x0
100cf07ec:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf07f0:     	ldr	x2, [x8, #0x958]
100cf07f4:     	mov	x0, x19
100cf07f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf07fc:     	cbz	x0, 0x100cf098c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x350>
100cf0800:     	mov	x22, x0
100cf0804:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0808:     	ldr	x2, [x8, #0x960]
100cf080c:     	mov	x0, x19
100cf0810:     	ldr	x1, [sp, #0x68]
100cf0814:     	mov	x3, x22
100cf0818:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf081c:     	mov	x23, x0
100cf0820:     	ldr	x8, [x22]
100cf0824:     	subs	x8, x8, #0x1
100cf0828:     	str	x8, [x22]
100cf082c:     	b.eq	0x100cf0978 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x33c>
100cf0830:     	tbz	w23, #0x0, 0x100cf098c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x350>
100cf0834:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0838:     	ldr	x2, [x8, #0x968]
100cf083c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf0840:     	ldr	x22, [x22, #0x3a0]
100cf0844:     	mov	x0, x19
100cf0848:     	ldr	x1, [sp, #0x68]
100cf084c:     	mov	x3, x22
100cf0850:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf0854:     	tbz	w0, #0x0, 0x100cf0d28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x6ec>
100cf0858:     	adrp	x28, 0x1025d1000 <_global_constants+0x88>
100cf085c:     	ldr	x0, [x28, #0xd18]
100cf0860:     	ldr	x23, [x0, #0x20]
100cf0864:     	ldrb	w8, [x23, #0xa]
100cf0868:     	cbz	w8, 0x100cf100c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x9d0>
100cf086c:     	ldr	w8, [x23, #0xc]
100cf0870:     	cbnz	w8, 0x100cf0888 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x24c>
100cf0874:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf0878:     	ldr	w8, [x9, #0xf50]
100cf087c:     	add	w10, w8, #0x1
100cf0880:     	str	w10, [x9, #0xf50]
100cf0884:     	str	w8, [x23, #0xc]
100cf0888:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf088c:     	ldr	w10, [x9, #0xf58]
100cf0890:     	cmp	w8, w10
100cf0894:     	b.ne	0x100cf0d64 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x728>
100cf0898:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf089c:     	ldr	x0, [x8, #0x7c8]
100cf08a0:     	b	0x100cf0d84 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x748>
100cf08a4:     	ldr	q0, [x19, #0x60]
100cf08a8:     	stur	q0, [x29, #-0xc0]
100cf08ac:     	ldr	x8, [x19, #0x70]
100cf08b0:     	stur	x8, [x29, #-0xb0]
100cf08b4:     	stp	xzr, xzr, [x19, #0x68]
100cf08b8:     	str	xzr, [x19, #0x60]
100cf08bc:     	ldr	x8, [x22]
100cf08c0:     	subs	x8, x8, #0x1
100cf08c4:     	str	x8, [x22]
100cf08c8:     	b.ne	0x100cf08dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a0>
100cf08cc:     	ldr	x8, [x22, #0x8]
100cf08d0:     	ldr	x8, [x8, #0x30]
100cf08d4:     	mov	x0, x22
100cf08d8:     	blr	x8
100cf08dc:     	stp	xzr, xzr, [sp, #0x60]
100cf08e0:     	mov	x28, #0x0               ; =0
100cf08e4:     	mov	x26, #0x0               ; =0
100cf08e8:     	mov	x27, #0x0               ; =0
100cf08ec:     	mov	x25, #0x0               ; =0
100cf08f0:     	mov	x24, #0x0               ; =0
100cf08f4:     	mov	x9, #0x0                ; =0
100cf08f8:     	mov	w22, #0x36              ; =54
100cf08fc:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf0900:     	ldr	x8, [x22, #0x8]
100cf0904:     	ldr	x8, [x8, #0x30]
100cf0908:     	mov	x0, x22
100cf090c:     	blr	x8
100cf0910:     	ldr	x0, [sp, #0x68]
100cf0914:     	ldr	x8, [x23]
100cf0918:     	subs	x8, x8, #0x1
100cf091c:     	str	x8, [x23]
100cf0920:     	b.ne	0x100cf07dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a0>
100cf0924:     	ldr	x8, [x23, #0x8]
100cf0928:     	ldr	x8, [x8, #0x30]
100cf092c:     	mov	x0, x23
100cf0930:     	blr	x8
100cf0934:     	ldr	x0, [sp, #0x68]
100cf0938:     	cbnz	x0, 0x100cf07e0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a4>
100cf093c:     	stp	xzr, xzr, [sp, #0x60]
100cf0940:     	mov	x28, #0x0               ; =0
100cf0944:     	mov	x26, #0x0               ; =0
100cf0948:     	mov	x27, #0x0               ; =0
100cf094c:     	mov	x25, #0x0               ; =0
100cf0950:     	mov	x24, #0x0               ; =0
100cf0954:     	mov	x9, #0x0                ; =0
100cf0958:     	ldr	q0, [x19, #0x60]
100cf095c:     	stur	q0, [x29, #-0xc0]
100cf0960:     	ldr	x8, [x19, #0x70]
100cf0964:     	stur	x8, [x29, #-0xb0]
100cf0968:     	stp	xzr, xzr, [x19, #0x68]
100cf096c:     	str	xzr, [x19, #0x60]
100cf0970:     	mov	w22, #0x36              ; =54
100cf0974:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf0978:     	ldr	x8, [x22, #0x8]
100cf097c:     	ldr	x8, [x8, #0x30]
100cf0980:     	mov	x0, x22
100cf0984:     	blr	x8
100cf0988:     	tbnz	w23, #0x0, 0x100cf0834 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f8>
100cf098c:     	mov	x28, #0x0               ; =0
100cf0990:     	mov	x26, #0x0               ; =0
100cf0994:     	mov	x27, #0x0               ; =0
100cf0998:     	mov	x25, #0x0               ; =0
100cf099c:     	mov	x24, #0x0               ; =0
100cf09a0:     	mov	x9, #0x0                ; =0
100cf09a4:     	str	xzr, [sp, #0x60]
100cf09a8:     	ldr	q0, [x19, #0x60]
100cf09ac:     	stur	q0, [x29, #-0xc0]
100cf09b0:     	ldr	x8, [x19, #0x70]
100cf09b4:     	stur	x8, [x29, #-0xb0]
100cf09b8:     	stp	xzr, xzr, [x19, #0x68]
100cf09bc:     	str	xzr, [x19, #0x60]
100cf09c0:     	mov	w22, #0x37              ; =55
100cf09c4:     	ldur	x23, [x29, #-0xb0]
100cf09c8:     	cbz	x23, 0x100cf0a04 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x3c8>
100cf09cc:     	ldr	x8, [x23, #0x18]
100cf09d0:     	cmp	x8, x20
100cf09d4:     	b.eq	0x100cf0a4c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x410>
100cf09d8:     	mov	x21, x9
100cf09dc:     	mov	x0, x20
100cf09e0:     	mov	x1, x22
100cf09e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf09e8:     	str	x23, [x0, #0x10]
100cf09ec:     	ldr	x8, [x23]
100cf09f0:     	add	x8, x8, #0x1
100cf09f4:     	str	x8, [x23]
100cf09f8:     	ldur	x8, [x29, #-0xb0]
100cf09fc:     	cbnz	x8, 0x100cf0a1c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x3e0>
100cf0a00:     	b	0x100cf0a44 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x408>
100cf0a04:     	mov	x21, x9
100cf0a08:     	mov	x0, x20
100cf0a0c:     	mov	x1, x22
100cf0a10:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf0a14:     	ldur	x8, [x29, #-0xb0]
100cf0a18:     	cbz	x8, 0x100cf0a44 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x408>
100cf0a1c:     	ldr	x9, [x8]
100cf0a20:     	subs	x9, x9, #0x1
100cf0a24:     	str	x9, [x8]
100cf0a28:     	b.ne	0x100cf0a44 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x408>
100cf0a2c:     	ldr	x9, [x8, #0x8]
100cf0a30:     	ldr	x9, [x9, #0x30]
100cf0a34:     	mov	x22, x0
100cf0a38:     	mov	x0, x8
100cf0a3c:     	blr	x9
100cf0a40:     	mov	x0, x22
100cf0a44:     	stur	x0, [x29, #-0xb0]
100cf0a48:     	mov	x9, x21
100cf0a4c:     	stp	x26, x28, [sp, #0x38]
100cf0a50:     	stp	x25, x27, [sp, #0x28]
100cf0a54:     	stp	x24, xzr, [sp, #0x18]
100cf0a58:     	mov	x21, x9
100cf0a5c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf0a60:     	add	x1, x1, #0xba9
100cf0a64:     	ldp	x23, x8, [sp, #0x60]
100cf0a68:     	stp	x23, x9, [sp, #0x8]
100cf0a6c:     	str	x8, [sp]
100cf0a70:     	mov	x0, x20
100cf0a74:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf0a78:     	adrp	x22, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0a7c:     	ldr	x0, [x22, #0x7b8]
100cf0a80:     	cmp	x20, x0
100cf0a84:     	b.ne	0x100cf0aa8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x46c>
100cf0a88:     	ldr	x8, [x0]
100cf0a8c:     	subs	x8, x8, #0x1
100cf0a90:     	str	x8, [x0]
100cf0a94:     	b.ne	0x100cf0aa4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x468>
100cf0a98:     	ldr	x8, [x0, #0x8]
100cf0a9c:     	ldr	x8, [x8, #0x30]
100cf0aa0:     	blr	x8
100cf0aa4:     	str	xzr, [x22, #0x7b8]
100cf0aa8:     	ldr	x8, [x19, #0x38]
100cf0aac:     	ldr	x9, [x8, #0x8]
100cf0ab0:     	ldp	x20, x9, [x9, #0x28]
100cf0ab4:     	str	x9, [x8, #0x8]
100cf0ab8:     	mov	w8, #-0x1               ; =-1
100cf0abc:     	str	w8, [x20, #0x40]
100cf0ac0:     	ldr	x0, [x20, #0x10]
100cf0ac4:     	cbz	x0, 0x100cf0adc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x4a0>
100cf0ac8:     	str	xzr, [x20, #0x10]
100cf0acc:     	ldr	x8, [x0]
100cf0ad0:     	subs	x8, x8, #0x1
100cf0ad4:     	str	x8, [x0]
100cf0ad8:     	b.eq	0x100cf0d08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x6cc>
100cf0adc:     	ldr	x8, [x20]
100cf0ae0:     	subs	x8, x8, #0x1
100cf0ae4:     	str	x8, [x20]
100cf0ae8:     	b.ne	0x100cf0afc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x4c0>
100cf0aec:     	ldr	x8, [x20, #0x8]
100cf0af0:     	ldr	x8, [x8, #0x30]
100cf0af4:     	mov	x0, x20
100cf0af8:     	blr	x8
100cf0afc:     	str	xzr, [x20, #0x88]
100cf0b00:     	ldur	q0, [x29, #-0xc0]
100cf0b04:     	str	q0, [sp, #0x70]
100cf0b08:     	ldur	x8, [x29, #-0xb0]
100cf0b0c:     	str	x8, [sp, #0x80]
100cf0b10:     	stp	xzr, xzr, [x29, #-0xc0]
100cf0b14:     	stur	xzr, [x29, #-0xb0]
100cf0b18:     	ldr	x0, [sp, #0x68]
100cf0b1c:     	cbz	x0, 0x100cf0b3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x500>
100cf0b20:     	ldr	x8, [x0]
100cf0b24:     	subs	x8, x8, #0x1
100cf0b28:     	str	x8, [x0]
100cf0b2c:     	b.ne	0x100cf0b3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x500>
100cf0b30:     	ldr	x8, [x0, #0x8]
100cf0b34:     	ldr	x8, [x8, #0x30]
100cf0b38:     	blr	x8
100cf0b3c:     	cbz	x23, 0x100cf0b60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x524>
100cf0b40:     	ldr	x8, [x23]
100cf0b44:     	subs	x8, x8, #0x1
100cf0b48:     	str	x8, [x23]
100cf0b4c:     	b.ne	0x100cf0b60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x524>
100cf0b50:     	ldr	x8, [x23, #0x8]
100cf0b54:     	ldr	x8, [x8, #0x30]
100cf0b58:     	mov	x0, x23
100cf0b5c:     	blr	x8
100cf0b60:     	cbz	x21, 0x100cf0b84 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x548>
100cf0b64:     	ldr	x8, [x21]
100cf0b68:     	subs	x8, x8, #0x1
100cf0b6c:     	str	x8, [x21]
100cf0b70:     	b.ne	0x100cf0b84 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x548>
100cf0b74:     	ldr	x8, [x21, #0x8]
100cf0b78:     	ldr	x8, [x8, #0x30]
100cf0b7c:     	mov	x0, x21
100cf0b80:     	blr	x8
100cf0b84:     	cbz	x24, 0x100cf0ba8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x56c>
100cf0b88:     	ldr	x8, [x24]
100cf0b8c:     	subs	x8, x8, #0x1
100cf0b90:     	str	x8, [x24]
100cf0b94:     	b.ne	0x100cf0ba8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x56c>
100cf0b98:     	ldr	x8, [x24, #0x8]
100cf0b9c:     	ldr	x8, [x8, #0x30]
100cf0ba0:     	mov	x0, x24
100cf0ba4:     	blr	x8
100cf0ba8:     	cbz	x25, 0x100cf0bcc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x590>
100cf0bac:     	ldr	x8, [x25]
100cf0bb0:     	subs	x8, x8, #0x1
100cf0bb4:     	str	x8, [x25]
100cf0bb8:     	b.ne	0x100cf0bcc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x590>
100cf0bbc:     	ldr	x8, [x25, #0x8]
100cf0bc0:     	ldr	x8, [x8, #0x30]
100cf0bc4:     	mov	x0, x25
100cf0bc8:     	blr	x8
100cf0bcc:     	cbz	x27, 0x100cf0bf0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5b4>
100cf0bd0:     	ldr	x8, [x27]
100cf0bd4:     	subs	x8, x8, #0x1
100cf0bd8:     	str	x8, [x27]
100cf0bdc:     	b.ne	0x100cf0bf0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5b4>
100cf0be0:     	ldr	x8, [x27, #0x8]
100cf0be4:     	ldr	x8, [x8, #0x30]
100cf0be8:     	mov	x0, x27
100cf0bec:     	blr	x8
100cf0bf0:     	cbz	x26, 0x100cf0c14 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5d8>
100cf0bf4:     	ldr	x8, [x26]
100cf0bf8:     	subs	x8, x8, #0x1
100cf0bfc:     	str	x8, [x26]
100cf0c00:     	b.ne	0x100cf0c14 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5d8>
100cf0c04:     	ldr	x8, [x26, #0x8]
100cf0c08:     	ldr	x8, [x8, #0x30]
100cf0c0c:     	mov	x0, x26
100cf0c10:     	blr	x8
100cf0c14:     	cbz	x28, 0x100cf0c38 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5fc>
100cf0c18:     	ldr	x8, [x28]
100cf0c1c:     	subs	x8, x8, #0x1
100cf0c20:     	str	x8, [x28]
100cf0c24:     	b.ne	0x100cf0c38 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x5fc>
100cf0c28:     	ldr	x8, [x28, #0x8]
100cf0c2c:     	ldr	x8, [x8, #0x30]
100cf0c30:     	mov	x0, x28
100cf0c34:     	blr	x8
100cf0c38:     	ldr	q0, [sp, #0x70]
100cf0c3c:     	stur	q0, [x29, #-0xc0]
100cf0c40:     	ldr	x8, [sp, #0x80]
100cf0c44:     	stur	x8, [x29, #-0xb0]
100cf0c48:     	ldp	x0, x20, [x19, #0x60]
100cf0c4c:     	ldr	x28, [x19, #0x70]
100cf0c50:     	ldur	q0, [x29, #-0xc0]
100cf0c54:     	str	q0, [x19, #0x60]
100cf0c58:     	str	x8, [x19, #0x70]
100cf0c5c:     	cbz	x0, 0x100cf0c7c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x640>
100cf0c60:     	ldr	x8, [x0]
100cf0c64:     	subs	x8, x8, #0x1
100cf0c68:     	str	x8, [x0]
100cf0c6c:     	b.ne	0x100cf0c7c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x640>
100cf0c70:     	ldr	x8, [x0, #0x8]
100cf0c74:     	ldr	x8, [x8, #0x30]
100cf0c78:     	blr	x8
100cf0c7c:     	cbz	x20, 0x100cf0ca0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x664>
100cf0c80:     	ldr	x8, [x20]
100cf0c84:     	subs	x8, x8, #0x1
100cf0c88:     	str	x8, [x20]
100cf0c8c:     	b.ne	0x100cf0ca0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x664>
100cf0c90:     	ldr	x8, [x20, #0x8]
100cf0c94:     	ldr	x8, [x8, #0x30]
100cf0c98:     	mov	x0, x20
100cf0c9c:     	blr	x8
100cf0ca0:     	mov	x0, #0x0                ; =0
100cf0ca4:     	cbz	x28, 0x100cf0cd0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x694>
100cf0ca8:     	ldr	x8, [x28]
100cf0cac:     	subs	x8, x8, #0x1
100cf0cb0:     	str	x8, [x28]
100cf0cb4:     	b.ne	0x100cf0cd0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x694>
100cf0cb8:     	ldr	x8, [x28, #0x8]
100cf0cbc:     	ldr	x8, [x8, #0x30]
100cf0cc0:     	mov	x19, x0
100cf0cc4:     	mov	x0, x28
100cf0cc8:     	blr	x8
100cf0ccc:     	mov	x0, x19
100cf0cd0:     	ldur	x8, [x29, #-0x60]
100cf0cd4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf0cd8:     	ldr	x9, [x9, #0x10]
100cf0cdc:     	ldr	x9, [x9]
100cf0ce0:     	cmp	x9, x8
100cf0ce4:     	b.ne	0x100cf2790 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2154>
100cf0ce8:     	add	sp, sp, #0x1a0
100cf0cec:     	ldp	x29, x30, [sp, #0x50]
100cf0cf0:     	ldp	x20, x19, [sp, #0x40]
100cf0cf4:     	ldp	x22, x21, [sp, #0x30]
100cf0cf8:     	ldp	x24, x23, [sp, #0x20]
100cf0cfc:     	ldp	x26, x25, [sp, #0x10]
100cf0d00:     	ldp	x28, x27, [sp], #0x60
100cf0d04:     	ret
100cf0d08:     	ldr	x8, [x0, #0x8]
100cf0d0c:     	ldr	x8, [x8, #0x30]
100cf0d10:     	blr	x8
100cf0d14:     	ldr	x8, [x20]
100cf0d18:     	subs	x8, x8, #0x1
100cf0d1c:     	str	x8, [x20]
100cf0d20:     	b.ne	0x100cf0afc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x4c0>
100cf0d24:     	b	0x100cf0aec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x4b0>
100cf0d28:     	mov	x28, #0x0               ; =0
100cf0d2c:     	mov	x26, #0x0               ; =0
100cf0d30:     	mov	x27, #0x0               ; =0
100cf0d34:     	mov	x25, #0x0               ; =0
100cf0d38:     	mov	x24, #0x0               ; =0
100cf0d3c:     	mov	x9, #0x0                ; =0
100cf0d40:     	str	xzr, [sp, #0x60]
100cf0d44:     	ldr	q0, [x19, #0x60]
100cf0d48:     	stur	q0, [x29, #-0xc0]
100cf0d4c:     	ldr	x8, [x19, #0x70]
100cf0d50:     	stur	x8, [x29, #-0xb0]
100cf0d54:     	stp	xzr, xzr, [x19, #0x68]
100cf0d58:     	str	xzr, [x19, #0x60]
100cf0d5c:     	mov	w22, #0x38              ; =56
100cf0d60:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf0d64:     	str	w8, [x9, #0xf58]
100cf0d68:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0d6c:     	add	x24, x24, #0x7c8
100cf0d70:     	ldr	x1, [x24, #0x1a8]
100cf0d74:     	ldr	x2, [x1, #0x18]
100cf0d78:     	mov	x0, x23
100cf0d7c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf0d80:     	str	x0, [x24]
100cf0d84:     	tbnz	x0, #0x3f, 0x100cf104c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa10>
100cf0d88:     	ldrb	w8, [x23, #0x9]
100cf0d8c:     	mov	w9, #0x1                ; =1
100cf0d90:     	lsl	x8, x9, x8
100cf0d94:     	add	x8, x23, x8
100cf0d98:     	add	x24, x8, #0x20
100cf0d9c:     	add	x8, x24, x0, lsl #4
100cf0da0:     	ldr	x1, [x8, #0x8]
100cf0da4:     	cbz	x1, 0x100cf1020 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x9e4>
100cf0da8:     	mov	w8, #0x39               ; =57
100cf0dac:     	str	w8, [x20, #0x28]
100cf0db0:     	mov	x0, x19
100cf0db4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf0db8:     	cbz	x0, 0x100cf0e08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x7cc>
100cf0dbc:     	str	x0, [sp, #0x60]
100cf0dc0:     	ldr	x0, [x28, #0xd18]
100cf0dc4:     	ldr	x23, [x0, #0x20]
100cf0dc8:     	ldrb	w8, [x23, #0xa]
100cf0dcc:     	cbz	w8, 0x100cf1088 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa4c>
100cf0dd0:     	ldr	w8, [x23, #0xc]
100cf0dd4:     	cbnz	w8, 0x100cf0dec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x7b0>
100cf0dd8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf0ddc:     	ldr	w8, [x9, #0xf50]
100cf0de0:     	add	w10, w8, #0x1
100cf0de4:     	str	w10, [x9, #0xf50]
100cf0de8:     	str	w8, [x23, #0xc]
100cf0dec:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf0df0:     	ldr	w10, [x9, #0xf5c]
100cf0df4:     	cmp	w8, w10
100cf0df8:     	b.ne	0x100cf0e44 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x808>
100cf0dfc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0e00:     	ldr	x0, [x8, #0x7d0]
100cf0e04:     	b	0x100cf0e64 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x828>
100cf0e08:     	mov	x28, #0x0               ; =0
100cf0e0c:     	mov	x26, #0x0               ; =0
100cf0e10:     	mov	x27, #0x0               ; =0
100cf0e14:     	mov	x25, #0x0               ; =0
100cf0e18:     	mov	x24, #0x0               ; =0
100cf0e1c:     	mov	x9, #0x0                ; =0
100cf0e20:     	str	xzr, [sp, #0x60]
100cf0e24:     	ldr	q0, [x19, #0x60]
100cf0e28:     	stur	q0, [x29, #-0xc0]
100cf0e2c:     	ldr	x8, [x19, #0x70]
100cf0e30:     	stur	x8, [x29, #-0xb0]
100cf0e34:     	stp	xzr, xzr, [x19, #0x68]
100cf0e38:     	str	xzr, [x19, #0x60]
100cf0e3c:     	mov	w22, #0x39              ; =57
100cf0e40:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf0e44:     	str	w8, [x9, #0xf5c]
100cf0e48:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0e4c:     	add	x24, x24, #0x7d0
100cf0e50:     	ldr	x1, [x24, #0x1a8]
100cf0e54:     	ldr	x2, [x1, #0x18]
100cf0e58:     	mov	x0, x23
100cf0e5c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf0e60:     	str	x0, [x24]
100cf0e64:     	tbnz	x0, #0x3f, 0x100cf10c8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa8c>
100cf0e68:     	ldrb	w8, [x23, #0x9]
100cf0e6c:     	mov	w9, #0x1                ; =1
100cf0e70:     	lsl	x8, x9, x8
100cf0e74:     	add	x8, x23, x8
100cf0e78:     	add	x24, x8, #0x20
100cf0e7c:     	add	x8, x24, x0, lsl #4
100cf0e80:     	ldr	x1, [x8, #0x8]
100cf0e84:     	cbz	x1, 0x100cf109c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa60>
100cf0e88:     	mov	w8, #0x3a               ; =58
100cf0e8c:     	str	w8, [x20, #0x28]
100cf0e90:     	mov	x0, x19
100cf0e94:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf0e98:     	cbz	x0, 0x100cf0ef0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x8b4>
100cf0e9c:     	str	x0, [sp, #0x58]
100cf0ea0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0ea4:     	ldr	x25, [x8, #0x980]
100cf0ea8:     	ldr	x0, [x28, #0xd18]
100cf0eac:     	ldr	x24, [x0, #0x20]
100cf0eb0:     	ldrb	w8, [x24, #0xa]
100cf0eb4:     	cbz	w8, 0x100cf1104 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xac8>
100cf0eb8:     	ldr	w8, [x24, #0xc]
100cf0ebc:     	cbnz	w8, 0x100cf0ed4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x898>
100cf0ec0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf0ec4:     	ldr	w8, [x9, #0xf50]
100cf0ec8:     	add	w10, w8, #0x1
100cf0ecc:     	str	w10, [x9, #0xf50]
100cf0ed0:     	str	w8, [x24, #0xc]
100cf0ed4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf0ed8:     	ldr	w10, [x9, #0xf60]
100cf0edc:     	cmp	w8, w10
100cf0ee0:     	b.ne	0x100cf0f28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x8ec>
100cf0ee4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0ee8:     	ldr	x0, [x8, #0x7d8]
100cf0eec:     	b	0x100cf0f48 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x90c>
100cf0ef0:     	mov	x28, #0x0               ; =0
100cf0ef4:     	mov	x26, #0x0               ; =0
100cf0ef8:     	mov	x27, #0x0               ; =0
100cf0efc:     	mov	x25, #0x0               ; =0
100cf0f00:     	mov	x24, #0x0               ; =0
100cf0f04:     	mov	x9, #0x0                ; =0
100cf0f08:     	ldr	q0, [x19, #0x60]
100cf0f0c:     	stur	q0, [x29, #-0xc0]
100cf0f10:     	ldr	x8, [x19, #0x70]
100cf0f14:     	stur	x8, [x29, #-0xb0]
100cf0f18:     	stp	xzr, xzr, [x19, #0x68]
100cf0f1c:     	str	xzr, [x19, #0x60]
100cf0f20:     	mov	w22, #0x3a              ; =58
100cf0f24:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf0f28:     	str	w8, [x9, #0xf60]
100cf0f2c:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0f30:     	add	x23, x23, #0x7d8
100cf0f34:     	ldr	x1, [x23, #0x1b0]
100cf0f38:     	ldr	x2, [x1, #0x18]
100cf0f3c:     	mov	x0, x24
100cf0f40:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf0f44:     	str	x0, [x23]
100cf0f48:     	tbnz	x0, #0x3f, 0x100cf1118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xadc>
100cf0f4c:     	ldrb	w8, [x24, #0x9]
100cf0f50:     	mov	w9, #0x1                ; =1
100cf0f54:     	lsl	x8, x9, x8
100cf0f58:     	add	x8, x24, x8
100cf0f5c:     	add	x27, x8, #0x20
100cf0f60:     	add	x8, x27, x0, lsl #4
100cf0f64:     	ldr	x26, [x8, #0x8]
100cf0f68:     	cbnz	x26, 0x100cf1138 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xafc>
100cf0f6c:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0f70:     	add	x23, x23, #0x7d8
100cf0f74:     	ldr	x1, [x23, #0x1b0]
100cf0f78:     	ldr	x2, [x1, #0x18]
100cf0f7c:     	mov	x0, x24
100cf0f80:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf0f84:     	str	x0, [x23]
100cf0f88:     	tbnz	x0, #0x3f, 0x100cf1118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xadc>
100cf0f8c:     	add	x8, x27, x0, lsl #4
100cf0f90:     	ldr	x26, [x8, #0x8]
100cf0f94:     	b	0x100cf1114 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xad8>
100cf0f98:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0f9c:     	ldr	x2, [x8, #0x940]
100cf0fa0:     	sub	x1, x29, #0xc0
100cf0fa4:     	mov	x0, x19
100cf0fa8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf0fac:     	b	0x100cf08dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a0>
100cf0fb0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0fb4:     	ldr	x2, [x8, #0x940]
100cf0fb8:     	sub	x1, x29, #0xc0
100cf0fbc:     	mov	x0, x19
100cf0fc0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf0fc4:     	ldr	x8, [x22]
100cf0fc8:     	subs	x8, x8, #0x1
100cf0fcc:     	str	x8, [x22]
100cf0fd0:     	b.ne	0x100cf08dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a0>
100cf0fd4:     	b	0x100cf08cc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x290>
100cf0fd8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf0fdc:     	ldr	x2, [x8, #0x940]
100cf0fe0:     	sub	x1, x29, #0xc0
100cf0fe4:     	mov	x0, x19
100cf0fe8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf0fec:     	mov	x28, #0x0               ; =0
100cf0ff0:     	mov	x26, #0x0               ; =0
100cf0ff4:     	mov	x27, #0x0               ; =0
100cf0ff8:     	mov	x25, #0x0               ; =0
100cf0ffc:     	mov	x24, #0x0               ; =0
100cf1000:     	mov	x9, #0x0                ; =0
100cf1004:     	str	xzr, [sp, #0x60]
100cf1008:     	b	0x100cf09c0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x384>
100cf100c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1010:     	ldr	x1, [x8, #0x970]
100cf1014:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf1018:     	mov	x1, x0
100cf101c:     	b	0x100cf1048 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa0c>
100cf1020:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1024:     	add	x25, x25, #0x7c8
100cf1028:     	ldr	x1, [x25, #0x1a8]
100cf102c:     	ldr	x2, [x1, #0x18]
100cf1030:     	mov	x0, x23
100cf1034:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf1038:     	str	x0, [x25]
100cf103c:     	tbnz	x0, #0x3f, 0x100cf104c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa10>
100cf1040:     	add	x8, x24, x0, lsl #4
100cf1044:     	ldr	x1, [x8, #0x8]
100cf1048:     	cbnz	x1, 0x100cf0da8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x76c>
100cf104c:     	sub	x1, x29, #0xc0
100cf1050:     	sub	x2, x29, #0xe0
100cf1054:     	mov	x0, x19
100cf1058:     	bl	0x1024bcae4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1>
100cf105c:     	tbz	w0, #0x0, 0x100cf1080 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa44>
100cf1060:     	mov	x28, #0x0               ; =0
100cf1064:     	mov	x26, #0x0               ; =0
100cf1068:     	mov	x27, #0x0               ; =0
100cf106c:     	mov	x25, #0x0               ; =0
100cf1070:     	mov	x24, #0x0               ; =0
100cf1074:     	mov	x9, #0x0                ; =0
100cf1078:     	str	xzr, [sp, #0x60]
100cf107c:     	b	0x100cf0e3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x800>
100cf1080:     	ldur	x1, [x29, #-0xe0]
100cf1084:     	b	0x100cf0da8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x76c>
100cf1088:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf108c:     	ldr	x1, [x8, #0x978]
100cf1090:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf1094:     	mov	x1, x0
100cf1098:     	b	0x100cf10c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa88>
100cf109c:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf10a0:     	add	x25, x25, #0x7d0
100cf10a4:     	ldr	x1, [x25, #0x1a8]
100cf10a8:     	ldr	x2, [x1, #0x18]
100cf10ac:     	mov	x0, x23
100cf10b0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf10b4:     	str	x0, [x25]
100cf10b8:     	tbnz	x0, #0x3f, 0x100cf10c8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xa8c>
100cf10bc:     	add	x8, x24, x0, lsl #4
100cf10c0:     	ldr	x1, [x8, #0x8]
100cf10c4:     	cbnz	x1, 0x100cf0e88 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x84c>
100cf10c8:     	sub	x1, x29, #0xc0
100cf10cc:     	sub	x2, x29, #0xe0
100cf10d0:     	mov	x0, x19
100cf10d4:     	bl	0x1024bcb70 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2>
100cf10d8:     	tbz	w0, #0x0, 0x100cf10fc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xac0>
100cf10dc:     	mov	x28, #0x0               ; =0
100cf10e0:     	mov	x26, #0x0               ; =0
100cf10e4:     	mov	x27, #0x0               ; =0
100cf10e8:     	mov	x25, #0x0               ; =0
100cf10ec:     	mov	x24, #0x0               ; =0
100cf10f0:     	mov	x9, #0x0                ; =0
100cf10f4:     	mov	w22, #0x3a              ; =58
100cf10f8:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf10fc:     	ldur	x1, [x29, #-0xe0]
100cf1100:     	b	0x100cf0e88 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x84c>
100cf1104:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1108:     	ldr	x1, [x8, #0x988]
100cf110c:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf1110:     	mov	x26, x0
100cf1114:     	cbnz	x26, 0x100cf1138 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xafc>
100cf1118:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf111c:     	add	x8, x8, #0x390
100cf1120:     	ldr	x0, [x8]
100cf1124:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1128:     	ldr	x1, [x23, #0x988]
100cf112c:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf1130:     	mov	x26, x0
100cf1134:     	cbz	x0, 0x100cf24e8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1eac>
100cf1138:     	mov	w0, #0xb                ; =11
100cf113c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100cf1140:     	mov	x24, x0
100cf1144:     	mov	x1, x25
100cf1148:     	mov	x2, x26
100cf114c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1150:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1154:     	add	x23, x23, #0x990
100cf1158:     	ldr	x1, [x23]
100cf115c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1160:     	ldr	x25, [x25, #0x380]
100cf1164:     	mov	x0, x24
100cf1168:     	mov	x2, x25
100cf116c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1170:     	ldr	x26, [x23, #0x8]
100cf1174:     	bl	0x100cef44c <_module_var_accessor_backend$services$outbound_http_transport$certifi>
100cf1178:     	cbz	x0, 0x100cf2514 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1ed8>
100cf117c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1180:     	ldr	x21, [x21, #0x388]
100cf1184:     	cmp	x0, x21
100cf1188:     	csel	x2, x25, x22, eq
100cf118c:     	mov	x0, x24
100cf1190:     	mov	x1, x26
100cf1194:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1198:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf119c:     	add	x23, x23, #0x9a0
100cf11a0:     	ldr	x1, [x23]
100cf11a4:     	mov	x0, x24
100cf11a8:     	mov	x2, x25
100cf11ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf11b0:     	ldr	x1, [x23, #0x8]
100cf11b4:     	ldr	x0, [sp, #0x58]
100cf11b8:     	cmp	x0, x22
100cf11bc:     	b.eq	0x100cf11f4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbb8>
100cf11c0:     	cmp	x0, x25
100cf11c4:     	b.eq	0x100cf1244 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc08>
100cf11c8:     	cmp	x0, x21
100cf11cc:     	b.eq	0x100cf1244 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc08>
100cf11d0:     	ldr	x8, [x0, #0x8]
100cf11d4:     	ldr	x9, [x8, #0x60]
100cf11d8:     	cbz	x9, 0x100cf11fc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbc0>
100cf11dc:     	ldr	x9, [x9, #0x48]
100cf11e0:     	cbz	x9, 0x100cf11fc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbc0>
100cf11e4:     	mov	x25, x1
100cf11e8:     	blr	x9
100cf11ec:     	sxtw	x0, w0
100cf11f0:     	b	0x100cf1230 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbf4>
100cf11f4:     	mov	x25, x22
100cf11f8:     	b	0x100cf1244 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc08>
100cf11fc:     	ldr	x9, [x8, #0x70]
100cf1200:     	cbz	x9, 0x100cf1218 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbdc>
100cf1204:     	ldr	x9, [x9]
100cf1208:     	cbz	x9, 0x100cf1218 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbdc>
100cf120c:     	mov	x25, x1
100cf1210:     	blr	x9
100cf1214:     	b	0x100cf1230 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xbf4>
100cf1218:     	ldr	x8, [x8, #0x68]
100cf121c:     	cbz	x8, 0x100cf123c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc00>
100cf1220:     	ldr	x8, [x8]
100cf1224:     	cbz	x8, 0x100cf123c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc00>
100cf1228:     	mov	x25, x1
100cf122c:     	blr	x8
100cf1230:     	cmp	x0, #0x0
100cf1234:     	mov	x1, x25
100cf1238:     	b.le	0x100cf1404 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xdc8>
100cf123c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1240:     	ldr	x25, [x25, #0x3a0]
100cf1244:     	mov	x0, x24
100cf1248:     	mov	x2, x25
100cf124c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1250:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1254:     	add	x23, x23, #0x9b0
100cf1258:     	ldr	x1, [x23]
100cf125c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1260:     	ldr	x25, [x25, #0x380]
100cf1264:     	mov	x0, x24
100cf1268:     	mov	x2, x25
100cf126c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1270:     	ldr	x1, [x23, #0x8]
100cf1274:     	mov	x0, x24
100cf1278:     	mov	x2, x25
100cf127c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1280:     	ldr	x25, [x23, #0x10]
100cf1284:     	bl	0x100cf357c <_module_var_accessor_backend$services$outbound_http_transport$platform>
100cf1288:     	cbz	x0, 0x100cf2530 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1ef4>
100cf128c:     	mov	x1, x0
100cf1290:     	mov	w8, #0x43               ; =67
100cf1294:     	str	w8, [x20, #0x28]
100cf1298:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf129c:     	ldr	x2, [x8, #0x9d0]
100cf12a0:     	mov	x0, x19
100cf12a4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100cf12a8:     	cbz	x0, 0x100cf13c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xd88>
100cf12ac:     	mov	x26, x0
100cf12b0:     	mov	x0, x24
100cf12b4:     	mov	x1, x25
100cf12b8:     	mov	x2, x26
100cf12bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf12c0:     	ldr	x8, [x26]
100cf12c4:     	subs	x8, x8, #0x1
100cf12c8:     	str	x8, [x26]
100cf12cc:     	b.ne	0x100cf12e0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xca4>
100cf12d0:     	ldr	x8, [x26, #0x8]
100cf12d4:     	ldr	x8, [x8, #0x30]
100cf12d8:     	mov	x0, x26
100cf12dc:     	blr	x8
100cf12e0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf12e4:     	ldr	x25, [x8, #0x9d8]
100cf12e8:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf12ec:     	cbz	x0, 0x100cf254c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f10>
100cf12f0:     	mov	x1, x0
100cf12f4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf12f8:     	ldr	x2, [x8, #0x9e0]
100cf12fc:     	mov	x0, x19
100cf1300:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1304:     	cbz	x0, 0x100cf13e4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xda8>
100cf1308:     	mov	x26, x0
100cf130c:     	mov	x0, x24
100cf1310:     	mov	x1, x25
100cf1314:     	mov	x2, x26
100cf1318:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf131c:     	ldr	x8, [x26]
100cf1320:     	subs	x8, x8, #0x1
100cf1324:     	str	x8, [x26]
100cf1328:     	b.ne	0x100cf133c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xd00>
100cf132c:     	ldr	x8, [x26, #0x8]
100cf1330:     	ldr	x8, [x8, #0x30]
100cf1334:     	mov	x0, x26
100cf1338:     	blr	x8
100cf133c:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1340:     	add	x23, x23, #0x9e8
100cf1344:     	ldr	x26, [x23]
100cf1348:     	bl	0x1024112d0 <_IMPORT_HARD_SYS>
100cf134c:     	mov	x1, x0
100cf1350:     	ldr	x2, [x23, #0x8]
100cf1354:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1358:     	ldr	x25, [x25, #0x380]
100cf135c:     	mov	x0, x19
100cf1360:     	mov	x3, x25
100cf1364:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100cf1368:     	cbz	x0, 0x100cf15ec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfb0>
100cf136c:     	mov	x27, x0
100cf1370:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf1374:     	cmp	w0, #0x1
100cf1378:     	b.eq	0x100cf1428 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xdec>
100cf137c:     	cmn	w0, #0x1
100cf1380:     	ldr	x23, [sp, #0x60]
100cf1384:     	b.ne	0x100cf1430 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xdf4>
100cf1388:     	ldr	q0, [x19, #0x60]
100cf138c:     	stur	q0, [x29, #-0xc0]
100cf1390:     	ldr	x8, [x19, #0x70]
100cf1394:     	stur	x8, [x29, #-0xb0]
100cf1398:     	stp	xzr, xzr, [x19, #0x68]
100cf139c:     	str	xzr, [x19, #0x60]
100cf13a0:     	ldr	x8, [x27]
100cf13a4:     	subs	x8, x8, #0x1
100cf13a8:     	str	x8, [x27]
100cf13ac:     	b.ne	0x100cf1604 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfc8>
100cf13b0:     	ldr	x8, [x27, #0x8]
100cf13b4:     	ldr	x8, [x8, #0x30]
100cf13b8:     	mov	x0, x27
100cf13bc:     	blr	x8
100cf13c0:     	b	0x100cf1604 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfc8>
100cf13c4:     	ldr	q0, [x19, #0x60]
100cf13c8:     	stur	q0, [x29, #-0xc0]
100cf13cc:     	ldr	x8, [x19, #0x70]
100cf13d0:     	stur	x8, [x29, #-0xb0]
100cf13d4:     	stp	xzr, xzr, [x19, #0x68]
100cf13d8:     	str	xzr, [x19, #0x60]
100cf13dc:     	mov	w22, #0x43              ; =67
100cf13e0:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf13e4:     	ldr	q0, [x19, #0x60]
100cf13e8:     	stur	q0, [x29, #-0xc0]
100cf13ec:     	ldr	x8, [x19, #0x70]
100cf13f0:     	stur	x8, [x29, #-0xb0]
100cf13f4:     	stp	xzr, xzr, [x19, #0x68]
100cf13f8:     	str	xzr, [x19, #0x60]
100cf13fc:     	mov	w22, #0x44              ; =68
100cf1400:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf1404:     	cbz	x0, 0x100cf1648 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x100c>
100cf1408:     	ldr	q0, [x19, #0x60]
100cf140c:     	stur	q0, [x29, #-0xc0]
100cf1410:     	ldr	x8, [x19, #0x70]
100cf1414:     	stur	x8, [x29, #-0xb0]
100cf1418:     	stp	xzr, xzr, [x19, #0x68]
100cf141c:     	str	xzr, [x19, #0x60]
100cf1420:     	mov	w22, #0x40              ; =64
100cf1424:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf1428:     	ldr	x23, [sp, #0x60]
100cf142c:     	b	0x100cf1480 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xe44>
100cf1430:     	ldr	x8, [x27]
100cf1434:     	subs	x8, x8, #0x1
100cf1438:     	str	x8, [x27]
100cf143c:     	b.ne	0x100cf1450 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xe14>
100cf1440:     	ldr	x8, [x27, #0x8]
100cf1444:     	ldr	x8, [x8, #0x30]
100cf1448:     	mov	x0, x27
100cf144c:     	blr	x8
100cf1450:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf1454:     	add	x8, x8, #0xf78
100cf1458:     	ldr	x1, [x8, #0xf0]
100cf145c:     	ldr	x0, [x28, #0xd18]
100cf1460:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100cf1464:     	cmn	w0, #0x1
100cf1468:     	b.eq	0x100cf15ec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfb0>
100cf146c:     	cmp	w0, #0x1
100cf1470:     	csel	x27, x22, x25, eq
100cf1474:     	ldr	x8, [x27]
100cf1478:     	add	x8, x8, #0x1
100cf147c:     	str	x8, [x27]
100cf1480:     	mov	x0, x27
100cf1484:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf1488:     	mov	x28, x0
100cf148c:     	ldr	x8, [x27]
100cf1490:     	subs	x8, x8, #0x1
100cf1494:     	str	x8, [x27]
100cf1498:     	b.ne	0x100cf14ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xe70>
100cf149c:     	ldr	x8, [x27, #0x8]
100cf14a0:     	ldr	x8, [x8, #0x30]
100cf14a4:     	mov	x0, x27
100cf14a8:     	blr	x8
100cf14ac:     	cmn	w28, #0x1
100cf14b0:     	b.eq	0x100cf15ec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfb0>
100cf14b4:     	cmp	w28, #0x0
100cf14b8:     	csel	x2, x25, x22, eq
100cf14bc:     	mov	x0, x24
100cf14c0:     	mov	x1, x26
100cf14c4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf14c8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf14cc:     	ldr	x26, [x8, #0x9f8]
100cf14d0:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cf14d4:     	cbz	x0, 0x100cf27f8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x21bc>
100cf14d8:     	cmp	x0, x21
100cf14dc:     	csel	x2, x25, x22, eq
100cf14e0:     	mov	x0, x24
100cf14e4:     	mov	x1, x26
100cf14e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf14ec:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf14f0:     	ldr	x2, [x8, #0xa08]
100cf14f4:     	mov	x0, x19
100cf14f8:     	ldr	x1, [sp, #0x68]
100cf14fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1500:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1504:     	ldr	x21, [x21, #0xe0]
100cf1508:     	cbz	x0, 0x100cf16c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1088>
100cf150c:     	mov	x22, x0
100cf1510:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf1514:     	cbz	x0, 0x100cf2934 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x22f8>
100cf1518:     	mov	x1, x0
100cf151c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1520:     	ldr	x2, [x8, #0xa10]
100cf1524:     	mov	x0, x19
100cf1528:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf152c:     	cbz	x0, 0x100cf1654 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1018>
100cf1530:     	mov	x27, x0
100cf1534:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1538:     	ldr	x2, [x8, #0xa18]
100cf153c:     	mov	x0, x19
100cf1540:     	mov	x1, x27
100cf1544:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1548:     	mov	x26, x0
100cf154c:     	ldr	x8, [x27]
100cf1550:     	subs	x8, x8, #0x1
100cf1554:     	str	x8, [x27]
100cf1558:     	b.ne	0x100cf156c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xf30>
100cf155c:     	ldr	x8, [x27, #0x8]
100cf1560:     	ldr	x8, [x8, #0x30]
100cf1564:     	mov	x0, x27
100cf1568:     	blr	x8
100cf156c:     	cbz	x26, 0x100cf1654 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1018>
100cf1570:     	mov	w8, #0x4b               ; =75
100cf1574:     	str	w8, [x20, #0x28]
100cf1578:     	mov	x0, x19
100cf157c:     	mov	x1, x22
100cf1580:     	mov	x2, x26
100cf1584:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf1588:     	mov	x27, x0
100cf158c:     	ldr	x8, [x22]
100cf1590:     	subs	x8, x8, #0x1
100cf1594:     	str	x8, [x22]
100cf1598:     	b.eq	0x100cf1690 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1054>
100cf159c:     	ldr	x8, [x26]
100cf15a0:     	subs	x8, x8, #0x1
100cf15a4:     	str	x8, [x26]
100cf15a8:     	b.eq	0x100cf16b0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1074>
100cf15ac:     	cbz	x27, 0x100cf16c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1088>
100cf15b0:     	ldr	x8, [x27]
100cf15b4:     	subs	x8, x8, #0x1
100cf15b8:     	str	x8, [x27]
100cf15bc:     	b.ne	0x100cf15d0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xf94>
100cf15c0:     	ldr	x8, [x27, #0x8]
100cf15c4:     	ldr	x8, [x8, #0x30]
100cf15c8:     	mov	x0, x27
100cf15cc:     	blr	x8
100cf15d0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf15d4:     	ldr	x1, [x8, #0x990]
100cf15d8:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf15dc:     	ldr	x2, [x2, #0x3a0]
100cf15e0:     	mov	x0, x24
100cf15e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf15e8:     	b	0x100cf196c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1330>
100cf15ec:     	ldr	q0, [x19, #0x60]
100cf15f0:     	stur	q0, [x29, #-0xc0]
100cf15f4:     	ldr	x8, [x19, #0x70]
100cf15f8:     	stur	x8, [x29, #-0xb0]
100cf15fc:     	stp	xzr, xzr, [x19, #0x68]
100cf1600:     	str	xzr, [x19, #0x60]
100cf1604:     	mov	w22, #0x46              ; =70
100cf1608:     	ldr	x8, [x24]
100cf160c:     	subs	x8, x8, #0x1
100cf1610:     	str	x8, [x24]
100cf1614:     	ldr	x9, [sp, #0x58]
100cf1618:     	b.ne	0x100cf1630 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xff4>
100cf161c:     	ldr	x8, [x24, #0x8]
100cf1620:     	ldr	x8, [x8, #0x30]
100cf1624:     	mov	x0, x24
100cf1628:     	blr	x8
100cf162c:     	ldr	x9, [sp, #0x58]
100cf1630:     	mov	x28, #0x0               ; =0
100cf1634:     	mov	x26, #0x0               ; =0
100cf1638:     	mov	x27, #0x0               ; =0
100cf163c:     	mov	x25, #0x0               ; =0
100cf1640:     	mov	x24, #0x0               ; =0
100cf1644:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf1648:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf164c:     	ldr	x25, [x25, #0x380]
100cf1650:     	b	0x100cf1244 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xc08>
100cf1654:     	ldr	q0, [x19, #0x60]
100cf1658:     	stur	q0, [x29, #-0xc0]
100cf165c:     	ldr	x8, [x19, #0x70]
100cf1660:     	stur	x8, [x29, #-0xb0]
100cf1664:     	stp	xzr, xzr, [x19, #0x68]
100cf1668:     	str	xzr, [x19, #0x60]
100cf166c:     	ldr	x8, [x22]
100cf1670:     	subs	x8, x8, #0x1
100cf1674:     	str	x8, [x22]
100cf1678:     	b.ne	0x100cf16dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10a0>
100cf167c:     	ldr	x8, [x22, #0x8]
100cf1680:     	ldr	x8, [x8, #0x30]
100cf1684:     	mov	x0, x22
100cf1688:     	blr	x8
100cf168c:     	b	0x100cf16dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10a0>
100cf1690:     	ldr	x8, [x22, #0x8]
100cf1694:     	ldr	x8, [x8, #0x30]
100cf1698:     	mov	x0, x22
100cf169c:     	blr	x8
100cf16a0:     	ldr	x8, [x26]
100cf16a4:     	subs	x8, x8, #0x1
100cf16a8:     	str	x8, [x26]
100cf16ac:     	b.ne	0x100cf15ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xf70>
100cf16b0:     	ldr	x8, [x26, #0x8]
100cf16b4:     	ldr	x8, [x8, #0x30]
100cf16b8:     	mov	x0, x26
100cf16bc:     	blr	x8
100cf16c0:     	cbnz	x27, 0x100cf15b0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xf74>
100cf16c4:     	ldr	q0, [x19, #0x60]
100cf16c8:     	stur	q0, [x29, #-0xc0]
100cf16cc:     	ldr	x8, [x19, #0x70]
100cf16d0:     	stur	x8, [x29, #-0xb0]
100cf16d4:     	stp	xzr, xzr, [x19, #0x68]
100cf16d8:     	str	xzr, [x19, #0x60]
100cf16dc:     	ldur	q0, [x29, #-0xc0]
100cf16e0:     	stur	q0, [x29, #-0xe0]
100cf16e4:     	ldur	x8, [x29, #-0xb0]
100cf16e8:     	stur	x8, [x29, #-0xd0]
100cf16ec:     	stp	xzr, xzr, [x29, #-0xb8]
100cf16f0:     	stur	xzr, [x29, #-0xc0]
100cf16f4:     	ldr	x25, [x19, #0x140]
100cf16f8:     	cbz	x25, 0x100cf1708 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10cc>
100cf16fc:     	ldr	x8, [x25]
100cf1700:     	add	x8, x8, #0x1
100cf1704:     	str	x8, [x25]
100cf1708:     	ldur	x22, [x29, #-0xd0]
100cf170c:     	mov	x0, x20
100cf1710:     	mov	w1, #0x4b               ; =75
100cf1714:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf1718:     	cbz	x22, 0x100cf172c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10f0>
100cf171c:     	str	x22, [x0, #0x10]
100cf1720:     	ldr	x8, [x22]
100cf1724:     	add	x8, x8, #0x1
100cf1728:     	str	x8, [x22]
100cf172c:     	ldur	x8, [x29, #-0xd0]
100cf1730:     	cbz	x8, 0x100cf175c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1120>
100cf1734:     	ldr	x9, [x8]
100cf1738:     	subs	x9, x9, #0x1
100cf173c:     	str	x9, [x8]
100cf1740:     	b.ne	0x100cf175c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1120>
100cf1744:     	ldr	x9, [x8, #0x8]
100cf1748:     	ldr	x9, [x9, #0x30]
100cf174c:     	mov	x22, x0
100cf1750:     	mov	x0, x8
100cf1754:     	blr	x9
100cf1758:     	mov	x0, x22
100cf175c:     	stur	x0, [x29, #-0xd0]
100cf1760:     	sub	x1, x29, #0xe0
100cf1764:     	mov	x0, x19
100cf1768:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf176c:     	ldr	x8, [x19, #0x140]
100cf1770:     	ldr	x1, [x8, #0x8]
100cf1774:     	ldr	x2, [x21]
100cf1778:     	mov	x0, x19
100cf177c:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf1780:     	cbz	w0, 0x100cf1824 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x11e8>
100cf1784:     	ldr	x22, [x19, #0x140]
100cf1788:     	ldr	x8, [x22]
100cf178c:     	add	x8, x8, #0x1
100cf1790:     	str	x8, [x22]
100cf1794:     	mov	x0, x22
100cf1798:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100cf179c:     	mov	x27, x0
100cf17a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf17a4:     	add	x8, x8, #0xf78
100cf17a8:     	ldr	x2, [x8, #0x68]
100cf17ac:     	mov	x0, x19
100cf17b0:     	mov	x1, x27
100cf17b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf17b8:     	mov	x26, x0
100cf17bc:     	ldr	x8, [x27]
100cf17c0:     	subs	x8, x8, #0x1
100cf17c4:     	str	x8, [x27]
100cf17c8:     	b.ne	0x100cf17dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x11a0>
100cf17cc:     	ldr	x8, [x27, #0x8]
100cf17d0:     	ldr	x8, [x8, #0x30]
100cf17d4:     	mov	x0, x27
100cf17d8:     	blr	x8
100cf17dc:     	cbz	x26, 0x100cf1858 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x121c>
100cf17e0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf17e4:     	ldr	x1, [x8, #0xa20]
100cf17e8:     	mov	x0, x24
100cf17ec:     	mov	x2, x26
100cf17f0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf17f4:     	ldr	x8, [x26]
100cf17f8:     	subs	x8, x8, #0x1
100cf17fc:     	str	x8, [x26]
100cf1800:     	b.eq	0x100cf1914 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x12d8>
100cf1804:     	ldr	x8, [x22]
100cf1808:     	subs	x8, x8, #0x1
100cf180c:     	str	x8, [x22]
100cf1810:     	b.eq	0x100cf1934 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x12f8>
100cf1814:     	ldr	x0, [x19, #0x140]
100cf1818:     	str	x25, [x19, #0x140]
100cf181c:     	cbnz	x0, 0x100cf1950 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1314>
100cf1820:     	b	0x100cf196c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1330>
100cf1824:     	sub	x1, x29, #0xc0
100cf1828:     	mov	x0, x19
100cf182c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf1830:     	tbz	w0, #0x0, 0x100cf2998 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x235c>
100cf1834:     	mov	w22, #0x0               ; =0
100cf1838:     	ldur	x8, [x29, #-0xb0]
100cf183c:     	cbz	x8, 0x100cf18b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1278>
100cf1840:     	ldr	x9, [x8, #0x18]
100cf1844:     	cmp	x9, x20
100cf1848:     	b.ne	0x100cf18b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1278>
100cf184c:     	ldr	w8, [x8, #0x24]
100cf1850:     	str	w8, [x20, #0x28]
100cf1854:     	b	0x100cf18b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1278>
100cf1858:     	ldr	q0, [x19, #0x60]
100cf185c:     	stur	q0, [x29, #-0xc0]
100cf1860:     	ldr	x8, [x19, #0x70]
100cf1864:     	stp	xzr, xzr, [x19, #0x68]
100cf1868:     	str	xzr, [x19, #0x60]
100cf186c:     	stur	x8, [x29, #-0x70]
100cf1870:     	ldur	q0, [x29, #-0xc0]
100cf1874:     	stur	q0, [x29, #-0x80]
100cf1878:     	stp	xzr, xzr, [x29, #-0xb8]
100cf187c:     	stur	xzr, [x29, #-0xc0]
100cf1880:     	ldr	x8, [x22]
100cf1884:     	subs	x8, x8, #0x1
100cf1888:     	str	x8, [x22]
100cf188c:     	b.ne	0x100cf18a0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1264>
100cf1890:     	ldr	x8, [x22, #0x8]
100cf1894:     	ldr	x8, [x8, #0x30]
100cf1898:     	mov	x0, x22
100cf189c:     	blr	x8
100cf18a0:     	ldur	q0, [x29, #-0x80]
100cf18a4:     	stur	q0, [x29, #-0xc0]
100cf18a8:     	ldur	x8, [x29, #-0x70]
100cf18ac:     	stur	x8, [x29, #-0xb0]
100cf18b0:     	mov	w22, #0x4e              ; =78
100cf18b4:     	ldur	q0, [x29, #-0xc0]
100cf18b8:     	str	q0, [sp, #0xf0]
100cf18bc:     	ldur	x8, [x29, #-0xb0]
100cf18c0:     	str	x8, [sp, #0x100]
100cf18c4:     	stp	xzr, xzr, [x29, #-0xb8]
100cf18c8:     	stur	xzr, [x29, #-0xc0]
100cf18cc:     	ldr	x0, [x19, #0x140]
100cf18d0:     	str	x25, [x19, #0x140]
100cf18d4:     	cbz	x0, 0x100cf18f4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x12b8>
100cf18d8:     	ldr	x8, [x0]
100cf18dc:     	subs	x8, x8, #0x1
100cf18e0:     	str	x8, [x0]
100cf18e4:     	b.ne	0x100cf18f4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x12b8>
100cf18e8:     	ldr	x8, [x0, #0x8]
100cf18ec:     	ldr	x8, [x8, #0x30]
100cf18f0:     	blr	x8
100cf18f4:     	mov	x28, #0x0               ; =0
100cf18f8:     	mov	x26, #0x0               ; =0
100cf18fc:     	mov	x27, #0x0               ; =0
100cf1900:     	mov	x25, #0x0               ; =0
100cf1904:     	ldr	q0, [sp, #0xf0]
100cf1908:     	stur	q0, [x29, #-0xc0]
100cf190c:     	ldr	x8, [sp, #0x100]
100cf1910:     	b	0x100cf20d4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a98>
100cf1914:     	ldr	x8, [x26, #0x8]
100cf1918:     	ldr	x8, [x8, #0x30]
100cf191c:     	mov	x0, x26
100cf1920:     	blr	x8
100cf1924:     	ldr	x8, [x22]
100cf1928:     	subs	x8, x8, #0x1
100cf192c:     	str	x8, [x22]
100cf1930:     	b.ne	0x100cf1814 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x11d8>
100cf1934:     	ldr	x8, [x22, #0x8]
100cf1938:     	ldr	x8, [x8, #0x30]
100cf193c:     	mov	x0, x22
100cf1940:     	blr	x8
100cf1944:     	ldr	x0, [x19, #0x140]
100cf1948:     	str	x25, [x19, #0x140]
100cf194c:     	cbz	x0, 0x100cf196c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1330>
100cf1950:     	ldr	x8, [x0]
100cf1954:     	subs	x8, x8, #0x1
100cf1958:     	str	x8, [x0]
100cf195c:     	b.ne	0x100cf196c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1330>
100cf1960:     	ldr	x8, [x0, #0x8]
100cf1964:     	ldr	x8, [x8, #0x30]
100cf1968:     	blr	x8
100cf196c:     	mov	x0, x23
100cf1970:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf1974:     	cmn	w0, #0x1
100cf1978:     	b.eq	0x100cf1aa4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1468>
100cf197c:     	cbz	w0, 0x100cf2114 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1ad8>
100cf1980:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1984:     	ldr	x2, [x8, #0xa28]
100cf1988:     	mov	x0, x19
100cf198c:     	ldr	x1, [sp, #0x68]
100cf1990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1994:     	cbz	x0, 0x100cf1ad8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x149c>
100cf1998:     	mov	x22, x0
100cf199c:     	mov	w8, #0x52               ; =82
100cf19a0:     	str	w8, [x20, #0x28]
100cf19a4:     	stur	x23, [x29, #-0x80]
100cf19a8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf19ac:     	ldr	x3, [x8, #0xa30]
100cf19b0:     	sub	x2, x29, #0x80
100cf19b4:     	mov	x0, x19
100cf19b8:     	mov	x1, x22
100cf19bc:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100cf19c0:     	ldr	x8, [x22]
100cf19c4:     	subs	x8, x8, #0x1
100cf19c8:     	str	x8, [x22]
100cf19cc:     	b.ne	0x100cf19e8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x13ac>
100cf19d0:     	ldr	x8, [x22, #0x8]
100cf19d4:     	ldr	x8, [x8, #0x30]
100cf19d8:     	mov	x23, x0
100cf19dc:     	mov	x0, x22
100cf19e0:     	blr	x8
100cf19e4:     	mov	x0, x23
100cf19e8:     	cbz	x0, 0x100cf1ad8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x149c>
100cf19ec:     	ldr	x8, [x0]
100cf19f0:     	subs	x8, x8, #0x1
100cf19f4:     	str	x8, [x0]
100cf19f8:     	b.ne	0x100cf1a08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x13cc>
100cf19fc:     	ldr	x8, [x0, #0x8]
100cf1a00:     	ldr	x8, [x8, #0x30]
100cf1a04:     	blr	x8
100cf1a08:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1a0c:     	ldr	x1, [x8, #0x9a0]
100cf1a10:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf1a14:     	ldr	x2, [x2, #0x3a0]
100cf1a18:     	mov	x0, x24
100cf1a1c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1a20:     	bl	0x100cef44c <_module_var_accessor_backend$services$outbound_http_transport$certifi>
100cf1a24:     	cbz	x0, 0x100cf2e00 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x27c4>
100cf1a28:     	mov	x1, x0
100cf1a2c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1a30:     	ldr	x2, [x8, #0xa38]
100cf1a34:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf1a38:     	add	x25, x25, #0xf78
100cf1a3c:     	ldr	x3, [x25, #0x48]
100cf1a40:     	mov	x0, x19
100cf1a44:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100cf1a48:     	cbz	x0, 0x100cf1c08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15cc>
100cf1a4c:     	mov	x22, x0
100cf1a50:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf1a54:     	cmp	w0, #0x1
100cf1a58:     	b.eq	0x100cf1b2c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x14f0>
100cf1a5c:     	cmn	w0, #0x1
100cf1a60:     	b.ne	0x100cf1afc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x14c0>
100cf1a64:     	ldr	q0, [x19, #0x60]
100cf1a68:     	stur	q0, [x29, #-0xc0]
100cf1a6c:     	ldr	x8, [x19, #0x70]
100cf1a70:     	stur	x8, [x29, #-0xb0]
100cf1a74:     	stp	xzr, xzr, [x19, #0x68]
100cf1a78:     	str	xzr, [x19, #0x60]
100cf1a7c:     	ldr	x8, [x22]
100cf1a80:     	subs	x8, x8, #0x1
100cf1a84:     	str	x8, [x22]
100cf1a88:     	b.ne	0x100cf1a9c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1460>
100cf1a8c:     	ldr	x8, [x22, #0x8]
100cf1a90:     	ldr	x8, [x8, #0x30]
100cf1a94:     	mov	x0, x22
100cf1a98:     	blr	x8
100cf1a9c:     	mov	x25, #0x0               ; =0
100cf1aa0:     	b	0x100cf1c24 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15e8>
100cf1aa4:     	mov	x28, #0x0               ; =0
100cf1aa8:     	mov	x26, #0x0               ; =0
100cf1aac:     	mov	x27, #0x0               ; =0
100cf1ab0:     	mov	x25, #0x0               ; =0
100cf1ab4:     	ldr	q0, [x19, #0x60]
100cf1ab8:     	stur	q0, [x29, #-0xc0]
100cf1abc:     	ldr	x8, [x19, #0x70]
100cf1ac0:     	stur	x8, [x29, #-0xb0]
100cf1ac4:     	stp	xzr, xzr, [x19, #0x68]
100cf1ac8:     	str	xzr, [x19, #0x60]
100cf1acc:     	mov	w22, #0x50              ; =80
100cf1ad0:     	ldr	x9, [sp, #0x58]
100cf1ad4:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf1ad8:     	mov	x25, #0x0               ; =0
100cf1adc:     	ldr	q0, [x19, #0x60]
100cf1ae0:     	stur	q0, [x29, #-0xc0]
100cf1ae4:     	ldr	x8, [x19, #0x70]
100cf1ae8:     	stur	x8, [x29, #-0xb0]
100cf1aec:     	stp	xzr, xzr, [x19, #0x68]
100cf1af0:     	str	xzr, [x19, #0x60]
100cf1af4:     	mov	w1, #0x52               ; =82
100cf1af8:     	b	0x100cf1c28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15ec>
100cf1afc:     	ldr	x8, [x22]
100cf1b00:     	subs	x8, x8, #0x1
100cf1b04:     	str	x8, [x22]
100cf1b08:     	b.ne	0x100cf1b1c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x14e0>
100cf1b0c:     	ldr	x8, [x22, #0x8]
100cf1b10:     	ldr	x8, [x8, #0x30]
100cf1b14:     	mov	x0, x22
100cf1b18:     	blr	x8
100cf1b1c:     	ldr	x22, [x25, #0x48]
100cf1b20:     	ldr	x8, [x22]
100cf1b24:     	add	x8, x8, #0x1
100cf1b28:     	str	x8, [x22]
100cf1b2c:     	mov	x0, x22
100cf1b30:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cf1b34:     	mov	x25, x0
100cf1b38:     	ldr	x8, [x22]
100cf1b3c:     	subs	x8, x8, #0x1
100cf1b40:     	str	x8, [x22]
100cf1b44:     	b.ne	0x100cf1b58 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x151c>
100cf1b48:     	ldr	x8, [x22, #0x8]
100cf1b4c:     	ldr	x8, [x8, #0x30]
100cf1b50:     	mov	x0, x22
100cf1b54:     	blr	x8
100cf1b58:     	cbz	x25, 0x100cf1c0c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15d0>
100cf1b5c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1b60:     	ldr	x2, [x8, #0x920]
100cf1b64:     	mov	x0, x19
100cf1b68:     	mov	x1, x25
100cf1b6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1b70:     	mov	x22, x0
100cf1b74:     	ldr	x8, [x25]
100cf1b78:     	subs	x8, x8, #0x1
100cf1b7c:     	str	x8, [x25]
100cf1b80:     	b.ne	0x100cf1b94 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1558>
100cf1b84:     	ldr	x8, [x25, #0x8]
100cf1b88:     	ldr	x8, [x8, #0x30]
100cf1b8c:     	mov	x0, x25
100cf1b90:     	blr	x8
100cf1b94:     	cbz	x22, 0x100cf1c08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15cc>
100cf1b98:     	mov	w8, #0x54               ; =84
100cf1b9c:     	str	w8, [x20, #0x28]
100cf1ba0:     	mov	x0, x19
100cf1ba4:     	mov	x1, x22
100cf1ba8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf1bac:     	mov	x25, x0
100cf1bb0:     	ldr	x8, [x22]
100cf1bb4:     	subs	x8, x8, #0x1
100cf1bb8:     	str	x8, [x22]
100cf1bbc:     	b.ne	0x100cf1bd0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1594>
100cf1bc0:     	ldr	x8, [x22, #0x8]
100cf1bc4:     	ldr	x8, [x8, #0x30]
100cf1bc8:     	mov	x0, x22
100cf1bcc:     	blr	x8
100cf1bd0:     	cbz	x25, 0x100cf1c0c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15d0>
100cf1bd4:     	mov	x0, x25
100cf1bd8:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf1bdc:     	cbz	w0, 0x100cf1eb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1874>
100cf1be0:     	cmn	w0, #0x1
100cf1be4:     	b.ne	0x100cf26b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2078>
100cf1be8:     	ldr	q0, [x19, #0x60]
100cf1bec:     	stur	q0, [x29, #-0xc0]
100cf1bf0:     	ldr	x8, [x19, #0x70]
100cf1bf4:     	stur	x8, [x29, #-0xb0]
100cf1bf8:     	stp	xzr, xzr, [x19, #0x68]
100cf1bfc:     	str	xzr, [x19, #0x60]
100cf1c00:     	mov	w1, #0x55               ; =85
100cf1c04:     	b	0x100cf1c28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x15ec>
100cf1c08:     	mov	x25, #0x0               ; =0
100cf1c0c:     	ldr	q0, [x19, #0x60]
100cf1c10:     	stur	q0, [x29, #-0xc0]
100cf1c14:     	ldr	x8, [x19, #0x70]
100cf1c18:     	stur	x8, [x29, #-0xb0]
100cf1c1c:     	stp	xzr, xzr, [x19, #0x68]
100cf1c20:     	str	xzr, [x19, #0x60]
100cf1c24:     	mov	w1, #0x54               ; =84
100cf1c28:     	ldur	q0, [x29, #-0xc0]
100cf1c2c:     	stur	q0, [x29, #-0x80]
100cf1c30:     	ldur	x8, [x29, #-0xb0]
100cf1c34:     	stur	x8, [x29, #-0x70]
100cf1c38:     	stp	xzr, xzr, [x29, #-0xb8]
100cf1c3c:     	stur	xzr, [x29, #-0xc0]
100cf1c40:     	ldr	x28, [x19, #0x140]
100cf1c44:     	cbz	x28, 0x100cf1c54 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1618>
100cf1c48:     	ldr	x8, [x28]
100cf1c4c:     	add	x8, x8, #0x1
100cf1c50:     	str	x8, [x28]
100cf1c54:     	ldur	x22, [x29, #-0x70]
100cf1c58:     	mov	x0, x20
100cf1c5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf1c60:     	cbz	x22, 0x100cf1c74 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1638>
100cf1c64:     	str	x22, [x0, #0x10]
100cf1c68:     	ldr	x8, [x22]
100cf1c6c:     	add	x8, x8, #0x1
100cf1c70:     	str	x8, [x22]
100cf1c74:     	ldur	x8, [x29, #-0x70]
100cf1c78:     	cbz	x8, 0x100cf1ca4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1668>
100cf1c7c:     	ldr	x9, [x8]
100cf1c80:     	subs	x9, x9, #0x1
100cf1c84:     	str	x9, [x8]
100cf1c88:     	b.ne	0x100cf1ca4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1668>
100cf1c8c:     	ldr	x9, [x8, #0x8]
100cf1c90:     	ldr	x9, [x9, #0x30]
100cf1c94:     	mov	x22, x0
100cf1c98:     	mov	x0, x8
100cf1c9c:     	blr	x9
100cf1ca0:     	mov	x0, x22
100cf1ca4:     	stur	x0, [x29, #-0x70]
100cf1ca8:     	sub	x1, x29, #0x80
100cf1cac:     	mov	x0, x19
100cf1cb0:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf1cb4:     	ldr	x8, [x19, #0x140]
100cf1cb8:     	ldr	x1, [x8, #0x8]
100cf1cbc:     	ldr	x2, [x21]
100cf1cc0:     	mov	x0, x19
100cf1cc4:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf1cc8:     	cbz	w0, 0x100cf1d6c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1730>
100cf1ccc:     	ldr	x22, [x19, #0x140]
100cf1cd0:     	ldr	x8, [x22]
100cf1cd4:     	add	x8, x8, #0x1
100cf1cd8:     	str	x8, [x22]
100cf1cdc:     	mov	x0, x22
100cf1ce0:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100cf1ce4:     	mov	x27, x0
100cf1ce8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf1cec:     	add	x8, x8, #0xf78
100cf1cf0:     	ldr	x2, [x8, #0x68]
100cf1cf4:     	mov	x0, x19
100cf1cf8:     	mov	x1, x27
100cf1cfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1d00:     	mov	x26, x0
100cf1d04:     	ldr	x8, [x27]
100cf1d08:     	subs	x8, x8, #0x1
100cf1d0c:     	str	x8, [x27]
100cf1d10:     	b.ne	0x100cf1d24 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x16e8>
100cf1d14:     	ldr	x8, [x27, #0x8]
100cf1d18:     	ldr	x8, [x8, #0x30]
100cf1d1c:     	mov	x0, x27
100cf1d20:     	blr	x8
100cf1d24:     	cbz	x26, 0x100cf1da0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1764>
100cf1d28:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1d2c:     	ldr	x1, [x8, #0xa48]
100cf1d30:     	mov	x0, x24
100cf1d34:     	mov	x2, x26
100cf1d38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf1d3c:     	ldr	x8, [x26]
100cf1d40:     	subs	x8, x8, #0x1
100cf1d44:     	str	x8, [x26]
100cf1d48:     	b.eq	0x100cf1e58 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x181c>
100cf1d4c:     	ldr	x8, [x22]
100cf1d50:     	subs	x8, x8, #0x1
100cf1d54:     	str	x8, [x22]
100cf1d58:     	b.eq	0x100cf1e78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x183c>
100cf1d5c:     	ldr	x0, [x19, #0x140]
100cf1d60:     	str	x28, [x19, #0x140]
100cf1d64:     	cbnz	x0, 0x100cf1e94 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1858>
100cf1d68:     	b	0x100cf1eb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1874>
100cf1d6c:     	sub	x1, x29, #0xc0
100cf1d70:     	mov	x0, x19
100cf1d74:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf1d78:     	tbz	w0, #0x0, 0x100cf2e18 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x27dc>
100cf1d7c:     	mov	w22, #0x0               ; =0
100cf1d80:     	ldur	x8, [x29, #-0xb0]
100cf1d84:     	cbz	x8, 0x100cf1dfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x17c0>
100cf1d88:     	ldr	x9, [x8, #0x18]
100cf1d8c:     	cmp	x9, x20
100cf1d90:     	b.ne	0x100cf1dfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x17c0>
100cf1d94:     	ldr	w8, [x8, #0x24]
100cf1d98:     	str	w8, [x20, #0x28]
100cf1d9c:     	b	0x100cf1dfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x17c0>
100cf1da0:     	ldr	q0, [x19, #0x60]
100cf1da4:     	stur	q0, [x29, #-0xc0]
100cf1da8:     	ldr	x8, [x19, #0x70]
100cf1dac:     	stp	xzr, xzr, [x19, #0x68]
100cf1db0:     	str	xzr, [x19, #0x60]
100cf1db4:     	str	x8, [sp, #0x100]
100cf1db8:     	ldur	q0, [x29, #-0xc0]
100cf1dbc:     	str	q0, [sp, #0xf0]
100cf1dc0:     	stp	xzr, xzr, [x29, #-0xb8]
100cf1dc4:     	stur	xzr, [x29, #-0xc0]
100cf1dc8:     	ldr	x8, [x22]
100cf1dcc:     	subs	x8, x8, #0x1
100cf1dd0:     	str	x8, [x22]
100cf1dd4:     	b.ne	0x100cf1de8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x17ac>
100cf1dd8:     	ldr	x8, [x22, #0x8]
100cf1ddc:     	ldr	x8, [x8, #0x30]
100cf1de0:     	mov	x0, x22
100cf1de4:     	blr	x8
100cf1de8:     	ldr	q0, [sp, #0xf0]
100cf1dec:     	stur	q0, [x29, #-0xc0]
100cf1df0:     	ldr	x8, [sp, #0x100]
100cf1df4:     	stur	x8, [x29, #-0xb0]
100cf1df8:     	mov	w22, #0x58              ; =88
100cf1dfc:     	ldur	q0, [x29, #-0xc0]
100cf1e00:     	str	q0, [sp, #0xd0]
100cf1e04:     	ldur	x8, [x29, #-0xb0]
100cf1e08:     	str	x8, [sp, #0xe0]
100cf1e0c:     	stp	xzr, xzr, [x29, #-0xb8]
100cf1e10:     	stur	xzr, [x29, #-0xc0]
100cf1e14:     	ldr	x0, [x19, #0x140]
100cf1e18:     	str	x28, [x19, #0x140]
100cf1e1c:     	cbz	x0, 0x100cf1e3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1800>
100cf1e20:     	ldr	x8, [x0]
100cf1e24:     	subs	x8, x8, #0x1
100cf1e28:     	str	x8, [x0]
100cf1e2c:     	b.ne	0x100cf1e3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1800>
100cf1e30:     	ldr	x8, [x0, #0x8]
100cf1e34:     	ldr	x8, [x8, #0x30]
100cf1e38:     	blr	x8
100cf1e3c:     	mov	x28, #0x0               ; =0
100cf1e40:     	mov	x26, #0x0               ; =0
100cf1e44:     	mov	x27, #0x0               ; =0
100cf1e48:     	ldr	q0, [sp, #0xd0]
100cf1e4c:     	stur	q0, [x29, #-0xc0]
100cf1e50:     	ldr	x8, [sp, #0xe0]
100cf1e54:     	b	0x100cf20d4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a98>
100cf1e58:     	ldr	x8, [x26, #0x8]
100cf1e5c:     	ldr	x8, [x8, #0x30]
100cf1e60:     	mov	x0, x26
100cf1e64:     	blr	x8
100cf1e68:     	ldr	x8, [x22]
100cf1e6c:     	subs	x8, x8, #0x1
100cf1e70:     	str	x8, [x22]
100cf1e74:     	b.ne	0x100cf1d5c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1720>
100cf1e78:     	ldr	x8, [x22, #0x8]
100cf1e7c:     	ldr	x8, [x8, #0x30]
100cf1e80:     	mov	x0, x22
100cf1e84:     	blr	x8
100cf1e88:     	ldr	x0, [x19, #0x140]
100cf1e8c:     	str	x28, [x19, #0x140]
100cf1e90:     	cbz	x0, 0x100cf1eb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1874>
100cf1e94:     	ldr	x8, [x0]
100cf1e98:     	subs	x8, x8, #0x1
100cf1e9c:     	str	x8, [x0]
100cf1ea0:     	b.ne	0x100cf1eb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1874>
100cf1ea4:     	ldr	x8, [x0, #0x8]
100cf1ea8:     	ldr	x8, [x8, #0x30]
100cf1eac:     	blr	x8
100cf1eb0:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100cf1eb4:     	mov	x1, x0
100cf1eb8:     	mov	w8, #0x5a               ; =90
100cf1ebc:     	str	w8, [x20, #0x28]
100cf1ec0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf1ec4:     	ldr	x2, [x8, #0xa50]
100cf1ec8:     	mov	x0, x19
100cf1ecc:     	ldr	x3, [sp, #0x60]
100cf1ed0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cf1ed4:     	cbz	x0, 0x100cf1f08 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x18cc>
100cf1ed8:     	mov	x26, x0
100cf1edc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100cf1ee0:     	mov	x22, x0
100cf1ee4:     	ldr	x8, [x26]
100cf1ee8:     	subs	x8, x8, #0x1
100cf1eec:     	str	x8, [x26]
100cf1ef0:     	b.ne	0x100cf1f04 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x18c8>
100cf1ef4:     	ldr	x8, [x26, #0x8]
100cf1ef8:     	ldr	x8, [x8, #0x30]
100cf1efc:     	mov	x0, x26
100cf1f00:     	blr	x8
100cf1f04:     	cbnz	x22, 0x100cf2568 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f2c>
100cf1f08:     	mov	x28, x19
100cf1f0c:     	ldr	q0, [x28, #0x60]!
100cf1f10:     	stur	q0, [x29, #-0xc0]
100cf1f14:     	ldr	x8, [x28, #0x10]
100cf1f18:     	stp	xzr, xzr, [x28]
100cf1f1c:     	str	xzr, [x28, #0x10]
100cf1f20:     	str	x8, [sp, #0x100]
100cf1f24:     	ldur	q0, [x29, #-0xc0]
100cf1f28:     	str	q0, [sp, #0xf0]
100cf1f2c:     	stp	xzr, xzr, [x29, #-0xb8]
100cf1f30:     	stur	xzr, [x29, #-0xc0]
100cf1f34:     	ldr	x23, [x28, #0xe0]
100cf1f38:     	cbz	x23, 0x100cf1f48 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x190c>
100cf1f3c:     	ldr	x8, [x23]
100cf1f40:     	add	x8, x8, #0x1
100cf1f44:     	str	x8, [x23]
100cf1f48:     	ldr	x22, [sp, #0x100]
100cf1f4c:     	mov	x0, x20
100cf1f50:     	mov	w1, #0x5a               ; =90
100cf1f54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf1f58:     	cbz	x22, 0x100cf1f6c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1930>
100cf1f5c:     	str	x22, [x0, #0x10]
100cf1f60:     	ldr	x8, [x22]
100cf1f64:     	add	x8, x8, #0x1
100cf1f68:     	str	x8, [x22]
100cf1f6c:     	ldr	x8, [sp, #0x100]
100cf1f70:     	cbz	x8, 0x100cf1f9c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1960>
100cf1f74:     	ldr	x9, [x8]
100cf1f78:     	subs	x9, x9, #0x1
100cf1f7c:     	str	x9, [x8]
100cf1f80:     	b.ne	0x100cf1f9c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1960>
100cf1f84:     	ldr	x9, [x8, #0x8]
100cf1f88:     	ldr	x9, [x9, #0x30]
100cf1f8c:     	mov	x22, x0
100cf1f90:     	mov	x0, x8
100cf1f94:     	blr	x9
100cf1f98:     	mov	x0, x22
100cf1f9c:     	str	x0, [sp, #0x100]
100cf1fa0:     	add	x1, sp, #0xf0
100cf1fa4:     	mov	x0, x19
100cf1fa8:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf1fac:     	ldr	x8, [x19, #0x140]
100cf1fb0:     	ldr	x1, [x8, #0x8]
100cf1fb4:     	ldr	x2, [x21]
100cf1fb8:     	mov	x0, x19
100cf1fbc:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf1fc0:     	cbz	w0, 0x100cf20e0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1aa4>
100cf1fc4:     	ldr	x22, [x19, #0x140]
100cf1fc8:     	ldr	x8, [x22]
100cf1fcc:     	add	x8, x8, #0x1
100cf1fd0:     	str	x8, [x22]
100cf1fd4:     	mov	x0, x22
100cf1fd8:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100cf1fdc:     	mov	x27, x0
100cf1fe0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf1fe4:     	add	x8, x8, #0xf78
100cf1fe8:     	ldr	x2, [x8, #0x68]
100cf1fec:     	mov	x0, x19
100cf1ff0:     	mov	x1, x27
100cf1ff4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf1ff8:     	mov	x26, x0
100cf1ffc:     	ldr	x8, [x27]
100cf2000:     	subs	x8, x8, #0x1
100cf2004:     	str	x8, [x27]
100cf2008:     	b.ne	0x100cf201c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x19e0>
100cf200c:     	ldr	x8, [x27, #0x8]
100cf2010:     	ldr	x8, [x8, #0x30]
100cf2014:     	mov	x0, x27
100cf2018:     	blr	x8
100cf201c:     	cbnz	x26, 0x100cf2610 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1fd4>
100cf2020:     	ldr	q0, [x19, #0x60]
100cf2024:     	stur	q0, [x29, #-0xc0]
100cf2028:     	ldr	x8, [x19, #0x70]
100cf202c:     	stp	xzr, xzr, [x28, #0x8]
100cf2030:     	str	xzr, [x28]
100cf2034:     	str	x8, [sp, #0xe0]
100cf2038:     	ldur	q0, [x29, #-0xc0]
100cf203c:     	str	q0, [sp, #0xd0]
100cf2040:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2044:     	stur	xzr, [x29, #-0xc0]
100cf2048:     	ldr	x8, [x22]
100cf204c:     	subs	x8, x8, #0x1
100cf2050:     	str	x8, [x22]
100cf2054:     	b.ne	0x100cf2068 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a2c>
100cf2058:     	ldr	x8, [x22, #0x8]
100cf205c:     	ldr	x8, [x8, #0x30]
100cf2060:     	mov	x0, x22
100cf2064:     	blr	x8
100cf2068:     	ldr	q0, [sp, #0xd0]
100cf206c:     	stur	q0, [x29, #-0xc0]
100cf2070:     	ldr	x8, [sp, #0xe0]
100cf2074:     	stur	x8, [x29, #-0xb0]
100cf2078:     	mov	w22, #0x5c              ; =92
100cf207c:     	ldur	q0, [x29, #-0xc0]
100cf2080:     	stur	q0, [x29, #-0xa0]
100cf2084:     	ldur	x8, [x29, #-0xb0]
100cf2088:     	stur	x8, [x29, #-0x90]
100cf208c:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2090:     	stur	xzr, [x29, #-0xc0]
100cf2094:     	ldr	x0, [x19, #0x140]
100cf2098:     	str	x23, [x19, #0x140]
100cf209c:     	cbz	x0, 0x100cf20bc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a80>
100cf20a0:     	ldr	x8, [x0]
100cf20a4:     	subs	x8, x8, #0x1
100cf20a8:     	str	x8, [x0]
100cf20ac:     	b.ne	0x100cf20bc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a80>
100cf20b0:     	ldr	x8, [x0, #0x8]
100cf20b4:     	ldr	x8, [x8, #0x30]
100cf20b8:     	blr	x8
100cf20bc:     	mov	x28, #0x0               ; =0
100cf20c0:     	mov	x26, #0x0               ; =0
100cf20c4:     	mov	x27, #0x0               ; =0
100cf20c8:     	ldur	q0, [x29, #-0xa0]
100cf20cc:     	stur	q0, [x29, #-0xc0]
100cf20d0:     	ldur	x8, [x29, #-0x90]
100cf20d4:     	stur	x8, [x29, #-0xb0]
100cf20d8:     	ldr	x9, [sp, #0x58]
100cf20dc:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf20e0:     	sub	x1, x29, #0xc0
100cf20e4:     	mov	x0, x19
100cf20e8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf20ec:     	tbz	w0, #0x0, 0x100cf2e50 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2814>
100cf20f0:     	mov	w22, #0x0               ; =0
100cf20f4:     	ldur	x8, [x29, #-0xb0]
100cf20f8:     	cbz	x8, 0x100cf207c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a40>
100cf20fc:     	ldr	x9, [x8, #0x18]
100cf2100:     	cmp	x9, x20
100cf2104:     	b.ne	0x100cf207c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a40>
100cf2108:     	ldr	w8, [x8, #0x24]
100cf210c:     	str	w8, [x20, #0x28]
100cf2110:     	b	0x100cf207c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a40>
100cf2114:     	mov	x25, #0x0               ; =0
100cf2118:     	mov	x0, x19
100cf211c:     	mov	x1, #0x0                ; =0
100cf2120:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100cf2124:     	mov	x27, x0
100cf2128:     	ldr	x0, [sp, #0x58]
100cf212c:     	bl	0x1024bc734 <_MAKE_ITERATOR>
100cf2130:     	str	x0, [sp, #0x50]
100cf2134:     	cbz	x0, 0x100cf249c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e60>
100cf2138:     	mov	x26, #0x0               ; =0
100cf213c:     	ldr	x0, [sp, #0x50]
100cf2140:     	ldr	x8, [x0, #0x8]
100cf2144:     	ldr	x8, [x8, #0xe0]
100cf2148:     	mov	x22, x26
100cf214c:     	cbz	x8, 0x100cf2948 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x230c>
100cf2150:     	blr	x8
100cf2154:     	cbz	x0, 0x100cf2580 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f44>
100cf2158:     	mov	x26, x0
100cf215c:     	cbz	x22, 0x100cf21b0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b74>
100cf2160:     	ldr	x8, [x22]
100cf2164:     	subs	x8, x8, #0x1
100cf2168:     	str	x8, [x22]
100cf216c:     	b.ne	0x100cf2180 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b44>
100cf2170:     	ldr	x8, [x22, #0x8]
100cf2174:     	ldr	x8, [x8, #0x30]
100cf2178:     	mov	x0, x22
100cf217c:     	blr	x8
100cf2180:     	ldr	x8, [x26]
100cf2184:     	add	x8, x8, #0x1
100cf2188:     	str	x8, [x26]
100cf218c:     	ldr	x8, [x22]
100cf2190:     	subs	x8, x8, #0x1
100cf2194:     	str	x8, [x22]
100cf2198:     	b.ne	0x100cf21bc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b80>
100cf219c:     	ldr	x8, [x22, #0x8]
100cf21a0:     	ldr	x8, [x8, #0x30]
100cf21a4:     	mov	x0, x22
100cf21a8:     	blr	x8
100cf21ac:     	b	0x100cf21bc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b80>
100cf21b0:     	ldr	x8, [x26]
100cf21b4:     	add	x8, x8, #0x1
100cf21b8:     	str	x8, [x26]
100cf21bc:     	mov	x0, x19
100cf21c0:     	mov	x1, x26
100cf21c4:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100cf21c8:     	cbz	x0, 0x100cf24c8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e8c>
100cf21cc:     	mov	x22, x0
100cf21d0:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf21d4:     	mov	x28, x0
100cf21d8:     	ldr	x8, [x22]
100cf21dc:     	subs	x8, x8, #0x1
100cf21e0:     	str	x8, [x22]
100cf21e4:     	b.ne	0x100cf21f8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1bbc>
100cf21e8:     	ldr	x8, [x22, #0x8]
100cf21ec:     	ldr	x8, [x8, #0x30]
100cf21f0:     	mov	x0, x22
100cf21f4:     	blr	x8
100cf21f8:     	cbnz	w28, 0x100cf2214 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1bd8>
100cf21fc:     	cbz	x27, 0x100cf26cc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2090>
100cf2200:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2204:     	ldr	x1, [x8, #0xa70]
100cf2208:     	mov	x0, x27
100cf220c:     	bl	0x102411a30 <_LIST_APPEND0>
100cf2210:     	b	0x100cf213c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b00>
100cf2214:     	cmn	w28, #0x1
100cf2218:     	b.eq	0x100cf24c8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e8c>
100cf221c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2220:     	ldr	x2, [x8, #0xa28]
100cf2224:     	mov	x0, x19
100cf2228:     	ldr	x1, [sp, #0x68]
100cf222c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf2230:     	cbz	x0, 0x100cf22c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1c88>
100cf2234:     	mov	x22, x0
100cf2238:     	mov	w8, #0x64               ; =100
100cf223c:     	str	w8, [x20, #0x28]
100cf2240:     	stur	x26, [x29, #-0xa0]
100cf2244:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2248:     	ldr	x3, [x8, #0xa30]
100cf224c:     	sub	x2, x29, #0xa0
100cf2250:     	mov	x0, x19
100cf2254:     	mov	x1, x22
100cf2258:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100cf225c:     	mov	x23, x0
100cf2260:     	ldr	x8, [x22]
100cf2264:     	subs	x8, x8, #0x1
100cf2268:     	str	x8, [x22]
100cf226c:     	b.ne	0x100cf2280 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1c44>
100cf2270:     	ldr	x8, [x22, #0x8]
100cf2274:     	ldr	x8, [x8, #0x30]
100cf2278:     	mov	x0, x22
100cf227c:     	blr	x8
100cf2280:     	cbz	x23, 0x100cf22c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1c88>
100cf2284:     	ldr	x8, [x23]
100cf2288:     	subs	x8, x8, #0x1
100cf228c:     	str	x8, [x23]
100cf2290:     	b.ne	0x100cf22a4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1c68>
100cf2294:     	ldr	x8, [x23, #0x8]
100cf2298:     	ldr	x8, [x8, #0x30]
100cf229c:     	mov	x0, x23
100cf22a0:     	blr	x8
100cf22a4:     	cbz	x24, 0x100cf2444 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e08>
100cf22a8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf22ac:     	ldr	x1, [x8, #0x9b0]
100cf22b0:     	mov	x0, x24
100cf22b4:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf22b8:     	ldr	x2, [x2, #0x3a0]
100cf22bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf22c0:     	b	0x100cf2434 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1df8>
100cf22c4:     	ldr	q0, [x19, #0x60]
100cf22c8:     	stur	q0, [x29, #-0xc0]
100cf22cc:     	ldr	x8, [x19, #0x70]
100cf22d0:     	stur	x8, [x29, #-0xb0]
100cf22d4:     	stp	xzr, xzr, [x19, #0x68]
100cf22d8:     	stur	xzr, [x19, #0x60]
100cf22dc:     	mov	w1, #0x64               ; =100
100cf22e0:     	ldur	q0, [x29, #-0xc0]
100cf22e4:     	str	q0, [sp, #0xd0]
100cf22e8:     	ldur	x8, [x29, #-0xb0]
100cf22ec:     	str	x8, [sp, #0xe0]
100cf22f0:     	stp	xzr, xzr, [x29, #-0xb8]
100cf22f4:     	stur	xzr, [x29, #-0xc0]
100cf22f8:     	ldr	x28, [x19, #0x140]
100cf22fc:     	cbz	x28, 0x100cf230c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1cd0>
100cf2300:     	ldr	x8, [x28]
100cf2304:     	add	x8, x8, #0x1
100cf2308:     	str	x8, [x28]
100cf230c:     	ldr	x23, [sp, #0xe0]
100cf2310:     	mov	x0, x20
100cf2314:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf2318:     	mov	x22, x0
100cf231c:     	cbz	x23, 0x100cf2330 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1cf4>
100cf2320:     	str	x23, [x22, #0x10]
100cf2324:     	ldr	x8, [x23]
100cf2328:     	add	x8, x8, #0x1
100cf232c:     	str	x8, [x23]
100cf2330:     	ldr	x0, [sp, #0xe0]
100cf2334:     	cbz	x0, 0x100cf2354 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1d18>
100cf2338:     	ldr	x8, [x0]
100cf233c:     	subs	x8, x8, #0x1
100cf2340:     	str	x8, [x0]
100cf2344:     	b.ne	0x100cf2354 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1d18>
100cf2348:     	ldr	x8, [x0, #0x8]
100cf234c:     	ldr	x8, [x8, #0x30]
100cf2350:     	blr	x8
100cf2354:     	str	x22, [sp, #0xe0]
100cf2358:     	add	x1, sp, #0xd0
100cf235c:     	mov	x0, x19
100cf2360:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf2364:     	ldr	x8, [x19, #0x140]
100cf2368:     	ldr	x1, [x8, #0x8]
100cf236c:     	ldr	x2, [x21]
100cf2370:     	mov	x0, x19
100cf2374:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf2378:     	cbz	w0, 0x100cf2be8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x25ac>
100cf237c:     	ldr	x23, [x19, #0x140]
100cf2380:     	ldr	x8, [x23]
100cf2384:     	add	x8, x8, #0x1
100cf2388:     	str	x8, [x23]
100cf238c:     	cbz	x27, 0x100cf2c1c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x25e0>
100cf2390:     	mov	x0, x23
100cf2394:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100cf2398:     	mov	x22, x0
100cf239c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf23a0:     	add	x8, x8, #0xf78
100cf23a4:     	ldr	x2, [x8, #0x68]
100cf23a8:     	mov	x0, x19
100cf23ac:     	mov	x1, x22
100cf23b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf23b4:     	str	x0, [sp, #0x48]
100cf23b8:     	ldr	x8, [x22]
100cf23bc:     	subs	x8, x8, #0x1
100cf23c0:     	str	x8, [x22]
100cf23c4:     	b.ne	0x100cf23d8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1d9c>
100cf23c8:     	ldr	x8, [x22, #0x8]
100cf23cc:     	ldr	x8, [x8, #0x30]
100cf23d0:     	mov	x0, x22
100cf23d4:     	blr	x8
100cf23d8:     	ldr	x8, [sp, #0x48]
100cf23dc:     	cbz	x8, 0x100cf2c70 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2634>
100cf23e0:     	mov	x0, x27
100cf23e4:     	ldr	x1, [sp, #0x48]
100cf23e8:     	bl	0x10241197c <_LIST_APPEND1>
100cf23ec:     	ldr	x8, [x23]
100cf23f0:     	subs	x8, x8, #0x1
100cf23f4:     	str	x8, [x23]
100cf23f8:     	b.ne	0x100cf240c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1dd0>
100cf23fc:     	ldr	x8, [x23, #0x8]
100cf2400:     	ldr	x8, [x8, #0x30]
100cf2404:     	mov	x0, x23
100cf2408:     	blr	x8
100cf240c:     	ldr	x0, [x19, #0x140]
100cf2410:     	str	x28, [x19, #0x140]
100cf2414:     	cbz	x0, 0x100cf2434 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1df8>
100cf2418:     	ldr	x8, [x0]
100cf241c:     	subs	x8, x8, #0x1
100cf2420:     	str	x8, [x0]
100cf2424:     	b.ne	0x100cf2434 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1df8>
100cf2428:     	ldr	x8, [x0, #0x8]
100cf242c:     	ldr	x8, [x8, #0x30]
100cf2430:     	blr	x8
100cf2434:     	mov	x0, x19
100cf2438:     	bl	0x100cf04b0 <_CONSIDER_THREADING>
100cf243c:     	cbnz	w0, 0x100cf213c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1b00>
100cf2440:     	b	0x100cf2ba0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2564>
100cf2444:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2448:     	ldr	x2, [x8, #0xa80]
100cf244c:     	sub	x1, x29, #0xc0
100cf2450:     	mov	x0, x19
100cf2454:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf2458:     	ldur	x8, [x29, #-0xc0]
100cf245c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2460:     	ldr	x9, [x9, #0x388]
100cf2464:     	cmp	x8, x9
100cf2468:     	b.eq	0x100cf2488 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e4c>
100cf246c:     	cbz	x8, 0x100cf2488 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1e4c>
100cf2470:     	sub	x1, x29, #0xc0
100cf2474:     	sub	x8, x29, #0xc0
100cf2478:     	orr	x2, x8, #0x8
100cf247c:     	add	x3, x8, #0x10
100cf2480:     	mov	x0, x19
100cf2484:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf2488:     	ldur	x1, [x29, #-0xb8]
100cf248c:     	ldr	x0, [x19, #0x140]
100cf2490:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf2494:     	mov	w1, #0x65               ; =101
100cf2498:     	b	0x100cf22e0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1ca4>
100cf249c:     	mov	x28, #0x0               ; =0
100cf24a0:     	mov	x26, #0x0               ; =0
100cf24a4:     	ldr	q0, [x19, #0x60]
100cf24a8:     	stur	q0, [x29, #-0xc0]
100cf24ac:     	ldr	x8, [x19, #0x70]
100cf24b0:     	stur	x8, [x29, #-0xb0]
100cf24b4:     	stp	xzr, xzr, [x19, #0x68]
100cf24b8:     	str	xzr, [x19, #0x60]
100cf24bc:     	mov	w22, #0x5f              ; =95
100cf24c0:     	ldr	x9, [sp, #0x58]
100cf24c4:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf24c8:     	ldr	q0, [x19, #0x60]
100cf24cc:     	stur	q0, [x29, #-0xc0]
100cf24d0:     	ldr	x8, [x19, #0x70]
100cf24d4:     	stur	x8, [x29, #-0xb0]
100cf24d8:     	stp	xzr, xzr, [x19, #0x68]
100cf24dc:     	stur	xzr, [x19, #0x60]
100cf24e0:     	mov	w22, #0x60              ; =96
100cf24e4:     	b	0x100cf2720 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20e4>
100cf24e8:     	ldr	x2, [x23, #0x988]
100cf24ec:     	sub	x1, x29, #0xc0
100cf24f0:     	mov	x0, x19
100cf24f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf24f8:     	mov	x28, #0x0               ; =0
100cf24fc:     	mov	x27, #0x0               ; =0
100cf2500:     	mov	x25, #0x0               ; =0
100cf2504:     	mov	x24, #0x0               ; =0
100cf2508:     	mov	w22, #0x3c              ; =60
100cf250c:     	ldr	x9, [sp, #0x58]
100cf2510:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf2514:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2518:     	ldr	x2, [x8, #0x910]
100cf251c:     	sub	x1, x29, #0xc0
100cf2520:     	mov	x0, x19
100cf2524:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf2528:     	mov	w22, #0x3e              ; =62
100cf252c:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf2530:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2534:     	ldr	x2, [x8, #0x9c8]
100cf2538:     	sub	x1, x29, #0xc0
100cf253c:     	mov	x0, x19
100cf2540:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf2544:     	mov	w22, #0x43              ; =67
100cf2548:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf254c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2550:     	ldr	x2, [x8, #0x940]
100cf2554:     	sub	x1, x29, #0xc0
100cf2558:     	mov	x0, x19
100cf255c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf2560:     	mov	w22, #0x44              ; =68
100cf2564:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf2568:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf256c:     	ldr	x1, [x8, #0xa58]
100cf2570:     	mov	x0, x24
100cf2574:     	mov	x2, x22
100cf2578:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf257c:     	b	0x100cf2690 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2054>
100cf2580:     	mov	x26, x22
100cf2584:     	mov	x0, x19
100cf2588:     	bl	0x100cf02c8 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100cf258c:     	tbz	w0, #0x0, 0x100cf2964 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2328>
100cf2590:     	cbz	x26, 0x100cf25b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f78>
100cf2594:     	ldr	x8, [x26]
100cf2598:     	subs	x8, x8, #0x1
100cf259c:     	str	x8, [x26]
100cf25a0:     	b.ne	0x100cf25b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f78>
100cf25a4:     	ldr	x8, [x26, #0x8]
100cf25a8:     	ldr	x8, [x8, #0x30]
100cf25ac:     	mov	x0, x26
100cf25b0:     	blr	x8
100cf25b4:     	ldr	x9, [sp, #0x50]
100cf25b8:     	ldr	x8, [x9]
100cf25bc:     	subs	x8, x8, #0x1
100cf25c0:     	str	x8, [x9]
100cf25c4:     	b.ne	0x100cf25d8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f9c>
100cf25c8:     	ldr	x0, [sp, #0x50]
100cf25cc:     	ldr	x8, [x0, #0x8]
100cf25d0:     	ldr	x8, [x8, #0x30]
100cf25d4:     	blr	x8
100cf25d8:     	cbz	x27, 0x100cf2794 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2158>
100cf25dc:     	mov	x0, x27
100cf25e0:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf25e4:     	cbz	w0, 0x100cf28ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2270>
100cf25e8:     	cmn	w0, #0x1
100cf25ec:     	b.ne	0x100cf2814 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x21d8>
100cf25f0:     	mov	x28, #0x0               ; =0
100cf25f4:     	ldr	q0, [x19, #0x60]
100cf25f8:     	stur	q0, [x29, #-0xc0]
100cf25fc:     	ldr	x8, [x19, #0x70]
100cf2600:     	stur	x8, [x29, #-0xb0]
100cf2604:     	stp	xzr, xzr, [x19, #0x68]
100cf2608:     	stur	xzr, [x19, #0x60]
100cf260c:     	b	0x100cf27ec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x21b0>
100cf2610:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2614:     	ldr	x1, [x8, #0xa60]
100cf2618:     	mov	x0, x24
100cf261c:     	mov	x2, x26
100cf2620:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf2624:     	ldr	x8, [x26]
100cf2628:     	subs	x8, x8, #0x1
100cf262c:     	str	x8, [x26]
100cf2630:     	b.ne	0x100cf2664 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2028>
100cf2634:     	ldr	x8, [x26, #0x8]
100cf2638:     	ldr	x8, [x8, #0x30]
100cf263c:     	mov	x0, x26
100cf2640:     	blr	x8
100cf2644:     	ldr	x8, [x22]
100cf2648:     	subs	x8, x8, #0x1
100cf264c:     	str	x8, [x22]
100cf2650:     	b.eq	0x100cf2674 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2038>
100cf2654:     	ldr	x22, [x19, #0x140]
100cf2658:     	str	x23, [x19, #0x140]
100cf265c:     	cbz	x22, 0x100cf2118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1adc>
100cf2660:     	b	0x100cf2690 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2054>
100cf2664:     	ldr	x8, [x22]
100cf2668:     	subs	x8, x8, #0x1
100cf266c:     	str	x8, [x22]
100cf2670:     	b.ne	0x100cf2654 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2018>
100cf2674:     	ldr	x8, [x22, #0x8]
100cf2678:     	ldr	x8, [x8, #0x30]
100cf267c:     	mov	x0, x22
100cf2680:     	blr	x8
100cf2684:     	ldr	x22, [x19, #0x140]
100cf2688:     	str	x23, [x19, #0x140]
100cf268c:     	cbz	x22, 0x100cf2118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1adc>
100cf2690:     	ldr	x8, [x22]
100cf2694:     	subs	x8, x8, #0x1
100cf2698:     	str	x8, [x22]
100cf269c:     	b.ne	0x100cf2118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1adc>
100cf26a0:     	ldr	x8, [x22, #0x8]
100cf26a4:     	ldr	x8, [x8, #0x30]
100cf26a8:     	mov	x0, x22
100cf26ac:     	blr	x8
100cf26b0:     	b	0x100cf2118 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1adc>
100cf26b4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf26b8:     	ldr	x1, [x8, #0xa40]
100cf26bc:     	mov	x0, x24
100cf26c0:     	mov	x2, x25
100cf26c4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf26c8:     	b	0x100cf1eb0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1874>
100cf26cc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf26d0:     	ldr	x2, [x8, #0xa68]
100cf26d4:     	sub	x1, x29, #0xc0
100cf26d8:     	mov	x0, x19
100cf26dc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf26e0:     	ldur	x8, [x29, #-0xc0]
100cf26e4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf26e8:     	ldr	x9, [x9, #0x388]
100cf26ec:     	cmp	x8, x9
100cf26f0:     	b.eq	0x100cf2710 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20d4>
100cf26f4:     	cbz	x8, 0x100cf2710 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20d4>
100cf26f8:     	sub	x1, x29, #0xc0
100cf26fc:     	sub	x8, x29, #0xc0
100cf2700:     	orr	x2, x8, #0x8
100cf2704:     	add	x3, x8, #0x10
100cf2708:     	mov	x0, x19
100cf270c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf2710:     	ldur	x1, [x29, #-0xb8]
100cf2714:     	ldr	x0, [x19, #0x140]
100cf2718:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf271c:     	mov	w22, #0x61              ; =97
100cf2720:     	ldur	q0, [x29, #-0xc0]
100cf2724:     	str	q0, [sp, #0x90]
100cf2728:     	ldur	x8, [x29, #-0xb0]
100cf272c:     	str	x8, [sp, #0xa0]
100cf2730:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2734:     	stur	xzr, [x29, #-0xc0]
100cf2738:     	ldr	x8, [x26]
100cf273c:     	subs	x8, x8, #0x1
100cf2740:     	str	x8, [x26]
100cf2744:     	b.ne	0x100cf2758 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x211c>
100cf2748:     	ldr	x8, [x26, #0x8]
100cf274c:     	ldr	x8, [x8, #0x30]
100cf2750:     	mov	x0, x26
100cf2754:     	blr	x8
100cf2758:     	ldr	x9, [sp, #0x50]
100cf275c:     	ldr	x8, [x9]
100cf2760:     	subs	x8, x8, #0x1
100cf2764:     	str	x8, [x9]
100cf2768:     	b.ne	0x100cf277c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2140>
100cf276c:     	ldr	x0, [sp, #0x50]
100cf2770:     	ldr	x8, [x0, #0x8]
100cf2774:     	ldr	x8, [x8, #0x30]
100cf2778:     	blr	x8
100cf277c:     	mov	x28, #0x0               ; =0
100cf2780:     	ldr	q0, [sp, #0x90]
100cf2784:     	stur	q0, [x29, #-0xc0]
100cf2788:     	ldr	x8, [sp, #0xa0]
100cf278c:     	b	0x100cf20d4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a98>
100cf2790:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100cf2794:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2798:     	ldr	x2, [x8, #0xa68]
100cf279c:     	sub	x1, x29, #0xc0
100cf27a0:     	mov	x0, x19
100cf27a4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf27a8:     	ldur	x8, [x29, #-0xc0]
100cf27ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf27b0:     	ldr	x9, [x9, #0x388]
100cf27b4:     	cmp	x8, x9
100cf27b8:     	b.eq	0x100cf27d8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x219c>
100cf27bc:     	cbz	x8, 0x100cf27d8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x219c>
100cf27c0:     	sub	x1, x29, #0xc0
100cf27c4:     	sub	x8, x29, #0xc0
100cf27c8:     	orr	x2, x8, #0x8
100cf27cc:     	add	x3, x8, #0x10
100cf27d0:     	mov	x0, x19
100cf27d4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf27d8:     	ldur	x1, [x29, #-0xb8]
100cf27dc:     	ldr	x0, [x19, #0x140]
100cf27e0:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf27e4:     	mov	x28, #0x0               ; =0
100cf27e8:     	mov	x27, #0x0               ; =0
100cf27ec:     	mov	w22, #0x68              ; =104
100cf27f0:     	ldr	x9, [sp, #0x58]
100cf27f4:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf27f8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf27fc:     	ldr	x2, [x8, #0xa00]
100cf2800:     	sub	x1, x29, #0xc0
100cf2804:     	mov	x0, x19
100cf2808:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf280c:     	mov	w22, #0x48              ; =72
100cf2810:     	b	0x100cf1608 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0xfcc>
100cf2814:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2818:     	ldr	x0, [x8, #0xa88]
100cf281c:     	bl	0x100cf37c4 <_LOOKUP_BUILTIN>
100cf2820:     	mov	x22, x0
100cf2824:     	mov	x0, x27
100cf2828:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100cf282c:     	mov	x28, x0
100cf2830:     	cbz	x0, 0x100cf2bc4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2588>
100cf2834:     	mov	w8, #0x69               ; =105
100cf2838:     	str	w8, [x20, #0x28]
100cf283c:     	mov	x0, x19
100cf2840:     	mov	x1, x22
100cf2844:     	mov	x2, x28
100cf2848:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf284c:     	mov	x22, x0
100cf2850:     	ldr	x8, [x28]
100cf2854:     	subs	x8, x8, #0x1
100cf2858:     	str	x8, [x28]
100cf285c:     	b.ne	0x100cf2870 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2234>
100cf2860:     	ldr	x8, [x28, #0x8]
100cf2864:     	ldr	x8, [x8, #0x30]
100cf2868:     	mov	x0, x28
100cf286c:     	blr	x8
100cf2870:     	cbz	x22, 0x100cf2bc0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2584>
100cf2874:     	cbz	x24, 0x100cf2d84 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2748>
100cf2878:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf287c:     	ldr	x1, [x8, #0xa90]
100cf2880:     	mov	x0, x24
100cf2884:     	mov	x2, x22
100cf2888:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf288c:     	ldr	x8, [x22]
100cf2890:     	subs	x8, x8, #0x1
100cf2894:     	str	x8, [x22]
100cf2898:     	b.ne	0x100cf28ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2270>
100cf289c:     	ldr	x8, [x22, #0x8]
100cf28a0:     	ldr	x8, [x8, #0x30]
100cf28a4:     	mov	x0, x22
100cf28a8:     	blr	x8
100cf28ac:     	ldr	x0, [sp, #0x58]
100cf28b0:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf28b4:     	cmp	w0, #0x1
100cf28b8:     	b.eq	0x100cf29a8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x236c>
100cf28bc:     	cmn	w0, #0x1
100cf28c0:     	b.eq	0x100cf2b78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x253c>
100cf28c4:     	ldr	x0, [sp, #0x58]
100cf28c8:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf28cc:     	cmn	w0, #0x1
100cf28d0:     	b.eq	0x100cf2b78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x253c>
100cf28d4:     	cbnz	x24, 0x100cf2a1c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x23e0>
100cf28d8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf28dc:     	ldr	x2, [x8, #0xa80]
100cf28e0:     	sub	x1, x29, #0xc0
100cf28e4:     	mov	x0, x19
100cf28e8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf28ec:     	ldur	x8, [x29, #-0xc0]
100cf28f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf28f4:     	ldr	x9, [x9, #0x388]
100cf28f8:     	cmp	x8, x9
100cf28fc:     	b.eq	0x100cf291c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x22e0>
100cf2900:     	cbz	x8, 0x100cf291c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x22e0>
100cf2904:     	sub	x1, x29, #0xc0
100cf2908:     	sub	x8, x29, #0xc0
100cf290c:     	orr	x2, x8, #0x8
100cf2910:     	add	x3, x8, #0x10
100cf2914:     	mov	x0, x19
100cf2918:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf291c:     	ldur	x1, [x29, #-0xb8]
100cf2920:     	ldr	x0, [x19, #0x140]
100cf2924:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf2928:     	mov	x28, #0x0               ; =0
100cf292c:     	mov	x24, #0x0               ; =0
100cf2930:     	b	0x100cf2e44 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2808>
100cf2934:     	sub	x1, x29, #0xc0
100cf2938:     	mov	x0, x19
100cf293c:     	mov	x2, x22
100cf2940:     	bl	0x1024bcbfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.3>
100cf2944:     	b	0x100cf16dc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x10a0>
100cf2948:     	mov	x1, x0
100cf294c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cf2950:     	add	x0, x0, #0x9c7
100cf2954:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100cf2958:     	mov	x0, x19
100cf295c:     	bl	0x100cf02c8 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100cf2960:     	tbnz	w0, #0x0, 0x100cf2590 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1f54>
100cf2964:     	ldr	q0, [x19, #0x60]
100cf2968:     	stur	q0, [x29, #-0xc0]
100cf296c:     	ldr	x8, [x19, #0x70]
100cf2970:     	stp	xzr, xzr, [x19, #0x68]
100cf2974:     	stur	xzr, [x19, #0x60]
100cf2978:     	str	x8, [sp, #0xa0]
100cf297c:     	ldur	q0, [x29, #-0xc0]
100cf2980:     	str	q0, [sp, #0x90]
100cf2984:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2988:     	stur	xzr, [x29, #-0xc0]
100cf298c:     	mov	w22, #0x5f              ; =95
100cf2990:     	cbnz	x26, 0x100cf2738 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20fc>
100cf2994:     	b	0x100cf2758 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x211c>
100cf2998:     	mov	w22, #0x4a              ; =74
100cf299c:     	ldur	x8, [x29, #-0xb0]
100cf29a0:     	cbnz	x8, 0x100cf1840 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1204>
100cf29a4:     	b	0x100cf18b4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1278>
100cf29a8:     	cbz	x24, 0x100cf2d28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x26ec>
100cf29ac:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf29b0:     	ldr	x2, [x8, #0x9b0]
100cf29b4:     	mov	x0, x19
100cf29b8:     	mov	x1, x24
100cf29bc:     	bl	0x100cf3860 <_LOOKUP_SUBSCRIPT>
100cf29c0:     	cbz	x0, 0x100cf2b78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x253c>
100cf29c4:     	mov	x22, x0
100cf29c8:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf29cc:     	mov	x28, x0
100cf29d0:     	ldr	x8, [x22]
100cf29d4:     	subs	x8, x8, #0x1
100cf29d8:     	str	x8, [x22]
100cf29dc:     	b.ne	0x100cf29f0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x23b4>
100cf29e0:     	ldr	x8, [x22, #0x8]
100cf29e4:     	ldr	x8, [x8, #0x30]
100cf29e8:     	mov	x0, x22
100cf29ec:     	blr	x8
100cf29f0:     	cmn	w28, #0x1
100cf29f4:     	b.eq	0x100cf2b78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x253c>
100cf29f8:     	cmp	w28, #0x0
100cf29fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2a00:     	ldr	x8, [x8, #0x380]
100cf2a04:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2a08:     	ldr	x9, [x9, #0x3a0]
100cf2a0c:     	csel	x0, x9, x8, eq
100cf2a10:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf2a14:     	cmn	w0, #0x1
100cf2a18:     	b.eq	0x100cf2b78 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x253c>
100cf2a1c:     	cmp	w0, #0x0
100cf2a20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2a24:     	ldr	x8, [x8, #0x380]
100cf2a28:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2a2c:     	ldr	x9, [x9, #0x3a0]
100cf2a30:     	csel	x3, x8, x9, eq
100cf2a34:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2a38:     	ldr	x2, [x8, #0x9b8]
100cf2a3c:     	mov	x0, x19
100cf2a40:     	mov	x1, x24
100cf2a44:     	bl	0x100cf3ac8 <_SET_SUBSCRIPT>
100cf2a48:     	tbz	w0, #0x0, 0x100cf2e28 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x27ec>
100cf2a4c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2a50:     	ldr	x2, [x8, #0x990]
100cf2a54:     	mov	x0, x19
100cf2a58:     	mov	x1, x24
100cf2a5c:     	bl	0x100cf3860 <_LOOKUP_SUBSCRIPT>
100cf2a60:     	cbz	x0, 0x100cf2ef0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28b4>
100cf2a64:     	mov	x22, x0
100cf2a68:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf2a6c:     	mov	x28, x0
100cf2a70:     	ldr	x8, [x22]
100cf2a74:     	subs	x8, x8, #0x1
100cf2a78:     	str	x8, [x22]
100cf2a7c:     	b.ne	0x100cf2a90 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2454>
100cf2a80:     	ldr	x8, [x22, #0x8]
100cf2a84:     	ldr	x8, [x8, #0x30]
100cf2a88:     	mov	x0, x22
100cf2a8c:     	blr	x8
100cf2a90:     	cbz	w28, 0x100cf2e60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2824>
100cf2a94:     	cmn	w28, #0x1
100cf2a98:     	b.eq	0x100cf2ef0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28b4>
100cf2a9c:     	mov	w8, #0x70               ; =112
100cf2aa0:     	str	w8, [x20, #0x28]
100cf2aa4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2aa8:     	ldr	x2, [x8, #0xaa8]
100cf2aac:     	mov	x0, x19
100cf2ab0:     	ldr	x1, [sp, #0x68]
100cf2ab4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100cf2ab8:     	mov	x28, x0
100cf2abc:     	cbz	x0, 0x100cf2f18 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28dc>
100cf2ac0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf2ac4:     	add	x8, x8, #0xf78
100cf2ac8:     	ldr	x2, [x8, #0x160]
100cf2acc:     	mov	x0, x19
100cf2ad0:     	mov	x1, x28
100cf2ad4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf2ad8:     	cbz	x0, 0x100cf2fe8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29ac>
100cf2adc:     	mov	x22, x0
100cf2ae0:     	mov	w8, #0x71               ; =113
100cf2ae4:     	str	w8, [x20, #0x28]
100cf2ae8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2aec:     	ldr	x2, [x8, #0xab0]
100cf2af0:     	mov	x0, x19
100cf2af4:     	mov	x1, x22
100cf2af8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100cf2afc:     	mov	x23, x0
100cf2b00:     	ldr	x8, [x22]
100cf2b04:     	subs	x8, x8, #0x1
100cf2b08:     	str	x8, [x22]
100cf2b0c:     	b.ne	0x100cf2b20 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x24e4>
100cf2b10:     	ldr	x8, [x22, #0x8]
100cf2b14:     	ldr	x8, [x8, #0x30]
100cf2b18:     	mov	x0, x22
100cf2b1c:     	blr	x8
100cf2b20:     	cbz	x23, 0x100cf2fe8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29ac>
100cf2b24:     	mov	x0, x23
100cf2b28:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf2b2c:     	cmp	w0, #0x1
100cf2b30:     	b.eq	0x100cf2f70 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2934>
100cf2b34:     	cmn	w0, #0x1
100cf2b38:     	b.ne	0x100cf2f38 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28fc>
100cf2b3c:     	ldr	q0, [x19, #0x60]
100cf2b40:     	stur	q0, [x29, #-0xc0]
100cf2b44:     	ldr	x8, [x19, #0x70]
100cf2b48:     	stur	x8, [x29, #-0xb0]
100cf2b4c:     	stp	xzr, xzr, [x19, #0x68]
100cf2b50:     	stur	xzr, [x19, #0x60]
100cf2b54:     	ldr	x8, [x23]
100cf2b58:     	subs	x8, x8, #0x1
100cf2b5c:     	str	x8, [x23]
100cf2b60:     	b.ne	0x100cf3000 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29c4>
100cf2b64:     	ldr	x8, [x23, #0x8]
100cf2b68:     	ldr	x8, [x8, #0x30]
100cf2b6c:     	mov	x0, x23
100cf2b70:     	blr	x8
100cf2b74:     	b	0x100cf3000 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29c4>
100cf2b78:     	mov	x28, #0x0               ; =0
100cf2b7c:     	ldr	q0, [x19, #0x60]
100cf2b80:     	stur	q0, [x29, #-0xc0]
100cf2b84:     	ldr	x8, [x19, #0x70]
100cf2b88:     	stur	x8, [x29, #-0xb0]
100cf2b8c:     	stp	xzr, xzr, [x19, #0x68]
100cf2b90:     	stur	xzr, [x19, #0x60]
100cf2b94:     	mov	w22, #0x6b              ; =107
100cf2b98:     	ldr	x9, [sp, #0x58]
100cf2b9c:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf2ba0:     	ldr	q0, [x19, #0x60]
100cf2ba4:     	stur	q0, [x29, #-0xc0]
100cf2ba8:     	ldr	x8, [x19, #0x70]
100cf2bac:     	stur	x8, [x29, #-0xb0]
100cf2bb0:     	stp	xzr, xzr, [x19, #0x68]
100cf2bb4:     	stur	xzr, [x19, #0x60]
100cf2bb8:     	mov	w22, #0x5f              ; =95
100cf2bbc:     	b	0x100cf2720 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20e4>
100cf2bc0:     	mov	x28, #0x0               ; =0
100cf2bc4:     	ldr	q0, [x19, #0x60]
100cf2bc8:     	stur	q0, [x29, #-0xc0]
100cf2bcc:     	ldr	x8, [x19, #0x70]
100cf2bd0:     	stur	x8, [x29, #-0xb0]
100cf2bd4:     	stp	xzr, xzr, [x19, #0x68]
100cf2bd8:     	stur	xzr, [x19, #0x60]
100cf2bdc:     	mov	w22, #0x69              ; =105
100cf2be0:     	ldr	x9, [sp, #0x58]
100cf2be4:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf2be8:     	sub	x1, x29, #0xc0
100cf2bec:     	mov	x0, x19
100cf2bf0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf2bf4:     	tbz	w0, #0x0, 0x100cf3420 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2de4>
100cf2bf8:     	mov	w22, #0x0               ; =0
100cf2bfc:     	ldur	x8, [x29, #-0xb0]
100cf2c00:     	cbz	x8, 0x100cf2cd4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2698>
100cf2c04:     	ldr	x9, [x8, #0x18]
100cf2c08:     	cmp	x9, x20
100cf2c0c:     	b.ne	0x100cf2cd4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2698>
100cf2c10:     	ldr	w8, [x8, #0x24]
100cf2c14:     	str	w8, [x20, #0x28]
100cf2c18:     	b	0x100cf2cd4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2698>
100cf2c1c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2c20:     	ldr	x2, [x8, #0xa68]
100cf2c24:     	sub	x1, x29, #0xc0
100cf2c28:     	mov	x0, x19
100cf2c2c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf2c30:     	ldur	x8, [x29, #-0xc0]
100cf2c34:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2c38:     	ldr	x9, [x9, #0x388]
100cf2c3c:     	cmp	x8, x9
100cf2c40:     	b.eq	0x100cf2c60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2624>
100cf2c44:     	cbz	x8, 0x100cf2c60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2624>
100cf2c48:     	sub	x1, x29, #0xc0
100cf2c4c:     	sub	x8, x29, #0xc0
100cf2c50:     	orr	x2, x8, #0x8
100cf2c54:     	add	x3, x8, #0x10
100cf2c58:     	mov	x0, x19
100cf2c5c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf2c60:     	ldur	x1, [x29, #-0xb8]
100cf2c64:     	ldr	x0, [x19, #0x140]
100cf2c68:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf2c6c:     	b	0x100cf2c88 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x264c>
100cf2c70:     	ldr	q0, [x19, #0x60]
100cf2c74:     	stur	q0, [x29, #-0xc0]
100cf2c78:     	ldr	x8, [x19, #0x70]
100cf2c7c:     	stur	x8, [x29, #-0xb0]
100cf2c80:     	stp	xzr, xzr, [x19, #0x68]
100cf2c84:     	stur	xzr, [x19, #0x60]
100cf2c88:     	ldur	q0, [x29, #-0xc0]
100cf2c8c:     	stur	q0, [x29, #-0xa0]
100cf2c90:     	ldur	x8, [x29, #-0xb0]
100cf2c94:     	stur	x8, [x29, #-0x90]
100cf2c98:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2c9c:     	stur	xzr, [x29, #-0xc0]
100cf2ca0:     	ldr	x8, [x23]
100cf2ca4:     	subs	x8, x8, #0x1
100cf2ca8:     	str	x8, [x23]
100cf2cac:     	b.ne	0x100cf2cc0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2684>
100cf2cb0:     	ldr	x8, [x23, #0x8]
100cf2cb4:     	ldr	x8, [x8, #0x30]
100cf2cb8:     	mov	x0, x23
100cf2cbc:     	blr	x8
100cf2cc0:     	ldur	q0, [x29, #-0xa0]
100cf2cc4:     	stur	q0, [x29, #-0xc0]
100cf2cc8:     	ldur	x8, [x29, #-0x90]
100cf2ccc:     	stur	x8, [x29, #-0xb0]
100cf2cd0:     	mov	w22, #0x67              ; =103
100cf2cd4:     	ldur	q0, [x29, #-0xc0]
100cf2cd8:     	str	q0, [sp, #0xb0]
100cf2cdc:     	ldur	x8, [x29, #-0xb0]
100cf2ce0:     	str	x8, [sp, #0xc0]
100cf2ce4:     	stp	xzr, xzr, [x29, #-0xb8]
100cf2ce8:     	stur	xzr, [x29, #-0xc0]
100cf2cec:     	ldr	x0, [x19, #0x140]
100cf2cf0:     	str	x28, [x19, #0x140]
100cf2cf4:     	cbz	x0, 0x100cf2d14 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x26d8>
100cf2cf8:     	ldr	x8, [x0]
100cf2cfc:     	subs	x8, x8, #0x1
100cf2d00:     	str	x8, [x0]
100cf2d04:     	b.ne	0x100cf2d14 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x26d8>
100cf2d08:     	ldr	x8, [x0, #0x8]
100cf2d0c:     	ldr	x8, [x8, #0x30]
100cf2d10:     	blr	x8
100cf2d14:     	ldr	q0, [sp, #0xb0]
100cf2d18:     	stur	q0, [x29, #-0xc0]
100cf2d1c:     	ldr	x8, [sp, #0xc0]
100cf2d20:     	stur	x8, [x29, #-0xb0]
100cf2d24:     	b	0x100cf2720 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x20e4>
100cf2d28:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2d2c:     	ldr	x2, [x8, #0xa80]
100cf2d30:     	sub	x1, x29, #0xc0
100cf2d34:     	mov	x0, x19
100cf2d38:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf2d3c:     	ldur	x8, [x29, #-0xc0]
100cf2d40:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2d44:     	ldr	x9, [x9, #0x388]
100cf2d48:     	cmp	x8, x9
100cf2d4c:     	b.eq	0x100cf2d6c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2730>
100cf2d50:     	cbz	x8, 0x100cf2d6c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2730>
100cf2d54:     	sub	x1, x29, #0xc0
100cf2d58:     	sub	x8, x29, #0xc0
100cf2d5c:     	orr	x2, x8, #0x8
100cf2d60:     	add	x3, x8, #0x10
100cf2d64:     	mov	x0, x19
100cf2d68:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf2d6c:     	ldur	x1, [x29, #-0xb8]
100cf2d70:     	ldr	x0, [x19, #0x140]
100cf2d74:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf2d78:     	mov	x28, #0x0               ; =0
100cf2d7c:     	mov	x24, #0x0               ; =0
100cf2d80:     	b	0x100cf2b94 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2558>
100cf2d84:     	ldr	x8, [x22]
100cf2d88:     	subs	x8, x8, #0x1
100cf2d8c:     	str	x8, [x22]
100cf2d90:     	b.ne	0x100cf2da4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2768>
100cf2d94:     	ldr	x8, [x22, #0x8]
100cf2d98:     	ldr	x8, [x8, #0x30]
100cf2d9c:     	mov	x0, x22
100cf2da0:     	blr	x8
100cf2da4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2da8:     	ldr	x2, [x8, #0xa80]
100cf2dac:     	sub	x1, x29, #0xc0
100cf2db0:     	mov	x0, x19
100cf2db4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cf2db8:     	ldur	x8, [x29, #-0xc0]
100cf2dbc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf2dc0:     	ldr	x9, [x9, #0x388]
100cf2dc4:     	cmp	x8, x9
100cf2dc8:     	b.eq	0x100cf2de8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x27ac>
100cf2dcc:     	cbz	x8, 0x100cf2de8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x27ac>
100cf2dd0:     	sub	x1, x29, #0xc0
100cf2dd4:     	sub	x8, x29, #0xc0
100cf2dd8:     	orr	x2, x8, #0x8
100cf2ddc:     	add	x3, x8, #0x10
100cf2de0:     	mov	x0, x19
100cf2de4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf2de8:     	ldur	x1, [x29, #-0xb8]
100cf2dec:     	ldr	x0, [x19, #0x140]
100cf2df0:     	bl	0x100cf03e0 <_CHAIN_EXCEPTION>
100cf2df4:     	mov	x28, #0x0               ; =0
100cf2df8:     	mov	x24, #0x0               ; =0
100cf2dfc:     	b	0x100cf2bdc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x25a0>
100cf2e00:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2e04:     	ldr	x2, [x8, #0x910]
100cf2e08:     	sub	x1, x29, #0xc0
100cf2e0c:     	mov	x0, x19
100cf2e10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf2e14:     	b	0x100cf1a9c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1460>
100cf2e18:     	mov	w22, #0x51              ; =81
100cf2e1c:     	ldur	x8, [x29, #-0xb0]
100cf2e20:     	cbnz	x8, 0x100cf1d88 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x174c>
100cf2e24:     	b	0x100cf1dfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x17c0>
100cf2e28:     	mov	x28, #0x0               ; =0
100cf2e2c:     	ldr	q0, [x19, #0x60]
100cf2e30:     	stur	q0, [x29, #-0xc0]
100cf2e34:     	ldr	x8, [x19, #0x70]
100cf2e38:     	stur	x8, [x29, #-0xb0]
100cf2e3c:     	stp	xzr, xzr, [x19, #0x68]
100cf2e40:     	stur	xzr, [x19, #0x60]
100cf2e44:     	mov	w22, #0x6a              ; =106
100cf2e48:     	ldr	x9, [sp, #0x58]
100cf2e4c:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf2e50:     	mov	w22, #0x59              ; =89
100cf2e54:     	ldur	x8, [x29, #-0xb0]
100cf2e58:     	cbnz	x8, 0x100cf20fc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1ac0>
100cf2e5c:     	b	0x100cf207c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x1a40>
100cf2e60:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2e64:     	ldr	x2, [x8, #0x9a0]
100cf2e68:     	mov	x0, x19
100cf2e6c:     	mov	x1, x24
100cf2e70:     	bl	0x100cf3860 <_LOOKUP_SUBSCRIPT>
100cf2e74:     	cbz	x0, 0x100cf2ef0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28b4>
100cf2e78:     	mov	x22, x0
100cf2e7c:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf2e80:     	mov	x28, x0
100cf2e84:     	ldr	x8, [x22]
100cf2e88:     	subs	x8, x8, #0x1
100cf2e8c:     	str	x8, [x22]
100cf2e90:     	b.ne	0x100cf2ea4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2868>
100cf2e94:     	ldr	x8, [x22, #0x8]
100cf2e98:     	ldr	x8, [x8, #0x30]
100cf2e9c:     	mov	x0, x22
100cf2ea0:     	blr	x8
100cf2ea4:     	cbnz	w28, 0x100cf2a94 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2458>
100cf2ea8:     	bl	0x100cf3458 <_module_var_accessor_backend$services$outbound_http_transport$ssl>
100cf2eac:     	cbz	x0, 0x100cf3440 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2e04>
100cf2eb0:     	mov	x1, x0
100cf2eb4:     	mov	w8, #0x6e               ; =110
100cf2eb8:     	str	w8, [x20, #0x28]
100cf2ebc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2ec0:     	add	x8, x8, #0xa98
100cf2ec4:     	ldp	x2, x8, [x8]
100cf2ec8:     	ldr	x3, [x8, #0x18]
100cf2ecc:     	mov	x0, x19
100cf2ed0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cf2ed4:     	cbz	x0, 0x100cf33f8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2dbc>
100cf2ed8:     	stur	x0, [x29, #-0xc0]
100cf2edc:     	sub	x1, x29, #0xc0
100cf2ee0:     	mov	x0, x19
100cf2ee4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cf2ee8:     	mov	x28, #0x0               ; =0
100cf2eec:     	b	0x100cf3414 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2dd8>
100cf2ef0:     	mov	x28, #0x0               ; =0
100cf2ef4:     	ldr	q0, [x19, #0x60]
100cf2ef8:     	stur	q0, [x29, #-0xc0]
100cf2efc:     	ldr	x8, [x19, #0x70]
100cf2f00:     	stur	x8, [x29, #-0xb0]
100cf2f04:     	stp	xzr, xzr, [x19, #0x68]
100cf2f08:     	stur	xzr, [x19, #0x60]
100cf2f0c:     	mov	w22, #0x6d              ; =109
100cf2f10:     	ldr	x9, [sp, #0x58]
100cf2f14:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf2f18:     	ldr	q0, [x19, #0x60]
100cf2f1c:     	stur	q0, [x29, #-0xc0]
100cf2f20:     	ldr	x8, [x19, #0x70]
100cf2f24:     	stur	x8, [x29, #-0xb0]
100cf2f28:     	stp	xzr, xzr, [x19, #0x68]
100cf2f2c:     	stur	xzr, [x19, #0x60]
100cf2f30:     	mov	w1, #0x70               ; =112
100cf2f34:     	b	0x100cf3004 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29c8>
100cf2f38:     	ldr	x8, [x23]
100cf2f3c:     	subs	x8, x8, #0x1
100cf2f40:     	str	x8, [x23]
100cf2f44:     	b.ne	0x100cf2f58 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x291c>
100cf2f48:     	ldr	x8, [x23, #0x8]
100cf2f4c:     	ldr	x8, [x8, #0x30]
100cf2f50:     	mov	x0, x23
100cf2f54:     	blr	x8
100cf2f58:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf2f5c:     	add	x8, x8, #0xf78
100cf2f60:     	ldr	x23, [x8, #0x10]
100cf2f64:     	ldr	x8, [x23]
100cf2f68:     	add	x8, x8, #0x1
100cf2f6c:     	str	x8, [x23]
100cf2f70:     	mov	x0, x23
100cf2f74:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100cf2f78:     	str	x0, [sp, #0x50]
100cf2f7c:     	ldr	x8, [x23]
100cf2f80:     	subs	x8, x8, #0x1
100cf2f84:     	str	x8, [x23]
100cf2f88:     	b.ne	0x100cf2f9c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2960>
100cf2f8c:     	ldr	x8, [x23, #0x8]
100cf2f90:     	ldr	x8, [x8, #0x30]
100cf2f94:     	mov	x0, x23
100cf2f98:     	blr	x8
100cf2f9c:     	ldr	x8, [sp, #0x50]
100cf2fa0:     	cbz	x8, 0x100cf2fe8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29ac>
100cf2fa4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf2fa8:     	ldr	x2, [x8, #0xab8]
100cf2fac:     	mov	x0, x19
100cf2fb0:     	mov	x1, x24
100cf2fb4:     	ldr	x22, [sp, #0x50]
100cf2fb8:     	mov	x3, x22
100cf2fbc:     	bl	0x100cf3ac8 <_SET_SUBSCRIPT>
100cf2fc0:     	mov	x23, x0
100cf2fc4:     	ldr	x8, [x22]
100cf2fc8:     	subs	x8, x8, #0x1
100cf2fcc:     	str	x8, [x22]
100cf2fd0:     	b.ne	0x100cf2fe4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29a8>
100cf2fd4:     	ldr	x0, [sp, #0x50]
100cf2fd8:     	ldr	x8, [x0, #0x8]
100cf2fdc:     	ldr	x8, [x8, #0x30]
100cf2fe0:     	blr	x8
100cf2fe4:     	tbnz	w23, #0x0, 0x100cf3190 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2b54>
100cf2fe8:     	ldr	q0, [x19, #0x60]
100cf2fec:     	stur	q0, [x29, #-0xc0]
100cf2ff0:     	ldr	x8, [x19, #0x70]
100cf2ff4:     	stur	x8, [x29, #-0xb0]
100cf2ff8:     	stp	xzr, xzr, [x19, #0x68]
100cf2ffc:     	stur	xzr, [x19, #0x60]
100cf3000:     	mov	w1, #0x71               ; =113
100cf3004:     	ldur	q0, [x29, #-0xc0]
100cf3008:     	stur	q0, [x29, #-0xa0]
100cf300c:     	ldur	x8, [x29, #-0xb0]
100cf3010:     	stur	x8, [x29, #-0x90]
100cf3014:     	stp	xzr, xzr, [x29, #-0xb8]
100cf3018:     	stur	xzr, [x29, #-0xc0]
100cf301c:     	ldr	x8, [x19, #0x140]
100cf3020:     	str	x8, [sp, #0x50]
100cf3024:     	cbz	x8, 0x100cf3038 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x29fc>
100cf3028:     	ldr	x9, [sp, #0x50]
100cf302c:     	ldr	x8, [x9]
100cf3030:     	add	x8, x8, #0x1
100cf3034:     	str	x8, [x9]
100cf3038:     	ldur	x23, [x29, #-0x90]
100cf303c:     	mov	x0, x20
100cf3040:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf3044:     	mov	x22, x0
100cf3048:     	cbz	x23, 0x100cf305c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a20>
100cf304c:     	str	x23, [x22, #0x10]
100cf3050:     	ldr	x8, [x23]
100cf3054:     	add	x8, x8, #0x1
100cf3058:     	str	x8, [x23]
100cf305c:     	ldur	x0, [x29, #-0x90]
100cf3060:     	cbz	x0, 0x100cf3080 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a44>
100cf3064:     	ldr	x8, [x0]
100cf3068:     	subs	x8, x8, #0x1
100cf306c:     	str	x8, [x0]
100cf3070:     	b.ne	0x100cf3080 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2a44>
100cf3074:     	ldr	x8, [x0, #0x8]
100cf3078:     	ldr	x8, [x8, #0x30]
100cf307c:     	blr	x8
100cf3080:     	stur	x22, [x29, #-0x90]
100cf3084:     	sub	x1, x29, #0xa0
100cf3088:     	mov	x0, x19
100cf308c:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf3090:     	ldr	x8, [x19, #0x140]
100cf3094:     	ldr	x1, [x8, #0x8]
100cf3098:     	ldr	x2, [x21]
100cf309c:     	mov	x0, x19
100cf30a0:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf30a4:     	cbz	w0, 0x100cf327c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c40>
100cf30a8:     	ldr	x21, [x19, #0x140]
100cf30ac:     	ldr	x8, [x21]
100cf30b0:     	add	x8, x8, #0x1
100cf30b4:     	str	x8, [x21]
100cf30b8:     	mov	x0, x21
100cf30bc:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100cf30c0:     	mov	x22, x0
100cf30c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf30c8:     	add	x8, x8, #0xf78
100cf30cc:     	ldr	x2, [x8, #0x68]
100cf30d0:     	mov	x0, x19
100cf30d4:     	mov	x1, x22
100cf30d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf30dc:     	mov	x23, x0
100cf30e0:     	ldr	x8, [x22]
100cf30e4:     	subs	x8, x8, #0x1
100cf30e8:     	str	x8, [x22]
100cf30ec:     	b.ne	0x100cf3100 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2ac4>
100cf30f0:     	ldr	x8, [x22, #0x8]
100cf30f4:     	ldr	x8, [x8, #0x30]
100cf30f8:     	mov	x0, x22
100cf30fc:     	blr	x8
100cf3100:     	cbz	x23, 0x100cf321c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2be0>
100cf3104:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf3108:     	ldr	x2, [x8, #0xac0]
100cf310c:     	mov	x0, x19
100cf3110:     	mov	x1, x24
100cf3114:     	mov	x3, x23
100cf3118:     	bl	0x100cf3ac8 <_SET_SUBSCRIPT>
100cf311c:     	mov	x22, x0
100cf3120:     	ldr	x8, [x23]
100cf3124:     	subs	x8, x8, #0x1
100cf3128:     	str	x8, [x23]
100cf312c:     	b.ne	0x100cf3140 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2b04>
100cf3130:     	ldr	x8, [x23, #0x8]
100cf3134:     	ldr	x8, [x8, #0x30]
100cf3138:     	mov	x0, x23
100cf313c:     	blr	x8
100cf3140:     	tbz	w22, #0x0, 0x100cf321c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2be0>
100cf3144:     	ldr	x8, [x21]
100cf3148:     	subs	x8, x8, #0x1
100cf314c:     	str	x8, [x21]
100cf3150:     	b.ne	0x100cf3164 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2b28>
100cf3154:     	ldr	x8, [x21, #0x8]
100cf3158:     	ldr	x8, [x8, #0x30]
100cf315c:     	mov	x0, x21
100cf3160:     	blr	x8
100cf3164:     	ldr	x0, [x19, #0x140]
100cf3168:     	ldr	x8, [sp, #0x50]
100cf316c:     	str	x8, [x19, #0x140]
100cf3170:     	cbz	x0, 0x100cf3190 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2b54>
100cf3174:     	ldr	x8, [x0]
100cf3178:     	subs	x8, x8, #0x1
100cf317c:     	str	x8, [x0]
100cf3180:     	b.ne	0x100cf3190 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2b54>
100cf3184:     	ldr	x8, [x0, #0x8]
100cf3188:     	ldr	x8, [x8, #0x30]
100cf318c:     	blr	x8
100cf3190:     	mov	x0, x19
100cf3194:     	mov	w1, #0x2                ; =2
100cf3198:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf319c:     	ldr	x21, [sp, #0x68]
100cf31a0:     	ldr	x8, [x21]
100cf31a4:     	add	x8, x8, #0x1
100cf31a8:     	str	x8, [x21]
100cf31ac:     	str	x21, [x0, #0x18]
100cf31b0:     	ldr	x8, [x24]
100cf31b4:     	add	x8, x8, #0x1
100cf31b8:     	str	x8, [x24]
100cf31bc:     	mov	x20, x0
100cf31c0:     	str	x24, [x0, #0x20]
100cf31c4:     	ldr	x0, [x19, #0x38]
100cf31c8:     	bl	0x100cee410 <_popFrameStack>
100cf31cc:     	ldr	x8, [x21]
100cf31d0:     	subs	x8, x8, #0x1
100cf31d4:     	str	x8, [x21]
100cf31d8:     	b.eq	0x100cf32f4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2cb8>
100cf31dc:     	ldr	x9, [sp, #0x60]
100cf31e0:     	ldr	x8, [x9]
100cf31e4:     	subs	x8, x8, #0x1
100cf31e8:     	str	x8, [x9]
100cf31ec:     	b.eq	0x100cf3318 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2cdc>
100cf31f0:     	ldr	x9, [sp, #0x58]
100cf31f4:     	ldr	x8, [x9]
100cf31f8:     	subs	x8, x8, #0x1
100cf31fc:     	str	x8, [x9]
100cf3200:     	b.eq	0x100cf333c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d00>
100cf3204:     	ldr	x8, [x24]
100cf3208:     	subs	x8, x8, #0x1
100cf320c:     	str	x8, [x24]
100cf3210:     	b.eq	0x100cf335c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d20>
100cf3214:     	cbnz	x25, 0x100cf3370 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d34>
100cf3218:     	b	0x100cf3390 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d54>
100cf321c:     	ldr	q0, [x19, #0x60]
100cf3220:     	stur	q0, [x29, #-0xc0]
100cf3224:     	ldr	x8, [x19, #0x70]
100cf3228:     	stp	xzr, xzr, [x19, #0x68]
100cf322c:     	stur	xzr, [x19, #0x60]
100cf3230:     	str	x8, [sp, #0xc0]
100cf3234:     	ldur	q0, [x29, #-0xc0]
100cf3238:     	str	q0, [sp, #0xb0]
100cf323c:     	stp	xzr, xzr, [x29, #-0xb8]
100cf3240:     	stur	xzr, [x29, #-0xc0]
100cf3244:     	ldr	x8, [x21]
100cf3248:     	subs	x8, x8, #0x1
100cf324c:     	str	x8, [x21]
100cf3250:     	b.ne	0x100cf3264 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c28>
100cf3254:     	ldr	x8, [x21, #0x8]
100cf3258:     	ldr	x8, [x8, #0x30]
100cf325c:     	mov	x0, x21
100cf3260:     	blr	x8
100cf3264:     	ldr	q0, [sp, #0xb0]
100cf3268:     	stur	q0, [x29, #-0xc0]
100cf326c:     	ldr	x8, [sp, #0xc0]
100cf3270:     	stur	x8, [x29, #-0xb0]
100cf3274:     	mov	w22, #0x73              ; =115
100cf3278:     	b	0x100cf32ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c70>
100cf327c:     	sub	x1, x29, #0xc0
100cf3280:     	mov	x0, x19
100cf3284:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf3288:     	tbz	w0, #0x0, 0x100cf3430 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2df4>
100cf328c:     	mov	w22, #0x0               ; =0
100cf3290:     	ldur	x8, [x29, #-0xb0]
100cf3294:     	cbz	x8, 0x100cf32ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c70>
100cf3298:     	ldr	x9, [x8, #0x18]
100cf329c:     	cmp	x9, x20
100cf32a0:     	b.ne	0x100cf32ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c70>
100cf32a4:     	ldr	w8, [x8, #0x24]
100cf32a8:     	str	w8, [x20, #0x28]
100cf32ac:     	ldur	q0, [x29, #-0xc0]
100cf32b0:     	str	q0, [sp, #0x90]
100cf32b4:     	ldur	x8, [x29, #-0xb0]
100cf32b8:     	str	x8, [sp, #0xa0]
100cf32bc:     	stp	xzr, xzr, [x29, #-0xb8]
100cf32c0:     	stur	xzr, [x29, #-0xc0]
100cf32c4:     	ldr	x0, [x19, #0x140]
100cf32c8:     	ldr	x8, [sp, #0x50]
100cf32cc:     	str	x8, [x19, #0x140]
100cf32d0:     	cbz	x0, 0x100cf2780 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2144>
100cf32d4:     	ldr	x8, [x0]
100cf32d8:     	subs	x8, x8, #0x1
100cf32dc:     	str	x8, [x0]
100cf32e0:     	b.ne	0x100cf2780 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2144>
100cf32e4:     	ldr	x8, [x0, #0x8]
100cf32e8:     	ldr	x8, [x8, #0x30]
100cf32ec:     	blr	x8
100cf32f0:     	b	0x100cf2780 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2144>
100cf32f4:     	ldr	x0, [sp, #0x68]
100cf32f8:     	ldr	x8, [x0, #0x8]
100cf32fc:     	ldr	x8, [x8, #0x30]
100cf3300:     	blr	x8
100cf3304:     	ldr	x9, [sp, #0x60]
100cf3308:     	ldr	x8, [x9]
100cf330c:     	subs	x8, x8, #0x1
100cf3310:     	str	x8, [x9]
100cf3314:     	b.ne	0x100cf31f0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2bb4>
100cf3318:     	ldr	x0, [sp, #0x60]
100cf331c:     	ldr	x8, [x0, #0x8]
100cf3320:     	ldr	x8, [x8, #0x30]
100cf3324:     	blr	x8
100cf3328:     	ldr	x9, [sp, #0x58]
100cf332c:     	ldr	x8, [x9]
100cf3330:     	subs	x8, x8, #0x1
100cf3334:     	str	x8, [x9]
100cf3338:     	b.ne	0x100cf3204 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2bc8>
100cf333c:     	ldr	x0, [sp, #0x58]
100cf3340:     	ldr	x8, [x0, #0x8]
100cf3344:     	ldr	x8, [x8, #0x30]
100cf3348:     	blr	x8
100cf334c:     	ldr	x8, [x24]
100cf3350:     	subs	x8, x8, #0x1
100cf3354:     	str	x8, [x24]
100cf3358:     	b.ne	0x100cf3214 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2bd8>
100cf335c:     	ldr	x8, [x24, #0x8]
100cf3360:     	ldr	x8, [x8, #0x30]
100cf3364:     	mov	x0, x24
100cf3368:     	blr	x8
100cf336c:     	cbz	x25, 0x100cf3390 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d54>
100cf3370:     	ldr	x8, [x25]
100cf3374:     	subs	x8, x8, #0x1
100cf3378:     	str	x8, [x25]
100cf337c:     	b.ne	0x100cf3390 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d54>
100cf3380:     	ldr	x8, [x25, #0x8]
100cf3384:     	ldr	x8, [x8, #0x30]
100cf3388:     	mov	x0, x25
100cf338c:     	blr	x8
100cf3390:     	ldr	x8, [x27]
100cf3394:     	subs	x8, x8, #0x1
100cf3398:     	str	x8, [x27]
100cf339c:     	b.ne	0x100cf33b0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d74>
100cf33a0:     	ldr	x8, [x27, #0x8]
100cf33a4:     	ldr	x8, [x8, #0x30]
100cf33a8:     	mov	x0, x27
100cf33ac:     	blr	x8
100cf33b0:     	cbz	x26, 0x100cf33d4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d98>
100cf33b4:     	ldr	x8, [x26]
100cf33b8:     	subs	x8, x8, #0x1
100cf33bc:     	str	x8, [x26]
100cf33c0:     	b.ne	0x100cf33d4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2d98>
100cf33c4:     	ldr	x8, [x26, #0x8]
100cf33c8:     	ldr	x8, [x8, #0x30]
100cf33cc:     	mov	x0, x26
100cf33d0:     	blr	x8
100cf33d4:     	cbz	x28, 0x100cf33f0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2db4>
100cf33d8:     	ldr	x8, [x28]
100cf33dc:     	subs	x8, x8, #0x1
100cf33e0:     	str	x8, [x28]
100cf33e4:     	mov	x0, x20
100cf33e8:     	b.ne	0x100cf0cd0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x694>
100cf33ec:     	b	0x100cf0cb8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x67c>
100cf33f0:     	mov	x0, x20
100cf33f4:     	b	0x100cf0cd0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x694>
100cf33f8:     	mov	x28, #0x0               ; =0
100cf33fc:     	ldr	q0, [x19, #0x60]
100cf3400:     	stur	q0, [x29, #-0xc0]
100cf3404:     	ldr	x8, [x19, #0x70]
100cf3408:     	stur	x8, [x29, #-0xb0]
100cf340c:     	stp	xzr, xzr, [x19, #0x68]
100cf3410:     	stur	xzr, [x19, #0x60]
100cf3414:     	mov	w22, #0x6e              ; =110
100cf3418:     	ldr	x9, [sp, #0x58]
100cf341c:     	b	0x100cf09c4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x388>
100cf3420:     	mov	w22, #0x63              ; =99
100cf3424:     	ldur	x8, [x29, #-0xb0]
100cf3428:     	cbnz	x8, 0x100cf2c04 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x25c8>
100cf342c:     	b	0x100cf2cd4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2698>
100cf3430:     	mov	w22, #0x6f              ; =111
100cf3434:     	ldur	x8, [x29, #-0xb0]
100cf3438:     	cbnz	x8, 0x100cf3298 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c5c>
100cf343c:     	b	0x100cf32ac <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x2c70>
100cf3440:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf3444:     	ldr	x2, [x8, #0x940]
100cf3448:     	sub	x1, x29, #0xc0
100cf344c:     	mov	x0, x19
100cf3450:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf3454:     	b	0x100cf2ee8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context+0x28ac>

0000000100cf3bec <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context>:
100cf3bec:     	sub	sp, sp, #0x160
100cf3bf0:     	stp	x28, x27, [sp, #0x100]
100cf3bf4:     	stp	x26, x25, [sp, #0x110]
100cf3bf8:     	stp	x24, x23, [sp, #0x120]
100cf3bfc:     	stp	x22, x21, [sp, #0x130]
100cf3c00:     	stp	x20, x19, [sp, #0x140]
100cf3c04:     	stp	x29, x30, [sp, #0x150]
100cf3c08:     	add	x29, sp, #0x150
100cf3c0c:     	mov	x19, x0
100cf3c10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf3c14:     	ldr	x8, [x8, #0x10]
100cf3c18:     	ldr	x8, [x8]
100cf3c1c:     	stur	x8, [x29, #-0x60]
100cf3c20:     	stp	xzr, xzr, [sp, #0x90]
100cf3c24:     	str	xzr, [sp, #0xa0]
100cf3c28:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf3c2c:     	ldr	x20, [x28, #0x7f0]
100cf3c30:     	cbz	x20, 0x100cf3c70 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x84>
100cf3c34:     	ldr	x8, [x20]
100cf3c38:     	cmp	x8, #0x2
100cf3c3c:     	b.lt	0x100cf3c4c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x60>
100cf3c40:     	sub	x8, x8, #0x1
100cf3c44:     	str	x8, [x20]
100cf3c48:     	b	0x100cf3c70 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x84>
100cf3c4c:     	ldr	x9, [x20, #0x10]
100cf3c50:     	cbz	x9, 0x100cf3c98 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xac>
100cf3c54:     	subs	x8, x8, #0x1
100cf3c58:     	str	x8, [x20]
100cf3c5c:     	b.ne	0x100cf3c70 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x84>
100cf3c60:     	ldr	x8, [x20, #0x8]
100cf3c64:     	ldr	x8, [x8, #0x30]
100cf3c68:     	mov	x0, x20
100cf3c6c:     	blr	x8
100cf3c70:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf3c74:     	add	x21, x21, #0x730
100cf3c78:     	ldr	x1, [x21]
100cf3c7c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf3c80:     	ldr	x2, [x8, #0xd10]
100cf3c84:     	mov	x0, x19
100cf3c88:     	mov	x3, #0x0                ; =0
100cf3c8c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf3c90:     	mov	x20, x0
100cf3c94:     	str	x0, [x21, #0xc0]
100cf3c98:     	ldr	x9, [x19, #0x38]
100cf3c9c:     	add	x10, x20, #0x58
100cf3ca0:     	ldr	x8, [x9, #0x8]
100cf3ca4:     	str	x8, [x20, #0x88]
100cf3ca8:     	str	x10, [x9, #0x8]
100cf3cac:     	cbz	x8, 0x100cf3cf8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x10c>
100cf3cb0:     	ldrb	w9, [x8, #0x45]
100cf3cb4:     	cmp	w9, #0x1
100cf3cb8:     	b.eq	0x100cf3cd8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xec>
100cf3cbc:     	ldr	x9, [x8, #0x38]
100cf3cc0:     	ldr	x10, [x8, #0x20]
100cf3cc4:     	ldrsw	x11, [x10, #0xa8]
100cf3cc8:     	add	x10, x10, x11, lsl #1
100cf3ccc:     	add	x10, x10, #0xb8
100cf3cd0:     	cmp	x9, x10
100cf3cd4:     	b.lo	0x100cf3cf8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x10c>
100cf3cd8:     	ldr	x9, [x20, #0x80]
100cf3cdc:     	cbz	x9, 0x100cf3cf8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x10c>
100cf3ce0:     	ldr	x8, [x8, #0x28]
100cf3ce4:     	str	x8, [x9, #0x10]
100cf3ce8:     	cbz	x8, 0x100cf3cf8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x10c>
100cf3cec:     	ldr	x9, [x8]
100cf3cf0:     	add	x9, x9, #0x1
100cf3cf4:     	str	x9, [x8]
100cf3cf8:     	str	wzr, [x20, #0x40]
100cf3cfc:     	ldr	x8, [x20]
100cf3d00:     	add	x8, x8, #0x1
100cf3d04:     	str	x8, [x20]
100cf3d08:     	bl	0x100cf48e0 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_SSL_CONTEXT>
100cf3d0c:     	cbz	x0, 0x100cf4710 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb24>
100cf3d10:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf3d14:     	ldr	x27, [x27, #0x388]
100cf3d18:     	cmp	x0, x27
100cf3d1c:     	b.eq	0x100cf3dcc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x1e0>
100cf3d20:     	bl	0x100cf48e0 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_SSL_CONTEXT>
100cf3d24:     	cbz	x0, 0x100cf472c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb40>
100cf3d28:     	ldr	x8, [x0]
100cf3d2c:     	add	x8, x8, #0x1
100cf3d30:     	str	x8, [x0]
100cf3d34:     	ldr	x8, [x19, #0x38]
100cf3d38:     	ldr	x9, [x8, #0x8]
100cf3d3c:     	ldp	x19, x9, [x9, #0x28]
100cf3d40:     	str	x9, [x8, #0x8]
100cf3d44:     	mov	w8, #-0x1               ; =-1
100cf3d48:     	str	w8, [x19, #0x40]
100cf3d4c:     	ldr	x8, [x19, #0x10]
100cf3d50:     	cbz	x8, 0x100cf3d68 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x17c>
100cf3d54:     	str	xzr, [x19, #0x10]
100cf3d58:     	ldr	x9, [x8]
100cf3d5c:     	subs	x9, x9, #0x1
100cf3d60:     	str	x9, [x8]
100cf3d64:     	b.eq	0x100cf3ed0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x2e4>
100cf3d68:     	ldr	x8, [x19]
100cf3d6c:     	subs	x8, x8, #0x1
100cf3d70:     	str	x8, [x19]
100cf3d74:     	b.ne	0x100cf3d90 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x1a4>
100cf3d78:     	ldr	x8, [x19, #0x8]
100cf3d7c:     	ldr	x8, [x8, #0x30]
100cf3d80:     	mov	x20, x0
100cf3d84:     	mov	x0, x19
100cf3d88:     	blr	x8
100cf3d8c:     	mov	x0, x20
100cf3d90:     	str	xzr, [x19, #0x88]
100cf3d94:     	ldur	x8, [x29, #-0x60]
100cf3d98:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf3d9c:     	ldr	x9, [x9, #0x10]
100cf3da0:     	ldr	x9, [x9]
100cf3da4:     	cmp	x9, x8
100cf3da8:     	b.ne	0x100cf4170 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x584>
100cf3dac:     	ldp	x29, x30, [sp, #0x150]
100cf3db0:     	ldp	x20, x19, [sp, #0x140]
100cf3db4:     	ldp	x22, x21, [sp, #0x130]
100cf3db8:     	ldp	x24, x23, [sp, #0x120]
100cf3dbc:     	ldp	x26, x25, [sp, #0x110]
100cf3dc0:     	ldp	x28, x27, [sp, #0x100]
100cf3dc4:     	add	sp, sp, #0x160
100cf3dc8:     	ret
100cf3dcc:     	bl	0x100cf4a04 <_module_var_accessor_backend$services$outbound_http_transport$_TLS_STATE_LOCK>
100cf3dd0:     	cbz	x0, 0x100cf47e8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xbfc>
100cf3dd4:     	mov	x21, x0
100cf3dd8:     	ldr	x8, [x0]
100cf3ddc:     	add	x8, x8, #0x1
100cf3de0:     	str	x8, [x0]
100cf3de4:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf3de8:     	add	x25, x25, #0xf78
100cf3dec:     	ldr	x2, [x25, #0xb0]
100cf3df0:     	mov	x0, x19
100cf3df4:     	mov	x1, x21
100cf3df8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cf3dfc:     	mov	x22, x0
100cf3e00:     	cbz	x0, 0x100cf3efc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x310>
100cf3e04:     	mov	w8, #0x7b               ; =123
100cf3e08:     	str	w8, [x20, #0x28]
100cf3e0c:     	mov	x0, x19
100cf3e10:     	mov	x1, x22
100cf3e14:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf3e18:     	mov	x23, x0
100cf3e1c:     	ldr	x8, [x22]
100cf3e20:     	subs	x8, x8, #0x1
100cf3e24:     	str	x8, [x22]
100cf3e28:     	b.eq	0x100cf3f04 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x318>
100cf3e2c:     	cbz	x23, 0x100cf3f18 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x32c>
100cf3e30:     	ldr	x2, [x25, #0xb8]
100cf3e34:     	mov	x0, x19
100cf3e38:     	mov	x1, x21
100cf3e3c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cf3e40:     	mov	x22, x0
100cf3e44:     	cbz	x0, 0x100cf3f1c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x330>
100cf3e48:     	bl	0x100cf48e0 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_SSL_CONTEXT>
100cf3e4c:     	cbz	x0, 0x100cf4820 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc34>
100cf3e50:     	cmp	x0, x27
100cf3e54:     	b.eq	0x100cf4194 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5a8>
100cf3e58:     	mov	w8, #0x7b               ; =123
100cf3e5c:     	str	w8, [x20, #0x28]
100cf3e60:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf3e64:     	ldr	x2, [x8, #0xb28]
100cf3e68:     	mov	x0, x19
100cf3e6c:     	mov	x1, x22
100cf3e70:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cf3e74:     	cbz	x0, 0x100cf3f1c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x330>
100cf3e78:     	ldr	x8, [x0]
100cf3e7c:     	subs	x8, x8, #0x1
100cf3e80:     	str	x8, [x0]
100cf3e84:     	b.ne	0x100cf3e94 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x2a8>
100cf3e88:     	ldr	x8, [x0, #0x8]
100cf3e8c:     	ldr	x8, [x8, #0x30]
100cf3e90:     	blr	x8
100cf3e94:     	ldr	x8, [x21]
100cf3e98:     	subs	x8, x8, #0x1
100cf3e9c:     	str	x8, [x21]
100cf3ea0:     	b.eq	0x100cf43d4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x7e8>
100cf3ea4:     	ldr	x8, [x23]
100cf3ea8:     	subs	x8, x8, #0x1
100cf3eac:     	str	x8, [x23]
100cf3eb0:     	b.eq	0x100cf43f4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x808>
100cf3eb4:     	ldr	x8, [x22]
100cf3eb8:     	subs	x8, x8, #0x1
100cf3ebc:     	str	x8, [x22]
100cf3ec0:     	b.eq	0x100cf4414 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x828>
100cf3ec4:     	bl	0x100cf48e0 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_SSL_CONTEXT>
100cf3ec8:     	cbnz	x0, 0x100cf3d28 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x13c>
100cf3ecc:     	b	0x100cf442c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x840>
100cf3ed0:     	ldr	x9, [x8, #0x8]
100cf3ed4:     	ldr	x9, [x9, #0x30]
100cf3ed8:     	mov	x20, x0
100cf3edc:     	mov	x0, x8
100cf3ee0:     	blr	x9
100cf3ee4:     	mov	x0, x20
100cf3ee8:     	ldr	x8, [x19]
100cf3eec:     	subs	x8, x8, #0x1
100cf3ef0:     	str	x8, [x19]
100cf3ef4:     	b.ne	0x100cf3d90 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x1a4>
100cf3ef8:     	b	0x100cf3d78 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x18c>
100cf3efc:     	mov	x23, #0x0               ; =0
100cf3f00:     	b	0x100cf3f1c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x330>
100cf3f04:     	ldr	x8, [x22, #0x8]
100cf3f08:     	ldr	x8, [x8, #0x30]
100cf3f0c:     	mov	x0, x22
100cf3f10:     	blr	x8
100cf3f14:     	cbnz	x23, 0x100cf3e30 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x244>
100cf3f18:     	mov	x22, #0x0               ; =0
100cf3f1c:     	ldr	q0, [x19, #0x60]
100cf3f20:     	str	q0, [sp, #0x90]
100cf3f24:     	ldr	x8, [x19, #0x70]
100cf3f28:     	str	x8, [sp, #0xa0]
100cf3f2c:     	stp	xzr, xzr, [x19, #0x68]
100cf3f30:     	str	xzr, [x19, #0x60]
100cf3f34:     	mov	w24, #0x7b              ; =123
100cf3f38:     	ldr	q0, [sp, #0x90]
100cf3f3c:     	str	q0, [sp, #0x10]
100cf3f40:     	ldr	x8, [sp, #0xa0]
100cf3f44:     	str	x8, [sp, #0x20]
100cf3f48:     	stp	xzr, xzr, [sp, #0x98]
100cf3f4c:     	str	xzr, [sp, #0x90]
100cf3f50:     	ldr	x8, [x21]
100cf3f54:     	subs	x8, x8, #0x1
100cf3f58:     	str	x8, [x21]
100cf3f5c:     	b.ne	0x100cf3f70 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x384>
100cf3f60:     	ldr	x8, [x21, #0x8]
100cf3f64:     	ldr	x8, [x8, #0x30]
100cf3f68:     	mov	x0, x21
100cf3f6c:     	blr	x8
100cf3f70:     	cbz	x23, 0x100cf3f94 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3a8>
100cf3f74:     	ldr	x8, [x23]
100cf3f78:     	subs	x8, x8, #0x1
100cf3f7c:     	str	x8, [x23]
100cf3f80:     	b.ne	0x100cf3f94 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3a8>
100cf3f84:     	ldr	x8, [x23, #0x8]
100cf3f88:     	ldr	x8, [x8, #0x30]
100cf3f8c:     	mov	x0, x23
100cf3f90:     	blr	x8
100cf3f94:     	cbz	x22, 0x100cf3fb8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3cc>
100cf3f98:     	ldr	x8, [x22]
100cf3f9c:     	subs	x8, x8, #0x1
100cf3fa0:     	str	x8, [x22]
100cf3fa4:     	b.ne	0x100cf3fb8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3cc>
100cf3fa8:     	ldr	x8, [x22, #0x8]
100cf3fac:     	ldr	x8, [x8, #0x30]
100cf3fb0:     	mov	x0, x22
100cf3fb4:     	blr	x8
100cf3fb8:     	ldr	q0, [sp, #0x10]
100cf3fbc:     	str	q0, [sp, #0x90]
100cf3fc0:     	ldr	x8, [sp, #0x20]
100cf3fc4:     	str	x8, [sp, #0xa0]
100cf3fc8:     	ldr	x21, [sp, #0xa0]
100cf3fcc:     	cbz	x21, 0x100cf4004 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x418>
100cf3fd0:     	ldr	x8, [x21, #0x18]
100cf3fd4:     	cmp	x8, x20
100cf3fd8:     	b.eq	0x100cf4044 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x458>
100cf3fdc:     	mov	x0, x20
100cf3fe0:     	mov	x1, x24
100cf3fe4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf3fe8:     	str	x21, [x0, #0x10]
100cf3fec:     	ldr	x8, [x21]
100cf3ff0:     	add	x8, x8, #0x1
100cf3ff4:     	str	x8, [x21]
100cf3ff8:     	ldr	x8, [sp, #0xa0]
100cf3ffc:     	cbnz	x8, 0x100cf4018 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x42c>
100cf4000:     	b	0x100cf4040 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x454>
100cf4004:     	mov	x0, x20
100cf4008:     	mov	x1, x24
100cf400c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf4010:     	ldr	x8, [sp, #0xa0]
100cf4014:     	cbz	x8, 0x100cf4040 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x454>
100cf4018:     	ldr	x9, [x8]
100cf401c:     	subs	x9, x9, #0x1
100cf4020:     	str	x9, [x8]
100cf4024:     	b.ne	0x100cf4040 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x454>
100cf4028:     	ldr	x9, [x8, #0x8]
100cf402c:     	ldr	x9, [x9, #0x30]
100cf4030:     	mov	x21, x0
100cf4034:     	mov	x0, x8
100cf4038:     	blr	x9
100cf403c:     	mov	x0, x21
100cf4040:     	str	x0, [sp, #0xa0]
100cf4044:     	mov	x0, x20
100cf4048:     	mov	x1, #0x0                ; =0
100cf404c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf4050:     	ldr	x0, [x28, #0x7f0]
100cf4054:     	cmp	x20, x0
100cf4058:     	b.ne	0x100cf407c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x490>
100cf405c:     	ldr	x8, [x0]
100cf4060:     	subs	x8, x8, #0x1
100cf4064:     	str	x8, [x0]
100cf4068:     	b.ne	0x100cf4078 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x48c>
100cf406c:     	ldr	x8, [x0, #0x8]
100cf4070:     	ldr	x8, [x8, #0x30]
100cf4074:     	blr	x8
100cf4078:     	str	xzr, [x28, #0x7f0]
100cf407c:     	ldr	x8, [x19, #0x38]
100cf4080:     	ldr	x9, [x8, #0x8]
100cf4084:     	ldp	x20, x9, [x9, #0x28]
100cf4088:     	str	x9, [x8, #0x8]
100cf408c:     	mov	w8, #-0x1               ; =-1
100cf4090:     	str	w8, [x20, #0x40]
100cf4094:     	ldr	x0, [x20, #0x10]
100cf4098:     	cbz	x0, 0x100cf40b0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x4c4>
100cf409c:     	str	xzr, [x20, #0x10]
100cf40a0:     	ldr	x8, [x0]
100cf40a4:     	subs	x8, x8, #0x1
100cf40a8:     	str	x8, [x0]
100cf40ac:     	b.eq	0x100cf4174 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x588>
100cf40b0:     	ldr	x8, [x20]
100cf40b4:     	subs	x8, x8, #0x1
100cf40b8:     	str	x8, [x20]
100cf40bc:     	b.ne	0x100cf40d0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x4e4>
100cf40c0:     	ldr	x8, [x20, #0x8]
100cf40c4:     	ldr	x8, [x8, #0x30]
100cf40c8:     	mov	x0, x20
100cf40cc:     	blr	x8
100cf40d0:     	str	xzr, [x20, #0x88]
100cf40d4:     	ldr	x8, [sp, #0xa0]
100cf40d8:     	ldp	x0, x21, [x19, #0x60]
100cf40dc:     	ldr	x20, [x19, #0x70]
100cf40e0:     	ldr	q0, [sp, #0x90]
100cf40e4:     	str	q0, [x19, #0x60]
100cf40e8:     	str	x8, [x19, #0x70]
100cf40ec:     	cbz	x0, 0x100cf410c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x520>
100cf40f0:     	ldr	x8, [x0]
100cf40f4:     	subs	x8, x8, #0x1
100cf40f8:     	str	x8, [x0]
100cf40fc:     	b.ne	0x100cf410c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x520>
100cf4100:     	ldr	x8, [x0, #0x8]
100cf4104:     	ldr	x8, [x8, #0x30]
100cf4108:     	blr	x8
100cf410c:     	cbz	x21, 0x100cf4130 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x544>
100cf4110:     	ldr	x8, [x21]
100cf4114:     	subs	x8, x8, #0x1
100cf4118:     	str	x8, [x21]
100cf411c:     	b.ne	0x100cf4130 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x544>
100cf4120:     	ldr	x8, [x21, #0x8]
100cf4124:     	ldr	x8, [x8, #0x30]
100cf4128:     	mov	x0, x21
100cf412c:     	blr	x8
100cf4130:     	cbz	x20, 0x100cf4154 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x568>
100cf4134:     	ldr	x8, [x20]
100cf4138:     	subs	x8, x8, #0x1
100cf413c:     	str	x8, [x20]
100cf4140:     	b.ne	0x100cf4154 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x568>
100cf4144:     	ldr	x8, [x20, #0x8]
100cf4148:     	ldr	x8, [x8, #0x30]
100cf414c:     	mov	x0, x20
100cf4150:     	blr	x8
100cf4154:     	mov	x0, #0x0                ; =0
100cf4158:     	ldur	x8, [x29, #-0x60]
100cf415c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf4160:     	ldr	x9, [x9, #0x10]
100cf4164:     	ldr	x9, [x9]
100cf4168:     	cmp	x9, x8
100cf416c:     	b.eq	0x100cf3dac <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x1c0>
100cf4170:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100cf4174:     	ldr	x8, [x0, #0x8]
100cf4178:     	ldr	x8, [x8, #0x30]
100cf417c:     	blr	x8
100cf4180:     	ldr	x8, [x20]
100cf4184:     	subs	x8, x8, #0x1
100cf4188:     	str	x8, [x20]
100cf418c:     	b.ne	0x100cf40d0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x4e4>
100cf4190:     	b	0x100cf40c0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x4d4>
100cf4194:     	bl	0x100cf4b28 <_module_var_accessor_backend$services$outbound_http_transport$_build_outbound_ssl_context>
100cf4198:     	cbz	x0, 0x100cf485c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc70>
100cf419c:     	mov	x1, x0
100cf41a0:     	mov	w8, #0x7d               ; =125
100cf41a4:     	str	w8, [x20, #0x28]
100cf41a8:     	mov	x0, x19
100cf41ac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf41b0:     	cbnz	x0, 0x100cf44bc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x8d0>
100cf41b4:     	ldr	q0, [x19, #0x60]
100cf41b8:     	str	q0, [sp, #0x90]
100cf41bc:     	ldr	x8, [x19, #0x70]
100cf41c0:     	str	x8, [sp, #0xa0]
100cf41c4:     	stp	xzr, xzr, [x19, #0x68]
100cf41c8:     	str	xzr, [x19, #0x60]
100cf41cc:     	ldr	q0, [sp, #0x90]
100cf41d0:     	str	q0, [sp, #0x70]
100cf41d4:     	ldr	x8, [sp, #0xa0]
100cf41d8:     	str	x8, [sp, #0x80]
100cf41dc:     	ldr	q0, [sp, #0x70]
100cf41e0:     	str	q0, [sp, #0x90]
100cf41e4:     	ldr	x8, [sp, #0x80]
100cf41e8:     	str	x8, [sp, #0xa0]
100cf41ec:     	mov	w1, #0x7d               ; =125
100cf41f0:     	ldr	q0, [sp, #0x90]
100cf41f4:     	str	q0, [sp, #0x50]
100cf41f8:     	ldr	x8, [sp, #0xa0]
100cf41fc:     	str	x8, [sp, #0x60]
100cf4200:     	stp	xzr, xzr, [sp, #0x98]
100cf4204:     	str	xzr, [sp, #0x90]
100cf4208:     	ldr	x26, [x19, #0x140]
100cf420c:     	cbz	x26, 0x100cf421c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x630>
100cf4210:     	ldr	x8, [x26]
100cf4214:     	add	x8, x8, #0x1
100cf4218:     	str	x8, [x26]
100cf421c:     	ldr	x24, [sp, #0x60]
100cf4220:     	mov	x0, x20
100cf4224:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf4228:     	cbz	x24, 0x100cf423c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x650>
100cf422c:     	str	x24, [x0, #0x10]
100cf4230:     	ldr	x8, [x24]
100cf4234:     	add	x8, x8, #0x1
100cf4238:     	str	x8, [x24]
100cf423c:     	ldr	x8, [sp, #0x60]
100cf4240:     	cbz	x8, 0x100cf426c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x680>
100cf4244:     	ldr	x9, [x8]
100cf4248:     	subs	x9, x9, #0x1
100cf424c:     	str	x9, [x8]
100cf4250:     	b.ne	0x100cf426c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x680>
100cf4254:     	ldr	x9, [x8, #0x8]
100cf4258:     	ldr	x9, [x9, #0x30]
100cf425c:     	mov	x24, x0
100cf4260:     	mov	x0, x8
100cf4264:     	blr	x9
100cf4268:     	mov	x0, x24
100cf426c:     	str	x0, [sp, #0x60]
100cf4270:     	add	x1, sp, #0x50
100cf4274:     	mov	x0, x19
100cf4278:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf427c:     	ldr	x8, [x19, #0x140]
100cf4280:     	ldr	x1, [x8, #0x8]
100cf4284:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf4288:     	ldr	x8, [x8, #0xc0]
100cf428c:     	ldr	x2, [x8]
100cf4290:     	mov	x0, x19
100cf4294:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf4298:     	mov	x25, x0
100cf429c:     	cbz	w0, 0x100cf4334 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x748>
100cf42a0:     	ldr	x8, [x19, #0x140]
100cf42a4:     	ldr	x9, [x8, #0x8]
100cf42a8:     	ldr	x10, [x8, #0x28]
100cf42ac:     	cmp	x10, #0x0
100cf42b0:     	csel	x10, x27, x10, eq
100cf42b4:     	mov	w11, #0x7b              ; =123
100cf42b8:     	str	w11, [x20, #0x28]
100cf42bc:     	stp	x9, x8, [x29, #-0xa0]
100cf42c0:     	stur	x10, [x29, #-0x90]
100cf42c4:     	sub	x2, x29, #0xa0
100cf42c8:     	mov	x0, x19
100cf42cc:     	mov	x1, x22
100cf42d0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100cf42d4:     	cbz	x0, 0x100cf4314 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x728>
100cf42d8:     	mov	x24, x0
100cf42dc:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf42e0:     	ldr	x8, [x24]
100cf42e4:     	subs	x8, x8, #0x1
100cf42e8:     	str	x8, [x24]
100cf42ec:     	b.ne	0x100cf4308 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x71c>
100cf42f0:     	ldr	x8, [x24, #0x8]
100cf42f4:     	ldr	x8, [x8, #0x30]
100cf42f8:     	mov	x27, x0
100cf42fc:     	mov	x0, x24
100cf4300:     	blr	x8
100cf4304:     	mov	x0, x27
100cf4308:     	cbz	w0, 0x100cf4334 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x748>
100cf430c:     	cmn	w0, #0x1
100cf4310:     	b.ne	0x100cf4488 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x89c>
100cf4314:     	ldr	q0, [x19, #0x60]
100cf4318:     	str	q0, [sp, #0x90]
100cf431c:     	ldr	x8, [x19, #0x70]
100cf4320:     	str	x8, [sp, #0xa0]
100cf4324:     	stp	xzr, xzr, [x19, #0x68]
100cf4328:     	str	xzr, [x19, #0x60]
100cf432c:     	mov	w24, #0x7b              ; =123
100cf4330:     	b	0x100cf4364 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x778>
100cf4334:     	add	x1, sp, #0x90
100cf4338:     	mov	x0, x19
100cf433c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf4340:     	tbz	w0, #0x0, 0x100cf4874 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc88>
100cf4344:     	mov	w24, #0x0               ; =0
100cf4348:     	ldr	x8, [sp, #0xa0]
100cf434c:     	cbz	x8, 0x100cf4364 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x778>
100cf4350:     	ldr	x9, [x8, #0x18]
100cf4354:     	cmp	x9, x20
100cf4358:     	b.ne	0x100cf4364 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x778>
100cf435c:     	ldr	w8, [x8, #0x24]
100cf4360:     	str	w8, [x20, #0x28]
100cf4364:     	ldr	q0, [sp, #0x90]
100cf4368:     	stur	q0, [x29, #-0xa0]
100cf436c:     	ldr	x8, [sp, #0xa0]
100cf4370:     	stur	x8, [x29, #-0x90]
100cf4374:     	stp	xzr, xzr, [sp, #0x98]
100cf4378:     	str	xzr, [sp, #0x90]
100cf437c:     	ldr	x0, [x19, #0x140]
100cf4380:     	str	x26, [x19, #0x140]
100cf4384:     	cbz	x0, 0x100cf43a4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x7b8>
100cf4388:     	ldr	x8, [x0]
100cf438c:     	subs	x8, x8, #0x1
100cf4390:     	str	x8, [x0]
100cf4394:     	b.ne	0x100cf43a4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x7b8>
100cf4398:     	ldr	x8, [x0, #0x8]
100cf439c:     	ldr	x8, [x8, #0x30]
100cf43a0:     	blr	x8
100cf43a4:     	ldur	q0, [x29, #-0xa0]
100cf43a8:     	str	q0, [sp, #0x30]
100cf43ac:     	ldur	x8, [x29, #-0x90]
100cf43b0:     	str	x8, [sp, #0x40]
100cf43b4:     	stp	xzr, xzr, [sp, #0x98]
100cf43b8:     	str	xzr, [sp, #0x90]
100cf43bc:     	cbz	w25, 0x100cf4448 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x85c>
100cf43c0:     	ldur	q0, [x29, #-0xa0]
100cf43c4:     	str	q0, [sp, #0x90]
100cf43c8:     	ldur	x8, [x29, #-0x90]
100cf43cc:     	str	x8, [sp, #0xa0]
100cf43d0:     	b	0x100cf3f38 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x34c>
100cf43d4:     	ldr	x8, [x21, #0x8]
100cf43d8:     	ldr	x8, [x8, #0x30]
100cf43dc:     	mov	x0, x21
100cf43e0:     	blr	x8
100cf43e4:     	ldr	x8, [x23]
100cf43e8:     	subs	x8, x8, #0x1
100cf43ec:     	str	x8, [x23]
100cf43f0:     	b.ne	0x100cf3eb4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x2c8>
100cf43f4:     	ldr	x8, [x23, #0x8]
100cf43f8:     	ldr	x8, [x8, #0x30]
100cf43fc:     	mov	x0, x23
100cf4400:     	blr	x8
100cf4404:     	ldr	x8, [x22]
100cf4408:     	subs	x8, x8, #0x1
100cf440c:     	str	x8, [x22]
100cf4410:     	b.ne	0x100cf3ec4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x2d8>
100cf4414:     	ldr	x8, [x22, #0x8]
100cf4418:     	ldr	x8, [x8, #0x30]
100cf441c:     	mov	x0, x22
100cf4420:     	blr	x8
100cf4424:     	bl	0x100cf48e0 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_SSL_CONTEXT>
100cf4428:     	cbnz	x0, 0x100cf3d28 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x13c>
100cf442c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4430:     	ldr	x2, [x8, #0xad0]
100cf4434:     	add	x1, sp, #0x90
100cf4438:     	mov	x0, x19
100cf443c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4440:     	mov	w24, #0x83              ; =131
100cf4444:     	b	0x100cf3fc8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3dc>
100cf4448:     	mov	w8, #0x7b               ; =123
100cf444c:     	str	w8, [x20, #0x28]
100cf4450:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4454:     	ldr	x2, [x8, #0xb28]
100cf4458:     	mov	x0, x19
100cf445c:     	mov	x1, x22
100cf4460:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cf4464:     	cbz	x0, 0x100cf4498 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x8ac>
100cf4468:     	ldr	x8, [x0]
100cf446c:     	subs	x8, x8, #0x1
100cf4470:     	str	x8, [x0]
100cf4474:     	b.ne	0x100cf43c0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x7d4>
100cf4478:     	ldr	x8, [x0, #0x8]
100cf447c:     	ldr	x8, [x8, #0x30]
100cf4480:     	blr	x8
100cf4484:     	b	0x100cf43c0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x7d4>
100cf4488:     	ldr	x0, [x19, #0x140]
100cf448c:     	str	x26, [x19, #0x140]
100cf4490:     	cbnz	x0, 0x100cf3e78 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x28c>
100cf4494:     	b	0x100cf3e94 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x2a8>
100cf4498:     	ldr	q0, [x19, #0x60]
100cf449c:     	str	q0, [sp, #0x90]
100cf44a0:     	ldr	x8, [x19, #0x70]
100cf44a4:     	str	x8, [sp, #0xa0]
100cf44a8:     	stp	xzr, xzr, [x19, #0x68]
100cf44ac:     	str	xzr, [x19, #0x60]
100cf44b0:     	add	x0, sp, #0x30
100cf44b4:     	bl	0x100cf5088 <_RELEASE_ERROR_OCCURRED_STATE>
100cf44b8:     	b	0x100cf3f34 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x348>
100cf44bc:     	mov	x24, x0
100cf44c0:     	bl	0x1024bc834 <_MAKE_UNPACK_ITERATOR>
100cf44c4:     	mov	x26, x0
100cf44c8:     	ldr	x8, [x24]
100cf44cc:     	subs	x8, x8, #0x1
100cf44d0:     	str	x8, [x24]
100cf44d4:     	b.ne	0x100cf44e8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x8fc>
100cf44d8:     	ldr	x8, [x24, #0x8]
100cf44dc:     	ldr	x8, [x8, #0x30]
100cf44e0:     	mov	x0, x24
100cf44e4:     	blr	x8
100cf44e8:     	cbz	x26, 0x100cf41b4 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5c8>
100cf44ec:     	add	x1, sp, #0x90
100cf44f0:     	mov	x0, x19
100cf44f4:     	mov	x2, x26
100cf44f8:     	mov	w3, #0x0                ; =0
100cf44fc:     	bl	0x100cf4c4c <_UNPACK_NEXT>
100cf4500:     	mov	x24, x0
100cf4504:     	cbz	x0, 0x100cf4708 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb1c>
100cf4508:     	add	x1, sp, #0x90
100cf450c:     	mov	x0, x19
100cf4510:     	mov	x2, x26
100cf4514:     	mov	w3, #0x1                ; =1
100cf4518:     	bl	0x100cf4c4c <_UNPACK_NEXT>
100cf451c:     	str	x0, [sp, #0x8]
100cf4520:     	cbz	x0, 0x100cf4708 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb1c>
100cf4524:     	add	x1, sp, #0x90
100cf4528:     	mov	x0, x19
100cf452c:     	mov	x2, x26
100cf4530:     	bl	0x100cf4cb4 <_UNPACK_ITERATOR_CHECK>
100cf4534:     	tbz	w0, #0x0, 0x100cf4748 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb5c>
100cf4538:     	ldr	x8, [x26]
100cf453c:     	subs	x8, x8, #0x1
100cf4540:     	str	x8, [x26]
100cf4544:     	b.ne	0x100cf4558 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x96c>
100cf4548:     	ldr	x8, [x26, #0x8]
100cf454c:     	ldr	x8, [x8, #0x30]
100cf4550:     	mov	x0, x26
100cf4554:     	blr	x8
100cf4558:     	adrp	x26, 0x1025d1000 <_global_constants+0x88>
100cf455c:     	ldr	x0, [x26, #0xd18]
100cf4560:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4564:     	ldr	x1, [x8, #0xad0]
100cf4568:     	mov	x2, x24
100cf456c:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cf4570:     	ldr	x8, [x24]
100cf4574:     	subs	x8, x8, #0x1
100cf4578:     	str	x8, [x24]
100cf457c:     	b.ne	0x100cf4590 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x9a4>
100cf4580:     	ldr	x8, [x24, #0x8]
100cf4584:     	ldr	x8, [x8, #0x30]
100cf4588:     	mov	x0, x24
100cf458c:     	blr	x8
100cf4590:     	ldr	x0, [x26, #0xd18]
100cf4594:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4598:     	ldr	x1, [x24, #0xae8]
100cf459c:     	ldr	x26, [sp, #0x8]
100cf45a0:     	mov	x2, x26
100cf45a4:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cf45a8:     	ldr	x8, [x26]
100cf45ac:     	subs	x8, x8, #0x1
100cf45b0:     	str	x8, [x26]
100cf45b4:     	b.ne	0x100cf45c8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x9dc>
100cf45b8:     	ldr	x8, [x26, #0x8]
100cf45bc:     	ldr	x8, [x8, #0x30]
100cf45c0:     	mov	x0, x26
100cf45c4:     	blr	x8
100cf45c8:     	ldr	x0, [x25, #0x248]
100cf45cc:     	bl	0x100cf37c4 <_LOOKUP_BUILTIN>
100cf45d0:     	str	x0, [sp, #0x8]
100cf45d4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf45d8:     	ldr	x25, [x8, #0xaf0]
100cf45dc:     	bl	0x100cf4e40 <_module_var_accessor_backend$services$outbound_http_transport$json>
100cf45e0:     	cbz	x0, 0x100cf4884 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc98>
100cf45e4:     	mov	x1, x0
100cf45e8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf45ec:     	ldr	x2, [x8, #0xb00]
100cf45f0:     	mov	x0, x19
100cf45f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf45f8:     	cbz	x0, 0x100cf4800 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc14>
100cf45fc:     	mov	x26, x0
100cf4600:     	bl	0x100cf4f64 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_TLS_STATUS>
100cf4604:     	cbz	x0, 0x100cf48a0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xcb4>
100cf4608:     	mov	w8, #0x80               ; =128
100cf460c:     	str	w8, [x20, #0x28]
100cf4610:     	stur	x0, [x29, #-0x80]
100cf4614:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4618:     	add	x8, x8, #0xb08
100cf461c:     	ldp	x9, x4, [x8]
100cf4620:     	sub	x2, x29, #0x80
100cf4624:     	add	x3, x9, #0x18
100cf4628:     	mov	x0, x19
100cf462c:     	mov	x1, x26
100cf4630:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100cf4634:     	mov	x24, x0
100cf4638:     	ldr	x8, [x26]
100cf463c:     	subs	x8, x8, #0x1
100cf4640:     	str	x8, [x26]
100cf4644:     	b.ne	0x100cf4658 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xa6c>
100cf4648:     	ldr	x8, [x26, #0x8]
100cf464c:     	ldr	x8, [x8, #0x30]
100cf4650:     	mov	x0, x26
100cf4654:     	blr	x8
100cf4658:     	cbz	x24, 0x100cf4800 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc14>
100cf465c:     	mov	x0, x25
100cf4660:     	mov	x1, x24
100cf4664:     	bl	0x102423708 <_BINARY_OPERATION_ADD_OBJECT_UNICODE_OBJECT>
100cf4668:     	mov	x25, x0
100cf466c:     	ldr	x8, [x24]
100cf4670:     	subs	x8, x8, #0x1
100cf4674:     	str	x8, [x24]
100cf4678:     	b.ne	0x100cf468c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xaa0>
100cf467c:     	ldr	x8, [x24, #0x8]
100cf4680:     	ldr	x8, [x8, #0x30]
100cf4684:     	mov	x0, x24
100cf4688:     	blr	x8
100cf468c:     	cbz	x25, 0x100cf4800 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc14>
100cf4690:     	mov	w8, #0x7e               ; =126
100cf4694:     	str	w8, [x20, #0x28]
100cf4698:     	stur	x25, [x29, #-0x80]
100cf469c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf46a0:     	add	x8, x8, #0xb18
100cf46a4:     	ldp	x9, x4, [x8]
100cf46a8:     	sub	x2, x29, #0x80
100cf46ac:     	add	x3, x9, #0x18
100cf46b0:     	mov	x0, x19
100cf46b4:     	ldr	x1, [sp, #0x8]
100cf46b8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100cf46bc:     	mov	x24, x0
100cf46c0:     	ldr	x8, [x25]
100cf46c4:     	subs	x8, x8, #0x1
100cf46c8:     	str	x8, [x25]
100cf46cc:     	b.ne	0x100cf46e0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xaf4>
100cf46d0:     	ldr	x8, [x25, #0x8]
100cf46d4:     	ldr	x8, [x8, #0x30]
100cf46d8:     	mov	x0, x25
100cf46dc:     	blr	x8
100cf46e0:     	cbz	x24, 0x100cf483c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xc50>
100cf46e4:     	ldr	x8, [x24]
100cf46e8:     	subs	x8, x8, #0x1
100cf46ec:     	str	x8, [x24]
100cf46f0:     	b.ne	0x100cf3e58 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x26c>
100cf46f4:     	ldr	x8, [x24, #0x8]
100cf46f8:     	ldr	x8, [x8, #0x30]
100cf46fc:     	mov	x0, x24
100cf4700:     	blr	x8
100cf4704:     	b	0x100cf3e58 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x26c>
100cf4708:     	mov	x25, #0x0               ; =0
100cf470c:     	b	0x100cf474c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb60>
100cf4710:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4714:     	ldr	x2, [x8, #0xad0]
100cf4718:     	add	x1, sp, #0x90
100cf471c:     	mov	x0, x19
100cf4720:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4724:     	mov	w24, #0x79              ; =121
100cf4728:     	b	0x100cf3fc8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3dc>
100cf472c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4730:     	ldr	x2, [x8, #0xad0]
100cf4734:     	add	x1, sp, #0x90
100cf4738:     	mov	x0, x19
100cf473c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4740:     	mov	w24, #0x7a              ; =122
100cf4744:     	b	0x100cf3fc8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3dc>
100cf4748:     	ldr	x25, [sp, #0x8]
100cf474c:     	ldr	q0, [sp, #0x90]
100cf4750:     	stur	q0, [x29, #-0x80]
100cf4754:     	ldr	x8, [sp, #0xa0]
100cf4758:     	stur	x8, [x29, #-0x70]
100cf475c:     	stp	xzr, xzr, [sp, #0x98]
100cf4760:     	str	xzr, [sp, #0x90]
100cf4764:     	ldr	x8, [x26]
100cf4768:     	subs	x8, x8, #0x1
100cf476c:     	str	x8, [x26]
100cf4770:     	b.ne	0x100cf4784 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xb98>
100cf4774:     	ldr	x8, [x26, #0x8]
100cf4778:     	ldr	x8, [x8, #0x30]
100cf477c:     	mov	x0, x26
100cf4780:     	blr	x8
100cf4784:     	ldur	q0, [x29, #-0x80]
100cf4788:     	str	q0, [sp, #0x70]
100cf478c:     	ldur	x8, [x29, #-0x70]
100cf4790:     	str	x8, [sp, #0x80]
100cf4794:     	stp	xzr, xzr, [sp, #0x98]
100cf4798:     	str	xzr, [sp, #0x90]
100cf479c:     	cbz	x24, 0x100cf47c0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xbd4>
100cf47a0:     	ldr	x8, [x24]
100cf47a4:     	subs	x8, x8, #0x1
100cf47a8:     	str	x8, [x24]
100cf47ac:     	b.ne	0x100cf47c0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xbd4>
100cf47b0:     	ldr	x8, [x24, #0x8]
100cf47b4:     	ldr	x8, [x8, #0x30]
100cf47b8:     	mov	x0, x24
100cf47bc:     	blr	x8
100cf47c0:     	cbz	x25, 0x100cf41dc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5f0>
100cf47c4:     	ldr	x8, [x25]
100cf47c8:     	subs	x8, x8, #0x1
100cf47cc:     	str	x8, [x25]
100cf47d0:     	b.ne	0x100cf41dc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5f0>
100cf47d4:     	ldr	x8, [x25, #0x8]
100cf47d8:     	ldr	x8, [x8, #0x30]
100cf47dc:     	mov	x0, x25
100cf47e0:     	blr	x8
100cf47e4:     	b	0x100cf41dc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5f0>
100cf47e8:     	add	x1, sp, #0x90
100cf47ec:     	add	x2, sp, #0x10
100cf47f0:     	mov	x0, x19
100cf47f4:     	bl	0x1024bcc4c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context.cold.1>
100cf47f8:     	mov	w24, #0x7b              ; =123
100cf47fc:     	b	0x100cf3fb8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x3cc>
100cf4800:     	ldr	q0, [x19, #0x60]
100cf4804:     	str	q0, [sp, #0x90]
100cf4808:     	ldr	x8, [x19, #0x70]
100cf480c:     	str	x8, [sp, #0xa0]
100cf4810:     	stp	xzr, xzr, [x19, #0x68]
100cf4814:     	str	xzr, [x19, #0x60]
100cf4818:     	mov	w1, #0x80               ; =128
100cf481c:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>
100cf4820:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4824:     	ldr	x2, [x8, #0xad0]
100cf4828:     	add	x1, sp, #0x90
100cf482c:     	mov	x0, x19
100cf4830:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4834:     	mov	w1, #0x7c               ; =124
100cf4838:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>
100cf483c:     	ldr	q0, [x19, #0x60]
100cf4840:     	str	q0, [sp, #0x90]
100cf4844:     	ldr	x8, [x19, #0x70]
100cf4848:     	str	x8, [sp, #0xa0]
100cf484c:     	stp	xzr, xzr, [x19, #0x68]
100cf4850:     	str	xzr, [x19, #0x60]
100cf4854:     	mov	w1, #0x7e               ; =126
100cf4858:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>
100cf485c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4860:     	ldr	x2, [x8, #0xae0]
100cf4864:     	add	x1, sp, #0x90
100cf4868:     	mov	x0, x19
100cf486c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4870:     	b	0x100cf41cc <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x5e0>
100cf4874:     	mov	w24, #0x7b              ; =123
100cf4878:     	ldr	x8, [sp, #0xa0]
100cf487c:     	cbnz	x8, 0x100cf4350 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x764>
100cf4880:     	b	0x100cf4364 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x778>
100cf4884:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf4888:     	ldr	x2, [x8, #0xaf8]
100cf488c:     	add	x1, sp, #0x90
100cf4890:     	mov	x0, x19
100cf4894:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf4898:     	mov	w1, #0x80               ; =128
100cf489c:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>
100cf48a0:     	ldr	x2, [x24, #0xae8]
100cf48a4:     	add	x1, sp, #0x90
100cf48a8:     	mov	x0, x19
100cf48ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf48b0:     	ldr	x8, [x26]
100cf48b4:     	subs	x8, x8, #0x1
100cf48b8:     	str	x8, [x26]
100cf48bc:     	b.eq	0x100cf48c8 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0xcdc>
100cf48c0:     	mov	w1, #0x80               ; =128
100cf48c4:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>
100cf48c8:     	ldr	x8, [x26, #0x8]
100cf48cc:     	ldr	x8, [x8, #0x30]
100cf48d0:     	mov	x0, x26
100cf48d4:     	blr	x8
100cf48d8:     	mov	w1, #0x80               ; =128
100cf48dc:     	b	0x100cf41f0 <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context+0x604>

0000000100cf51c4 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status>:
100cf51c4:     	sub	sp, sp, #0x60
100cf51c8:     	stp	x24, x23, [sp, #0x20]
100cf51cc:     	stp	x22, x21, [sp, #0x30]
100cf51d0:     	stp	x20, x19, [sp, #0x40]
100cf51d4:     	stp	x29, x30, [sp, #0x50]
100cf51d8:     	add	x29, sp, #0x50
100cf51dc:     	mov	x19, x0
100cf51e0:     	stp	xzr, xzr, [sp]
100cf51e4:     	str	xzr, [sp, #0x10]
100cf51e8:     	adrp	x22, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf51ec:     	ldr	x20, [x22, #0x820]
100cf51f0:     	cbz	x20, 0x100cf5230 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x6c>
100cf51f4:     	ldr	x8, [x20]
100cf51f8:     	cmp	x8, #0x2
100cf51fc:     	b.lt	0x100cf520c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x48>
100cf5200:     	sub	x8, x8, #0x1
100cf5204:     	str	x8, [x20]
100cf5208:     	b	0x100cf5230 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x6c>
100cf520c:     	ldr	x9, [x20, #0x10]
100cf5210:     	cbz	x9, 0x100cf5258 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x94>
100cf5214:     	subs	x8, x8, #0x1
100cf5218:     	str	x8, [x20]
100cf521c:     	b.ne	0x100cf5230 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x6c>
100cf5220:     	ldr	x8, [x20, #0x8]
100cf5224:     	ldr	x8, [x8, #0x30]
100cf5228:     	mov	x0, x20
100cf522c:     	blr	x8
100cf5230:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5234:     	add	x21, x21, #0x738
100cf5238:     	ldr	x1, [x21]
100cf523c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf5240:     	ldr	x2, [x8, #0xd10]
100cf5244:     	mov	x0, x19
100cf5248:     	mov	x3, #0x0                ; =0
100cf524c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf5250:     	mov	x20, x0
100cf5254:     	str	x0, [x21, #0xe8]
100cf5258:     	ldr	x9, [x19, #0x38]
100cf525c:     	add	x10, x20, #0x58
100cf5260:     	ldr	x8, [x9, #0x8]
100cf5264:     	str	x8, [x20, #0x88]
100cf5268:     	str	x10, [x9, #0x8]
100cf526c:     	cbz	x8, 0x100cf52b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0xf4>
100cf5270:     	ldrb	w9, [x8, #0x45]
100cf5274:     	cmp	w9, #0x1
100cf5278:     	b.eq	0x100cf5298 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0xd4>
100cf527c:     	ldr	x9, [x8, #0x38]
100cf5280:     	ldr	x10, [x8, #0x20]
100cf5284:     	ldrsw	x11, [x10, #0xa8]
100cf5288:     	add	x10, x10, x11, lsl #1
100cf528c:     	add	x10, x10, #0xb8
100cf5290:     	cmp	x9, x10
100cf5294:     	b.lo	0x100cf52b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0xf4>
100cf5298:     	ldr	x9, [x20, #0x80]
100cf529c:     	cbz	x9, 0x100cf52b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0xf4>
100cf52a0:     	ldr	x8, [x8, #0x28]
100cf52a4:     	str	x8, [x9, #0x10]
100cf52a8:     	cbz	x8, 0x100cf52b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0xf4>
100cf52ac:     	ldr	x9, [x8]
100cf52b0:     	add	x9, x9, #0x1
100cf52b4:     	str	x9, [x8]
100cf52b8:     	str	wzr, [x20, #0x40]
100cf52bc:     	ldr	x8, [x20]
100cf52c0:     	add	x8, x8, #0x1
100cf52c4:     	str	x8, [x20]
100cf52c8:     	bl	0x100cf56fc <_module_var_accessor_backend$services$outbound_http_transport$get_outbound_ssl_context>
100cf52cc:     	cbz	x0, 0x100cf5530 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x36c>
100cf52d0:     	mov	x1, x0
100cf52d4:     	mov	w8, #0x87               ; =135
100cf52d8:     	str	w8, [x20, #0x28]
100cf52dc:     	mov	x0, x19
100cf52e0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf52e4:     	cbz	x0, 0x100cf536c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x1a8>
100cf52e8:     	ldr	x8, [x0]
100cf52ec:     	subs	x8, x8, #0x1
100cf52f0:     	str	x8, [x0]
100cf52f4:     	b.ne	0x100cf5304 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x140>
100cf52f8:     	ldr	x8, [x0, #0x8]
100cf52fc:     	ldr	x8, [x8, #0x30]
100cf5300:     	blr	x8
100cf5304:     	bl	0x100cf4f64 <_module_var_accessor_backend$services$outbound_http_transport$_OUTBOUND_TLS_STATUS>
100cf5308:     	cbz	x0, 0x100cf56d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x514>
100cf530c:     	mov	x21, x0
100cf5310:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf5314:     	ldr	x8, [x8, #0x3a0]
100cf5318:     	cmp	x0, x8
100cf531c:     	b.eq	0x100cf53d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x214>
100cf5320:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf5324:     	ldr	x8, [x8, #0x380]
100cf5328:     	cmp	x21, x8
100cf532c:     	b.eq	0x100cf53ec <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x228>
100cf5330:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf5334:     	ldr	x8, [x8, #0x388]
100cf5338:     	cmp	x21, x8
100cf533c:     	b.eq	0x100cf53ec <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x228>
100cf5340:     	ldr	x8, [x21, #0x8]
100cf5344:     	ldr	x9, [x8, #0x60]
100cf5348:     	cbz	x9, 0x100cf5394 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x1d0>
100cf534c:     	ldr	x9, [x9, #0x48]
100cf5350:     	cbz	x9, 0x100cf5394 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x1d0>
100cf5354:     	mov	x0, x21
100cf5358:     	blr	x9
100cf535c:     	sxtw	x0, w0
100cf5360:     	cmp	x0, #0x0
100cf5364:     	b.gt	0x100cf53d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x214>
100cf5368:     	b	0x100cf53e8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x224>
100cf536c:     	ldr	q0, [x19, #0x60]
100cf5370:     	str	q0, [sp]
100cf5374:     	ldr	x8, [x19, #0x70]
100cf5378:     	str	x8, [sp, #0x10]
100cf537c:     	stp	xzr, xzr, [x19, #0x68]
100cf5380:     	str	xzr, [x19, #0x60]
100cf5384:     	mov	w1, #0x87               ; =135
100cf5388:     	mov	x21, x8
100cf538c:     	cbnz	x8, 0x100cf54d4 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x310>
100cf5390:     	b	0x100cf5550 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x38c>
100cf5394:     	ldr	x9, [x8, #0x70]
100cf5398:     	cbz	x9, 0x100cf53b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x1f4>
100cf539c:     	ldr	x9, [x9]
100cf53a0:     	cbz	x9, 0x100cf53b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x1f4>
100cf53a4:     	mov	x0, x21
100cf53a8:     	blr	x9
100cf53ac:     	cmp	x0, #0x0
100cf53b0:     	b.gt	0x100cf53d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x214>
100cf53b4:     	b	0x100cf53e8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x224>
100cf53b8:     	ldr	x8, [x8, #0x68]
100cf53bc:     	cbz	x8, 0x100cf53d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x214>
100cf53c0:     	ldr	x8, [x8]
100cf53c4:     	cbz	x8, 0x100cf53d8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x214>
100cf53c8:     	mov	x0, x21
100cf53cc:     	blr	x8
100cf53d0:     	cmp	x0, #0x0
100cf53d4:     	b.le	0x100cf53e8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x224>
100cf53d8:     	ldr	x8, [x21]
100cf53dc:     	add	x8, x8, #0x1
100cf53e0:     	str	x8, [x21]
100cf53e4:     	b	0x100cf53f8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x234>
100cf53e8:     	cbnz	x0, 0x100cf54b0 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x2ec>
100cf53ec:     	mov	x0, x19
100cf53f0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100cf53f4:     	mov	x21, x0
100cf53f8:     	mov	x0, x19
100cf53fc:     	mov	x1, x21
100cf5400:     	mov	x2, #0x0                ; =0
100cf5404:     	bl	0x10240eedc <_TO_DICT>
100cf5408:     	ldr	x8, [x21]
100cf540c:     	subs	x8, x8, #0x1
100cf5410:     	str	x8, [x21]
100cf5414:     	b.eq	0x100cf5494 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x2d0>
100cf5418:     	cbz	x0, 0x100cf54b0 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x2ec>
100cf541c:     	ldr	x8, [x19, #0x38]
100cf5420:     	ldr	x9, [x8, #0x8]
100cf5424:     	ldp	x19, x9, [x9, #0x28]
100cf5428:     	str	x9, [x8, #0x8]
100cf542c:     	mov	w8, #-0x1               ; =-1
100cf5430:     	str	w8, [x19, #0x40]
100cf5434:     	ldr	x8, [x19, #0x10]
100cf5438:     	cbz	x8, 0x100cf5450 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x28c>
100cf543c:     	str	xzr, [x19, #0x10]
100cf5440:     	ldr	x9, [x8]
100cf5444:     	subs	x9, x9, #0x1
100cf5448:     	str	x9, [x8]
100cf544c:     	b.eq	0x100cf5504 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x340>
100cf5450:     	ldr	x8, [x19]
100cf5454:     	subs	x8, x8, #0x1
100cf5458:     	str	x8, [x19]
100cf545c:     	b.ne	0x100cf5478 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x2b4>
100cf5460:     	ldr	x8, [x19, #0x8]
100cf5464:     	ldr	x8, [x8, #0x30]
100cf5468:     	mov	x20, x0
100cf546c:     	mov	x0, x19
100cf5470:     	blr	x8
100cf5474:     	mov	x0, x20
100cf5478:     	str	xzr, [x19, #0x88]
100cf547c:     	ldp	x29, x30, [sp, #0x50]
100cf5480:     	ldp	x20, x19, [sp, #0x40]
100cf5484:     	ldp	x22, x21, [sp, #0x30]
100cf5488:     	ldp	x24, x23, [sp, #0x20]
100cf548c:     	add	sp, sp, #0x60
100cf5490:     	ret
100cf5494:     	ldr	x8, [x21, #0x8]
100cf5498:     	ldr	x8, [x8, #0x30]
100cf549c:     	mov	x23, x0
100cf54a0:     	mov	x0, x21
100cf54a4:     	blr	x8
100cf54a8:     	mov	x0, x23
100cf54ac:     	cbnz	x23, 0x100cf541c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x258>
100cf54b0:     	ldr	q0, [x19, #0x60]
100cf54b4:     	str	q0, [sp]
100cf54b8:     	ldr	x8, [x19, #0x70]
100cf54bc:     	str	x8, [sp, #0x10]
100cf54c0:     	stp	xzr, xzr, [x19, #0x68]
100cf54c4:     	str	xzr, [x19, #0x60]
100cf54c8:     	mov	w1, #0x88               ; =136
100cf54cc:     	mov	x21, x8
100cf54d0:     	cbz	x8, 0x100cf5550 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x38c>
100cf54d4:     	ldr	x8, [x21, #0x18]
100cf54d8:     	cmp	x8, x20
100cf54dc:     	b.eq	0x100cf558c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x3c8>
100cf54e0:     	mov	x0, x20
100cf54e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf54e8:     	str	x21, [x0, #0x10]
100cf54ec:     	ldr	x8, [x21]
100cf54f0:     	add	x8, x8, #0x1
100cf54f4:     	str	x8, [x21]
100cf54f8:     	ldr	x8, [sp, #0x10]
100cf54fc:     	cbnz	x8, 0x100cf5560 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x39c>
100cf5500:     	b	0x100cf5588 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x3c4>
100cf5504:     	ldr	x9, [x8, #0x8]
100cf5508:     	ldr	x9, [x9, #0x30]
100cf550c:     	mov	x20, x0
100cf5510:     	mov	x0, x8
100cf5514:     	blr	x9
100cf5518:     	mov	x0, x20
100cf551c:     	ldr	x8, [x19]
100cf5520:     	subs	x8, x8, #0x1
100cf5524:     	str	x8, [x19]
100cf5528:     	b.ne	0x100cf5478 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x2b4>
100cf552c:     	b	0x100cf5460 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x29c>
100cf5530:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5534:     	ldr	x2, [x8, #0xb30]
100cf5538:     	mov	x1, sp
100cf553c:     	mov	x0, x19
100cf5540:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf5544:     	mov	w1, #0x87               ; =135
100cf5548:     	ldr	x21, [sp, #0x10]
100cf554c:     	cbnz	x21, 0x100cf54d4 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x310>
100cf5550:     	mov	x0, x20
100cf5554:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf5558:     	ldr	x8, [sp, #0x10]
100cf555c:     	cbz	x8, 0x100cf5588 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x3c4>
100cf5560:     	ldr	x9, [x8]
100cf5564:     	subs	x9, x9, #0x1
100cf5568:     	str	x9, [x8]
100cf556c:     	b.ne	0x100cf5588 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x3c4>
100cf5570:     	ldr	x9, [x8, #0x8]
100cf5574:     	ldr	x9, [x9, #0x30]
100cf5578:     	mov	x21, x0
100cf557c:     	mov	x0, x8
100cf5580:     	blr	x9
100cf5584:     	mov	x0, x21
100cf5588:     	str	x0, [sp, #0x10]
100cf558c:     	mov	x0, x20
100cf5590:     	mov	x1, #0x0                ; =0
100cf5594:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf5598:     	ldr	x0, [x22, #0x820]
100cf559c:     	cmp	x20, x0
100cf55a0:     	b.ne	0x100cf55c4 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x400>
100cf55a4:     	ldr	x8, [x0]
100cf55a8:     	subs	x8, x8, #0x1
100cf55ac:     	str	x8, [x0]
100cf55b0:     	b.ne	0x100cf55c0 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x3fc>
100cf55b4:     	ldr	x8, [x0, #0x8]
100cf55b8:     	ldr	x8, [x8, #0x30]
100cf55bc:     	blr	x8
100cf55c0:     	str	xzr, [x22, #0x820]
100cf55c4:     	ldr	x8, [x19, #0x38]
100cf55c8:     	ldr	x9, [x8, #0x8]
100cf55cc:     	ldp	x20, x9, [x9, #0x28]
100cf55d0:     	str	x9, [x8, #0x8]
100cf55d4:     	mov	w8, #-0x1               ; =-1
100cf55d8:     	str	w8, [x20, #0x40]
100cf55dc:     	ldr	x0, [x20, #0x10]
100cf55e0:     	cbz	x0, 0x100cf55f8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x434>
100cf55e4:     	str	xzr, [x20, #0x10]
100cf55e8:     	ldr	x8, [x0]
100cf55ec:     	subs	x8, x8, #0x1
100cf55f0:     	str	x8, [x0]
100cf55f4:     	b.eq	0x100cf56b8 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x4f4>
100cf55f8:     	ldr	x8, [x20]
100cf55fc:     	subs	x8, x8, #0x1
100cf5600:     	str	x8, [x20]
100cf5604:     	b.ne	0x100cf5618 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x454>
100cf5608:     	ldr	x8, [x20, #0x8]
100cf560c:     	ldr	x8, [x8, #0x30]
100cf5610:     	mov	x0, x20
100cf5614:     	blr	x8
100cf5618:     	str	xzr, [x20, #0x88]
100cf561c:     	ldr	x8, [sp, #0x10]
100cf5620:     	ldp	x0, x21, [x19, #0x60]
100cf5624:     	ldr	x20, [x19, #0x70]
100cf5628:     	ldr	q0, [sp]
100cf562c:     	str	q0, [x19, #0x60]
100cf5630:     	str	x8, [x19, #0x70]
100cf5634:     	cbz	x0, 0x100cf5654 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x490>
100cf5638:     	ldr	x8, [x0]
100cf563c:     	subs	x8, x8, #0x1
100cf5640:     	str	x8, [x0]
100cf5644:     	b.ne	0x100cf5654 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x490>
100cf5648:     	ldr	x8, [x0, #0x8]
100cf564c:     	ldr	x8, [x8, #0x30]
100cf5650:     	blr	x8
100cf5654:     	cbz	x21, 0x100cf5678 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x4b4>
100cf5658:     	ldr	x8, [x21]
100cf565c:     	subs	x8, x8, #0x1
100cf5660:     	str	x8, [x21]
100cf5664:     	b.ne	0x100cf5678 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x4b4>
100cf5668:     	ldr	x8, [x21, #0x8]
100cf566c:     	ldr	x8, [x8, #0x30]
100cf5670:     	mov	x0, x21
100cf5674:     	blr	x8
100cf5678:     	cbz	x20, 0x100cf569c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x4d8>
100cf567c:     	ldr	x8, [x20]
100cf5680:     	subs	x8, x8, #0x1
100cf5684:     	str	x8, [x20]
100cf5688:     	b.ne	0x100cf569c <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x4d8>
100cf568c:     	ldr	x8, [x20, #0x8]
100cf5690:     	ldr	x8, [x8, #0x30]
100cf5694:     	mov	x0, x20
100cf5698:     	blr	x8
100cf569c:     	mov	x0, #0x0                ; =0
100cf56a0:     	ldp	x29, x30, [sp, #0x50]
100cf56a4:     	ldp	x20, x19, [sp, #0x40]
100cf56a8:     	ldp	x22, x21, [sp, #0x30]
100cf56ac:     	ldp	x24, x23, [sp, #0x20]
100cf56b0:     	add	sp, sp, #0x60
100cf56b4:     	ret
100cf56b8:     	ldr	x8, [x0, #0x8]
100cf56bc:     	ldr	x8, [x8, #0x30]
100cf56c0:     	blr	x8
100cf56c4:     	ldr	x8, [x20]
100cf56c8:     	subs	x8, x8, #0x1
100cf56cc:     	str	x8, [x20]
100cf56d0:     	b.ne	0x100cf5618 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x454>
100cf56d4:     	b	0x100cf5608 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x444>
100cf56d8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf56dc:     	ldr	x2, [x8, #0xae8]
100cf56e0:     	mov	x1, sp
100cf56e4:     	mov	x0, x19
100cf56e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf56ec:     	mov	w1, #0x88               ; =136
100cf56f0:     	ldr	x21, [sp, #0x10]
100cf56f4:     	cbnz	x21, 0x100cf54d4 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x310>
100cf56f8:     	b	0x100cf5550 <_impl_backend$services$outbound_http_transport$$$function__5_get_outbound_tls_status+0x38c>

0000000100cf5820 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url>:
100cf5820:     	sub	sp, sp, #0x100
100cf5824:     	stp	x28, x27, [sp, #0xa0]
100cf5828:     	stp	x26, x25, [sp, #0xb0]
100cf582c:     	stp	x24, x23, [sp, #0xc0]
100cf5830:     	stp	x22, x21, [sp, #0xd0]
100cf5834:     	stp	x20, x19, [sp, #0xe0]
100cf5838:     	stp	x29, x30, [sp, #0xf0]
100cf583c:     	add	x29, sp, #0xf0
100cf5840:     	mov	x20, x0
100cf5844:     	ldr	x19, [x2]
100cf5848:     	stp	xzr, xzr, [x29, #-0x70]
100cf584c:     	stur	xzr, [x29, #-0x60]
100cf5850:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5854:     	ldr	x22, [x27, #0x830]
100cf5858:     	cbz	x22, 0x100cf5898 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x78>
100cf585c:     	ldr	x8, [x22]
100cf5860:     	cmp	x8, #0x2
100cf5864:     	b.lt	0x100cf5874 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x54>
100cf5868:     	sub	x8, x8, #0x1
100cf586c:     	str	x8, [x22]
100cf5870:     	b	0x100cf5898 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x78>
100cf5874:     	ldr	x9, [x22, #0x10]
100cf5878:     	cbz	x9, 0x100cf58c0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa0>
100cf587c:     	subs	x8, x8, #0x1
100cf5880:     	str	x8, [x22]
100cf5884:     	b.ne	0x100cf5898 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x78>
100cf5888:     	ldr	x8, [x22, #0x8]
100cf588c:     	ldr	x8, [x8, #0x30]
100cf5890:     	mov	x0, x22
100cf5894:     	blr	x8
100cf5898:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf589c:     	add	x21, x21, #0x760
100cf58a0:     	ldr	x1, [x21]
100cf58a4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf58a8:     	ldr	x2, [x8, #0xd10]
100cf58ac:     	mov	x0, x20
100cf58b0:     	mov	w3, #0x20               ; =32
100cf58b4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf58b8:     	mov	x22, x0
100cf58bc:     	str	x0, [x21, #0xd0]
100cf58c0:     	ldr	x9, [x20, #0x38]
100cf58c4:     	add	x10, x22, #0x58
100cf58c8:     	ldr	x8, [x9, #0x8]
100cf58cc:     	str	x8, [x22, #0x88]
100cf58d0:     	str	x10, [x9, #0x8]
100cf58d4:     	cbz	x8, 0x100cf5920 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x100>
100cf58d8:     	ldrb	w9, [x8, #0x45]
100cf58dc:     	cmp	w9, #0x1
100cf58e0:     	b.eq	0x100cf5900 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xe0>
100cf58e4:     	ldr	x9, [x8, #0x38]
100cf58e8:     	ldr	x10, [x8, #0x20]
100cf58ec:     	ldrsw	x11, [x10, #0xa8]
100cf58f0:     	add	x10, x10, x11, lsl #1
100cf58f4:     	add	x10, x10, #0xb8
100cf58f8:     	cmp	x9, x10
100cf58fc:     	b.lo	0x100cf5920 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x100>
100cf5900:     	ldr	x9, [x22, #0x80]
100cf5904:     	cbz	x9, 0x100cf5920 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x100>
100cf5908:     	ldr	x8, [x8, #0x28]
100cf590c:     	str	x8, [x9, #0x10]
100cf5910:     	cbz	x8, 0x100cf5920 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x100>
100cf5914:     	ldr	x9, [x8]
100cf5918:     	add	x9, x9, #0x1
100cf591c:     	str	x9, [x8]
100cf5920:     	str	wzr, [x22, #0x40]
100cf5924:     	ldr	x8, [x22]
100cf5928:     	add	x8, x8, #0x1
100cf592c:     	str	x8, [x22]
100cf5930:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5934:     	ldr	x2, [x8, #0xb38]
100cf5938:     	mov	x0, x20
100cf593c:     	mov	x1, x19
100cf5940:     	mov	x3, x19
100cf5944:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100cf5948:     	mov	x21, x0
100cf594c:     	cbz	x0, 0x100cf5a00 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x1e0>
100cf5950:     	bl	0x100cf6618 <_module_var_accessor_backend$services$outbound_http_transport$urllib>
100cf5954:     	cbz	x0, 0x100cf6340 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb20>
100cf5958:     	mov	x1, x0
100cf595c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5960:     	ldr	x2, [x8, #0xb48]
100cf5964:     	mov	x0, x20
100cf5968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf596c:     	mov	x23, x0
100cf5970:     	cbz	x0, 0x100cf5d2c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x50c>
100cf5974:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5978:     	ldr	x2, [x8, #0xb50]
100cf597c:     	mov	x0, x20
100cf5980:     	mov	x1, x23
100cf5984:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5988:     	mov	x24, x0
100cf598c:     	ldr	x8, [x23]
100cf5990:     	subs	x8, x8, #0x1
100cf5994:     	str	x8, [x23]
100cf5998:     	b.eq	0x100cf5a28 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x208>
100cf599c:     	cbz	x24, 0x100cf5a3c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x21c>
100cf59a0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf59a4:     	ldr	x0, [x0, #0x3a0]
100cf59a8:     	cmp	x21, x0
100cf59ac:     	b.eq	0x100cf5aa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x280>
100cf59b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf59b4:     	ldr	x8, [x8, #0x380]
100cf59b8:     	cmp	x21, x8
100cf59bc:     	b.eq	0x100cf5a94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x274>
100cf59c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf59c4:     	ldr	x8, [x8, #0x388]
100cf59c8:     	cmp	x21, x8
100cf59cc:     	b.eq	0x100cf5a94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x274>
100cf59d0:     	ldr	x8, [x21, #0x8]
100cf59d4:     	ldr	x9, [x8, #0x60]
100cf59d8:     	cbz	x9, 0x100cf5a44 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x224>
100cf59dc:     	ldr	x9, [x9, #0x48]
100cf59e0:     	cbz	x9, 0x100cf5a44 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x224>
100cf59e4:     	mov	x0, x21
100cf59e8:     	blr	x9
100cf59ec:     	sxtw	x8, w0
100cf59f0:     	mov	x0, x21
100cf59f4:     	cmp	x8, #0x0
100cf59f8:     	b.gt	0x100cf5aa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x280>
100cf59fc:     	b	0x100cf5a90 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x270>
100cf5a00:     	mov	x24, #0x0               ; =0
100cf5a04:     	mov	x23, #0x0               ; =0
100cf5a08:     	ldr	q0, [x20, #0x60]
100cf5a0c:     	stur	q0, [x29, #-0x70]
100cf5a10:     	ldr	x8, [x20, #0x70]
100cf5a14:     	stur	x8, [x29, #-0x60]
100cf5a18:     	stp	xzr, xzr, [x20, #0x68]
100cf5a1c:     	str	xzr, [x20, #0x60]
100cf5a20:     	mov	w1, #0x8c               ; =140
100cf5a24:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf5a28:     	ldr	x8, [x23, #0x8]
100cf5a2c:     	ldr	x8, [x8, #0x30]
100cf5a30:     	mov	x0, x23
100cf5a34:     	blr	x8
100cf5a38:     	cbnz	x24, 0x100cf59a0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x180>
100cf5a3c:     	mov	x23, #0x0               ; =0
100cf5a40:     	b	0x100cf5d30 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x510>
100cf5a44:     	ldr	x9, [x8, #0x70]
100cf5a48:     	cbz	x9, 0x100cf5a60 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x240>
100cf5a4c:     	ldr	x9, [x9]
100cf5a50:     	cbz	x9, 0x100cf5a60 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x240>
100cf5a54:     	mov	x0, x21
100cf5a58:     	blr	x9
100cf5a5c:     	b	0x100cf5a80 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x260>
100cf5a60:     	ldr	x8, [x8, #0x68]
100cf5a64:     	mov	x0, x21
100cf5a68:     	cbz	x8, 0x100cf5aa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x280>
100cf5a6c:     	ldr	x8, [x8]
100cf5a70:     	mov	x0, x21
100cf5a74:     	cbz	x8, 0x100cf5aa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x280>
100cf5a78:     	mov	x0, x21
100cf5a7c:     	blr	x8
100cf5a80:     	mov	x8, x0
100cf5a84:     	mov	x0, x21
100cf5a88:     	cmp	x8, #0x0
100cf5a8c:     	b.gt	0x100cf5aa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x280>
100cf5a90:     	cbnz	x8, 0x100cf5cb4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x494>
100cf5a94:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf5a98:     	add	x8, x8, #0xf78
100cf5a9c:     	ldr	x0, [x8, #0x48]
100cf5aa0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cf5aa4:     	cbz	x0, 0x100cf5cb4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x494>
100cf5aa8:     	mov	x25, x0
100cf5aac:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5ab0:     	ldr	x2, [x8, #0x920]
100cf5ab4:     	mov	x0, x20
100cf5ab8:     	mov	x1, x25
100cf5abc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5ac0:     	mov	x23, x0
100cf5ac4:     	ldr	x8, [x25]
100cf5ac8:     	subs	x8, x8, #0x1
100cf5acc:     	str	x8, [x25]
100cf5ad0:     	b.eq	0x100cf5adc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x2bc>
100cf5ad4:     	cbnz	x23, 0x100cf5af0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x2d0>
100cf5ad8:     	b	0x100cf5cb4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x494>
100cf5adc:     	ldr	x8, [x25, #0x8]
100cf5ae0:     	ldr	x8, [x8, #0x30]
100cf5ae4:     	mov	x0, x25
100cf5ae8:     	blr	x8
100cf5aec:     	cbz	x23, 0x100cf5cb4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x494>
100cf5af0:     	mov	w8, #0x8e               ; =142
100cf5af4:     	str	w8, [x22, #0x28]
100cf5af8:     	mov	x0, x20
100cf5afc:     	mov	x1, x23
100cf5b00:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf5b04:     	mov	x25, x0
100cf5b08:     	ldr	x8, [x23]
100cf5b0c:     	subs	x8, x8, #0x1
100cf5b10:     	str	x8, [x23]
100cf5b14:     	b.ne	0x100cf5b28 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x308>
100cf5b18:     	ldr	x8, [x23, #0x8]
100cf5b1c:     	ldr	x8, [x8, #0x30]
100cf5b20:     	mov	x0, x23
100cf5b24:     	blr	x8
100cf5b28:     	cbz	x25, 0x100cf5cb4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x494>
100cf5b2c:     	mov	w8, #0x8e               ; =142
100cf5b30:     	str	w8, [x22, #0x28]
100cf5b34:     	mov	x0, x20
100cf5b38:     	mov	x1, x24
100cf5b3c:     	mov	x2, x25
100cf5b40:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf5b44:     	mov	x23, x0
100cf5b48:     	ldr	x8, [x24]
100cf5b4c:     	subs	x8, x8, #0x1
100cf5b50:     	str	x8, [x24]
100cf5b54:     	b.eq	0x100cf5cf8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x4d8>
100cf5b58:     	ldr	x8, [x25]
100cf5b5c:     	subs	x8, x8, #0x1
100cf5b60:     	str	x8, [x25]
100cf5b64:     	b.eq	0x100cf5d18 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x4f8>
100cf5b68:     	cbz	x23, 0x100cf5d2c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x50c>
100cf5b6c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5b70:     	ldr	x2, [x8, #0xb58]
100cf5b74:     	mov	x0, x20
100cf5b78:     	mov	x1, x23
100cf5b7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5b80:     	mov	x24, x0
100cf5b84:     	cbz	x0, 0x100cf6268 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa48>
100cf5b88:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5b8c:     	ldr	x2, [x8, #0xb60]
100cf5b90:     	mov	x0, x20
100cf5b94:     	mov	x1, x23
100cf5b98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5b9c:     	cbz	x0, 0x100cf6288 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa68>
100cf5ba0:     	ldr	x8, [x0]
100cf5ba4:     	subs	x8, x8, #0x1
100cf5ba8:     	str	x8, [x0]
100cf5bac:     	b.ne	0x100cf5bbc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x39c>
100cf5bb0:     	ldr	x8, [x0, #0x8]
100cf5bb4:     	ldr	x8, [x8, #0x30]
100cf5bb8:     	blr	x8
100cf5bbc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5bc0:     	ldr	x2, [x8, #0xb70]
100cf5bc4:     	mov	x0, x20
100cf5bc8:     	mov	x1, x23
100cf5bcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5bd0:     	cbz	x0, 0x100cf5c94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x474>
100cf5bd4:     	mov	x26, x0
100cf5bd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf5bdc:     	add	x8, x8, #0xf78
100cf5be0:     	ldr	x2, [x8, #0x1b8]
100cf5be4:     	mov	x0, x20
100cf5be8:     	mov	x1, x26
100cf5bec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf5bf0:     	mov	x25, x0
100cf5bf4:     	ldr	x8, [x26]
100cf5bf8:     	subs	x8, x8, #0x1
100cf5bfc:     	str	x8, [x26]
100cf5c00:     	b.ne	0x100cf5c14 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x3f4>
100cf5c04:     	ldr	x8, [x26, #0x8]
100cf5c08:     	ldr	x8, [x8, #0x30]
100cf5c0c:     	mov	x0, x26
100cf5c10:     	blr	x8
100cf5c14:     	cbz	x25, 0x100cf5c94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x474>
100cf5c18:     	mov	w8, #0x94               ; =148
100cf5c1c:     	str	w8, [x22, #0x28]
100cf5c20:     	mov	x0, x20
100cf5c24:     	mov	x1, x25
100cf5c28:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf5c2c:     	mov	x26, x0
100cf5c30:     	ldr	x8, [x25]
100cf5c34:     	subs	x8, x8, #0x1
100cf5c38:     	str	x8, [x25]
100cf5c3c:     	b.ne	0x100cf5c50 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x430>
100cf5c40:     	ldr	x8, [x25, #0x8]
100cf5c44:     	ldr	x8, [x8, #0x30]
100cf5c48:     	mov	x0, x25
100cf5c4c:     	blr	x8
100cf5c50:     	cbz	x26, 0x100cf5c94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x474>
100cf5c54:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5c58:     	ldr	x0, [x8, #0xb78]
100cf5c5c:     	mov	x1, x26
100cf5c60:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100cf5c64:     	mov	x25, x0
100cf5c68:     	ldr	x8, [x26]
100cf5c6c:     	subs	x8, x8, #0x1
100cf5c70:     	str	x8, [x26]
100cf5c74:     	b.ne	0x100cf5c88 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x468>
100cf5c78:     	ldr	x8, [x26, #0x8]
100cf5c7c:     	ldr	x8, [x8, #0x30]
100cf5c80:     	mov	x0, x26
100cf5c84:     	blr	x8
100cf5c88:     	cbz	w25, 0x100cf6328 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb08>
100cf5c8c:     	cmn	w25, #0x1
100cf5c90:     	b.ne	0x100cf62a8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa88>
100cf5c94:     	ldr	q0, [x20, #0x60]
100cf5c98:     	stur	q0, [x29, #-0x70]
100cf5c9c:     	ldr	x8, [x20, #0x70]
100cf5ca0:     	stur	x8, [x29, #-0x60]
100cf5ca4:     	stp	xzr, xzr, [x20, #0x68]
100cf5ca8:     	str	xzr, [x20, #0x60]
100cf5cac:     	mov	w1, #0x94               ; =148
100cf5cb0:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf5cb4:     	ldr	q0, [x20, #0x60]
100cf5cb8:     	stur	q0, [x29, #-0x70]
100cf5cbc:     	ldr	x8, [x20, #0x70]
100cf5cc0:     	stur	x8, [x29, #-0x60]
100cf5cc4:     	stp	xzr, xzr, [x20, #0x68]
100cf5cc8:     	str	xzr, [x20, #0x60]
100cf5ccc:     	ldr	x8, [x24]
100cf5cd0:     	subs	x8, x8, #0x1
100cf5cd4:     	str	x8, [x24]
100cf5cd8:     	b.ne	0x100cf5cec <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x4cc>
100cf5cdc:     	ldr	x8, [x24, #0x8]
100cf5ce0:     	ldr	x8, [x8, #0x30]
100cf5ce4:     	mov	x0, x24
100cf5ce8:     	blr	x8
100cf5cec:     	mov	x23, #0x0               ; =0
100cf5cf0:     	mov	x24, #0x0               ; =0
100cf5cf4:     	b	0x100cf5d48 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x528>
100cf5cf8:     	ldr	x8, [x24, #0x8]
100cf5cfc:     	ldr	x8, [x8, #0x30]
100cf5d00:     	mov	x0, x24
100cf5d04:     	blr	x8
100cf5d08:     	ldr	x8, [x25]
100cf5d0c:     	subs	x8, x8, #0x1
100cf5d10:     	str	x8, [x25]
100cf5d14:     	b.ne	0x100cf5b68 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x348>
100cf5d18:     	ldr	x8, [x25, #0x8]
100cf5d1c:     	ldr	x8, [x8, #0x30]
100cf5d20:     	mov	x0, x25
100cf5d24:     	blr	x8
100cf5d28:     	cbnz	x23, 0x100cf5b6c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x34c>
100cf5d2c:     	mov	x24, #0x0               ; =0
100cf5d30:     	ldr	q0, [x20, #0x60]
100cf5d34:     	stur	q0, [x29, #-0x70]
100cf5d38:     	ldr	x8, [x20, #0x70]
100cf5d3c:     	stur	x8, [x29, #-0x60]
100cf5d40:     	stp	xzr, xzr, [x20, #0x68]
100cf5d44:     	str	xzr, [x20, #0x60]
100cf5d48:     	mov	w1, #0x8e               ; =142
100cf5d4c:     	ldur	q0, [x29, #-0x70]
100cf5d50:     	str	q0, [sp, #0x60]
100cf5d54:     	ldur	x8, [x29, #-0x60]
100cf5d58:     	str	x8, [sp, #0x70]
100cf5d5c:     	stp	xzr, xzr, [x29, #-0x68]
100cf5d60:     	stur	xzr, [x29, #-0x70]
100cf5d64:     	ldr	x25, [x20, #0x140]
100cf5d68:     	cbz	x25, 0x100cf5d78 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x558>
100cf5d6c:     	ldr	x8, [x25]
100cf5d70:     	add	x8, x8, #0x1
100cf5d74:     	str	x8, [x25]
100cf5d78:     	ldr	x26, [sp, #0x70]
100cf5d7c:     	mov	x0, x22
100cf5d80:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf5d84:     	cbz	x26, 0x100cf5d98 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x578>
100cf5d88:     	str	x26, [x0, #0x10]
100cf5d8c:     	ldr	x8, [x26]
100cf5d90:     	add	x8, x8, #0x1
100cf5d94:     	str	x8, [x26]
100cf5d98:     	ldr	x8, [sp, #0x70]
100cf5d9c:     	cbz	x8, 0x100cf5dc8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x5a8>
100cf5da0:     	ldr	x9, [x8]
100cf5da4:     	subs	x9, x9, #0x1
100cf5da8:     	str	x9, [x8]
100cf5dac:     	b.ne	0x100cf5dc8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x5a8>
100cf5db0:     	ldr	x9, [x8, #0x8]
100cf5db4:     	ldr	x9, [x9, #0x30]
100cf5db8:     	mov	x26, x0
100cf5dbc:     	mov	x0, x8
100cf5dc0:     	blr	x9
100cf5dc4:     	mov	x0, x26
100cf5dc8:     	str	x0, [sp, #0x70]
100cf5dcc:     	add	x1, sp, #0x60
100cf5dd0:     	mov	x0, x20
100cf5dd4:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf5dd8:     	ldr	x8, [x20, #0x140]
100cf5ddc:     	ldr	x1, [x8, #0x8]
100cf5de0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf5de4:     	ldr	x2, [x8, #0xb68]
100cf5de8:     	mov	x0, x20
100cf5dec:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf5df0:     	cbz	w0, 0x100cf5e1c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x5fc>
100cf5df4:     	cmn	w0, #0x1
100cf5df8:     	b.ne	0x100cf6110 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8f0>
100cf5dfc:     	ldr	q0, [x20, #0x60]
100cf5e00:     	stur	q0, [x29, #-0x70]
100cf5e04:     	ldr	x8, [x20, #0x70]
100cf5e08:     	stur	x8, [x29, #-0x60]
100cf5e0c:     	stp	xzr, xzr, [x20, #0x68]
100cf5e10:     	str	xzr, [x20, #0x60]
100cf5e14:     	mov	w1, #0x91               ; =145
100cf5e18:     	b	0x100cf5e4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x62c>
100cf5e1c:     	sub	x1, x29, #0x70
100cf5e20:     	mov	x0, x20
100cf5e24:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf5e28:     	tbz	w0, #0x0, 0x100cf6378 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb58>
100cf5e2c:     	mov	w1, #0x0                ; =0
100cf5e30:     	ldur	x8, [x29, #-0x60]
100cf5e34:     	cbz	x8, 0x100cf5e4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x62c>
100cf5e38:     	ldr	x9, [x8, #0x18]
100cf5e3c:     	cmp	x9, x22
100cf5e40:     	b.ne	0x100cf5e4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x62c>
100cf5e44:     	ldr	w8, [x8, #0x24]
100cf5e48:     	str	w8, [x22, #0x28]
100cf5e4c:     	ldur	q0, [x29, #-0x70]
100cf5e50:     	str	q0, [sp, #0x40]
100cf5e54:     	ldur	x8, [x29, #-0x60]
100cf5e58:     	str	x8, [sp, #0x50]
100cf5e5c:     	stp	xzr, xzr, [x29, #-0x68]
100cf5e60:     	stur	xzr, [x29, #-0x70]
100cf5e64:     	ldr	x0, [x20, #0x140]
100cf5e68:     	str	x25, [x20, #0x140]
100cf5e6c:     	cbz	x0, 0x100cf5e94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x674>
100cf5e70:     	ldr	x8, [x0]
100cf5e74:     	subs	x8, x8, #0x1
100cf5e78:     	str	x8, [x0]
100cf5e7c:     	b.ne	0x100cf5e94 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x674>
100cf5e80:     	ldr	x8, [x0, #0x8]
100cf5e84:     	ldr	x8, [x8, #0x30]
100cf5e88:     	mov	x25, x1
100cf5e8c:     	blr	x8
100cf5e90:     	mov	x1, x25
100cf5e94:     	ldr	q0, [sp, #0x40]
100cf5e98:     	stur	q0, [x29, #-0x70]
100cf5e9c:     	ldr	x8, [sp, #0x50]
100cf5ea0:     	stur	x8, [x29, #-0x60]
100cf5ea4:     	ldur	x25, [x29, #-0x60]
100cf5ea8:     	cbz	x25, 0x100cf5edc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6bc>
100cf5eac:     	ldr	x8, [x25, #0x18]
100cf5eb0:     	cmp	x8, x22
100cf5eb4:     	b.eq	0x100cf5f18 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6f8>
100cf5eb8:     	mov	x0, x22
100cf5ebc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf5ec0:     	str	x25, [x0, #0x10]
100cf5ec4:     	ldr	x8, [x25]
100cf5ec8:     	add	x8, x8, #0x1
100cf5ecc:     	str	x8, [x25]
100cf5ed0:     	ldur	x8, [x29, #-0x60]
100cf5ed4:     	cbnz	x8, 0x100cf5eec <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6cc>
100cf5ed8:     	b	0x100cf5f14 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6f4>
100cf5edc:     	mov	x0, x22
100cf5ee0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf5ee4:     	ldur	x8, [x29, #-0x60]
100cf5ee8:     	cbz	x8, 0x100cf5f14 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6f4>
100cf5eec:     	ldr	x9, [x8]
100cf5ef0:     	subs	x9, x9, #0x1
100cf5ef4:     	str	x9, [x8]
100cf5ef8:     	b.ne	0x100cf5f14 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x6f4>
100cf5efc:     	ldr	x9, [x8, #0x8]
100cf5f00:     	ldr	x9, [x9, #0x30]
100cf5f04:     	mov	x25, x0
100cf5f08:     	mov	x0, x8
100cf5f0c:     	blr	x9
100cf5f10:     	mov	x0, x25
100cf5f14:     	stur	x0, [x29, #-0x60]
100cf5f18:     	stp	x23, x24, [sp, #0x10]
100cf5f1c:     	stp	x19, x21, [sp]
100cf5f20:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf5f24:     	add	x1, x1, #0xc2b
100cf5f28:     	mov	x0, x22
100cf5f2c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf5f30:     	ldr	x0, [x27, #0x830]
100cf5f34:     	cmp	x22, x0
100cf5f38:     	b.ne	0x100cf5f5c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x73c>
100cf5f3c:     	ldr	x8, [x0]
100cf5f40:     	subs	x8, x8, #0x1
100cf5f44:     	str	x8, [x0]
100cf5f48:     	b.ne	0x100cf5f58 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x738>
100cf5f4c:     	ldr	x8, [x0, #0x8]
100cf5f50:     	ldr	x8, [x8, #0x30]
100cf5f54:     	blr	x8
100cf5f58:     	str	xzr, [x27, #0x830]
100cf5f5c:     	ldr	x8, [x20, #0x38]
100cf5f60:     	ldr	x9, [x8, #0x8]
100cf5f64:     	ldp	x22, x9, [x9, #0x28]
100cf5f68:     	str	x9, [x8, #0x8]
100cf5f6c:     	mov	w8, #-0x1               ; =-1
100cf5f70:     	str	w8, [x22, #0x40]
100cf5f74:     	ldr	x0, [x22, #0x10]
100cf5f78:     	cbz	x0, 0x100cf5f90 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x770>
100cf5f7c:     	str	xzr, [x22, #0x10]
100cf5f80:     	ldr	x8, [x0]
100cf5f84:     	subs	x8, x8, #0x1
100cf5f88:     	str	x8, [x0]
100cf5f8c:     	b.eq	0x100cf61ac <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x98c>
100cf5f90:     	ldr	x8, [x22]
100cf5f94:     	subs	x8, x8, #0x1
100cf5f98:     	str	x8, [x22]
100cf5f9c:     	b.ne	0x100cf5fb0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x790>
100cf5fa0:     	ldr	x8, [x22, #0x8]
100cf5fa4:     	ldr	x8, [x8, #0x30]
100cf5fa8:     	mov	x0, x22
100cf5fac:     	blr	x8
100cf5fb0:     	str	xzr, [x22, #0x88]
100cf5fb4:     	ldur	q0, [x29, #-0x70]
100cf5fb8:     	str	q0, [sp, #0x20]
100cf5fbc:     	ldur	x8, [x29, #-0x60]
100cf5fc0:     	str	x8, [sp, #0x30]
100cf5fc4:     	stp	xzr, xzr, [x29, #-0x70]
100cf5fc8:     	stur	xzr, [x29, #-0x60]
100cf5fcc:     	cbz	x21, 0x100cf5ff0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x7d0>
100cf5fd0:     	ldr	x8, [x21]
100cf5fd4:     	subs	x8, x8, #0x1
100cf5fd8:     	str	x8, [x21]
100cf5fdc:     	b.ne	0x100cf5ff0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x7d0>
100cf5fe0:     	ldr	x8, [x21, #0x8]
100cf5fe4:     	ldr	x8, [x8, #0x30]
100cf5fe8:     	mov	x0, x21
100cf5fec:     	blr	x8
100cf5ff0:     	cbz	x23, 0x100cf6014 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x7f4>
100cf5ff4:     	ldr	x8, [x23]
100cf5ff8:     	subs	x8, x8, #0x1
100cf5ffc:     	str	x8, [x23]
100cf6000:     	b.ne	0x100cf6014 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x7f4>
100cf6004:     	ldr	x8, [x23, #0x8]
100cf6008:     	ldr	x8, [x8, #0x30]
100cf600c:     	mov	x0, x23
100cf6010:     	blr	x8
100cf6014:     	cbz	x24, 0x100cf6038 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x818>
100cf6018:     	ldr	x8, [x24]
100cf601c:     	subs	x8, x8, #0x1
100cf6020:     	str	x8, [x24]
100cf6024:     	b.ne	0x100cf6038 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x818>
100cf6028:     	ldr	x8, [x24, #0x8]
100cf602c:     	ldr	x8, [x8, #0x30]
100cf6030:     	mov	x0, x24
100cf6034:     	blr	x8
100cf6038:     	ldr	q0, [sp, #0x20]
100cf603c:     	stur	q0, [x29, #-0x70]
100cf6040:     	ldr	x8, [sp, #0x30]
100cf6044:     	stur	x8, [x29, #-0x60]
100cf6048:     	ldr	x8, [x19]
100cf604c:     	subs	x8, x8, #0x1
100cf6050:     	str	x8, [x19]
100cf6054:     	b.ne	0x100cf6068 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x848>
100cf6058:     	ldr	x8, [x19, #0x8]
100cf605c:     	ldr	x8, [x8, #0x30]
100cf6060:     	mov	x0, x19
100cf6064:     	blr	x8
100cf6068:     	ldur	x8, [x29, #-0x60]
100cf606c:     	ldp	x0, x21, [x20, #0x60]
100cf6070:     	ldr	x19, [x20, #0x70]
100cf6074:     	ldur	q0, [x29, #-0x70]
100cf6078:     	str	q0, [x20, #0x60]
100cf607c:     	str	x8, [x20, #0x70]
100cf6080:     	cbz	x0, 0x100cf60a0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x880>
100cf6084:     	ldr	x8, [x0]
100cf6088:     	subs	x8, x8, #0x1
100cf608c:     	str	x8, [x0]
100cf6090:     	b.ne	0x100cf60a0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x880>
100cf6094:     	ldr	x8, [x0, #0x8]
100cf6098:     	ldr	x8, [x8, #0x30]
100cf609c:     	blr	x8
100cf60a0:     	cbz	x21, 0x100cf60c4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8a4>
100cf60a4:     	ldr	x8, [x21]
100cf60a8:     	subs	x8, x8, #0x1
100cf60ac:     	str	x8, [x21]
100cf60b0:     	b.ne	0x100cf60c4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8a4>
100cf60b4:     	ldr	x8, [x21, #0x8]
100cf60b8:     	ldr	x8, [x8, #0x30]
100cf60bc:     	mov	x0, x21
100cf60c0:     	blr	x8
100cf60c4:     	mov	x26, #0x0               ; =0
100cf60c8:     	cbz	x19, 0x100cf60ec <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8cc>
100cf60cc:     	ldr	x8, [x19]
100cf60d0:     	subs	x8, x8, #0x1
100cf60d4:     	str	x8, [x19]
100cf60d8:     	b.ne	0x100cf60ec <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8cc>
100cf60dc:     	ldr	x8, [x19, #0x8]
100cf60e0:     	ldr	x8, [x8, #0x30]
100cf60e4:     	mov	x0, x19
100cf60e8:     	blr	x8
100cf60ec:     	mov	x0, x26
100cf60f0:     	ldp	x29, x30, [sp, #0xf0]
100cf60f4:     	ldp	x20, x19, [sp, #0xe0]
100cf60f8:     	ldp	x22, x21, [sp, #0xd0]
100cf60fc:     	ldp	x24, x23, [sp, #0xc0]
100cf6100:     	ldp	x26, x25, [sp, #0xb0]
100cf6104:     	ldp	x28, x27, [sp, #0xa0]
100cf6108:     	add	sp, sp, #0x100
100cf610c:     	ret
100cf6110:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6114:     	ldr	x26, [x26, #0x380]
100cf6118:     	ldr	x8, [x26]
100cf611c:     	add	x8, x8, #0x1
100cf6120:     	str	x8, [x26]
100cf6124:     	ldr	x0, [x20, #0x140]
100cf6128:     	str	x25, [x20, #0x140]
100cf612c:     	cbz	x0, 0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf6130:     	ldr	x8, [x0]
100cf6134:     	subs	x8, x8, #0x1
100cf6138:     	str	x8, [x0]
100cf613c:     	b.ne	0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf6140:     	ldr	x8, [x0, #0x8]
100cf6144:     	ldr	x8, [x8, #0x30]
100cf6148:     	blr	x8
100cf614c:     	ldr	x8, [x20, #0x38]
100cf6150:     	ldr	x9, [x8, #0x8]
100cf6154:     	ldp	x20, x9, [x9, #0x28]
100cf6158:     	str	x9, [x8, #0x8]
100cf615c:     	mov	w8, #-0x1               ; =-1
100cf6160:     	str	w8, [x20, #0x40]
100cf6164:     	ldr	x0, [x20, #0x10]
100cf6168:     	cbz	x0, 0x100cf6180 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x960>
100cf616c:     	str	xzr, [x20, #0x10]
100cf6170:     	ldr	x8, [x0]
100cf6174:     	subs	x8, x8, #0x1
100cf6178:     	str	x8, [x0]
100cf617c:     	b.eq	0x100cf61cc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x9ac>
100cf6180:     	ldr	x8, [x20]
100cf6184:     	subs	x8, x8, #0x1
100cf6188:     	str	x8, [x20]
100cf618c:     	b.eq	0x100cf61e8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x9c8>
100cf6190:     	str	xzr, [x20, #0x88]
100cf6194:     	ldr	x8, [x21]
100cf6198:     	subs	x8, x8, #0x1
100cf619c:     	str	x8, [x21]
100cf61a0:     	b.eq	0x100cf620c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x9ec>
100cf61a4:     	cbnz	x23, 0x100cf6220 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa00>
100cf61a8:     	b	0x100cf6240 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa20>
100cf61ac:     	ldr	x8, [x0, #0x8]
100cf61b0:     	ldr	x8, [x8, #0x30]
100cf61b4:     	blr	x8
100cf61b8:     	ldr	x8, [x22]
100cf61bc:     	subs	x8, x8, #0x1
100cf61c0:     	str	x8, [x22]
100cf61c4:     	b.ne	0x100cf5fb0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x790>
100cf61c8:     	b	0x100cf5fa0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x780>
100cf61cc:     	ldr	x8, [x0, #0x8]
100cf61d0:     	ldr	x8, [x8, #0x30]
100cf61d4:     	blr	x8
100cf61d8:     	ldr	x8, [x20]
100cf61dc:     	subs	x8, x8, #0x1
100cf61e0:     	str	x8, [x20]
100cf61e4:     	b.ne	0x100cf6190 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x970>
100cf61e8:     	ldr	x8, [x20, #0x8]
100cf61ec:     	ldr	x8, [x8, #0x30]
100cf61f0:     	mov	x0, x20
100cf61f4:     	blr	x8
100cf61f8:     	str	xzr, [x20, #0x88]
100cf61fc:     	ldr	x8, [x21]
100cf6200:     	subs	x8, x8, #0x1
100cf6204:     	str	x8, [x21]
100cf6208:     	b.ne	0x100cf61a4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x984>
100cf620c:     	ldr	x8, [x21, #0x8]
100cf6210:     	ldr	x8, [x8, #0x30]
100cf6214:     	mov	x0, x21
100cf6218:     	blr	x8
100cf621c:     	cbz	x23, 0x100cf6240 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa20>
100cf6220:     	ldr	x8, [x23]
100cf6224:     	subs	x8, x8, #0x1
100cf6228:     	str	x8, [x23]
100cf622c:     	b.ne	0x100cf6240 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xa20>
100cf6230:     	ldr	x8, [x23, #0x8]
100cf6234:     	ldr	x8, [x8, #0x30]
100cf6238:     	mov	x0, x23
100cf623c:     	blr	x8
100cf6240:     	cbz	x24, 0x100cf60cc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8ac>
100cf6244:     	ldr	x8, [x24]
100cf6248:     	subs	x8, x8, #0x1
100cf624c:     	str	x8, [x24]
100cf6250:     	b.ne	0x100cf60cc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8ac>
100cf6254:     	ldr	x8, [x24, #0x8]
100cf6258:     	ldr	x8, [x8, #0x30]
100cf625c:     	mov	x0, x24
100cf6260:     	blr	x8
100cf6264:     	b	0x100cf60cc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x8ac>
100cf6268:     	ldr	q0, [x20, #0x60]
100cf626c:     	stur	q0, [x29, #-0x70]
100cf6270:     	ldr	x8, [x20, #0x70]
100cf6274:     	stur	x8, [x29, #-0x60]
100cf6278:     	stp	xzr, xzr, [x20, #0x68]
100cf627c:     	str	xzr, [x20, #0x60]
100cf6280:     	mov	w1, #0x8f               ; =143
100cf6284:     	b	0x100cf5d4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x52c>
100cf6288:     	ldr	q0, [x20, #0x60]
100cf628c:     	stur	q0, [x29, #-0x70]
100cf6290:     	ldr	x8, [x20, #0x70]
100cf6294:     	stur	x8, [x29, #-0x60]
100cf6298:     	stp	xzr, xzr, [x20, #0x68]
100cf629c:     	str	xzr, [x20, #0x60]
100cf62a0:     	mov	w1, #0x90               ; =144
100cf62a4:     	b	0x100cf5d4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x52c>
100cf62a8:     	mov	x0, x24
100cf62ac:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cf62b0:     	cbz	w0, 0x100cf6328 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb08>
100cf62b4:     	cmn	w0, #0x1
100cf62b8:     	b.ne	0x100cf62dc <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xabc>
100cf62bc:     	ldr	q0, [x20, #0x60]
100cf62c0:     	stur	q0, [x29, #-0x70]
100cf62c4:     	ldr	x8, [x20, #0x70]
100cf62c8:     	stur	x8, [x29, #-0x60]
100cf62cc:     	stp	xzr, xzr, [x20, #0x68]
100cf62d0:     	str	xzr, [x20, #0x60]
100cf62d4:     	mov	w1, #0x95               ; =149
100cf62d8:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf62dc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf62e0:     	ldr	x2, [x8, #0xb80]
100cf62e4:     	mov	x0, x20
100cf62e8:     	mov	x1, x23
100cf62ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf62f0:     	cbz	x0, 0x100cf6358 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb38>
100cf62f4:     	ldr	x8, [x0]
100cf62f8:     	subs	x8, x8, #0x1
100cf62fc:     	str	x8, [x0]
100cf6300:     	b.ne	0x100cf6318 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xaf8>
100cf6304:     	ldr	x8, [x0, #0x8]
100cf6308:     	ldr	x8, [x8, #0x30]
100cf630c:     	mov	x25, x0
100cf6310:     	blr	x8
100cf6314:     	mov	x0, x25
100cf6318:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf631c:     	ldr	x26, [x26, #0x388]
100cf6320:     	cmp	x0, x26
100cf6324:     	b.eq	0x100cf6388 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb68>
100cf6328:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf632c:     	ldr	x26, [x26, #0x380]
100cf6330:     	ldr	x8, [x26]
100cf6334:     	add	x8, x8, #0x1
100cf6338:     	str	x8, [x26]
100cf633c:     	b	0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf6340:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6344:     	ldr	x2, [x8, #0xb40]
100cf6348:     	sub	x1, x29, #0x70
100cf634c:     	mov	x0, x20
100cf6350:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf6354:     	b	0x100cf5cec <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x4cc>
100cf6358:     	ldr	q0, [x20, #0x60]
100cf635c:     	stur	q0, [x29, #-0x70]
100cf6360:     	ldr	x8, [x20, #0x70]
100cf6364:     	stur	x8, [x29, #-0x60]
100cf6368:     	stp	xzr, xzr, [x20, #0x68]
100cf636c:     	str	xzr, [x20, #0x60]
100cf6370:     	mov	w1, #0x96               ; =150
100cf6374:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf6378:     	mov	w1, #0x8d               ; =141
100cf637c:     	ldur	x8, [x29, #-0x60]
100cf6380:     	cbnz	x8, 0x100cf5e38 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x618>
100cf6384:     	b	0x100cf5e4c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x62c>
100cf6388:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf638c:     	ldr	x2, [x8, #0xb88]
100cf6390:     	mov	x0, x20
100cf6394:     	mov	x1, x23
100cf6398:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf639c:     	cbz	x0, 0x100cf6540 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd20>
100cf63a0:     	mov	x25, x0
100cf63a4:     	ldr	x8, [x0]
100cf63a8:     	subs	x8, x8, #0x1
100cf63ac:     	str	x8, [x0]
100cf63b0:     	b.ne	0x100cf63c4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xba4>
100cf63b4:     	ldr	x8, [x25, #0x8]
100cf63b8:     	ldr	x8, [x8, #0x30]
100cf63bc:     	mov	x0, x25
100cf63c0:     	blr	x8
100cf63c4:     	cmp	x25, x26
100cf63c8:     	b.ne	0x100cf6328 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xb08>
100cf63cc:     	bl	0x100cf673c <_module_var_accessor_backend$services$outbound_http_transport$ipaddress>
100cf63d0:     	cbz	x0, 0x100cf65f0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xdd0>
100cf63d4:     	mov	x1, x0
100cf63d8:     	mov	w8, #0x9b               ; =155
100cf63dc:     	str	w8, [x22, #0x28]
100cf63e0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf63e4:     	ldr	x2, [x8, #0xb98]
100cf63e8:     	mov	x0, x20
100cf63ec:     	mov	x3, x24
100cf63f0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cf63f4:     	cbz	x0, 0x100cf6438 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xc18>
100cf63f8:     	mov	x25, x0
100cf63fc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6400:     	ldr	x2, [x8, #0xba0]
100cf6404:     	mov	x0, x20
100cf6408:     	mov	x1, x25
100cf640c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf6410:     	mov	x26, x0
100cf6414:     	ldr	x8, [x25]
100cf6418:     	subs	x8, x8, #0x1
100cf641c:     	str	x8, [x25]
100cf6420:     	b.ne	0x100cf6434 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xc14>
100cf6424:     	ldr	x8, [x25, #0x8]
100cf6428:     	ldr	x8, [x8, #0x30]
100cf642c:     	mov	x0, x25
100cf6430:     	blr	x8
100cf6434:     	cbnz	x26, 0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf6438:     	ldr	q0, [x20, #0x60]
100cf643c:     	stur	q0, [x29, #-0x70]
100cf6440:     	ldr	x8, [x20, #0x70]
100cf6444:     	stur	x8, [x29, #-0x60]
100cf6448:     	stp	xzr, xzr, [x20, #0x68]
100cf644c:     	str	xzr, [x20, #0x60]
100cf6450:     	ldur	q0, [x29, #-0x70]
100cf6454:     	str	q0, [sp, #0x60]
100cf6458:     	ldur	x8, [x29, #-0x60]
100cf645c:     	str	x8, [sp, #0x70]
100cf6460:     	stp	xzr, xzr, [x29, #-0x68]
100cf6464:     	stur	xzr, [x29, #-0x70]
100cf6468:     	ldr	x26, [x20, #0x140]
100cf646c:     	cbz	x26, 0x100cf647c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xc5c>
100cf6470:     	ldr	x8, [x26]
100cf6474:     	add	x8, x8, #0x1
100cf6478:     	str	x8, [x26]
100cf647c:     	ldr	x28, [sp, #0x70]
100cf6480:     	mov	x0, x22
100cf6484:     	mov	w1, #0x9b               ; =155
100cf6488:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf648c:     	mov	x25, x0
100cf6490:     	cbz	x28, 0x100cf64a4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xc84>
100cf6494:     	str	x28, [x25, #0x10]
100cf6498:     	ldr	x8, [x28]
100cf649c:     	add	x8, x8, #0x1
100cf64a0:     	str	x8, [x28]
100cf64a4:     	ldr	x0, [sp, #0x70]
100cf64a8:     	cbz	x0, 0x100cf64c8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xca8>
100cf64ac:     	ldr	x8, [x0]
100cf64b0:     	subs	x8, x8, #0x1
100cf64b4:     	str	x8, [x0]
100cf64b8:     	b.ne	0x100cf64c8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xca8>
100cf64bc:     	ldr	x8, [x0, #0x8]
100cf64c0:     	ldr	x8, [x8, #0x30]
100cf64c4:     	blr	x8
100cf64c8:     	str	x25, [sp, #0x70]
100cf64cc:     	add	x1, sp, #0x60
100cf64d0:     	mov	x0, x20
100cf64d4:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cf64d8:     	ldr	x8, [x20, #0x140]
100cf64dc:     	ldr	x1, [x8, #0x8]
100cf64e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf64e4:     	ldr	x8, [x8, #0x1e8]
100cf64e8:     	ldr	x2, [x8]
100cf64ec:     	mov	x0, x20
100cf64f0:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cf64f4:     	cbz	w0, 0x100cf6560 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd40>
100cf64f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf64fc:     	ldr	x8, [x8, #0x380]
100cf6500:     	ldr	x9, [x8]
100cf6504:     	add	x9, x9, #0x1
100cf6508:     	str	x9, [x8]
100cf650c:     	ldr	x0, [x20, #0x140]
100cf6510:     	str	x26, [x20, #0x140]
100cf6514:     	cbz	x0, 0x100cf65e8 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xdc8>
100cf6518:     	ldr	x8, [x0]
100cf651c:     	subs	x8, x8, #0x1
100cf6520:     	str	x8, [x0]
100cf6524:     	b.ne	0x100cf6534 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd14>
100cf6528:     	ldr	x8, [x0, #0x8]
100cf652c:     	ldr	x8, [x8, #0x30]
100cf6530:     	blr	x8
100cf6534:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6538:     	ldr	x26, [x26, #0x380]
100cf653c:     	b	0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf6540:     	ldr	q0, [x20, #0x60]
100cf6544:     	stur	q0, [x29, #-0x70]
100cf6548:     	ldr	x8, [x20, #0x70]
100cf654c:     	stur	x8, [x29, #-0x60]
100cf6550:     	stp	xzr, xzr, [x20, #0x68]
100cf6554:     	str	xzr, [x20, #0x60]
100cf6558:     	mov	w1, #0x97               ; =151
100cf655c:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf6560:     	sub	x1, x29, #0x70
100cf6564:     	mov	x0, x20
100cf6568:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cf656c:     	tbz	w0, #0x0, 0x100cf6608 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xde8>
100cf6570:     	mov	w25, #0x0               ; =0
100cf6574:     	ldur	x8, [x29, #-0x60]
100cf6578:     	cbz	x8, 0x100cf6590 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd70>
100cf657c:     	ldr	x9, [x8, #0x18]
100cf6580:     	cmp	x9, x22
100cf6584:     	b.ne	0x100cf6590 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd70>
100cf6588:     	ldr	w8, [x8, #0x24]
100cf658c:     	str	w8, [x22, #0x28]
100cf6590:     	ldur	q0, [x29, #-0x70]
100cf6594:     	str	q0, [sp, #0x40]
100cf6598:     	ldur	x8, [x29, #-0x60]
100cf659c:     	str	x8, [sp, #0x50]
100cf65a0:     	stp	xzr, xzr, [x29, #-0x68]
100cf65a4:     	stur	xzr, [x29, #-0x70]
100cf65a8:     	ldr	x0, [x20, #0x140]
100cf65ac:     	str	x26, [x20, #0x140]
100cf65b0:     	cbz	x0, 0x100cf65d0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xdb0>
100cf65b4:     	ldr	x8, [x0]
100cf65b8:     	subs	x8, x8, #0x1
100cf65bc:     	str	x8, [x0]
100cf65c0:     	b.ne	0x100cf65d0 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xdb0>
100cf65c4:     	ldr	x8, [x0, #0x8]
100cf65c8:     	ldr	x8, [x8, #0x30]
100cf65cc:     	blr	x8
100cf65d0:     	ldr	q0, [sp, #0x40]
100cf65d4:     	stur	q0, [x29, #-0x70]
100cf65d8:     	ldr	x8, [sp, #0x50]
100cf65dc:     	stur	x8, [x29, #-0x60]
100cf65e0:     	mov	x1, x25
100cf65e4:     	b	0x100cf5ea4 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x684>
100cf65e8:     	mov	x26, x8
100cf65ec:     	b	0x100cf614c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0x92c>
100cf65f0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf65f4:     	ldr	x2, [x8, #0xb90]
100cf65f8:     	sub	x1, x29, #0x70
100cf65fc:     	mov	x0, x20
100cf6600:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf6604:     	b	0x100cf6450 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xc30>
100cf6608:     	mov	w25, #0x9a              ; =154
100cf660c:     	ldur	x8, [x29, #-0x60]
100cf6610:     	cbnz	x8, 0x100cf657c <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd5c>
100cf6614:     	b	0x100cf6590 <_impl_backend$services$outbound_http_transport$$$function__6_is_loopback_http_url+0xd70>

0000000100cf6860 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen>:
100cf6860:     	sub	sp, sp, #0xd0
100cf6864:     	stp	x28, x27, [sp, #0x70]
100cf6868:     	stp	x26, x25, [sp, #0x80]
100cf686c:     	stp	x24, x23, [sp, #0x90]
100cf6870:     	stp	x22, x21, [sp, #0xa0]
100cf6874:     	stp	x20, x19, [sp, #0xb0]
100cf6878:     	stp	x29, x30, [sp, #0xc0]
100cf687c:     	add	x29, sp, #0xc0
100cf6880:     	mov	x22, x0
100cf6884:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6888:     	ldr	x8, [x8, #0x10]
100cf688c:     	ldr	x8, [x8]
100cf6890:     	stur	x8, [x29, #-0x58]
100cf6894:     	ldp	x21, x20, [x2]
100cf6898:     	ldp	x19, x26, [x2, #0x10]
100cf689c:     	stp	xzr, xzr, [sp, #0x30]
100cf68a0:     	str	xzr, [sp, #0x40]
100cf68a4:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf68a8:     	ldr	x23, [x28, #0x848]
100cf68ac:     	cbz	x23, 0x100cf68ec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8c>
100cf68b0:     	ldr	x8, [x23]
100cf68b4:     	cmp	x8, #0x2
100cf68b8:     	b.lt	0x100cf68c8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x68>
100cf68bc:     	sub	x8, x8, #0x1
100cf68c0:     	str	x8, [x23]
100cf68c4:     	b	0x100cf68ec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8c>
100cf68c8:     	ldr	x9, [x23, #0x10]
100cf68cc:     	cbz	x9, 0x100cf6914 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xb4>
100cf68d0:     	subs	x8, x8, #0x1
100cf68d4:     	str	x8, [x23]
100cf68d8:     	b.ne	0x100cf68ec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8c>
100cf68dc:     	ldr	x8, [x23, #0x8]
100cf68e0:     	ldr	x8, [x8, #0x30]
100cf68e4:     	mov	x0, x23
100cf68e8:     	blr	x8
100cf68ec:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf68f0:     	add	x24, x24, #0x798
100cf68f4:     	ldr	x1, [x24]
100cf68f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf68fc:     	ldr	x2, [x8, #0xd10]
100cf6900:     	mov	x0, x22
100cf6904:     	mov	w3, #0x28               ; =40
100cf6908:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf690c:     	mov	x23, x0
100cf6910:     	str	x0, [x24, #0xb0]
100cf6914:     	ldr	x9, [x22, #0x38]
100cf6918:     	add	x10, x23, #0x58
100cf691c:     	ldr	x8, [x9, #0x8]
100cf6920:     	str	x8, [x23, #0x88]
100cf6924:     	str	x10, [x9, #0x8]
100cf6928:     	cbz	x8, 0x100cf6974 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x114>
100cf692c:     	ldrb	w9, [x8, #0x45]
100cf6930:     	cmp	w9, #0x1
100cf6934:     	b.eq	0x100cf6954 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xf4>
100cf6938:     	ldr	x9, [x8, #0x38]
100cf693c:     	ldr	x10, [x8, #0x20]
100cf6940:     	ldrsw	x11, [x10, #0xa8]
100cf6944:     	add	x10, x10, x11, lsl #1
100cf6948:     	add	x10, x10, #0xb8
100cf694c:     	cmp	x9, x10
100cf6950:     	b.lo	0x100cf6974 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x114>
100cf6954:     	ldr	x9, [x23, #0x80]
100cf6958:     	cbz	x9, 0x100cf6974 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x114>
100cf695c:     	ldr	x8, [x8, #0x28]
100cf6960:     	str	x8, [x9, #0x10]
100cf6964:     	cbz	x8, 0x100cf6974 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x114>
100cf6968:     	ldr	x9, [x8]
100cf696c:     	add	x9, x9, #0x1
100cf6970:     	str	x9, [x8]
100cf6974:     	str	wzr, [x23, #0x40]
100cf6978:     	ldr	x8, [x23]
100cf697c:     	add	x8, x8, #0x1
100cf6980:     	str	x8, [x23]
100cf6984:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6988:     	ldr	x2, [x27, #0xa78]
100cf698c:     	mov	x0, x22
100cf6990:     	mov	x1, x26
100cf6994:     	bl	0x102569ef8 <_DICT_HAS_ITEM>
100cf6998:     	cbz	w0, 0x100cf6a10 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x1b0>
100cf699c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf69a0:     	ldr	x2, [x8, #0xba8]
100cf69a4:     	mov	w27, #0xa2              ; =162
100cf69a8:     	str	w27, [x23, #0x28]
100cf69ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf69b0:     	ldr	x8, [x8, #0x1c0]
100cf69b4:     	ldr	x1, [x8]
100cf69b8:     	mov	x0, x22
100cf69bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf69c0:     	str	x0, [sp, #0x30]
100cf69c4:     	add	x1, sp, #0x30
100cf69c8:     	mov	x0, x22
100cf69cc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cf69d0:     	mov	x25, #0x0               ; =0
100cf69d4:     	ldr	x24, [sp, #0x40]
100cf69d8:     	cbz	x24, 0x100cf6ac0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x260>
100cf69dc:     	ldr	x8, [x24, #0x18]
100cf69e0:     	cmp	x8, x23
100cf69e4:     	b.eq	0x100cf6b00 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x2a0>
100cf69e8:     	mov	x0, x23
100cf69ec:     	mov	x1, x27
100cf69f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf69f4:     	str	x24, [x0, #0x10]
100cf69f8:     	ldr	x8, [x24]
100cf69fc:     	add	x8, x8, #0x1
100cf6a00:     	str	x8, [x24]
100cf6a04:     	ldr	x8, [sp, #0x40]
100cf6a08:     	cbnz	x8, 0x100cf6ad4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x274>
100cf6a0c:     	b	0x100cf6afc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x29c>
100cf6a10:     	mov	x0, x22
100cf6a14:     	mov	x1, x26
100cf6a18:     	mov	x2, #0x0                ; =0
100cf6a1c:     	bl	0x10240eedc <_TO_DICT>
100cf6a20:     	cbz	x0, 0x100cf6d78 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x518>
100cf6a24:     	mov	x24, x0
100cf6a28:     	ldr	x8, [x26]
100cf6a2c:     	subs	x8, x8, #0x1
100cf6a30:     	str	x8, [x26]
100cf6a34:     	b.ne	0x100cf6a48 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x1e8>
100cf6a38:     	ldr	x8, [x26, #0x8]
100cf6a3c:     	ldr	x8, [x8, #0x30]
100cf6a40:     	mov	x0, x26
100cf6a44:     	blr	x8
100cf6a48:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6a4c:     	ldr	x26, [x26, #0x388]
100cf6a50:     	cmp	x20, x26
100cf6a54:     	b.eq	0x100cf6a6c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x20c>
100cf6a58:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6a5c:     	ldr	x1, [x8, #0xbb0]
100cf6a60:     	mov	x0, x24
100cf6a64:     	mov	x2, x20
100cf6a68:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf6a6c:     	cmp	x19, x26
100cf6a70:     	b.eq	0x100cf6a88 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x228>
100cf6a74:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6a78:     	ldr	x1, [x8, #0xbb8]
100cf6a7c:     	mov	x0, x24
100cf6a80:     	mov	x2, x19
100cf6a84:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf6a88:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf6a8c:     	ldr	x0, [x8, #0xd18]
100cf6a90:     	ldr	x25, [x0, #0x20]
100cf6a94:     	ldrb	w8, [x25, #0xa]
100cf6a98:     	cbz	w8, 0x100cf7240 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x9e0>
100cf6a9c:     	ldr	w8, [x25, #0xc]
100cf6aa0:     	cbz	w8, 0x100cf6d9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x53c>
100cf6aa4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf6aa8:     	ldr	w10, [x9, #0xf8c]
100cf6aac:     	cmp	w8, w10
100cf6ab0:     	b.ne	0x100cf6dc0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x560>
100cf6ab4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6ab8:     	ldr	x0, [x8, #0x850]
100cf6abc:     	b	0x100cf6de0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x580>
100cf6ac0:     	mov	x0, x23
100cf6ac4:     	mov	x1, x27
100cf6ac8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf6acc:     	ldr	x8, [sp, #0x40]
100cf6ad0:     	cbz	x8, 0x100cf6afc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x29c>
100cf6ad4:     	ldr	x9, [x8]
100cf6ad8:     	subs	x9, x9, #0x1
100cf6adc:     	str	x9, [x8]
100cf6ae0:     	b.ne	0x100cf6afc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x29c>
100cf6ae4:     	ldr	x9, [x8, #0x8]
100cf6ae8:     	ldr	x9, [x9, #0x30]
100cf6aec:     	mov	x24, x0
100cf6af0:     	mov	x0, x8
100cf6af4:     	blr	x9
100cf6af8:     	mov	x0, x24
100cf6afc:     	str	x0, [sp, #0x40]
100cf6b00:     	stp	x26, x25, [sp, #0x18]
100cf6b04:     	stp	x20, x19, [sp, #0x8]
100cf6b08:     	str	x21, [sp]
100cf6b0c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf6b10:     	add	x1, x1, #0xbcc
100cf6b14:     	mov	x0, x23
100cf6b18:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf6b1c:     	ldr	x0, [x28, #0x848]
100cf6b20:     	cmp	x23, x0
100cf6b24:     	b.ne	0x100cf6b48 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x2e8>
100cf6b28:     	ldr	x8, [x0]
100cf6b2c:     	subs	x8, x8, #0x1
100cf6b30:     	str	x8, [x0]
100cf6b34:     	b.ne	0x100cf6b44 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x2e4>
100cf6b38:     	ldr	x8, [x0, #0x8]
100cf6b3c:     	ldr	x8, [x8, #0x30]
100cf6b40:     	blr	x8
100cf6b44:     	str	xzr, [x28, #0x848]
100cf6b48:     	ldr	x8, [x22, #0x38]
100cf6b4c:     	ldr	x9, [x8, #0x8]
100cf6b50:     	ldp	x23, x9, [x9, #0x28]
100cf6b54:     	str	x9, [x8, #0x8]
100cf6b58:     	mov	w8, #-0x1               ; =-1
100cf6b5c:     	str	w8, [x23, #0x40]
100cf6b60:     	ldr	x0, [x23, #0x10]
100cf6b64:     	cbz	x0, 0x100cf6b7c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x31c>
100cf6b68:     	str	xzr, [x23, #0x10]
100cf6b6c:     	ldr	x8, [x0]
100cf6b70:     	subs	x8, x8, #0x1
100cf6b74:     	str	x8, [x0]
100cf6b78:     	b.eq	0x100cf6d58 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x4f8>
100cf6b7c:     	ldr	x8, [x23]
100cf6b80:     	subs	x8, x8, #0x1
100cf6b84:     	str	x8, [x23]
100cf6b88:     	b.ne	0x100cf6b9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x33c>
100cf6b8c:     	ldr	x8, [x23, #0x8]
100cf6b90:     	ldr	x8, [x8, #0x30]
100cf6b94:     	mov	x0, x23
100cf6b98:     	blr	x8
100cf6b9c:     	str	xzr, [x23, #0x88]
100cf6ba0:     	ldr	q0, [sp, #0x30]
100cf6ba4:     	str	q0, [sp, #0x50]
100cf6ba8:     	ldr	x8, [sp, #0x40]
100cf6bac:     	str	x8, [sp, #0x60]
100cf6bb0:     	stp	xzr, xzr, [sp, #0x30]
100cf6bb4:     	str	xzr, [sp, #0x40]
100cf6bb8:     	cbz	x26, 0x100cf6bdc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x37c>
100cf6bbc:     	ldr	x8, [x26]
100cf6bc0:     	subs	x8, x8, #0x1
100cf6bc4:     	str	x8, [x26]
100cf6bc8:     	b.ne	0x100cf6bdc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x37c>
100cf6bcc:     	ldr	x8, [x26, #0x8]
100cf6bd0:     	ldr	x8, [x8, #0x30]
100cf6bd4:     	mov	x0, x26
100cf6bd8:     	blr	x8
100cf6bdc:     	cbz	x25, 0x100cf6c00 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x3a0>
100cf6be0:     	ldr	x8, [x25]
100cf6be4:     	subs	x8, x8, #0x1
100cf6be8:     	str	x8, [x25]
100cf6bec:     	b.ne	0x100cf6c00 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x3a0>
100cf6bf0:     	ldr	x8, [x25, #0x8]
100cf6bf4:     	ldr	x8, [x8, #0x30]
100cf6bf8:     	mov	x0, x25
100cf6bfc:     	blr	x8
100cf6c00:     	ldr	q0, [sp, #0x50]
100cf6c04:     	str	q0, [sp, #0x30]
100cf6c08:     	ldr	x8, [sp, #0x60]
100cf6c0c:     	str	x8, [sp, #0x40]
100cf6c10:     	ldr	x8, [x21]
100cf6c14:     	subs	x8, x8, #0x1
100cf6c18:     	str	x8, [x21]
100cf6c1c:     	b.eq	0x100cf6d04 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x4a4>
100cf6c20:     	ldr	x8, [x20]
100cf6c24:     	subs	x8, x8, #0x1
100cf6c28:     	str	x8, [x20]
100cf6c2c:     	b.eq	0x100cf6d24 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x4c4>
100cf6c30:     	ldr	x8, [x19]
100cf6c34:     	subs	x8, x8, #0x1
100cf6c38:     	str	x8, [x19]
100cf6c3c:     	b.eq	0x100cf6d44 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x4e4>
100cf6c40:     	ldr	x8, [sp, #0x40]
100cf6c44:     	ldp	x0, x20, [x22, #0x60]
100cf6c48:     	ldr	x19, [x22, #0x70]
100cf6c4c:     	ldr	q0, [sp, #0x30]
100cf6c50:     	str	q0, [x22, #0x60]
100cf6c54:     	str	x8, [x22, #0x70]
100cf6c58:     	cbz	x0, 0x100cf6c78 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x418>
100cf6c5c:     	ldr	x8, [x0]
100cf6c60:     	subs	x8, x8, #0x1
100cf6c64:     	str	x8, [x0]
100cf6c68:     	b.ne	0x100cf6c78 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x418>
100cf6c6c:     	ldr	x8, [x0, #0x8]
100cf6c70:     	ldr	x8, [x8, #0x30]
100cf6c74:     	blr	x8
100cf6c78:     	cbz	x20, 0x100cf6c9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x43c>
100cf6c7c:     	ldr	x8, [x20]
100cf6c80:     	subs	x8, x8, #0x1
100cf6c84:     	str	x8, [x20]
100cf6c88:     	b.ne	0x100cf6c9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x43c>
100cf6c8c:     	ldr	x8, [x20, #0x8]
100cf6c90:     	ldr	x8, [x8, #0x30]
100cf6c94:     	mov	x0, x20
100cf6c98:     	blr	x8
100cf6c9c:     	mov	x0, #0x0                ; =0
100cf6ca0:     	cbz	x19, 0x100cf6ccc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x46c>
100cf6ca4:     	ldr	x8, [x19]
100cf6ca8:     	subs	x8, x8, #0x1
100cf6cac:     	str	x8, [x19]
100cf6cb0:     	b.ne	0x100cf6ccc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x46c>
100cf6cb4:     	ldr	x8, [x19, #0x8]
100cf6cb8:     	ldr	x8, [x8, #0x30]
100cf6cbc:     	mov	x20, x0
100cf6cc0:     	mov	x0, x19
100cf6cc4:     	blr	x8
100cf6cc8:     	mov	x0, x20
100cf6ccc:     	ldur	x8, [x29, #-0x58]
100cf6cd0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6cd4:     	ldr	x9, [x9, #0x10]
100cf6cd8:     	ldr	x9, [x9]
100cf6cdc:     	cmp	x9, x8
100cf6ce0:     	b.ne	0x100cf74ac <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc4c>
100cf6ce4:     	ldp	x29, x30, [sp, #0xc0]
100cf6ce8:     	ldp	x20, x19, [sp, #0xb0]
100cf6cec:     	ldp	x22, x21, [sp, #0xa0]
100cf6cf0:     	ldp	x24, x23, [sp, #0x90]
100cf6cf4:     	ldp	x26, x25, [sp, #0x80]
100cf6cf8:     	ldp	x28, x27, [sp, #0x70]
100cf6cfc:     	add	sp, sp, #0xd0
100cf6d00:     	ret
100cf6d04:     	ldr	x8, [x21, #0x8]
100cf6d08:     	ldr	x8, [x8, #0x30]
100cf6d0c:     	mov	x0, x21
100cf6d10:     	blr	x8
100cf6d14:     	ldr	x8, [x20]
100cf6d18:     	subs	x8, x8, #0x1
100cf6d1c:     	str	x8, [x20]
100cf6d20:     	b.ne	0x100cf6c30 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x3d0>
100cf6d24:     	ldr	x8, [x20, #0x8]
100cf6d28:     	ldr	x8, [x8, #0x30]
100cf6d2c:     	mov	x0, x20
100cf6d30:     	blr	x8
100cf6d34:     	ldr	x8, [x19]
100cf6d38:     	subs	x8, x8, #0x1
100cf6d3c:     	str	x8, [x19]
100cf6d40:     	b.ne	0x100cf6c40 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x3e0>
100cf6d44:     	ldr	x8, [x19, #0x8]
100cf6d48:     	ldr	x8, [x8, #0x30]
100cf6d4c:     	mov	x0, x19
100cf6d50:     	blr	x8
100cf6d54:     	b	0x100cf6c40 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x3e0>
100cf6d58:     	ldr	x8, [x0, #0x8]
100cf6d5c:     	ldr	x8, [x8, #0x30]
100cf6d60:     	blr	x8
100cf6d64:     	ldr	x8, [x23]
100cf6d68:     	subs	x8, x8, #0x1
100cf6d6c:     	str	x8, [x23]
100cf6d70:     	b.ne	0x100cf6b9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x33c>
100cf6d74:     	b	0x100cf6b8c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x32c>
100cf6d78:     	mov	x25, #0x0               ; =0
100cf6d7c:     	ldr	q0, [x22, #0x60]
100cf6d80:     	str	q0, [sp, #0x30]
100cf6d84:     	ldr	x8, [x22, #0x70]
100cf6d88:     	str	x8, [sp, #0x40]
100cf6d8c:     	stp	xzr, xzr, [x22, #0x68]
100cf6d90:     	str	xzr, [x22, #0x60]
100cf6d94:     	mov	w27, #0xa3              ; =163
100cf6d98:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf6d9c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf6da0:     	ldr	w8, [x9, #0xf50]
100cf6da4:     	add	w10, w8, #0x1
100cf6da8:     	str	w10, [x9, #0xf50]
100cf6dac:     	str	w8, [x25, #0xc]
100cf6db0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf6db4:     	ldr	w10, [x9, #0xf8c]
100cf6db8:     	cmp	w8, w10
100cf6dbc:     	b.eq	0x100cf6ab4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x254>
100cf6dc0:     	str	w8, [x9, #0xf8c]
100cf6dc4:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6dc8:     	add	x28, x28, #0x850
100cf6dcc:     	ldr	x1, [x28, #0x370]
100cf6dd0:     	ldr	x2, [x1, #0x18]
100cf6dd4:     	mov	x0, x25
100cf6dd8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf6ddc:     	str	x0, [x28]
100cf6de0:     	tbnz	x0, #0x3f, 0x100cf7288 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa28>
100cf6de4:     	ldrb	w8, [x25, #0x9]
100cf6de8:     	mov	w9, #0x1                ; =1
100cf6dec:     	lsl	x8, x9, x8
100cf6df0:     	add	x8, x25, x8
100cf6df4:     	add	x28, x8, #0x20
100cf6df8:     	add	x8, x28, x0, lsl #4
100cf6dfc:     	ldr	x1, [x8, #0x8]
100cf6e00:     	cbz	x1, 0x100cf7254 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x9f4>
100cf6e04:     	mov	w8, #0xa8               ; =168
100cf6e08:     	str	w8, [x23, #0x28]
100cf6e0c:     	mov	x0, x22
100cf6e10:     	mov	x2, x21
100cf6e14:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf6e18:     	cbz	x0, 0x100cf6e70 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x610>
100cf6e1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6e20:     	ldr	x8, [x8, #0x3a0]
100cf6e24:     	cmp	x0, x8
100cf6e28:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6e2c:     	b.eq	0x100cf6ee8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x688>
100cf6e30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf6e34:     	ldr	x8, [x8, #0x380]
100cf6e38:     	mov	w25, #0x1               ; =1
100cf6e3c:     	cmp	x0, x8
100cf6e40:     	b.eq	0x100cf6eec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x68c>
100cf6e44:     	cmp	x0, x26
100cf6e48:     	b.eq	0x100cf6eec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x68c>
100cf6e4c:     	ldr	x8, [x0, #0x8]
100cf6e50:     	ldr	x9, [x8, #0x60]
100cf6e54:     	cbz	x9, 0x100cf6e9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x63c>
100cf6e58:     	ldr	x9, [x9, #0x48]
100cf6e5c:     	cbz	x9, 0x100cf6e9c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x63c>
100cf6e60:     	mov	x26, x0
100cf6e64:     	blr	x9
100cf6e68:     	sxtw	x8, w0
100cf6e6c:     	b	0x100cf6ed4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x674>
100cf6e70:     	mov	x25, #0x0               ; =0
100cf6e74:     	ldr	q0, [x22, #0x60]
100cf6e78:     	str	q0, [sp, #0x30]
100cf6e7c:     	ldr	x8, [x22, #0x70]
100cf6e80:     	str	x8, [sp, #0x40]
100cf6e84:     	stp	xzr, xzr, [x22, #0x68]
100cf6e88:     	str	xzr, [x22, #0x60]
100cf6e8c:     	mov	w27, #0xa8              ; =168
100cf6e90:     	mov	x26, x24
100cf6e94:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6e98:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf6e9c:     	ldr	x9, [x8, #0x70]
100cf6ea0:     	cbz	x9, 0x100cf6eb8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x658>
100cf6ea4:     	ldr	x9, [x9]
100cf6ea8:     	cbz	x9, 0x100cf6eb8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x658>
100cf6eac:     	mov	x26, x0
100cf6eb0:     	blr	x9
100cf6eb4:     	b	0x100cf6ed0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x670>
100cf6eb8:     	ldr	x8, [x8, #0x68]
100cf6ebc:     	cbz	x8, 0x100cf6ee8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x688>
100cf6ec0:     	ldr	x8, [x8]
100cf6ec4:     	cbz	x8, 0x100cf6ee8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x688>
100cf6ec8:     	mov	x26, x0
100cf6ecc:     	blr	x8
100cf6ed0:     	mov	x8, x0
100cf6ed4:     	cmp	x8, #0x0
100cf6ed8:     	b.le	0x100cf71f4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x994>
100cf6edc:     	mov	w25, #0x0               ; =0
100cf6ee0:     	mov	x0, x26
100cf6ee4:     	b	0x100cf6eec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x68c>
100cf6ee8:     	mov	w25, #0x0               ; =0
100cf6eec:     	ldr	x8, [x0]
100cf6ef0:     	subs	x8, x8, #0x1
100cf6ef4:     	str	x8, [x0]
100cf6ef8:     	b.eq	0x100cf7000 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x7a0>
100cf6efc:     	tbz	w25, #0x0, 0x100cf7010 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x7b0>
100cf6f00:     	bl	0x100cf56fc <_module_var_accessor_backend$services$outbound_http_transport$get_outbound_ssl_context>
100cf6f04:     	cbz	x0, 0x100cf72ac <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa4c>
100cf6f08:     	mov	x1, x0
100cf6f0c:     	mov	w8, #0xab               ; =171
100cf6f10:     	str	w8, [x23, #0x28]
100cf6f14:     	mov	x0, x22
100cf6f18:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf6f1c:     	mov	x25, x0
100cf6f20:     	cbz	x0, 0x100cf708c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x82c>
100cf6f24:     	ldr	x1, [x27, #0xa78]
100cf6f28:     	mov	x0, x24
100cf6f2c:     	mov	x2, x25
100cf6f30:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf6f34:     	ldr	x8, [x25]
100cf6f38:     	subs	x8, x8, #0x1
100cf6f3c:     	str	x8, [x25]
100cf6f40:     	b.ne	0x100cf6f54 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x6f4>
100cf6f44:     	ldr	x8, [x25, #0x8]
100cf6f48:     	ldr	x8, [x8, #0x30]
100cf6f4c:     	mov	x0, x25
100cf6f50:     	blr	x8
100cf6f54:     	bl	0x100cf6618 <_module_var_accessor_backend$services$outbound_http_transport$urllib>
100cf6f58:     	cbz	x0, 0x100cf72e4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa84>
100cf6f5c:     	mov	x1, x0
100cf6f60:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6f64:     	ldr	x2, [x8, #0xbc8]
100cf6f68:     	mov	x0, x22
100cf6f6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf6f70:     	cbz	x0, 0x100cf70d8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x878>
100cf6f74:     	mov	x26, x0
100cf6f78:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf6f7c:     	ldr	x2, [x8, #0xbe0]
100cf6f80:     	mov	x0, x22
100cf6f84:     	mov	x1, x26
100cf6f88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf6f8c:     	mov	x25, x0
100cf6f90:     	ldr	x8, [x26]
100cf6f94:     	subs	x8, x8, #0x1
100cf6f98:     	str	x8, [x26]
100cf6f9c:     	b.ne	0x100cf6fb0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x750>
100cf6fa0:     	ldr	x8, [x26, #0x8]
100cf6fa4:     	ldr	x8, [x8, #0x30]
100cf6fa8:     	mov	x0, x26
100cf6fac:     	blr	x8
100cf6fb0:     	cbz	x25, 0x100cf70dc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x87c>
100cf6fb4:     	mov	x0, x22
100cf6fb8:     	mov	w1, #0x1                ; =1
100cf6fbc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf6fc0:     	ldr	x8, [x21]
100cf6fc4:     	add	x8, x8, #0x1
100cf6fc8:     	str	x8, [x21]
100cf6fcc:     	str	x21, [x0, #0x18]
100cf6fd0:     	ldr	x8, [x24]
100cf6fd4:     	add	x8, x8, #0x1
100cf6fd8:     	str	x8, [x24]
100cf6fdc:     	stp	x25, x0, [sp, #0x50]
100cf6fe0:     	str	x24, [sp, #0x60]
100cf6fe4:     	add	x1, sp, #0x50
100cf6fe8:     	mov	x0, x22
100cf6fec:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cf6ff0:     	cbz	x0, 0x100cf70d8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x878>
100cf6ff4:     	mov	x23, x0
100cf6ff8:     	mov	x25, #0x0               ; =0
100cf6ffc:     	b	0x100cf73d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xb74>
100cf7000:     	ldr	x8, [x0, #0x8]
100cf7004:     	ldr	x8, [x8, #0x30]
100cf7008:     	blr	x8
100cf700c:     	tbnz	w25, #0x0, 0x100cf6f00 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x6a0>
100cf7010:     	bl	0x100cf6618 <_module_var_accessor_backend$services$outbound_http_transport$urllib>
100cf7014:     	cbz	x0, 0x100cf72c8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa68>
100cf7018:     	mov	x1, x0
100cf701c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7020:     	ldr	x2, [x8, #0xbc8]
100cf7024:     	mov	x0, x22
100cf7028:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf702c:     	cbz	x0, 0x100cf70b0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x850>
100cf7030:     	mov	x27, x0
100cf7034:     	mov	x0, x22
100cf7038:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100cf703c:     	mov	x26, x0
100cf7040:     	mov	w8, #0xa9               ; =169
100cf7044:     	str	w8, [x23, #0x28]
100cf7048:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf704c:     	ldr	x2, [x8, #0xbd0]
100cf7050:     	mov	x0, x22
100cf7054:     	mov	x1, x27
100cf7058:     	mov	x3, x26
100cf705c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cf7060:     	mov	x25, x0
100cf7064:     	ldr	x8, [x27]
100cf7068:     	subs	x8, x8, #0x1
100cf706c:     	str	x8, [x27]
100cf7070:     	b.eq	0x100cf7100 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8a0>
100cf7074:     	ldr	x8, [x26]
100cf7078:     	subs	x8, x8, #0x1
100cf707c:     	str	x8, [x26]
100cf7080:     	b.eq	0x100cf7120 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8c0>
100cf7084:     	cbnz	x25, 0x100cf7134 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x8d4>
100cf7088:     	b	0x100cf70b4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x854>
100cf708c:     	ldr	q0, [x22, #0x60]
100cf7090:     	str	q0, [sp, #0x30]
100cf7094:     	ldr	x8, [x22, #0x70]
100cf7098:     	str	x8, [sp, #0x40]
100cf709c:     	stp	xzr, xzr, [x22, #0x68]
100cf70a0:     	str	xzr, [x22, #0x60]
100cf70a4:     	mov	w27, #0xab              ; =171
100cf70a8:     	mov	x26, x24
100cf70ac:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf70b0:     	mov	x25, #0x0               ; =0
100cf70b4:     	ldr	q0, [x22, #0x60]
100cf70b8:     	str	q0, [sp, #0x30]
100cf70bc:     	ldr	x8, [x22, #0x70]
100cf70c0:     	str	x8, [sp, #0x40]
100cf70c4:     	stp	xzr, xzr, [x22, #0x68]
100cf70c8:     	str	xzr, [x22, #0x60]
100cf70cc:     	mov	w27, #0xa9              ; =169
100cf70d0:     	mov	x26, x24
100cf70d4:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf70d8:     	mov	x25, #0x0               ; =0
100cf70dc:     	ldr	q0, [x22, #0x60]
100cf70e0:     	str	q0, [sp, #0x30]
100cf70e4:     	ldr	x8, [x22, #0x70]
100cf70e8:     	str	x8, [sp, #0x40]
100cf70ec:     	stp	xzr, xzr, [x22, #0x68]
100cf70f0:     	str	xzr, [x22, #0x60]
100cf70f4:     	mov	w27, #0xac              ; =172
100cf70f8:     	mov	x26, x24
100cf70fc:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf7100:     	ldr	x8, [x27, #0x8]
100cf7104:     	ldr	x8, [x8, #0x30]
100cf7108:     	mov	x0, x27
100cf710c:     	blr	x8
100cf7110:     	ldr	x8, [x26]
100cf7114:     	subs	x8, x8, #0x1
100cf7118:     	str	x8, [x26]
100cf711c:     	b.ne	0x100cf7084 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x824>
100cf7120:     	ldr	x8, [x26, #0x8]
100cf7124:     	ldr	x8, [x8, #0x30]
100cf7128:     	mov	x0, x26
100cf712c:     	blr	x8
100cf7130:     	cbz	x25, 0x100cf70b4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x854>
100cf7134:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf7138:     	ldr	x0, [x8, #0xd18]
100cf713c:     	ldr	x26, [x0, #0x20]
100cf7140:     	ldrb	w8, [x26, #0xa]
100cf7144:     	cbz	w8, 0x100cf7300 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xaa0>
100cf7148:     	ldr	w8, [x26, #0xc]
100cf714c:     	cbnz	w8, 0x100cf7164 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x904>
100cf7150:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf7154:     	ldr	w8, [x9, #0xf50]
100cf7158:     	add	w10, w8, #0x1
100cf715c:     	str	w10, [x9, #0xf50]
100cf7160:     	str	w8, [x26, #0xc]
100cf7164:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cf7168:     	ldr	w10, [x9, #0xf90]
100cf716c:     	cmp	w8, w10
100cf7170:     	b.ne	0x100cf7180 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x920>
100cf7174:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7178:     	ldr	x0, [x8, #0x858]
100cf717c:     	b	0x100cf71a0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x940>
100cf7180:     	str	w8, [x9, #0xf90]
100cf7184:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7188:     	add	x27, x27, #0x858
100cf718c:     	ldr	x1, [x27, #0x380]
100cf7190:     	ldr	x2, [x1, #0x18]
100cf7194:     	mov	x0, x26
100cf7198:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf719c:     	str	x0, [x27]
100cf71a0:     	tbnz	x0, #0x3f, 0x100cf7314 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xab4>
100cf71a4:     	ldrb	w8, [x26, #0x9]
100cf71a8:     	mov	w9, #0x1                ; =1
100cf71ac:     	lsl	x8, x9, x8
100cf71b0:     	add	x8, x26, x8
100cf71b4:     	add	x27, x8, #0x20
100cf71b8:     	add	x8, x27, x0, lsl #4
100cf71bc:     	ldr	x1, [x8, #0x8]
100cf71c0:     	cbnz	x1, 0x100cf7334 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xad4>
100cf71c4:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf71c8:     	add	x28, x28, #0x858
100cf71cc:     	ldr	x1, [x28, #0x380]
100cf71d0:     	ldr	x2, [x1, #0x18]
100cf71d4:     	mov	x0, x26
100cf71d8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf71dc:     	str	x0, [x28]
100cf71e0:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf71e4:     	tbnz	x0, #0x3f, 0x100cf7314 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xab4>
100cf71e8:     	add	x8, x27, x0, lsl #4
100cf71ec:     	ldr	x1, [x8, #0x8]
100cf71f0:     	b	0x100cf7310 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xab0>
100cf71f4:     	mov	x0, x26
100cf71f8:     	cbz	x8, 0x100cf6eec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x68c>
100cf71fc:     	ldr	q0, [x22, #0x60]
100cf7200:     	str	q0, [sp, #0x30]
100cf7204:     	ldr	x8, [x22, #0x70]
100cf7208:     	str	x8, [sp, #0x40]
100cf720c:     	stp	xzr, xzr, [x22, #0x68]
100cf7210:     	str	xzr, [x22, #0x60]
100cf7214:     	ldr	x8, [x0]
100cf7218:     	subs	x8, x8, #0x1
100cf721c:     	str	x8, [x0]
100cf7220:     	b.ne	0x100cf7230 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x9d0>
100cf7224:     	ldr	x8, [x0, #0x8]
100cf7228:     	ldr	x8, [x8, #0x30]
100cf722c:     	blr	x8
100cf7230:     	mov	x25, #0x0               ; =0
100cf7234:     	mov	w27, #0xa8              ; =168
100cf7238:     	mov	x26, x24
100cf723c:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf7240:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7244:     	ldr	x1, [x8, #0xbc0]
100cf7248:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf724c:     	mov	x1, x0
100cf7250:     	b	0x100cf7284 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa24>
100cf7254:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7258:     	add	x8, x8, #0x850
100cf725c:     	ldr	x1, [x8, #0x370]
100cf7260:     	ldr	x2, [x1, #0x18]
100cf7264:     	mov	x0, x25
100cf7268:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cf726c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7270:     	add	x8, x8, #0x850
100cf7274:     	str	x0, [x8]
100cf7278:     	tbnz	x0, #0x3f, 0x100cf7288 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa28>
100cf727c:     	add	x8, x28, x0, lsl #4
100cf7280:     	ldr	x1, [x8, #0x8]
100cf7284:     	cbnz	x1, 0x100cf6e04 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x5a4>
100cf7288:     	add	x1, sp, #0x30
100cf728c:     	add	x2, sp, #0x50
100cf7290:     	mov	x0, x22
100cf7294:     	bl	0x1024bcd70 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1>
100cf7298:     	tbz	w0, #0x0, 0x100cf72a4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xa44>
100cf729c:     	mov	x25, #0x0               ; =0
100cf72a0:     	b	0x100cf6e8c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x62c>
100cf72a4:     	ldr	x1, [sp, #0x50]
100cf72a8:     	b	0x100cf6e04 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x5a4>
100cf72ac:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf72b0:     	ldr	x2, [x8, #0xb30]
100cf72b4:     	add	x1, sp, #0x30
100cf72b8:     	mov	x0, x22
100cf72bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf72c0:     	mov	x25, #0x0               ; =0
100cf72c4:     	b	0x100cf70a4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x844>
100cf72c8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf72cc:     	ldr	x2, [x8, #0xb40]
100cf72d0:     	add	x1, sp, #0x30
100cf72d4:     	mov	x0, x22
100cf72d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf72dc:     	mov	x25, #0x0               ; =0
100cf72e0:     	b	0x100cf70cc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x86c>
100cf72e4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf72e8:     	ldr	x2, [x8, #0xb40]
100cf72ec:     	add	x1, sp, #0x30
100cf72f0:     	mov	x0, x22
100cf72f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf72f8:     	mov	x25, #0x0               ; =0
100cf72fc:     	b	0x100cf70f4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x894>
100cf7300:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7304:     	ldr	x1, [x8, #0xbd8]
100cf7308:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf730c:     	mov	x1, x0
100cf7310:     	cbnz	x1, 0x100cf7334 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xad4>
100cf7314:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf7318:     	add	x8, x8, #0x390
100cf731c:     	ldr	x0, [x8]
100cf7320:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7324:     	ldr	x1, [x26, #0xbd8]
100cf7328:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cf732c:     	mov	x1, x0
100cf7330:     	cbz	x0, 0x100cf7498 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc38>
100cf7334:     	mov	w8, #0xaa               ; =170
100cf7338:     	str	w8, [x23, #0x28]
100cf733c:     	mov	x0, x22
100cf7340:     	mov	x2, x25
100cf7344:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf7348:     	cbz	x0, 0x100cf7474 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc14>
100cf734c:     	mov	x27, x0
100cf7350:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf7354:     	add	x8, x8, #0xf78
100cf7358:     	ldr	x2, [x8, #0x118]
100cf735c:     	mov	x0, x22
100cf7360:     	mov	x1, x27
100cf7364:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf7368:     	mov	x26, x0
100cf736c:     	ldr	x8, [x27]
100cf7370:     	subs	x8, x8, #0x1
100cf7374:     	str	x8, [x27]
100cf7378:     	b.ne	0x100cf738c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xb2c>
100cf737c:     	ldr	x8, [x27, #0x8]
100cf7380:     	ldr	x8, [x8, #0x30]
100cf7384:     	mov	x0, x27
100cf7388:     	blr	x8
100cf738c:     	cbz	x26, 0x100cf7474 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc14>
100cf7390:     	mov	x0, x22
100cf7394:     	mov	w1, #0x1                ; =1
100cf7398:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf739c:     	ldr	x8, [x21]
100cf73a0:     	add	x8, x8, #0x1
100cf73a4:     	str	x8, [x21]
100cf73a8:     	str	x21, [x0, #0x18]
100cf73ac:     	ldr	x8, [x24]
100cf73b0:     	add	x8, x8, #0x1
100cf73b4:     	str	x8, [x24]
100cf73b8:     	stp	x26, x0, [sp, #0x50]
100cf73bc:     	str	x24, [sp, #0x60]
100cf73c0:     	add	x1, sp, #0x50
100cf73c4:     	mov	x0, x22
100cf73c8:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cf73cc:     	cbz	x0, 0x100cf7474 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc14>
100cf73d0:     	mov	x23, x0
100cf73d4:     	ldr	x0, [x22, #0x38]
100cf73d8:     	bl	0x100cee410 <_popFrameStack>
100cf73dc:     	ldr	x8, [x24]
100cf73e0:     	subs	x8, x8, #0x1
100cf73e4:     	str	x8, [x24]
100cf73e8:     	b.ne	0x100cf73fc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xb9c>
100cf73ec:     	ldr	x8, [x24, #0x8]
100cf73f0:     	ldr	x8, [x8, #0x30]
100cf73f4:     	mov	x0, x24
100cf73f8:     	blr	x8
100cf73fc:     	mov	x0, x23
100cf7400:     	cbz	x25, 0x100cf7428 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xbc8>
100cf7404:     	ldr	x8, [x25]
100cf7408:     	subs	x8, x8, #0x1
100cf740c:     	str	x8, [x25]
100cf7410:     	b.ne	0x100cf7428 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xbc8>
100cf7414:     	ldr	x8, [x25, #0x8]
100cf7418:     	ldr	x8, [x8, #0x30]
100cf741c:     	mov	x0, x25
100cf7420:     	blr	x8
100cf7424:     	mov	x0, x23
100cf7428:     	ldr	x8, [x21]
100cf742c:     	subs	x8, x8, #0x1
100cf7430:     	str	x8, [x21]
100cf7434:     	b.ne	0x100cf744c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xbec>
100cf7438:     	ldr	x8, [x21, #0x8]
100cf743c:     	ldr	x8, [x8, #0x30]
100cf7440:     	mov	x0, x21
100cf7444:     	blr	x8
100cf7448:     	mov	x0, x23
100cf744c:     	ldr	x8, [x20]
100cf7450:     	subs	x8, x8, #0x1
100cf7454:     	str	x8, [x20]
100cf7458:     	b.ne	0x100cf6ca4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x444>
100cf745c:     	ldr	x8, [x20, #0x8]
100cf7460:     	ldr	x8, [x8, #0x30]
100cf7464:     	mov	x0, x20
100cf7468:     	blr	x8
100cf746c:     	mov	x0, x23
100cf7470:     	b	0x100cf6ca4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x444>
100cf7474:     	ldr	q0, [x22, #0x60]
100cf7478:     	str	q0, [sp, #0x30]
100cf747c:     	ldr	x8, [x22, #0x70]
100cf7480:     	str	x8, [sp, #0x40]
100cf7484:     	stp	xzr, xzr, [x22, #0x68]
100cf7488:     	str	xzr, [x22, #0x60]
100cf748c:     	mov	w27, #0xaa              ; =170
100cf7490:     	mov	x26, x24
100cf7494:     	b	0x100cf69d4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0x174>
100cf7498:     	ldr	x2, [x26, #0xbd8]
100cf749c:     	add	x1, sp, #0x30
100cf74a0:     	mov	x0, x22
100cf74a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf74a8:     	b	0x100cf748c <_impl_backend$services$outbound_http_transport$$$function__7_urlopen+0xc2c>
100cf74ac:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf74b0 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener>:
100cf74b0:     	sub	sp, sp, #0xa0
100cf74b4:     	stp	x26, x25, [sp, #0x50]
100cf74b8:     	stp	x24, x23, [sp, #0x60]
100cf74bc:     	stp	x22, x21, [sp, #0x70]
100cf74c0:     	stp	x20, x19, [sp, #0x80]
100cf74c4:     	stp	x29, x30, [sp, #0x90]
100cf74c8:     	add	x29, sp, #0x90
100cf74cc:     	mov	x20, x0
100cf74d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf74d4:     	ldr	x8, [x8, #0x10]
100cf74d8:     	ldr	x8, [x8]
100cf74dc:     	str	x8, [sp, #0x48]
100cf74e0:     	ldr	x19, [x2]
100cf74e4:     	stp	xzr, xzr, [sp, #0x10]
100cf74e8:     	str	xzr, [sp, #0x20]
100cf74ec:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf74f0:     	ldr	x21, [x25, #0x860]
100cf74f4:     	cbz	x21, 0x100cf7534 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x84>
100cf74f8:     	ldr	x8, [x21]
100cf74fc:     	cmp	x8, #0x2
100cf7500:     	b.lt	0x100cf7510 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x60>
100cf7504:     	sub	x8, x8, #0x1
100cf7508:     	str	x8, [x21]
100cf750c:     	b	0x100cf7534 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x84>
100cf7510:     	ldr	x9, [x21, #0x10]
100cf7514:     	cbz	x9, 0x100cf755c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0xac>
100cf7518:     	subs	x8, x8, #0x1
100cf751c:     	str	x8, [x21]
100cf7520:     	b.ne	0x100cf7534 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x84>
100cf7524:     	ldr	x8, [x21, #0x8]
100cf7528:     	ldr	x8, [x8, #0x30]
100cf752c:     	mov	x0, x21
100cf7530:     	blr	x8
100cf7534:     	adrp	x22, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7538:     	add	x22, x22, #0x708
100cf753c:     	ldr	x1, [x22]
100cf7540:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf7544:     	ldr	x2, [x8, #0xd10]
100cf7548:     	mov	x0, x20
100cf754c:     	mov	w3, #0x10               ; =16
100cf7550:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf7554:     	mov	x21, x0
100cf7558:     	str	x0, [x22, #0x158]
100cf755c:     	ldr	x9, [x20, #0x38]
100cf7560:     	add	x10, x21, #0x58
100cf7564:     	ldr	x8, [x9, #0x8]
100cf7568:     	str	x8, [x21, #0x88]
100cf756c:     	str	x10, [x9, #0x8]
100cf7570:     	cbz	x8, 0x100cf75bc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x10c>
100cf7574:     	ldrb	w9, [x8, #0x45]
100cf7578:     	cmp	w9, #0x1
100cf757c:     	b.eq	0x100cf759c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0xec>
100cf7580:     	ldr	x9, [x8, #0x38]
100cf7584:     	ldr	x10, [x8, #0x20]
100cf7588:     	ldrsw	x11, [x10, #0xa8]
100cf758c:     	add	x10, x10, x11, lsl #1
100cf7590:     	add	x10, x10, #0xb8
100cf7594:     	cmp	x9, x10
100cf7598:     	b.lo	0x100cf75bc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x10c>
100cf759c:     	ldr	x9, [x21, #0x80]
100cf75a0:     	cbz	x9, 0x100cf75bc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x10c>
100cf75a4:     	ldr	x8, [x8, #0x28]
100cf75a8:     	str	x8, [x9, #0x10]
100cf75ac:     	cbz	x8, 0x100cf75bc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x10c>
100cf75b0:     	ldr	x9, [x8]
100cf75b4:     	add	x9, x9, #0x1
100cf75b8:     	str	x9, [x8]
100cf75bc:     	str	wzr, [x21, #0x40]
100cf75c0:     	ldr	x8, [x21]
100cf75c4:     	add	x8, x8, #0x1
100cf75c8:     	str	x8, [x21]
100cf75cc:     	bl	0x100cf6618 <_module_var_accessor_backend$services$outbound_http_transport$urllib>
100cf75d0:     	cbz	x0, 0x100cf7afc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x64c>
100cf75d4:     	mov	x1, x0
100cf75d8:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf75dc:     	ldr	x2, [x26, #0xbc8]
100cf75e0:     	mov	x0, x20
100cf75e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf75e8:     	mov	x22, x0
100cf75ec:     	cbz	x0, 0x100cf76a4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1f4>
100cf75f0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf75f4:     	ldr	x2, [x8, #0xbe8]
100cf75f8:     	mov	x0, x20
100cf75fc:     	mov	x1, x22
100cf7600:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf7604:     	mov	x23, x0
100cf7608:     	ldr	x8, [x22]
100cf760c:     	subs	x8, x8, #0x1
100cf7610:     	str	x8, [x22]
100cf7614:     	b.eq	0x100cf768c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1dc>
100cf7618:     	cbz	x23, 0x100cf76a0 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1f0>
100cf761c:     	bl	0x100cf56fc <_module_var_accessor_backend$services$outbound_http_transport$get_outbound_ssl_context>
100cf7620:     	cbz	x0, 0x100cf7b14 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x664>
100cf7624:     	mov	x1, x0
100cf7628:     	mov	w22, #0xb0              ; =176
100cf762c:     	str	w22, [x21, #0x28]
100cf7630:     	mov	x0, x20
100cf7634:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf7638:     	cbz	x0, 0x100cf76f8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x248>
100cf763c:     	mov	x24, x0
100cf7640:     	str	w22, [x21, #0x28]
100cf7644:     	str	x0, [sp, #0x30]
100cf7648:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf764c:     	ldr	x3, [x8, #0xbf0]
100cf7650:     	add	x2, sp, #0x30
100cf7654:     	mov	x0, x20
100cf7658:     	mov	x1, x23
100cf765c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100cf7660:     	mov	x22, x0
100cf7664:     	ldr	x8, [x23]
100cf7668:     	subs	x8, x8, #0x1
100cf766c:     	str	x8, [x23]
100cf7670:     	b.eq	0x100cf7960 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x4b0>
100cf7674:     	ldr	x8, [x24]
100cf7678:     	subs	x8, x8, #0x1
100cf767c:     	str	x8, [x24]
100cf7680:     	b.eq	0x100cf7980 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x4d0>
100cf7684:     	cbnz	x22, 0x100cf7994 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x4e4>
100cf7688:     	b	0x100cf76a4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1f4>
100cf768c:     	ldr	x8, [x22, #0x8]
100cf7690:     	ldr	x8, [x8, #0x30]
100cf7694:     	mov	x0, x22
100cf7698:     	blr	x8
100cf769c:     	cbnz	x23, 0x100cf761c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x16c>
100cf76a0:     	mov	x22, #0x0               ; =0
100cf76a4:     	ldr	q0, [x20, #0x60]
100cf76a8:     	str	q0, [sp, #0x10]
100cf76ac:     	ldr	x8, [x20, #0x70]
100cf76b0:     	str	x8, [sp, #0x20]
100cf76b4:     	stp	xzr, xzr, [x20, #0x68]
100cf76b8:     	str	xzr, [x20, #0x60]
100cf76bc:     	mov	w1, #0xb0               ; =176
100cf76c0:     	mov	x23, x8
100cf76c4:     	cbz	x8, 0x100cf7740 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x290>
100cf76c8:     	ldr	x8, [x23, #0x18]
100cf76cc:     	cmp	x8, x21
100cf76d0:     	b.eq	0x100cf777c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x2cc>
100cf76d4:     	mov	x0, x21
100cf76d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf76dc:     	str	x23, [x0, #0x10]
100cf76e0:     	ldr	x8, [x23]
100cf76e4:     	add	x8, x8, #0x1
100cf76e8:     	str	x8, [x23]
100cf76ec:     	ldr	x8, [sp, #0x20]
100cf76f0:     	cbnz	x8, 0x100cf7750 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x2a0>
100cf76f4:     	b	0x100cf7778 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x2c8>
100cf76f8:     	ldr	q0, [x20, #0x60]
100cf76fc:     	str	q0, [sp, #0x10]
100cf7700:     	ldr	x8, [x20, #0x70]
100cf7704:     	str	x8, [sp, #0x20]
100cf7708:     	stp	xzr, xzr, [x20, #0x68]
100cf770c:     	str	xzr, [x20, #0x60]
100cf7710:     	ldr	x8, [x23]
100cf7714:     	subs	x8, x8, #0x1
100cf7718:     	str	x8, [x23]
100cf771c:     	b.ne	0x100cf7730 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x280>
100cf7720:     	ldr	x8, [x23, #0x8]
100cf7724:     	ldr	x8, [x8, #0x30]
100cf7728:     	mov	x0, x23
100cf772c:     	blr	x8
100cf7730:     	mov	x22, #0x0               ; =0
100cf7734:     	mov	w1, #0xb0               ; =176
100cf7738:     	ldr	x23, [sp, #0x20]
100cf773c:     	cbnz	x23, 0x100cf76c8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x218>
100cf7740:     	mov	x0, x21
100cf7744:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf7748:     	ldr	x8, [sp, #0x20]
100cf774c:     	cbz	x8, 0x100cf7778 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x2c8>
100cf7750:     	ldr	x9, [x8]
100cf7754:     	subs	x9, x9, #0x1
100cf7758:     	str	x9, [x8]
100cf775c:     	b.ne	0x100cf7778 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x2c8>
100cf7760:     	ldr	x9, [x8, #0x8]
100cf7764:     	ldr	x9, [x9, #0x30]
100cf7768:     	mov	x23, x0
100cf776c:     	mov	x0, x8
100cf7770:     	blr	x9
100cf7774:     	mov	x0, x23
100cf7778:     	str	x0, [sp, #0x20]
100cf777c:     	stp	x19, x22, [sp]
100cf7780:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf7784:     	add	x1, x1, #0x9e6
100cf7788:     	mov	x0, x21
100cf778c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf7790:     	ldr	x0, [x25, #0x860]
100cf7794:     	cmp	x21, x0
100cf7798:     	b.ne	0x100cf77bc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x30c>
100cf779c:     	ldr	x8, [x0]
100cf77a0:     	subs	x8, x8, #0x1
100cf77a4:     	str	x8, [x0]
100cf77a8:     	b.ne	0x100cf77b8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x308>
100cf77ac:     	ldr	x8, [x0, #0x8]
100cf77b0:     	ldr	x8, [x8, #0x30]
100cf77b4:     	blr	x8
100cf77b8:     	str	xzr, [x25, #0x860]
100cf77bc:     	ldr	x8, [x20, #0x38]
100cf77c0:     	ldr	x9, [x8, #0x8]
100cf77c4:     	ldp	x21, x9, [x9, #0x28]
100cf77c8:     	str	x9, [x8, #0x8]
100cf77cc:     	mov	w8, #-0x1               ; =-1
100cf77d0:     	str	w8, [x21, #0x40]
100cf77d4:     	ldr	x0, [x21, #0x10]
100cf77d8:     	cbz	x0, 0x100cf77f0 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x340>
100cf77dc:     	str	xzr, [x21, #0x10]
100cf77e0:     	ldr	x8, [x0]
100cf77e4:     	subs	x8, x8, #0x1
100cf77e8:     	str	x8, [x0]
100cf77ec:     	b.eq	0x100cf7940 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x490>
100cf77f0:     	ldr	x8, [x21]
100cf77f4:     	subs	x8, x8, #0x1
100cf77f8:     	str	x8, [x21]
100cf77fc:     	b.ne	0x100cf7810 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x360>
100cf7800:     	ldr	x8, [x21, #0x8]
100cf7804:     	ldr	x8, [x8, #0x30]
100cf7808:     	mov	x0, x21
100cf780c:     	blr	x8
100cf7810:     	str	xzr, [x21, #0x88]
100cf7814:     	ldr	q0, [sp, #0x10]
100cf7818:     	str	q0, [sp, #0x30]
100cf781c:     	ldr	x8, [sp, #0x20]
100cf7820:     	str	x8, [sp, #0x40]
100cf7824:     	stp	xzr, xzr, [sp, #0x10]
100cf7828:     	str	xzr, [sp, #0x20]
100cf782c:     	cbz	x22, 0x100cf7850 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x3a0>
100cf7830:     	ldr	x8, [x22]
100cf7834:     	subs	x8, x8, #0x1
100cf7838:     	str	x8, [x22]
100cf783c:     	b.ne	0x100cf7850 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x3a0>
100cf7840:     	ldr	x8, [x22, #0x8]
100cf7844:     	ldr	x8, [x8, #0x30]
100cf7848:     	mov	x0, x22
100cf784c:     	blr	x8
100cf7850:     	ldr	q0, [sp, #0x30]
100cf7854:     	str	q0, [sp, #0x10]
100cf7858:     	ldr	x8, [sp, #0x40]
100cf785c:     	str	x8, [sp, #0x20]
100cf7860:     	ldr	x8, [x19]
100cf7864:     	subs	x8, x8, #0x1
100cf7868:     	str	x8, [x19]
100cf786c:     	b.ne	0x100cf7880 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x3d0>
100cf7870:     	ldr	x8, [x19, #0x8]
100cf7874:     	ldr	x8, [x8, #0x30]
100cf7878:     	mov	x0, x19
100cf787c:     	blr	x8
100cf7880:     	ldr	x8, [sp, #0x20]
100cf7884:     	ldp	x0, x21, [x20, #0x60]
100cf7888:     	ldr	x19, [x20, #0x70]
100cf788c:     	ldr	q0, [sp, #0x10]
100cf7890:     	str	q0, [x20, #0x60]
100cf7894:     	str	x8, [x20, #0x70]
100cf7898:     	cbz	x0, 0x100cf78b8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x408>
100cf789c:     	ldr	x8, [x0]
100cf78a0:     	subs	x8, x8, #0x1
100cf78a4:     	str	x8, [x0]
100cf78a8:     	b.ne	0x100cf78b8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x408>
100cf78ac:     	ldr	x8, [x0, #0x8]
100cf78b0:     	ldr	x8, [x8, #0x30]
100cf78b4:     	blr	x8
100cf78b8:     	cbz	x21, 0x100cf78dc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x42c>
100cf78bc:     	ldr	x8, [x21]
100cf78c0:     	subs	x8, x8, #0x1
100cf78c4:     	str	x8, [x21]
100cf78c8:     	b.ne	0x100cf78dc <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x42c>
100cf78cc:     	ldr	x8, [x21, #0x8]
100cf78d0:     	ldr	x8, [x8, #0x30]
100cf78d4:     	mov	x0, x21
100cf78d8:     	blr	x8
100cf78dc:     	mov	x0, #0x0                ; =0
100cf78e0:     	cbz	x19, 0x100cf790c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x45c>
100cf78e4:     	ldr	x8, [x19]
100cf78e8:     	subs	x8, x8, #0x1
100cf78ec:     	str	x8, [x19]
100cf78f0:     	b.ne	0x100cf790c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x45c>
100cf78f4:     	ldr	x8, [x19, #0x8]
100cf78f8:     	ldr	x8, [x8, #0x30]
100cf78fc:     	mov	x20, x0
100cf7900:     	mov	x0, x19
100cf7904:     	blr	x8
100cf7908:     	mov	x0, x20
100cf790c:     	ldr	x8, [sp, #0x48]
100cf7910:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf7914:     	ldr	x9, [x9, #0x10]
100cf7918:     	ldr	x9, [x9]
100cf791c:     	cmp	x9, x8
100cf7920:     	b.ne	0x100cf7b60 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x6b0>
100cf7924:     	ldp	x29, x30, [sp, #0x90]
100cf7928:     	ldp	x20, x19, [sp, #0x80]
100cf792c:     	ldp	x22, x21, [sp, #0x70]
100cf7930:     	ldp	x24, x23, [sp, #0x60]
100cf7934:     	ldp	x26, x25, [sp, #0x50]
100cf7938:     	add	sp, sp, #0xa0
100cf793c:     	ret
100cf7940:     	ldr	x8, [x0, #0x8]
100cf7944:     	ldr	x8, [x8, #0x30]
100cf7948:     	blr	x8
100cf794c:     	ldr	x8, [x21]
100cf7950:     	subs	x8, x8, #0x1
100cf7954:     	str	x8, [x21]
100cf7958:     	b.ne	0x100cf7810 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x360>
100cf795c:     	b	0x100cf7800 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x350>
100cf7960:     	ldr	x8, [x23, #0x8]
100cf7964:     	ldr	x8, [x8, #0x30]
100cf7968:     	mov	x0, x23
100cf796c:     	blr	x8
100cf7970:     	ldr	x8, [x24]
100cf7974:     	subs	x8, x8, #0x1
100cf7978:     	str	x8, [x24]
100cf797c:     	b.ne	0x100cf7684 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1d4>
100cf7980:     	ldr	x8, [x24, #0x8]
100cf7984:     	ldr	x8, [x8, #0x30]
100cf7988:     	mov	x0, x24
100cf798c:     	blr	x8
100cf7990:     	cbz	x22, 0x100cf76a4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x1f4>
100cf7994:     	bl	0x100cf6618 <_module_var_accessor_backend$services$outbound_http_transport$urllib>
100cf7998:     	cbz	x0, 0x100cf7b3c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x68c>
100cf799c:     	mov	x1, x0
100cf79a0:     	ldr	x2, [x26, #0xbc8]
100cf79a4:     	mov	x0, x20
100cf79a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf79ac:     	cbz	x0, 0x100cf7ad4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x624>
100cf79b0:     	mov	x24, x0
100cf79b4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf79b8:     	ldr	x2, [x8, #0xbd8]
100cf79bc:     	mov	x0, x20
100cf79c0:     	mov	x1, x24
100cf79c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf79c8:     	mov	x23, x0
100cf79cc:     	ldr	x8, [x24]
100cf79d0:     	subs	x8, x8, #0x1
100cf79d4:     	str	x8, [x24]
100cf79d8:     	b.ne	0x100cf79ec <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x53c>
100cf79dc:     	ldr	x8, [x24, #0x8]
100cf79e0:     	ldr	x8, [x8, #0x30]
100cf79e4:     	mov	x0, x24
100cf79e8:     	blr	x8
100cf79ec:     	cbz	x23, 0x100cf7ad4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x624>
100cf79f0:     	mov	x0, x20
100cf79f4:     	mov	w1, #0x1                ; =1
100cf79f8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf79fc:     	ldr	x8, [x22]
100cf7a00:     	add	x8, x8, #0x1
100cf7a04:     	str	x8, [x22]
100cf7a08:     	str	x22, [x0, #0x18]
100cf7a0c:     	ldr	x8, [x19]
100cf7a10:     	add	x8, x8, #0x1
100cf7a14:     	str	x8, [x19]
100cf7a18:     	stp	x23, x0, [sp, #0x30]
100cf7a1c:     	str	x19, [sp, #0x40]
100cf7a20:     	add	x1, sp, #0x30
100cf7a24:     	mov	x0, x20
100cf7a28:     	bl	0x10055cbbc <_impl___main__$$$helper_function_complex_call_helper_pos_star_list>
100cf7a2c:     	cbz	x0, 0x100cf7ad4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x624>
100cf7a30:     	ldr	x8, [x20, #0x38]
100cf7a34:     	ldr	x9, [x8, #0x8]
100cf7a38:     	ldp	x20, x9, [x9, #0x28]
100cf7a3c:     	str	x9, [x8, #0x8]
100cf7a40:     	mov	w8, #-0x1               ; =-1
100cf7a44:     	str	w8, [x20, #0x40]
100cf7a48:     	ldr	x8, [x20, #0x10]
100cf7a4c:     	cbz	x8, 0x100cf7a7c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x5cc>
100cf7a50:     	str	xzr, [x20, #0x10]
100cf7a54:     	ldr	x9, [x8]
100cf7a58:     	subs	x9, x9, #0x1
100cf7a5c:     	str	x9, [x8]
100cf7a60:     	b.ne	0x100cf7a7c <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x5cc>
100cf7a64:     	ldr	x9, [x8, #0x8]
100cf7a68:     	ldr	x9, [x9, #0x30]
100cf7a6c:     	mov	x21, x0
100cf7a70:     	mov	x0, x8
100cf7a74:     	blr	x9
100cf7a78:     	mov	x0, x21
100cf7a7c:     	ldr	x8, [x20]
100cf7a80:     	subs	x8, x8, #0x1
100cf7a84:     	str	x8, [x20]
100cf7a88:     	b.ne	0x100cf7aa4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x5f4>
100cf7a8c:     	ldr	x8, [x20, #0x8]
100cf7a90:     	ldr	x8, [x8, #0x30]
100cf7a94:     	mov	x21, x0
100cf7a98:     	mov	x0, x20
100cf7a9c:     	blr	x8
100cf7aa0:     	mov	x0, x21
100cf7aa4:     	str	xzr, [x20, #0x88]
100cf7aa8:     	ldr	x8, [x22]
100cf7aac:     	subs	x8, x8, #0x1
100cf7ab0:     	str	x8, [x22]
100cf7ab4:     	b.ne	0x100cf78e4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x434>
100cf7ab8:     	ldr	x8, [x22, #0x8]
100cf7abc:     	ldr	x8, [x8, #0x30]
100cf7ac0:     	mov	x20, x0
100cf7ac4:     	mov	x0, x22
100cf7ac8:     	blr	x8
100cf7acc:     	mov	x0, x20
100cf7ad0:     	b	0x100cf78e4 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x434>
100cf7ad4:     	ldr	q0, [x20, #0x60]
100cf7ad8:     	str	q0, [sp, #0x10]
100cf7adc:     	ldr	x8, [x20, #0x70]
100cf7ae0:     	str	x8, [sp, #0x20]
100cf7ae4:     	stp	xzr, xzr, [x20, #0x68]
100cf7ae8:     	str	xzr, [x20, #0x60]
100cf7aec:     	mov	w1, #0xb1               ; =177
100cf7af0:     	mov	x23, x8
100cf7af4:     	cbnz	x8, 0x100cf76c8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x218>
100cf7af8:     	b	0x100cf7740 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x290>
100cf7afc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7b00:     	ldr	x2, [x8, #0xb40]
100cf7b04:     	add	x1, sp, #0x10
100cf7b08:     	mov	x0, x20
100cf7b0c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf7b10:     	b	0x100cf7730 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x280>
100cf7b14:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7b18:     	ldr	x2, [x8, #0xb30]
100cf7b1c:     	add	x1, sp, #0x10
100cf7b20:     	mov	x0, x20
100cf7b24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf7b28:     	ldr	x8, [x23]
100cf7b2c:     	subs	x8, x8, #0x1
100cf7b30:     	str	x8, [x23]
100cf7b34:     	b.ne	0x100cf7730 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x280>
100cf7b38:     	b	0x100cf7720 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x270>
100cf7b3c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7b40:     	ldr	x2, [x8, #0xb40]
100cf7b44:     	add	x1, sp, #0x10
100cf7b48:     	mov	x0, x20
100cf7b4c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf7b50:     	mov	w1, #0xb1               ; =177
100cf7b54:     	ldr	x23, [sp, #0x20]
100cf7b58:     	cbnz	x23, 0x100cf76c8 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x218>
100cf7b5c:     	b	0x100cf7740 <_impl_backend$services$outbound_http_transport$$$function__8_build_opener+0x290>
100cf7b60:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf7b64 <_impl_backend$services$outbound_http_transport$$$function__9___init__>:
100cf7b64:     	sub	sp, sp, #0xb0
100cf7b68:     	stp	x28, x27, [sp, #0x50]
100cf7b6c:     	stp	x26, x25, [sp, #0x60]
100cf7b70:     	stp	x24, x23, [sp, #0x70]
100cf7b74:     	stp	x22, x21, [sp, #0x80]
100cf7b78:     	stp	x20, x19, [sp, #0x90]
100cf7b7c:     	stp	x29, x30, [sp, #0xa0]
100cf7b80:     	add	x29, sp, #0xa0
100cf7b84:     	mov	x23, x1
100cf7b88:     	mov	x22, x0
100cf7b8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf7b90:     	ldr	x8, [x8, #0x10]
100cf7b94:     	ldr	x8, [x8]
100cf7b98:     	str	x8, [sp, #0x48]
100cf7b9c:     	ldp	x21, x20, [x2]
100cf7ba0:     	ldr	x19, [x2, #0x10]
100cf7ba4:     	stp	xzr, xzr, [sp, #0x20]
100cf7ba8:     	str	xzr, [sp, #0x30]
100cf7bac:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7bb0:     	ldr	x24, [x27, #0x868]
100cf7bb4:     	cbz	x24, 0x100cf7bf4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x90>
100cf7bb8:     	ldr	x8, [x24]
100cf7bbc:     	cmp	x8, #0x2
100cf7bc0:     	b.lt	0x100cf7bd0 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x6c>
100cf7bc4:     	sub	x8, x8, #0x1
100cf7bc8:     	str	x8, [x24]
100cf7bcc:     	b	0x100cf7bf4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x90>
100cf7bd0:     	ldr	x9, [x24, #0x10]
100cf7bd4:     	cbz	x9, 0x100cf7c1c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0xb8>
100cf7bd8:     	subs	x8, x8, #0x1
100cf7bdc:     	str	x8, [x24]
100cf7be0:     	b.ne	0x100cf7bf4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x90>
100cf7be4:     	ldr	x8, [x24, #0x8]
100cf7be8:     	ldr	x8, [x8, #0x30]
100cf7bec:     	mov	x0, x24
100cf7bf0:     	blr	x8
100cf7bf4:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7bf8:     	add	x25, x25, #0x6d8
100cf7bfc:     	ldr	x1, [x25]
100cf7c00:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf7c04:     	ldr	x2, [x8, #0xd10]
100cf7c08:     	mov	x0, x22
100cf7c0c:     	mov	w3, #0x20               ; =32
100cf7c10:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf7c14:     	mov	x24, x0
100cf7c18:     	str	x0, [x25, #0x190]
100cf7c1c:     	ldr	x9, [x22, #0x38]
100cf7c20:     	add	x10, x24, #0x58
100cf7c24:     	ldr	x8, [x9, #0x8]
100cf7c28:     	str	x8, [x24, #0x88]
100cf7c2c:     	str	x10, [x9, #0x8]
100cf7c30:     	cbz	x8, 0x100cf7c7c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x118>
100cf7c34:     	ldrb	w9, [x8, #0x45]
100cf7c38:     	cmp	w9, #0x1
100cf7c3c:     	b.eq	0x100cf7c5c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0xf8>
100cf7c40:     	ldr	x9, [x8, #0x38]
100cf7c44:     	ldr	x10, [x8, #0x20]
100cf7c48:     	ldrsw	x11, [x10, #0xa8]
100cf7c4c:     	add	x10, x10, x11, lsl #1
100cf7c50:     	add	x10, x10, #0xb8
100cf7c54:     	cmp	x9, x10
100cf7c58:     	b.lo	0x100cf7c7c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x118>
100cf7c5c:     	ldr	x9, [x24, #0x80]
100cf7c60:     	cbz	x9, 0x100cf7c7c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x118>
100cf7c64:     	ldr	x8, [x8, #0x28]
100cf7c68:     	str	x8, [x9, #0x10]
100cf7c6c:     	cbz	x8, 0x100cf7c7c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x118>
100cf7c70:     	ldr	x9, [x8]
100cf7c74:     	add	x9, x9, #0x1
100cf7c78:     	str	x9, [x8]
100cf7c7c:     	str	wzr, [x24, #0x40]
100cf7c80:     	ldr	x8, [x24]
100cf7c84:     	add	x8, x8, #0x1
100cf7c88:     	str	x8, [x24]
100cf7c8c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf7c90:     	ldr	x2, [x8, #0xbf8]
100cf7c94:     	mov	x0, x22
100cf7c98:     	mov	x1, x21
100cf7c9c:     	mov	x3, x20
100cf7ca0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf7ca4:     	tbz	w0, #0x0, 0x100cf7d04 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x1a0>
100cf7ca8:     	ldr	x8, [x23, #0xd8]
100cf7cac:     	ldr	x2, [x8, #0x10]
100cf7cb0:     	cbz	x2, 0x100cf7d2c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x1c8>
100cf7cb4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf7cb8:     	ldr	x1, [x8, #0xd18]
100cf7cbc:     	mov	x0, x22
100cf7cc0:     	mov	x3, x21
100cf7cc4:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
100cf7cc8:     	cbz	x0, 0x100cf7f60 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3fc>
100cf7ccc:     	mov	x25, x0
100cf7cd0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf7cd4:     	add	x8, x8, #0xf78
100cf7cd8:     	ldr	x2, [x8, #0xd0]
100cf7cdc:     	mov	x0, x22
100cf7ce0:     	mov	x1, x25
100cf7ce4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf7ce8:     	mov	x26, x0
100cf7cec:     	ldr	x8, [x25]
100cf7cf0:     	subs	x8, x8, #0x1
100cf7cf4:     	str	x8, [x25]
100cf7cf8:     	b.eq	0x100cf7e3c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2d8>
100cf7cfc:     	cbnz	x26, 0x100cf7e50 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2ec>
100cf7d00:     	b	0x100cf7f60 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3fc>
100cf7d04:     	ldr	q0, [x22, #0x60]
100cf7d08:     	str	q0, [sp, #0x20]
100cf7d0c:     	ldr	x8, [x22, #0x70]
100cf7d10:     	str	x8, [sp, #0x30]
100cf7d14:     	stp	xzr, xzr, [x22, #0x68]
100cf7d18:     	str	xzr, [x22, #0x60]
100cf7d1c:     	mov	w1, #0xb6               ; =182
100cf7d20:     	mov	x25, x8
100cf7d24:     	cbnz	x8, 0x100cf7e0c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2a8>
100cf7d28:     	b	0x100cf7f84 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x420>
100cf7d2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf7d30:     	add	x8, x8, #0xf78
100cf7d34:     	ldr	x2, [x8, #0x60]
100cf7d38:     	add	x1, sp, #0x20
100cf7d3c:     	mov	x0, x22
100cf7d40:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100cf7d44:     	ldr	x8, [sp, #0x20]
100cf7d48:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf7d4c:     	ldr	x28, [x28, #0x388]
100cf7d50:     	cmp	x8, x28
100cf7d54:     	b.eq	0x100cf7d74 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x210>
100cf7d58:     	cbz	x8, 0x100cf7d74 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x210>
100cf7d5c:     	add	x8, sp, #0x20
100cf7d60:     	add	x1, sp, #0x20
100cf7d64:     	orr	x2, x8, #0x8
100cf7d68:     	add	x3, x8, #0x10
100cf7d6c:     	mov	x0, x22
100cf7d70:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf7d74:     	ldr	x25, [sp, #0x28]
100cf7d78:     	ldr	x26, [x22, #0x140]
100cf7d7c:     	mov	w1, #0xb7               ; =183
100cf7d80:     	cmp	x26, x25
100cf7d84:     	b.eq	0x100cf7e04 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2a0>
100cf7d88:     	cbz	x26, 0x100cf7e04 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2a0>
100cf7d8c:     	cmp	x26, x28
100cf7d90:     	b.eq	0x100cf7e04 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2a0>
100cf7d94:     	mov	x0, x26
100cf7d98:     	mov	x8, x0
100cf7d9c:     	ldr	x0, [x0, #0x30]
100cf7da0:     	cbz	x0, 0x100cf7dcc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x268>
100cf7da4:     	cmp	x0, x25
100cf7da8:     	b.ne	0x100cf7d98 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x234>
100cf7dac:     	str	xzr, [x8, #0x30]
100cf7db0:     	ldr	x8, [x0]
100cf7db4:     	subs	x8, x8, #0x1
100cf7db8:     	str	x8, [x0]
100cf7dbc:     	b.ne	0x100cf7dcc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x268>
100cf7dc0:     	ldr	x8, [x0, #0x8]
100cf7dc4:     	ldr	x8, [x8, #0x30]
100cf7dc8:     	blr	x8
100cf7dcc:     	ldr	x8, [x26]
100cf7dd0:     	add	x8, x8, #0x1
100cf7dd4:     	str	x8, [x26]
100cf7dd8:     	ldr	x0, [x25, #0x30]
100cf7ddc:     	str	x26, [x25, #0x30]
100cf7de0:     	cbz	x0, 0x100cf7e00 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x29c>
100cf7de4:     	ldr	x8, [x0]
100cf7de8:     	subs	x8, x8, #0x1
100cf7dec:     	str	x8, [x0]
100cf7df0:     	b.ne	0x100cf7e00 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x29c>
100cf7df4:     	ldr	x8, [x0, #0x8]
100cf7df8:     	ldr	x8, [x8, #0x30]
100cf7dfc:     	blr	x8
100cf7e00:     	mov	w1, #0xb7               ; =183
100cf7e04:     	ldr	x25, [sp, #0x30]
100cf7e08:     	cbz	x25, 0x100cf7f84 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x420>
100cf7e0c:     	ldr	x8, [x25, #0x18]
100cf7e10:     	cmp	x8, x24
100cf7e14:     	b.eq	0x100cf7fc0 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x45c>
100cf7e18:     	mov	x0, x24
100cf7e1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf7e20:     	str	x25, [x0, #0x10]
100cf7e24:     	ldr	x8, [x25]
100cf7e28:     	add	x8, x8, #0x1
100cf7e2c:     	str	x8, [x25]
100cf7e30:     	ldr	x8, [sp, #0x30]
100cf7e34:     	cbnz	x8, 0x100cf7f94 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x430>
100cf7e38:     	b	0x100cf7fbc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x458>
100cf7e3c:     	ldr	x8, [x25, #0x8]
100cf7e40:     	ldr	x8, [x8, #0x30]
100cf7e44:     	mov	x0, x25
100cf7e48:     	blr	x8
100cf7e4c:     	cbz	x26, 0x100cf7f60 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3fc>
100cf7e50:     	ldr	x8, [x19]
100cf7e54:     	add	x8, x8, #0x1
100cf7e58:     	str	x8, [x19]
100cf7e5c:     	stp	x26, x19, [sp, #0x38]
100cf7e60:     	add	x1, sp, #0x38
100cf7e64:     	mov	x0, x22
100cf7e68:     	bl	0x10055a7c8 <_impl___main__$$$helper_function_complex_call_helper_star_dict>
100cf7e6c:     	cbz	x0, 0x100cf7f60 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3fc>
100cf7e70:     	ldr	x8, [x0]
100cf7e74:     	subs	x8, x8, #0x1
100cf7e78:     	str	x8, [x0]
100cf7e7c:     	b.ne	0x100cf7e8c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x328>
100cf7e80:     	ldr	x8, [x0, #0x8]
100cf7e84:     	ldr	x8, [x8, #0x30]
100cf7e88:     	blr	x8
100cf7e8c:     	ldr	x8, [x22, #0x38]
100cf7e90:     	ldr	x9, [x8, #0x8]
100cf7e94:     	ldp	x22, x9, [x9, #0x28]
100cf7e98:     	str	x9, [x8, #0x8]
100cf7e9c:     	mov	w8, #-0x1               ; =-1
100cf7ea0:     	str	w8, [x22, #0x40]
100cf7ea4:     	ldr	x0, [x22, #0x10]
100cf7ea8:     	cbz	x0, 0x100cf7ecc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x368>
100cf7eac:     	str	xzr, [x22, #0x10]
100cf7eb0:     	ldr	x8, [x0]
100cf7eb4:     	subs	x8, x8, #0x1
100cf7eb8:     	str	x8, [x0]
100cf7ebc:     	b.ne	0x100cf7ecc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x368>
100cf7ec0:     	ldr	x8, [x0, #0x8]
100cf7ec4:     	ldr	x8, [x8, #0x30]
100cf7ec8:     	blr	x8
100cf7ecc:     	ldr	x8, [x22]
100cf7ed0:     	subs	x8, x8, #0x1
100cf7ed4:     	str	x8, [x22]
100cf7ed8:     	b.ne	0x100cf7eec <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x388>
100cf7edc:     	ldr	x8, [x22, #0x8]
100cf7ee0:     	ldr	x8, [x8, #0x30]
100cf7ee4:     	mov	x0, x22
100cf7ee8:     	blr	x8
100cf7eec:     	str	xzr, [x22, #0x88]
100cf7ef0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf7ef4:     	ldr	x8, [x8, #0x388]
100cf7ef8:     	ldr	x9, [x8]
100cf7efc:     	add	x9, x9, #0x1
100cf7f00:     	str	x9, [x8]
100cf7f04:     	ldr	x8, [x21]
100cf7f08:     	subs	x8, x8, #0x1
100cf7f0c:     	str	x8, [x21]
100cf7f10:     	b.ne	0x100cf7f24 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3c0>
100cf7f14:     	ldr	x8, [x21, #0x8]
100cf7f18:     	ldr	x8, [x8, #0x30]
100cf7f1c:     	mov	x0, x21
100cf7f20:     	blr	x8
100cf7f24:     	ldr	x8, [x20]
100cf7f28:     	subs	x8, x8, #0x1
100cf7f2c:     	str	x8, [x20]
100cf7f30:     	b.ne	0x100cf7f44 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x3e0>
100cf7f34:     	ldr	x8, [x20, #0x8]
100cf7f38:     	ldr	x8, [x8, #0x30]
100cf7f3c:     	mov	x0, x20
100cf7f40:     	blr	x8
100cf7f44:     	ldr	x8, [x19]
100cf7f48:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf7f4c:     	ldr	x0, [x0, #0x388]
100cf7f50:     	subs	x8, x8, #0x1
100cf7f54:     	str	x8, [x19]
100cf7f58:     	b.ne	0x100cf810c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x5a8>
100cf7f5c:     	b	0x100cf80f4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x590>
100cf7f60:     	ldr	q0, [x22, #0x60]
100cf7f64:     	str	q0, [sp, #0x20]
100cf7f68:     	ldr	x8, [x22, #0x70]
100cf7f6c:     	str	x8, [sp, #0x30]
100cf7f70:     	stp	xzr, xzr, [x22, #0x68]
100cf7f74:     	str	xzr, [x22, #0x60]
100cf7f78:     	mov	w1, #0xb7               ; =183
100cf7f7c:     	mov	x25, x8
100cf7f80:     	cbnz	x8, 0x100cf7e0c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x2a8>
100cf7f84:     	mov	x0, x24
100cf7f88:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf7f8c:     	ldr	x8, [sp, #0x30]
100cf7f90:     	cbz	x8, 0x100cf7fbc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x458>
100cf7f94:     	ldr	x9, [x8]
100cf7f98:     	subs	x9, x9, #0x1
100cf7f9c:     	str	x9, [x8]
100cf7fa0:     	b.ne	0x100cf7fbc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x458>
100cf7fa4:     	ldr	x9, [x8, #0x8]
100cf7fa8:     	ldr	x9, [x9, #0x30]
100cf7fac:     	mov	x25, x0
100cf7fb0:     	mov	x0, x8
100cf7fb4:     	blr	x9
100cf7fb8:     	mov	x0, x25
100cf7fbc:     	str	x0, [sp, #0x30]
100cf7fc0:     	ldr	x8, [x23, #0xd8]
100cf7fc4:     	stp	x19, x8, [sp, #0x10]
100cf7fc8:     	stp	x21, x20, [sp]
100cf7fcc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf7fd0:     	add	x1, x1, #0xd38
100cf7fd4:     	mov	x0, x24
100cf7fd8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf7fdc:     	ldr	x0, [x27, #0x868]
100cf7fe0:     	cmp	x24, x0
100cf7fe4:     	b.ne	0x100cf8008 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x4a4>
100cf7fe8:     	ldr	x8, [x0]
100cf7fec:     	subs	x8, x8, #0x1
100cf7ff0:     	str	x8, [x0]
100cf7ff4:     	b.ne	0x100cf8004 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x4a0>
100cf7ff8:     	ldr	x8, [x0, #0x8]
100cf7ffc:     	ldr	x8, [x8, #0x30]
100cf8000:     	blr	x8
100cf8004:     	str	xzr, [x27, #0x868]
100cf8008:     	ldr	x8, [x22, #0x38]
100cf800c:     	ldr	x9, [x8, #0x8]
100cf8010:     	ldp	x23, x9, [x9, #0x28]
100cf8014:     	str	x9, [x8, #0x8]
100cf8018:     	mov	w8, #-0x1               ; =-1
100cf801c:     	str	w8, [x23, #0x40]
100cf8020:     	ldr	x0, [x23, #0x10]
100cf8024:     	cbz	x0, 0x100cf803c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x4d8>
100cf8028:     	str	xzr, [x23, #0x10]
100cf802c:     	ldr	x8, [x0]
100cf8030:     	subs	x8, x8, #0x1
100cf8034:     	str	x8, [x0]
100cf8038:     	b.eq	0x100cf8144 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x5e0>
100cf803c:     	ldr	x8, [x23]
100cf8040:     	subs	x8, x8, #0x1
100cf8044:     	str	x8, [x23]
100cf8048:     	b.eq	0x100cf8160 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x5fc>
100cf804c:     	str	xzr, [x23, #0x88]
100cf8050:     	ldr	x8, [x21]
100cf8054:     	subs	x8, x8, #0x1
100cf8058:     	str	x8, [x21]
100cf805c:     	b.eq	0x100cf8184 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x620>
100cf8060:     	ldr	x8, [x20]
100cf8064:     	subs	x8, x8, #0x1
100cf8068:     	str	x8, [x20]
100cf806c:     	b.eq	0x100cf81a4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x640>
100cf8070:     	ldr	x8, [x19]
100cf8074:     	subs	x8, x8, #0x1
100cf8078:     	str	x8, [x19]
100cf807c:     	b.eq	0x100cf81c4 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x660>
100cf8080:     	ldr	x8, [sp, #0x30]
100cf8084:     	ldp	x0, x20, [x22, #0x60]
100cf8088:     	ldr	x19, [x22, #0x70]
100cf808c:     	ldr	q0, [sp, #0x20]
100cf8090:     	str	q0, [x22, #0x60]
100cf8094:     	str	x8, [x22, #0x70]
100cf8098:     	cbz	x0, 0x100cf80b8 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x554>
100cf809c:     	ldr	x8, [x0]
100cf80a0:     	subs	x8, x8, #0x1
100cf80a4:     	str	x8, [x0]
100cf80a8:     	b.ne	0x100cf80b8 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x554>
100cf80ac:     	ldr	x8, [x0, #0x8]
100cf80b0:     	ldr	x8, [x8, #0x30]
100cf80b4:     	blr	x8
100cf80b8:     	cbz	x20, 0x100cf80dc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x578>
100cf80bc:     	ldr	x8, [x20]
100cf80c0:     	subs	x8, x8, #0x1
100cf80c4:     	str	x8, [x20]
100cf80c8:     	b.ne	0x100cf80dc <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x578>
100cf80cc:     	ldr	x8, [x20, #0x8]
100cf80d0:     	ldr	x8, [x8, #0x30]
100cf80d4:     	mov	x0, x20
100cf80d8:     	blr	x8
100cf80dc:     	mov	x0, #0x0                ; =0
100cf80e0:     	cbz	x19, 0x100cf810c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x5a8>
100cf80e4:     	ldr	x8, [x19]
100cf80e8:     	subs	x8, x8, #0x1
100cf80ec:     	str	x8, [x19]
100cf80f0:     	b.ne	0x100cf810c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x5a8>
100cf80f4:     	ldr	x8, [x19, #0x8]
100cf80f8:     	ldr	x8, [x8, #0x30]
100cf80fc:     	mov	x20, x0
100cf8100:     	mov	x0, x19
100cf8104:     	blr	x8
100cf8108:     	mov	x0, x20
100cf810c:     	ldr	x8, [sp, #0x48]
100cf8110:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf8114:     	ldr	x9, [x9, #0x10]
100cf8118:     	ldr	x9, [x9]
100cf811c:     	cmp	x9, x8
100cf8120:     	b.ne	0x100cf81d8 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x674>
100cf8124:     	ldp	x29, x30, [sp, #0xa0]
100cf8128:     	ldp	x20, x19, [sp, #0x90]
100cf812c:     	ldp	x22, x21, [sp, #0x80]
100cf8130:     	ldp	x24, x23, [sp, #0x70]
100cf8134:     	ldp	x26, x25, [sp, #0x60]
100cf8138:     	ldp	x28, x27, [sp, #0x50]
100cf813c:     	add	sp, sp, #0xb0
100cf8140:     	ret
100cf8144:     	ldr	x8, [x0, #0x8]
100cf8148:     	ldr	x8, [x8, #0x30]
100cf814c:     	blr	x8
100cf8150:     	ldr	x8, [x23]
100cf8154:     	subs	x8, x8, #0x1
100cf8158:     	str	x8, [x23]
100cf815c:     	b.ne	0x100cf804c <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x4e8>
100cf8160:     	ldr	x8, [x23, #0x8]
100cf8164:     	ldr	x8, [x8, #0x30]
100cf8168:     	mov	x0, x23
100cf816c:     	blr	x8
100cf8170:     	str	xzr, [x23, #0x88]
100cf8174:     	ldr	x8, [x21]
100cf8178:     	subs	x8, x8, #0x1
100cf817c:     	str	x8, [x21]
100cf8180:     	b.ne	0x100cf8060 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x4fc>
100cf8184:     	ldr	x8, [x21, #0x8]
100cf8188:     	ldr	x8, [x8, #0x30]
100cf818c:     	mov	x0, x21
100cf8190:     	blr	x8
100cf8194:     	ldr	x8, [x20]
100cf8198:     	subs	x8, x8, #0x1
100cf819c:     	str	x8, [x20]
100cf81a0:     	b.ne	0x100cf8070 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x50c>
100cf81a4:     	ldr	x8, [x20, #0x8]
100cf81a8:     	ldr	x8, [x8, #0x30]
100cf81ac:     	mov	x0, x20
100cf81b0:     	blr	x8
100cf81b4:     	ldr	x8, [x19]
100cf81b8:     	subs	x8, x8, #0x1
100cf81bc:     	str	x8, [x19]
100cf81c0:     	b.ne	0x100cf8080 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x51c>
100cf81c4:     	ldr	x8, [x19, #0x8]
100cf81c8:     	ldr	x8, [x8, #0x30]
100cf81cc:     	mov	x0, x19
100cf81d0:     	blr	x8
100cf81d4:     	b	0x100cf8080 <_impl_backend$services$outbound_http_transport$$$function__9___init__+0x51c>
100cf81d8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf81dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager>:
100cf81dc:     	sub	sp, sp, #0xe0
100cf81e0:     	stp	x28, x27, [sp, #0x80]
100cf81e4:     	stp	x26, x25, [sp, #0x90]
100cf81e8:     	stp	x24, x23, [sp, #0xa0]
100cf81ec:     	stp	x22, x21, [sp, #0xb0]
100cf81f0:     	stp	x20, x19, [sp, #0xc0]
100cf81f4:     	stp	x29, x30, [sp, #0xd0]
100cf81f8:     	add	x29, sp, #0xd0
100cf81fc:     	mov	x28, x1
100cf8200:     	mov	x23, x0
100cf8204:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf8208:     	ldr	x8, [x8, #0x10]
100cf820c:     	ldr	x8, [x8]
100cf8210:     	stur	x8, [x29, #-0x58]
100cf8214:     	ldp	x24, x22, [x2]
100cf8218:     	ldp	x21, x20, [x2, #0x10]
100cf821c:     	ldr	x19, [x2, #0x20]
100cf8220:     	stp	xzr, xzr, [sp, #0x40]
100cf8224:     	str	xzr, [sp, #0x50]
100cf8228:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf822c:     	ldr	x26, [x8, #0x870]
100cf8230:     	cbz	x26, 0x100cf8270 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x94>
100cf8234:     	ldr	x8, [x26]
100cf8238:     	cmp	x8, #0x2
100cf823c:     	b.lt	0x100cf824c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x70>
100cf8240:     	sub	x8, x8, #0x1
100cf8244:     	str	x8, [x26]
100cf8248:     	b	0x100cf8270 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x94>
100cf824c:     	ldr	x9, [x26, #0x10]
100cf8250:     	cbz	x9, 0x100cf8298 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0xbc>
100cf8254:     	subs	x8, x8, #0x1
100cf8258:     	str	x8, [x26]
100cf825c:     	b.ne	0x100cf8270 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x94>
100cf8260:     	ldr	x8, [x26, #0x8]
100cf8264:     	ldr	x8, [x8, #0x30]
100cf8268:     	mov	x0, x26
100cf826c:     	blr	x8
100cf8270:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf8274:     	add	x25, x25, #0x758
100cf8278:     	ldr	x1, [x25]
100cf827c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf8280:     	ldr	x2, [x8, #0xd10]
100cf8284:     	mov	x0, x23
100cf8288:     	mov	w3, #0x30               ; =48
100cf828c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf8290:     	mov	x26, x0
100cf8294:     	str	x0, [x25, #0x118]
100cf8298:     	ldr	x9, [x23, #0x38]
100cf829c:     	add	x10, x26, #0x58
100cf82a0:     	ldr	x8, [x9, #0x8]
100cf82a4:     	str	x8, [x26, #0x88]
100cf82a8:     	str	x10, [x9, #0x8]
100cf82ac:     	cbz	x8, 0x100cf82f8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x11c>
100cf82b0:     	ldrb	w9, [x8, #0x45]
100cf82b4:     	cmp	w9, #0x1
100cf82b8:     	b.eq	0x100cf82d8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0xfc>
100cf82bc:     	ldr	x9, [x8, #0x38]
100cf82c0:     	ldr	x10, [x8, #0x20]
100cf82c4:     	ldrsw	x11, [x10, #0xa8]
100cf82c8:     	add	x10, x10, x11, lsl #1
100cf82cc:     	add	x10, x10, #0xb8
100cf82d0:     	cmp	x9, x10
100cf82d4:     	b.lo	0x100cf82f8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x11c>
100cf82d8:     	ldr	x9, [x26, #0x80]
100cf82dc:     	cbz	x9, 0x100cf82f8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x11c>
100cf82e0:     	ldr	x8, [x8, #0x28]
100cf82e4:     	str	x8, [x9, #0x10]
100cf82e8:     	cbz	x8, 0x100cf82f8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x11c>
100cf82ec:     	ldr	x9, [x8]
100cf82f0:     	add	x9, x9, #0x1
100cf82f4:     	str	x9, [x8]
100cf82f8:     	str	wzr, [x26, #0x40]
100cf82fc:     	ldr	x8, [x26]
100cf8300:     	add	x8, x8, #0x1
100cf8304:     	str	x8, [x26]
100cf8308:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf830c:     	ldr	x2, [x25, #0xbf8]
100cf8310:     	mov	x0, x23
100cf8314:     	mov	x1, x24
100cf8318:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf831c:     	str	x28, [sp, #0x38]
100cf8320:     	cbz	x0, 0x100cf83a0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x1c4>
100cf8324:     	mov	x27, x0
100cf8328:     	ldr	x1, [x25, #0xbf8]
100cf832c:     	mov	x0, x19
100cf8330:     	mov	x2, x27
100cf8334:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf8338:     	ldr	x8, [x27]
100cf833c:     	subs	x8, x8, #0x1
100cf8340:     	str	x8, [x27]
100cf8344:     	b.eq	0x100cf83c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x1e4>
100cf8348:     	ldr	x8, [x28, #0xd8]
100cf834c:     	ldr	x2, [x8, #0x10]
100cf8350:     	cbz	x2, 0x100cf83dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x200>
100cf8354:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf8358:     	ldr	x1, [x8, #0xd18]
100cf835c:     	mov	x0, x23
100cf8360:     	mov	x3, x24
100cf8364:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
100cf8368:     	cbz	x0, 0x100cf85c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3e4>
100cf836c:     	mov	x28, x0
100cf8370:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf8374:     	ldr	x2, [x8, #0xc00]
100cf8378:     	mov	x0, x23
100cf837c:     	mov	x1, x28
100cf8380:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf8384:     	mov	x27, x0
100cf8388:     	ldr	x8, [x28]
100cf838c:     	subs	x8, x8, #0x1
100cf8390:     	str	x8, [x28]
100cf8394:     	b.eq	0x100cf84b4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x2d8>
100cf8398:     	cbnz	x27, 0x100cf84c8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x2ec>
100cf839c:     	b	0x100cf85c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3e4>
100cf83a0:     	ldr	q0, [x23, #0x60]
100cf83a4:     	str	q0, [sp, #0x40]
100cf83a8:     	ldr	x8, [x23, #0x70]
100cf83ac:     	str	x8, [sp, #0x50]
100cf83b0:     	stp	xzr, xzr, [x23, #0x68]
100cf83b4:     	str	xzr, [x23, #0x60]
100cf83b8:     	mov	w1, #0xba               ; =186
100cf83bc:     	b	0x100cf85dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x400>
100cf83c0:     	ldr	x8, [x27, #0x8]
100cf83c4:     	ldr	x8, [x8, #0x30]
100cf83c8:     	mov	x0, x27
100cf83cc:     	blr	x8
100cf83d0:     	ldr	x8, [x28, #0xd8]
100cf83d4:     	ldr	x2, [x8, #0x10]
100cf83d8:     	cbnz	x2, 0x100cf8354 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x178>
100cf83dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf83e0:     	add	x8, x8, #0xf78
100cf83e4:     	ldr	x2, [x8, #0x60]
100cf83e8:     	add	x1, sp, #0x40
100cf83ec:     	mov	x0, x23
100cf83f0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100cf83f4:     	ldr	x8, [sp, #0x40]
100cf83f8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf83fc:     	ldr	x25, [x25, #0x388]
100cf8400:     	cmp	x8, x25
100cf8404:     	b.eq	0x100cf8424 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x248>
100cf8408:     	cbz	x8, 0x100cf8424 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x248>
100cf840c:     	add	x8, sp, #0x40
100cf8410:     	add	x1, sp, #0x40
100cf8414:     	orr	x2, x8, #0x8
100cf8418:     	add	x3, x8, #0x10
100cf841c:     	mov	x0, x23
100cf8420:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf8424:     	ldr	x27, [sp, #0x48]
100cf8428:     	ldr	x28, [x23, #0x140]
100cf842c:     	mov	w1, #0xbb               ; =187
100cf8430:     	cmp	x28, x27
100cf8434:     	b.eq	0x100cf85dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x400>
100cf8438:     	cbz	x28, 0x100cf85dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x400>
100cf843c:     	cmp	x28, x25
100cf8440:     	b.eq	0x100cf85dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x400>
100cf8444:     	mov	x0, x28
100cf8448:     	mov	x8, x0
100cf844c:     	ldr	x0, [x0, #0x30]
100cf8450:     	cbz	x0, 0x100cf847c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x2a0>
100cf8454:     	cmp	x0, x27
100cf8458:     	b.ne	0x100cf8448 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x26c>
100cf845c:     	str	xzr, [x8, #0x30]
100cf8460:     	ldr	x8, [x0]
100cf8464:     	subs	x8, x8, #0x1
100cf8468:     	str	x8, [x0]
100cf846c:     	b.ne	0x100cf847c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x2a0>
100cf8470:     	ldr	x8, [x0, #0x8]
100cf8474:     	ldr	x8, [x8, #0x30]
100cf8478:     	blr	x8
100cf847c:     	ldr	x8, [x28]
100cf8480:     	add	x8, x8, #0x1
100cf8484:     	str	x8, [x28]
100cf8488:     	ldr	x0, [x27, #0x30]
100cf848c:     	str	x28, [x27, #0x30]
100cf8490:     	cbz	x0, 0x100cf85d8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3fc>
100cf8494:     	ldr	x8, [x0]
100cf8498:     	subs	x8, x8, #0x1
100cf849c:     	str	x8, [x0]
100cf84a0:     	b.ne	0x100cf85d8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3fc>
100cf84a4:     	ldr	x8, [x0, #0x8]
100cf84a8:     	ldr	x8, [x8, #0x30]
100cf84ac:     	blr	x8
100cf84b0:     	b	0x100cf85d8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3fc>
100cf84b4:     	ldr	x8, [x28, #0x8]
100cf84b8:     	ldr	x8, [x8, #0x30]
100cf84bc:     	mov	x0, x28
100cf84c0:     	blr	x8
100cf84c4:     	cbz	x27, 0x100cf85c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3e4>
100cf84c8:     	mov	x0, x23
100cf84cc:     	mov	w1, #0x3                ; =3
100cf84d0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf84d4:     	ldr	x8, [x22]
100cf84d8:     	add	x8, x8, #0x1
100cf84dc:     	str	x8, [x22]
100cf84e0:     	ldr	x8, [x21]
100cf84e4:     	add	x8, x8, #0x1
100cf84e8:     	str	x8, [x21]
100cf84ec:     	stp	x22, x21, [x0, #0x18]
100cf84f0:     	ldr	x8, [x20]
100cf84f4:     	add	x8, x8, #0x1
100cf84f8:     	str	x8, [x20]
100cf84fc:     	str	x20, [x0, #0x28]
100cf8500:     	ldr	x8, [x19]
100cf8504:     	add	x8, x8, #0x1
100cf8508:     	str	x8, [x19]
100cf850c:     	stp	x27, x0, [sp, #0x60]
100cf8510:     	str	x19, [sp, #0x70]
100cf8514:     	add	x1, sp, #0x60
100cf8518:     	mov	x0, x23
100cf851c:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cf8520:     	cbz	x0, 0x100cf85c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3e4>
100cf8524:     	mov	x27, x0
100cf8528:     	ldr	x8, [x23, #0x38]
100cf852c:     	ldr	x9, [x8, #0x8]
100cf8530:     	ldp	x23, x9, [x9, #0x28]
100cf8534:     	str	x9, [x8, #0x8]
100cf8538:     	mov	w8, #-0x1               ; =-1
100cf853c:     	str	w8, [x23, #0x40]
100cf8540:     	ldr	x0, [x23, #0x10]
100cf8544:     	cbz	x0, 0x100cf8568 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x38c>
100cf8548:     	str	xzr, [x23, #0x10]
100cf854c:     	ldr	x8, [x0]
100cf8550:     	subs	x8, x8, #0x1
100cf8554:     	str	x8, [x0]
100cf8558:     	b.ne	0x100cf8568 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x38c>
100cf855c:     	ldr	x8, [x0, #0x8]
100cf8560:     	ldr	x8, [x8, #0x30]
100cf8564:     	blr	x8
100cf8568:     	ldr	x8, [x23]
100cf856c:     	subs	x8, x8, #0x1
100cf8570:     	str	x8, [x23]
100cf8574:     	b.eq	0x100cf88d4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x6f8>
100cf8578:     	str	xzr, [x23, #0x88]
100cf857c:     	ldr	x8, [x24]
100cf8580:     	subs	x8, x8, #0x1
100cf8584:     	str	x8, [x24]
100cf8588:     	b.eq	0x100cf88f8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x71c>
100cf858c:     	ldr	x8, [x22]
100cf8590:     	subs	x8, x8, #0x1
100cf8594:     	str	x8, [x22]
100cf8598:     	b.eq	0x100cf8918 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x73c>
100cf859c:     	ldr	x8, [x21]
100cf85a0:     	subs	x8, x8, #0x1
100cf85a4:     	str	x8, [x21]
100cf85a8:     	b.eq	0x100cf8938 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x75c>
100cf85ac:     	ldr	x8, [x20]
100cf85b0:     	subs	x8, x8, #0x1
100cf85b4:     	str	x8, [x20]
100cf85b8:     	b.ne	0x100cf87a4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5c8>
100cf85bc:     	b	0x100cf8958 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x77c>
100cf85c0:     	ldr	q0, [x23, #0x60]
100cf85c4:     	str	q0, [sp, #0x40]
100cf85c8:     	ldr	x8, [x23, #0x70]
100cf85cc:     	str	x8, [sp, #0x50]
100cf85d0:     	stp	xzr, xzr, [x23, #0x68]
100cf85d4:     	str	xzr, [x23, #0x60]
100cf85d8:     	mov	w1, #0xbb               ; =187
100cf85dc:     	ldr	x25, [sp, #0x50]
100cf85e0:     	cbz	x25, 0x100cf8618 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x43c>
100cf85e4:     	ldr	x8, [x25, #0x18]
100cf85e8:     	cmp	x8, x26
100cf85ec:     	ldr	x27, [sp, #0x38]
100cf85f0:     	b.eq	0x100cf8658 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x47c>
100cf85f4:     	mov	x0, x26
100cf85f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf85fc:     	str	x25, [x0, #0x10]
100cf8600:     	ldr	x8, [x25]
100cf8604:     	add	x8, x8, #0x1
100cf8608:     	str	x8, [x25]
100cf860c:     	ldr	x8, [sp, #0x50]
100cf8610:     	cbnz	x8, 0x100cf862c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x450>
100cf8614:     	b	0x100cf8654 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x478>
100cf8618:     	mov	x0, x26
100cf861c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf8620:     	ldr	x8, [sp, #0x50]
100cf8624:     	ldr	x27, [sp, #0x38]
100cf8628:     	cbz	x8, 0x100cf8654 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x478>
100cf862c:     	ldr	x9, [x8]
100cf8630:     	subs	x9, x9, #0x1
100cf8634:     	str	x9, [x8]
100cf8638:     	b.ne	0x100cf8654 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x478>
100cf863c:     	ldr	x9, [x8, #0x8]
100cf8640:     	ldr	x9, [x9, #0x30]
100cf8644:     	mov	x25, x0
100cf8648:     	mov	x0, x8
100cf864c:     	blr	x9
100cf8650:     	mov	x0, x25
100cf8654:     	str	x0, [sp, #0x50]
100cf8658:     	ldr	x8, [x27, #0xd8]
100cf865c:     	stp	x19, x8, [sp, #0x20]
100cf8660:     	stp	x21, x20, [sp, #0x10]
100cf8664:     	stp	x24, x22, [sp]
100cf8668:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf866c:     	add	x1, x1, #0xb1f
100cf8670:     	mov	x0, x26
100cf8674:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf8678:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf867c:     	ldr	x0, [x25, #0x870]
100cf8680:     	cmp	x26, x0
100cf8684:     	b.ne	0x100cf86a8 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x4cc>
100cf8688:     	ldr	x8, [x0]
100cf868c:     	subs	x8, x8, #0x1
100cf8690:     	str	x8, [x0]
100cf8694:     	b.ne	0x100cf86a4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x4c8>
100cf8698:     	ldr	x8, [x0, #0x8]
100cf869c:     	ldr	x8, [x8, #0x30]
100cf86a0:     	blr	x8
100cf86a4:     	str	xzr, [x25, #0x870]
100cf86a8:     	ldr	x8, [x23, #0x38]
100cf86ac:     	ldr	x9, [x8, #0x8]
100cf86b0:     	ldp	x25, x9, [x9, #0x28]
100cf86b4:     	str	x9, [x8, #0x8]
100cf86b8:     	mov	w8, #-0x1               ; =-1
100cf86bc:     	str	w8, [x25, #0x40]
100cf86c0:     	ldr	x0, [x25, #0x10]
100cf86c4:     	cbz	x0, 0x100cf86dc <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x500>
100cf86c8:     	str	xzr, [x25, #0x10]
100cf86cc:     	ldr	x8, [x0]
100cf86d0:     	subs	x8, x8, #0x1
100cf86d4:     	str	x8, [x0]
100cf86d8:     	b.eq	0x100cf8800 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x624>
100cf86dc:     	ldr	x8, [x25]
100cf86e0:     	subs	x8, x8, #0x1
100cf86e4:     	str	x8, [x25]
100cf86e8:     	b.eq	0x100cf881c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x640>
100cf86ec:     	str	xzr, [x25, #0x88]
100cf86f0:     	ldr	x8, [x24]
100cf86f4:     	subs	x8, x8, #0x1
100cf86f8:     	str	x8, [x24]
100cf86fc:     	b.eq	0x100cf8840 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x664>
100cf8700:     	ldr	x8, [x22]
100cf8704:     	subs	x8, x8, #0x1
100cf8708:     	str	x8, [x22]
100cf870c:     	b.eq	0x100cf8860 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x684>
100cf8710:     	ldr	x8, [x21]
100cf8714:     	subs	x8, x8, #0x1
100cf8718:     	str	x8, [x21]
100cf871c:     	b.eq	0x100cf8880 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x6a4>
100cf8720:     	ldr	x8, [x20]
100cf8724:     	subs	x8, x8, #0x1
100cf8728:     	str	x8, [x20]
100cf872c:     	b.eq	0x100cf88a0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x6c4>
100cf8730:     	ldr	x8, [x19]
100cf8734:     	subs	x8, x8, #0x1
100cf8738:     	str	x8, [x19]
100cf873c:     	b.eq	0x100cf88c0 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x6e4>
100cf8740:     	ldr	x8, [sp, #0x50]
100cf8744:     	ldp	x0, x20, [x23, #0x60]
100cf8748:     	ldr	x19, [x23, #0x70]
100cf874c:     	ldr	q0, [sp, #0x40]
100cf8750:     	str	q0, [x23, #0x60]
100cf8754:     	str	x8, [x23, #0x70]
100cf8758:     	cbz	x0, 0x100cf8778 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x59c>
100cf875c:     	ldr	x8, [x0]
100cf8760:     	subs	x8, x8, #0x1
100cf8764:     	str	x8, [x0]
100cf8768:     	b.ne	0x100cf8778 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x59c>
100cf876c:     	ldr	x8, [x0, #0x8]
100cf8770:     	ldr	x8, [x8, #0x30]
100cf8774:     	blr	x8
100cf8778:     	cbz	x20, 0x100cf879c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5c0>
100cf877c:     	ldr	x8, [x20]
100cf8780:     	subs	x8, x8, #0x1
100cf8784:     	str	x8, [x20]
100cf8788:     	b.ne	0x100cf879c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5c0>
100cf878c:     	ldr	x8, [x20, #0x8]
100cf8790:     	ldr	x8, [x8, #0x30]
100cf8794:     	mov	x0, x20
100cf8798:     	blr	x8
100cf879c:     	mov	x27, #0x0               ; =0
100cf87a0:     	cbz	x19, 0x100cf87c4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5e8>
100cf87a4:     	ldr	x8, [x19]
100cf87a8:     	subs	x8, x8, #0x1
100cf87ac:     	str	x8, [x19]
100cf87b0:     	b.ne	0x100cf87c4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5e8>
100cf87b4:     	ldr	x8, [x19, #0x8]
100cf87b8:     	ldr	x8, [x8, #0x30]
100cf87bc:     	mov	x0, x19
100cf87c0:     	blr	x8
100cf87c4:     	ldur	x8, [x29, #-0x58]
100cf87c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf87cc:     	ldr	x9, [x9, #0x10]
100cf87d0:     	ldr	x9, [x9]
100cf87d4:     	cmp	x9, x8
100cf87d8:     	b.ne	0x100cf896c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x790>
100cf87dc:     	mov	x0, x27
100cf87e0:     	ldp	x29, x30, [sp, #0xd0]
100cf87e4:     	ldp	x20, x19, [sp, #0xc0]
100cf87e8:     	ldp	x22, x21, [sp, #0xb0]
100cf87ec:     	ldp	x24, x23, [sp, #0xa0]
100cf87f0:     	ldp	x26, x25, [sp, #0x90]
100cf87f4:     	ldp	x28, x27, [sp, #0x80]
100cf87f8:     	add	sp, sp, #0xe0
100cf87fc:     	ret
100cf8800:     	ldr	x8, [x0, #0x8]
100cf8804:     	ldr	x8, [x8, #0x30]
100cf8808:     	blr	x8
100cf880c:     	ldr	x8, [x25]
100cf8810:     	subs	x8, x8, #0x1
100cf8814:     	str	x8, [x25]
100cf8818:     	b.ne	0x100cf86ec <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x510>
100cf881c:     	ldr	x8, [x25, #0x8]
100cf8820:     	ldr	x8, [x8, #0x30]
100cf8824:     	mov	x0, x25
100cf8828:     	blr	x8
100cf882c:     	str	xzr, [x25, #0x88]
100cf8830:     	ldr	x8, [x24]
100cf8834:     	subs	x8, x8, #0x1
100cf8838:     	str	x8, [x24]
100cf883c:     	b.ne	0x100cf8700 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x524>
100cf8840:     	ldr	x8, [x24, #0x8]
100cf8844:     	ldr	x8, [x8, #0x30]
100cf8848:     	mov	x0, x24
100cf884c:     	blr	x8
100cf8850:     	ldr	x8, [x22]
100cf8854:     	subs	x8, x8, #0x1
100cf8858:     	str	x8, [x22]
100cf885c:     	b.ne	0x100cf8710 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x534>
100cf8860:     	ldr	x8, [x22, #0x8]
100cf8864:     	ldr	x8, [x8, #0x30]
100cf8868:     	mov	x0, x22
100cf886c:     	blr	x8
100cf8870:     	ldr	x8, [x21]
100cf8874:     	subs	x8, x8, #0x1
100cf8878:     	str	x8, [x21]
100cf887c:     	b.ne	0x100cf8720 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x544>
100cf8880:     	ldr	x8, [x21, #0x8]
100cf8884:     	ldr	x8, [x8, #0x30]
100cf8888:     	mov	x0, x21
100cf888c:     	blr	x8
100cf8890:     	ldr	x8, [x20]
100cf8894:     	subs	x8, x8, #0x1
100cf8898:     	str	x8, [x20]
100cf889c:     	b.ne	0x100cf8730 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x554>
100cf88a0:     	ldr	x8, [x20, #0x8]
100cf88a4:     	ldr	x8, [x8, #0x30]
100cf88a8:     	mov	x0, x20
100cf88ac:     	blr	x8
100cf88b0:     	ldr	x8, [x19]
100cf88b4:     	subs	x8, x8, #0x1
100cf88b8:     	str	x8, [x19]
100cf88bc:     	b.ne	0x100cf8740 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x564>
100cf88c0:     	ldr	x8, [x19, #0x8]
100cf88c4:     	ldr	x8, [x8, #0x30]
100cf88c8:     	mov	x0, x19
100cf88cc:     	blr	x8
100cf88d0:     	b	0x100cf8740 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x564>
100cf88d4:     	ldr	x8, [x23, #0x8]
100cf88d8:     	ldr	x8, [x8, #0x30]
100cf88dc:     	mov	x0, x23
100cf88e0:     	blr	x8
100cf88e4:     	str	xzr, [x23, #0x88]
100cf88e8:     	ldr	x8, [x24]
100cf88ec:     	subs	x8, x8, #0x1
100cf88f0:     	str	x8, [x24]
100cf88f4:     	b.ne	0x100cf858c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3b0>
100cf88f8:     	ldr	x8, [x24, #0x8]
100cf88fc:     	ldr	x8, [x8, #0x30]
100cf8900:     	mov	x0, x24
100cf8904:     	blr	x8
100cf8908:     	ldr	x8, [x22]
100cf890c:     	subs	x8, x8, #0x1
100cf8910:     	str	x8, [x22]
100cf8914:     	b.ne	0x100cf859c <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3c0>
100cf8918:     	ldr	x8, [x22, #0x8]
100cf891c:     	ldr	x8, [x8, #0x30]
100cf8920:     	mov	x0, x22
100cf8924:     	blr	x8
100cf8928:     	ldr	x8, [x21]
100cf892c:     	subs	x8, x8, #0x1
100cf8930:     	str	x8, [x21]
100cf8934:     	b.ne	0x100cf85ac <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x3d0>
100cf8938:     	ldr	x8, [x21, #0x8]
100cf893c:     	ldr	x8, [x8, #0x30]
100cf8940:     	mov	x0, x21
100cf8944:     	blr	x8
100cf8948:     	ldr	x8, [x20]
100cf894c:     	subs	x8, x8, #0x1
100cf8950:     	str	x8, [x20]
100cf8954:     	b.ne	0x100cf87a4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5c8>
100cf8958:     	ldr	x8, [x20, #0x8]
100cf895c:     	ldr	x8, [x8, #0x30]
100cf8960:     	mov	x0, x20
100cf8964:     	blr	x8
100cf8968:     	b	0x100cf87a4 <_impl_backend$services$outbound_http_transport$$$function__10_init_poolmanager+0x5c8>
100cf896c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf8970 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for>:
100cf8970:     	sub	sp, sp, #0xc0
100cf8974:     	stp	x28, x27, [sp, #0x60]
100cf8978:     	stp	x26, x25, [sp, #0x70]
100cf897c:     	stp	x24, x23, [sp, #0x80]
100cf8980:     	stp	x22, x21, [sp, #0x90]
100cf8984:     	stp	x20, x19, [sp, #0xa0]
100cf8988:     	stp	x29, x30, [sp, #0xb0]
100cf898c:     	add	x29, sp, #0xb0
100cf8990:     	mov	x23, x1
100cf8994:     	mov	x22, x0
100cf8998:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf899c:     	ldr	x8, [x8, #0x10]
100cf89a0:     	ldr	x8, [x8]
100cf89a4:     	str	x8, [sp, #0x58]
100cf89a8:     	ldp	x21, x20, [x2]
100cf89ac:     	ldr	x19, [x2, #0x10]
100cf89b0:     	stp	xzr, xzr, [sp, #0x20]
100cf89b4:     	str	xzr, [sp, #0x30]
100cf89b8:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf89bc:     	ldr	x24, [x27, #0x878]
100cf89c0:     	cbz	x24, 0x100cf8a00 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x90>
100cf89c4:     	ldr	x8, [x24]
100cf89c8:     	cmp	x8, #0x2
100cf89cc:     	b.lt	0x100cf89dc <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x6c>
100cf89d0:     	sub	x8, x8, #0x1
100cf89d4:     	str	x8, [x24]
100cf89d8:     	b	0x100cf8a00 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x90>
100cf89dc:     	ldr	x9, [x24, #0x10]
100cf89e0:     	cbz	x9, 0x100cf8a28 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0xb8>
100cf89e4:     	subs	x8, x8, #0x1
100cf89e8:     	str	x8, [x24]
100cf89ec:     	b.ne	0x100cf8a00 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x90>
100cf89f0:     	ldr	x8, [x24, #0x8]
100cf89f4:     	ldr	x8, [x8, #0x30]
100cf89f8:     	mov	x0, x24
100cf89fc:     	blr	x8
100cf8a00:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf8a04:     	add	x25, x25, #0x780
100cf8a08:     	ldr	x1, [x25]
100cf8a0c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf8a10:     	ldr	x2, [x8, #0xd10]
100cf8a14:     	mov	x0, x22
100cf8a18:     	mov	w3, #0x20               ; =32
100cf8a1c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf8a20:     	mov	x24, x0
100cf8a24:     	str	x0, [x25, #0xf8]
100cf8a28:     	ldr	x9, [x22, #0x38]
100cf8a2c:     	add	x10, x24, #0x58
100cf8a30:     	ldr	x8, [x9, #0x8]
100cf8a34:     	str	x8, [x24, #0x88]
100cf8a38:     	str	x10, [x9, #0x8]
100cf8a3c:     	cbz	x8, 0x100cf8a88 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x118>
100cf8a40:     	ldrb	w9, [x8, #0x45]
100cf8a44:     	cmp	w9, #0x1
100cf8a48:     	b.eq	0x100cf8a68 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0xf8>
100cf8a4c:     	ldr	x9, [x8, #0x38]
100cf8a50:     	ldr	x10, [x8, #0x20]
100cf8a54:     	ldrsw	x11, [x10, #0xa8]
100cf8a58:     	add	x10, x10, x11, lsl #1
100cf8a5c:     	add	x10, x10, #0xb8
100cf8a60:     	cmp	x9, x10
100cf8a64:     	b.lo	0x100cf8a88 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x118>
100cf8a68:     	ldr	x9, [x24, #0x80]
100cf8a6c:     	cbz	x9, 0x100cf8a88 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x118>
100cf8a70:     	ldr	x8, [x8, #0x28]
100cf8a74:     	str	x8, [x9, #0x10]
100cf8a78:     	cbz	x8, 0x100cf8a88 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x118>
100cf8a7c:     	ldr	x9, [x8]
100cf8a80:     	add	x9, x9, #0x1
100cf8a84:     	str	x9, [x8]
100cf8a88:     	str	wzr, [x24, #0x40]
100cf8a8c:     	ldr	x8, [x24]
100cf8a90:     	add	x8, x8, #0x1
100cf8a94:     	str	x8, [x24]
100cf8a98:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf8a9c:     	ldr	x2, [x26, #0xbf8]
100cf8aa0:     	mov	x0, x22
100cf8aa4:     	mov	x1, x21
100cf8aa8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf8aac:     	cbz	x0, 0x100cf8b2c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x1bc>
100cf8ab0:     	mov	x25, x0
100cf8ab4:     	ldr	x1, [x26, #0xbf8]
100cf8ab8:     	mov	x0, x19
100cf8abc:     	mov	x2, x25
100cf8ac0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cf8ac4:     	ldr	x8, [x25]
100cf8ac8:     	subs	x8, x8, #0x1
100cf8acc:     	str	x8, [x25]
100cf8ad0:     	b.eq	0x100cf8b4c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x1dc>
100cf8ad4:     	ldr	x8, [x23, #0xd8]
100cf8ad8:     	ldr	x2, [x8, #0x10]
100cf8adc:     	cbz	x2, 0x100cf8b68 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x1f8>
100cf8ae0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf8ae4:     	ldr	x1, [x8, #0xd18]
100cf8ae8:     	mov	x0, x22
100cf8aec:     	mov	x3, x21
100cf8af0:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
100cf8af4:     	cbz	x0, 0x100cf8d18 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3a8>
100cf8af8:     	mov	x26, x0
100cf8afc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf8b00:     	ldr	x2, [x8, #0xc08]
100cf8b04:     	mov	x0, x22
100cf8b08:     	mov	x1, x26
100cf8b0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf8b10:     	mov	x25, x0
100cf8b14:     	ldr	x8, [x26]
100cf8b18:     	subs	x8, x8, #0x1
100cf8b1c:     	str	x8, [x26]
100cf8b20:     	b.eq	0x100cf8c40 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x2d0>
100cf8b24:     	cbnz	x25, 0x100cf8c54 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x2e4>
100cf8b28:     	b	0x100cf8d18 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3a8>
100cf8b2c:     	ldr	q0, [x22, #0x60]
100cf8b30:     	str	q0, [sp, #0x20]
100cf8b34:     	ldr	x8, [x22, #0x70]
100cf8b38:     	str	x8, [sp, #0x30]
100cf8b3c:     	stp	xzr, xzr, [x22, #0x68]
100cf8b40:     	str	xzr, [x22, #0x60]
100cf8b44:     	mov	w1, #0xbe               ; =190
100cf8b48:     	b	0x100cf8d34 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c4>
100cf8b4c:     	ldr	x8, [x25, #0x8]
100cf8b50:     	ldr	x8, [x8, #0x30]
100cf8b54:     	mov	x0, x25
100cf8b58:     	blr	x8
100cf8b5c:     	ldr	x8, [x23, #0xd8]
100cf8b60:     	ldr	x2, [x8, #0x10]
100cf8b64:     	cbnz	x2, 0x100cf8ae0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x170>
100cf8b68:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf8b6c:     	add	x8, x8, #0xf78
100cf8b70:     	ldr	x2, [x8, #0x60]
100cf8b74:     	add	x1, sp, #0x20
100cf8b78:     	mov	x0, x22
100cf8b7c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100cf8b80:     	ldr	x8, [sp, #0x20]
100cf8b84:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf8b88:     	ldr	x28, [x28, #0x388]
100cf8b8c:     	cmp	x8, x28
100cf8b90:     	b.eq	0x100cf8bb0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x240>
100cf8b94:     	cbz	x8, 0x100cf8bb0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x240>
100cf8b98:     	add	x8, sp, #0x20
100cf8b9c:     	add	x1, sp, #0x20
100cf8ba0:     	orr	x2, x8, #0x8
100cf8ba4:     	add	x3, x8, #0x10
100cf8ba8:     	mov	x0, x22
100cf8bac:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cf8bb0:     	ldr	x25, [sp, #0x28]
100cf8bb4:     	ldr	x26, [x22, #0x140]
100cf8bb8:     	mov	w1, #0xbf               ; =191
100cf8bbc:     	cmp	x26, x25
100cf8bc0:     	b.eq	0x100cf8d34 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c4>
100cf8bc4:     	cbz	x26, 0x100cf8d34 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c4>
100cf8bc8:     	cmp	x26, x28
100cf8bcc:     	b.eq	0x100cf8d34 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c4>
100cf8bd0:     	mov	x0, x26
100cf8bd4:     	mov	x8, x0
100cf8bd8:     	ldr	x0, [x0, #0x30]
100cf8bdc:     	cbz	x0, 0x100cf8c08 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x298>
100cf8be0:     	cmp	x0, x25
100cf8be4:     	b.ne	0x100cf8bd4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x264>
100cf8be8:     	str	xzr, [x8, #0x30]
100cf8bec:     	ldr	x8, [x0]
100cf8bf0:     	subs	x8, x8, #0x1
100cf8bf4:     	str	x8, [x0]
100cf8bf8:     	b.ne	0x100cf8c08 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x298>
100cf8bfc:     	ldr	x8, [x0, #0x8]
100cf8c00:     	ldr	x8, [x8, #0x30]
100cf8c04:     	blr	x8
100cf8c08:     	ldr	x8, [x26]
100cf8c0c:     	add	x8, x8, #0x1
100cf8c10:     	str	x8, [x26]
100cf8c14:     	ldr	x0, [x25, #0x30]
100cf8c18:     	str	x26, [x25, #0x30]
100cf8c1c:     	cbz	x0, 0x100cf8d30 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c0>
100cf8c20:     	ldr	x8, [x0]
100cf8c24:     	subs	x8, x8, #0x1
100cf8c28:     	str	x8, [x0]
100cf8c2c:     	b.ne	0x100cf8d30 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c0>
100cf8c30:     	ldr	x8, [x0, #0x8]
100cf8c34:     	ldr	x8, [x8, #0x30]
100cf8c38:     	blr	x8
100cf8c3c:     	b	0x100cf8d30 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3c0>
100cf8c40:     	ldr	x8, [x26, #0x8]
100cf8c44:     	ldr	x8, [x8, #0x30]
100cf8c48:     	mov	x0, x26
100cf8c4c:     	blr	x8
100cf8c50:     	cbz	x25, 0x100cf8d18 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3a8>
100cf8c54:     	mov	x0, x22
100cf8c58:     	mov	w1, #0x1                ; =1
100cf8c5c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cf8c60:     	ldr	x8, [x20]
100cf8c64:     	add	x8, x8, #0x1
100cf8c68:     	str	x8, [x20]
100cf8c6c:     	str	x20, [x0, #0x18]
100cf8c70:     	ldr	x8, [x19]
100cf8c74:     	add	x8, x8, #0x1
100cf8c78:     	str	x8, [x19]
100cf8c7c:     	stp	x25, x0, [sp, #0x40]
100cf8c80:     	str	x19, [sp, #0x50]
100cf8c84:     	add	x1, sp, #0x40
100cf8c88:     	mov	x0, x22
100cf8c8c:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cf8c90:     	cbz	x0, 0x100cf8d18 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3a8>
100cf8c94:     	ldr	x8, [x22, #0x38]
100cf8c98:     	ldr	x9, [x8, #0x8]
100cf8c9c:     	ldp	x22, x9, [x9, #0x28]
100cf8ca0:     	str	x9, [x8, #0x8]
100cf8ca4:     	mov	w8, #-0x1               ; =-1
100cf8ca8:     	str	w8, [x22, #0x40]
100cf8cac:     	ldr	x8, [x22, #0x10]
100cf8cb0:     	cbz	x8, 0x100cf8ce0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x370>
100cf8cb4:     	str	xzr, [x22, #0x10]
100cf8cb8:     	ldr	x9, [x8]
100cf8cbc:     	subs	x9, x9, #0x1
100cf8cc0:     	str	x9, [x8]
100cf8cc4:     	b.ne	0x100cf8ce0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x370>
100cf8cc8:     	ldr	x9, [x8, #0x8]
100cf8ccc:     	ldr	x9, [x9, #0x30]
100cf8cd0:     	mov	x23, x0
100cf8cd4:     	mov	x0, x8
100cf8cd8:     	blr	x9
100cf8cdc:     	mov	x0, x23
100cf8ce0:     	ldr	x8, [x22]
100cf8ce4:     	subs	x8, x8, #0x1
100cf8ce8:     	str	x8, [x22]
100cf8cec:     	b.eq	0x100cf8fc0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x650>
100cf8cf0:     	str	xzr, [x22, #0x88]
100cf8cf4:     	ldr	x8, [x21]
100cf8cf8:     	subs	x8, x8, #0x1
100cf8cfc:     	str	x8, [x21]
100cf8d00:     	b.eq	0x100cf8fec <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x67c>
100cf8d04:     	ldr	x8, [x20]
100cf8d08:     	subs	x8, x8, #0x1
100cf8d0c:     	str	x8, [x20]
100cf8d10:     	b.ne	0x100cf8ecc <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x55c>
100cf8d14:     	b	0x100cf9014 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x6a4>
100cf8d18:     	ldr	q0, [x22, #0x60]
100cf8d1c:     	str	q0, [sp, #0x20]
100cf8d20:     	ldr	x8, [x22, #0x70]
100cf8d24:     	str	x8, [sp, #0x30]
100cf8d28:     	stp	xzr, xzr, [x22, #0x68]
100cf8d2c:     	str	xzr, [x22, #0x60]
100cf8d30:     	mov	w1, #0xbf               ; =191
100cf8d34:     	ldr	x25, [sp, #0x30]
100cf8d38:     	cbz	x25, 0x100cf8d6c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x3fc>
100cf8d3c:     	ldr	x8, [x25, #0x18]
100cf8d40:     	cmp	x8, x24
100cf8d44:     	b.eq	0x100cf8da8 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x438>
100cf8d48:     	mov	x0, x24
100cf8d4c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf8d50:     	str	x25, [x0, #0x10]
100cf8d54:     	ldr	x8, [x25]
100cf8d58:     	add	x8, x8, #0x1
100cf8d5c:     	str	x8, [x25]
100cf8d60:     	ldr	x8, [sp, #0x30]
100cf8d64:     	cbnz	x8, 0x100cf8d7c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x40c>
100cf8d68:     	b	0x100cf8da4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x434>
100cf8d6c:     	mov	x0, x24
100cf8d70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf8d74:     	ldr	x8, [sp, #0x30]
100cf8d78:     	cbz	x8, 0x100cf8da4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x434>
100cf8d7c:     	ldr	x9, [x8]
100cf8d80:     	subs	x9, x9, #0x1
100cf8d84:     	str	x9, [x8]
100cf8d88:     	b.ne	0x100cf8da4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x434>
100cf8d8c:     	ldr	x9, [x8, #0x8]
100cf8d90:     	ldr	x9, [x9, #0x30]
100cf8d94:     	mov	x25, x0
100cf8d98:     	mov	x0, x8
100cf8d9c:     	blr	x9
100cf8da0:     	mov	x0, x25
100cf8da4:     	str	x0, [sp, #0x30]
100cf8da8:     	ldr	x8, [x23, #0xd8]
100cf8dac:     	stp	x19, x8, [sp, #0x10]
100cf8db0:     	stp	x21, x20, [sp]
100cf8db4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf8db8:     	add	x1, x1, #0xd38
100cf8dbc:     	mov	x0, x24
100cf8dc0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf8dc4:     	ldr	x0, [x27, #0x878]
100cf8dc8:     	cmp	x24, x0
100cf8dcc:     	b.ne	0x100cf8df0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x480>
100cf8dd0:     	ldr	x8, [x0]
100cf8dd4:     	subs	x8, x8, #0x1
100cf8dd8:     	str	x8, [x0]
100cf8ddc:     	b.ne	0x100cf8dec <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x47c>
100cf8de0:     	ldr	x8, [x0, #0x8]
100cf8de4:     	ldr	x8, [x8, #0x30]
100cf8de8:     	blr	x8
100cf8dec:     	str	xzr, [x27, #0x878]
100cf8df0:     	ldr	x8, [x22, #0x38]
100cf8df4:     	ldr	x9, [x8, #0x8]
100cf8df8:     	ldp	x23, x9, [x9, #0x28]
100cf8dfc:     	str	x9, [x8, #0x8]
100cf8e00:     	mov	w8, #-0x1               ; =-1
100cf8e04:     	str	w8, [x23, #0x40]
100cf8e08:     	ldr	x0, [x23, #0x10]
100cf8e0c:     	cbz	x0, 0x100cf8e24 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4b4>
100cf8e10:     	str	xzr, [x23, #0x10]
100cf8e14:     	ldr	x8, [x0]
100cf8e18:     	subs	x8, x8, #0x1
100cf8e1c:     	str	x8, [x0]
100cf8e20:     	b.eq	0x100cf8f2c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x5bc>
100cf8e24:     	ldr	x8, [x23]
100cf8e28:     	subs	x8, x8, #0x1
100cf8e2c:     	str	x8, [x23]
100cf8e30:     	b.eq	0x100cf8f48 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x5d8>
100cf8e34:     	str	xzr, [x23, #0x88]
100cf8e38:     	ldr	x8, [x21]
100cf8e3c:     	subs	x8, x8, #0x1
100cf8e40:     	str	x8, [x21]
100cf8e44:     	b.eq	0x100cf8f6c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x5fc>
100cf8e48:     	ldr	x8, [x20]
100cf8e4c:     	subs	x8, x8, #0x1
100cf8e50:     	str	x8, [x20]
100cf8e54:     	b.eq	0x100cf8f8c <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x61c>
100cf8e58:     	ldr	x8, [x19]
100cf8e5c:     	subs	x8, x8, #0x1
100cf8e60:     	str	x8, [x19]
100cf8e64:     	b.eq	0x100cf8fac <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x63c>
100cf8e68:     	ldr	x8, [sp, #0x30]
100cf8e6c:     	ldp	x0, x20, [x22, #0x60]
100cf8e70:     	ldr	x19, [x22, #0x70]
100cf8e74:     	ldr	q0, [sp, #0x20]
100cf8e78:     	str	q0, [x22, #0x60]
100cf8e7c:     	str	x8, [x22, #0x70]
100cf8e80:     	cbz	x0, 0x100cf8ea0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x530>
100cf8e84:     	ldr	x8, [x0]
100cf8e88:     	subs	x8, x8, #0x1
100cf8e8c:     	str	x8, [x0]
100cf8e90:     	b.ne	0x100cf8ea0 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x530>
100cf8e94:     	ldr	x8, [x0, #0x8]
100cf8e98:     	ldr	x8, [x8, #0x30]
100cf8e9c:     	blr	x8
100cf8ea0:     	cbz	x20, 0x100cf8ec4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x554>
100cf8ea4:     	ldr	x8, [x20]
100cf8ea8:     	subs	x8, x8, #0x1
100cf8eac:     	str	x8, [x20]
100cf8eb0:     	b.ne	0x100cf8ec4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x554>
100cf8eb4:     	ldr	x8, [x20, #0x8]
100cf8eb8:     	ldr	x8, [x8, #0x30]
100cf8ebc:     	mov	x0, x20
100cf8ec0:     	blr	x8
100cf8ec4:     	mov	x0, #0x0                ; =0
100cf8ec8:     	cbz	x19, 0x100cf8ef4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x584>
100cf8ecc:     	ldr	x8, [x19]
100cf8ed0:     	subs	x8, x8, #0x1
100cf8ed4:     	str	x8, [x19]
100cf8ed8:     	b.ne	0x100cf8ef4 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x584>
100cf8edc:     	ldr	x8, [x19, #0x8]
100cf8ee0:     	ldr	x8, [x8, #0x30]
100cf8ee4:     	mov	x20, x0
100cf8ee8:     	mov	x0, x19
100cf8eec:     	blr	x8
100cf8ef0:     	mov	x0, x20
100cf8ef4:     	ldr	x8, [sp, #0x58]
100cf8ef8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf8efc:     	ldr	x9, [x9, #0x10]
100cf8f00:     	ldr	x9, [x9]
100cf8f04:     	cmp	x9, x8
100cf8f08:     	b.ne	0x100cf9030 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x6c0>
100cf8f0c:     	ldp	x29, x30, [sp, #0xb0]
100cf8f10:     	ldp	x20, x19, [sp, #0xa0]
100cf8f14:     	ldp	x22, x21, [sp, #0x90]
100cf8f18:     	ldp	x24, x23, [sp, #0x80]
100cf8f1c:     	ldp	x26, x25, [sp, #0x70]
100cf8f20:     	ldp	x28, x27, [sp, #0x60]
100cf8f24:     	add	sp, sp, #0xc0
100cf8f28:     	ret
100cf8f2c:     	ldr	x8, [x0, #0x8]
100cf8f30:     	ldr	x8, [x8, #0x30]
100cf8f34:     	blr	x8
100cf8f38:     	ldr	x8, [x23]
100cf8f3c:     	subs	x8, x8, #0x1
100cf8f40:     	str	x8, [x23]
100cf8f44:     	b.ne	0x100cf8e34 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4c4>
100cf8f48:     	ldr	x8, [x23, #0x8]
100cf8f4c:     	ldr	x8, [x8, #0x30]
100cf8f50:     	mov	x0, x23
100cf8f54:     	blr	x8
100cf8f58:     	str	xzr, [x23, #0x88]
100cf8f5c:     	ldr	x8, [x21]
100cf8f60:     	subs	x8, x8, #0x1
100cf8f64:     	str	x8, [x21]
100cf8f68:     	b.ne	0x100cf8e48 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4d8>
100cf8f6c:     	ldr	x8, [x21, #0x8]
100cf8f70:     	ldr	x8, [x8, #0x30]
100cf8f74:     	mov	x0, x21
100cf8f78:     	blr	x8
100cf8f7c:     	ldr	x8, [x20]
100cf8f80:     	subs	x8, x8, #0x1
100cf8f84:     	str	x8, [x20]
100cf8f88:     	b.ne	0x100cf8e58 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4e8>
100cf8f8c:     	ldr	x8, [x20, #0x8]
100cf8f90:     	ldr	x8, [x8, #0x30]
100cf8f94:     	mov	x0, x20
100cf8f98:     	blr	x8
100cf8f9c:     	ldr	x8, [x19]
100cf8fa0:     	subs	x8, x8, #0x1
100cf8fa4:     	str	x8, [x19]
100cf8fa8:     	b.ne	0x100cf8e68 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4f8>
100cf8fac:     	ldr	x8, [x19, #0x8]
100cf8fb0:     	ldr	x8, [x8, #0x30]
100cf8fb4:     	mov	x0, x19
100cf8fb8:     	blr	x8
100cf8fbc:     	b	0x100cf8e68 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x4f8>
100cf8fc0:     	ldr	x8, [x22, #0x8]
100cf8fc4:     	ldr	x8, [x8, #0x30]
100cf8fc8:     	mov	x23, x0
100cf8fcc:     	mov	x0, x22
100cf8fd0:     	blr	x8
100cf8fd4:     	mov	x0, x23
100cf8fd8:     	str	xzr, [x22, #0x88]
100cf8fdc:     	ldr	x8, [x21]
100cf8fe0:     	subs	x8, x8, #0x1
100cf8fe4:     	str	x8, [x21]
100cf8fe8:     	b.ne	0x100cf8d04 <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x394>
100cf8fec:     	ldr	x8, [x21, #0x8]
100cf8ff0:     	ldr	x8, [x8, #0x30]
100cf8ff4:     	mov	x22, x0
100cf8ff8:     	mov	x0, x21
100cf8ffc:     	blr	x8
100cf9000:     	mov	x0, x22
100cf9004:     	ldr	x8, [x20]
100cf9008:     	subs	x8, x8, #0x1
100cf900c:     	str	x8, [x20]
100cf9010:     	b.ne	0x100cf8ecc <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x55c>
100cf9014:     	ldr	x8, [x20, #0x8]
100cf9018:     	ldr	x8, [x8, #0x30]
100cf901c:     	mov	x21, x0
100cf9020:     	mov	x0, x20
100cf9024:     	blr	x8
100cf9028:     	mov	x0, x21
100cf902c:     	b	0x100cf8ecc <_impl_backend$services$outbound_http_transport$$$function__11_proxy_manager_for+0x55c>
100cf9030:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cf9034 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify>:
100cf9034:     	sub	sp, sp, #0xa0
100cf9038:     	stp	x28, x27, [sp, #0x40]
100cf903c:     	stp	x26, x25, [sp, #0x50]
100cf9040:     	stp	x24, x23, [sp, #0x60]
100cf9044:     	stp	x22, x21, [sp, #0x70]
100cf9048:     	stp	x20, x19, [sp, #0x80]
100cf904c:     	stp	x29, x30, [sp, #0x90]
100cf9050:     	add	x29, sp, #0x90
100cf9054:     	mov	x23, x0
100cf9058:     	ldp	x24, x22, [x2]
100cf905c:     	ldp	x21, x20, [x2, #0x10]
100cf9060:     	ldr	x19, [x2, #0x20]
100cf9064:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9068:     	ldr	x25, [x28, #0x880]
100cf906c:     	cbz	x25, 0x100cf90ac <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x78>
100cf9070:     	ldr	x8, [x25]
100cf9074:     	cmp	x8, #0x2
100cf9078:     	b.lt	0x100cf9088 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x54>
100cf907c:     	sub	x8, x8, #0x1
100cf9080:     	str	x8, [x25]
100cf9084:     	b	0x100cf90ac <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x78>
100cf9088:     	ldr	x9, [x25, #0x10]
100cf908c:     	cbz	x9, 0x100cf90d4 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0xa0>
100cf9090:     	subs	x8, x8, #0x1
100cf9094:     	str	x8, [x25]
100cf9098:     	b.ne	0x100cf90ac <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x78>
100cf909c:     	ldr	x8, [x25, #0x8]
100cf90a0:     	ldr	x8, [x8, #0x30]
100cf90a4:     	mov	x0, x25
100cf90a8:     	blr	x8
100cf90ac:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf90b0:     	add	x26, x26, #0x710
100cf90b4:     	ldr	x1, [x26]
100cf90b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf90bc:     	ldr	x2, [x8, #0xd10]
100cf90c0:     	mov	x0, x23
100cf90c4:     	mov	w3, #0x28               ; =40
100cf90c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf90cc:     	mov	x25, x0
100cf90d0:     	str	x0, [x26, #0x170]
100cf90d4:     	ldr	x9, [x23, #0x38]
100cf90d8:     	add	x10, x25, #0x58
100cf90dc:     	ldr	x8, [x9, #0x8]
100cf90e0:     	str	x8, [x25, #0x88]
100cf90e4:     	str	x10, [x9, #0x8]
100cf90e8:     	cbz	x8, 0x100cf9134 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x100>
100cf90ec:     	ldrb	w9, [x8, #0x45]
100cf90f0:     	cmp	w9, #0x1
100cf90f4:     	b.eq	0x100cf9114 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0xe0>
100cf90f8:     	ldr	x9, [x8, #0x38]
100cf90fc:     	ldr	x10, [x8, #0x20]
100cf9100:     	ldrsw	x11, [x10, #0xa8]
100cf9104:     	add	x10, x10, x11, lsl #1
100cf9108:     	add	x10, x10, #0xb8
100cf910c:     	cmp	x9, x10
100cf9110:     	b.lo	0x100cf9134 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x100>
100cf9114:     	ldr	x9, [x25, #0x80]
100cf9118:     	cbz	x9, 0x100cf9134 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x100>
100cf911c:     	ldr	x8, [x8, #0x28]
100cf9120:     	str	x8, [x9, #0x10]
100cf9124:     	cbz	x8, 0x100cf9134 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x100>
100cf9128:     	ldr	x9, [x8]
100cf912c:     	add	x9, x9, #0x1
100cf9130:     	str	x9, [x8]
100cf9134:     	str	wzr, [x25, #0x40]
100cf9138:     	ldr	x8, [x25]
100cf913c:     	add	x8, x8, #0x1
100cf9140:     	str	x8, [x25]
100cf9144:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9148:     	add	x8, x8, #0x958
100cf914c:     	ldr	x3, [x8]
100cf9150:     	ldr	x2, [x8, #0x2b8]
100cf9154:     	mov	x0, x23
100cf9158:     	mov	x1, x22
100cf915c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf9160:     	cbz	w0, 0x100cf91f4 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1c0>
100cf9164:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9168:     	ldr	x2, [x8, #0xc18]
100cf916c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9170:     	ldr	x3, [x3, #0x388]
100cf9174:     	mov	x0, x23
100cf9178:     	mov	x1, x22
100cf917c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf9180:     	cbz	w0, 0x100cf91fc <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1c8>
100cf9184:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9188:     	ldr	x2, [x8, #0xc20]
100cf918c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9190:     	ldr	x26, [x26, #0x388]
100cf9194:     	mov	x0, x23
100cf9198:     	mov	x1, x22
100cf919c:     	mov	x3, x26
100cf91a0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf91a4:     	cbz	w0, 0x100cf9204 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d0>
100cf91a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf91ac:     	ldr	x8, [x8, #0x3a0]
100cf91b0:     	cmp	x19, x8
100cf91b4:     	b.eq	0x100cf951c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4e8>
100cf91b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf91bc:     	ldr	x8, [x8, #0x380]
100cf91c0:     	cmp	x19, x8
100cf91c4:     	b.eq	0x100cf9678 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x644>
100cf91c8:     	cmp	x19, x26
100cf91cc:     	b.eq	0x100cf9678 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x644>
100cf91d0:     	ldr	x8, [x19, #0x8]
100cf91d4:     	ldr	x9, [x8, #0x60]
100cf91d8:     	cbz	x9, 0x100cf94e0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4ac>
100cf91dc:     	ldr	x9, [x9, #0x48]
100cf91e0:     	cbz	x9, 0x100cf94e0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4ac>
100cf91e4:     	mov	x0, x19
100cf91e8:     	blr	x9
100cf91ec:     	sxtw	x0, w0
100cf91f0:     	b	0x100cf9514 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4e0>
100cf91f4:     	mov	w1, #0xc2               ; =194
100cf91f8:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf91fc:     	mov	w1, #0xc3               ; =195
100cf9200:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf9204:     	mov	w1, #0xc4               ; =196
100cf9208:     	ldr	q0, [x23, #0x60]
100cf920c:     	str	q0, [sp, #0x30]
100cf9210:     	ldr	x27, [x23, #0x70]
100cf9214:     	stp	xzr, xzr, [x23, #0x68]
100cf9218:     	str	xzr, [x23, #0x60]
100cf921c:     	cbz	x27, 0x100cf9258 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x224>
100cf9220:     	ldr	x8, [x27, #0x18]
100cf9224:     	cmp	x8, x25
100cf9228:     	b.eq	0x100cf9268 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x234>
100cf922c:     	mov	x0, x25
100cf9230:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf9234:     	mov	x26, x0
100cf9238:     	str	x27, [x0, #0x10]
100cf923c:     	ldr	x8, [x27]
100cf9240:     	cbnz	x8, 0x100cf926c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x238>
100cf9244:     	ldr	x8, [x27, #0x8]
100cf9248:     	ldr	x8, [x8, #0x30]
100cf924c:     	mov	x0, x27
100cf9250:     	blr	x8
100cf9254:     	b	0x100cf926c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x238>
100cf9258:     	mov	x0, x25
100cf925c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf9260:     	mov	x26, x0
100cf9264:     	b	0x100cf926c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x238>
100cf9268:     	mov	x26, x27
100cf926c:     	stp	x20, x19, [sp, #0x18]
100cf9270:     	stp	x22, x21, [sp, #0x8]
100cf9274:     	str	x24, [sp]
100cf9278:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf927c:     	add	x1, x1, #0xbcc
100cf9280:     	mov	x0, x25
100cf9284:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf9288:     	ldr	x0, [x28, #0x880]
100cf928c:     	cmp	x25, x0
100cf9290:     	b.ne	0x100cf92b4 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x280>
100cf9294:     	ldr	x8, [x0]
100cf9298:     	subs	x8, x8, #0x1
100cf929c:     	str	x8, [x0]
100cf92a0:     	b.ne	0x100cf92b0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x27c>
100cf92a4:     	ldr	x8, [x0, #0x8]
100cf92a8:     	ldr	x8, [x8, #0x30]
100cf92ac:     	blr	x8
100cf92b0:     	str	xzr, [x28, #0x880]
100cf92b4:     	ldr	x8, [x23, #0x38]
100cf92b8:     	ldr	x9, [x8, #0x8]
100cf92bc:     	ldp	x25, x9, [x9, #0x28]
100cf92c0:     	str	x9, [x8, #0x8]
100cf92c4:     	mov	w8, #-0x1               ; =-1
100cf92c8:     	str	w8, [x25, #0x40]
100cf92cc:     	ldr	x0, [x25, #0x10]
100cf92d0:     	cbz	x0, 0x100cf92e8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x2b4>
100cf92d4:     	str	xzr, [x25, #0x10]
100cf92d8:     	ldr	x8, [x0]
100cf92dc:     	subs	x8, x8, #0x1
100cf92e0:     	str	x8, [x0]
100cf92e4:     	b.eq	0x100cf9368 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x334>
100cf92e8:     	ldr	x8, [x25]
100cf92ec:     	subs	x8, x8, #0x1
100cf92f0:     	str	x8, [x25]
100cf92f4:     	b.eq	0x100cf9384 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x350>
100cf92f8:     	str	xzr, [x25, #0x88]
100cf92fc:     	ldr	x8, [x24]
100cf9300:     	subs	x8, x8, #0x1
100cf9304:     	str	x8, [x24]
100cf9308:     	b.eq	0x100cf93a8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x374>
100cf930c:     	ldr	x8, [x22]
100cf9310:     	subs	x8, x8, #0x1
100cf9314:     	str	x8, [x22]
100cf9318:     	b.eq	0x100cf93c8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x394>
100cf931c:     	ldr	x8, [x21]
100cf9320:     	subs	x8, x8, #0x1
100cf9324:     	str	x8, [x21]
100cf9328:     	b.eq	0x100cf93e8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x3b4>
100cf932c:     	ldr	x8, [x20]
100cf9330:     	subs	x8, x8, #0x1
100cf9334:     	str	x8, [x20]
100cf9338:     	b.eq	0x100cf9408 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x3d4>
100cf933c:     	ldr	x8, [x19]
100cf9340:     	subs	x8, x8, #0x1
100cf9344:     	str	x8, [x19]
100cf9348:     	b.eq	0x100cf9428 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x3f4>
100cf934c:     	ldp	x0, x20, [x23, #0x60]
100cf9350:     	ldr	x19, [x23, #0x70]
100cf9354:     	ldr	q0, [sp, #0x30]
100cf9358:     	str	q0, [x23, #0x60]
100cf935c:     	str	x26, [x23, #0x70]
100cf9360:     	cbnz	x0, 0x100cf9450 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x41c>
100cf9364:     	b	0x100cf946c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x438>
100cf9368:     	ldr	x8, [x0, #0x8]
100cf936c:     	ldr	x8, [x8, #0x30]
100cf9370:     	blr	x8
100cf9374:     	ldr	x8, [x25]
100cf9378:     	subs	x8, x8, #0x1
100cf937c:     	str	x8, [x25]
100cf9380:     	b.ne	0x100cf92f8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x2c4>
100cf9384:     	ldr	x8, [x25, #0x8]
100cf9388:     	ldr	x8, [x8, #0x30]
100cf938c:     	mov	x0, x25
100cf9390:     	blr	x8
100cf9394:     	str	xzr, [x25, #0x88]
100cf9398:     	ldr	x8, [x24]
100cf939c:     	subs	x8, x8, #0x1
100cf93a0:     	str	x8, [x24]
100cf93a4:     	b.ne	0x100cf930c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x2d8>
100cf93a8:     	ldr	x8, [x24, #0x8]
100cf93ac:     	ldr	x8, [x8, #0x30]
100cf93b0:     	mov	x0, x24
100cf93b4:     	blr	x8
100cf93b8:     	ldr	x8, [x22]
100cf93bc:     	subs	x8, x8, #0x1
100cf93c0:     	str	x8, [x22]
100cf93c4:     	b.ne	0x100cf931c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x2e8>
100cf93c8:     	ldr	x8, [x22, #0x8]
100cf93cc:     	ldr	x8, [x8, #0x30]
100cf93d0:     	mov	x0, x22
100cf93d4:     	blr	x8
100cf93d8:     	ldr	x8, [x21]
100cf93dc:     	subs	x8, x8, #0x1
100cf93e0:     	str	x8, [x21]
100cf93e4:     	b.ne	0x100cf932c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x2f8>
100cf93e8:     	ldr	x8, [x21, #0x8]
100cf93ec:     	ldr	x8, [x8, #0x30]
100cf93f0:     	mov	x0, x21
100cf93f4:     	blr	x8
100cf93f8:     	ldr	x8, [x20]
100cf93fc:     	subs	x8, x8, #0x1
100cf9400:     	str	x8, [x20]
100cf9404:     	b.ne	0x100cf933c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x308>
100cf9408:     	ldr	x8, [x20, #0x8]
100cf940c:     	ldr	x8, [x8, #0x30]
100cf9410:     	mov	x0, x20
100cf9414:     	blr	x8
100cf9418:     	ldr	x8, [x19]
100cf941c:     	subs	x8, x8, #0x1
100cf9420:     	str	x8, [x19]
100cf9424:     	b.ne	0x100cf934c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x318>
100cf9428:     	ldr	x8, [x19, #0x8]
100cf942c:     	ldr	x8, [x8, #0x30]
100cf9430:     	mov	x0, x19
100cf9434:     	blr	x8
100cf9438:     	ldp	x0, x20, [x23, #0x60]
100cf943c:     	ldr	x19, [x23, #0x70]
100cf9440:     	ldr	q0, [sp, #0x30]
100cf9444:     	str	q0, [x23, #0x60]
100cf9448:     	str	x26, [x23, #0x70]
100cf944c:     	cbz	x0, 0x100cf946c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x438>
100cf9450:     	ldr	x8, [x0]
100cf9454:     	subs	x8, x8, #0x1
100cf9458:     	str	x8, [x0]
100cf945c:     	b.ne	0x100cf946c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x438>
100cf9460:     	ldr	x8, [x0, #0x8]
100cf9464:     	ldr	x8, [x8, #0x30]
100cf9468:     	blr	x8
100cf946c:     	cbz	x20, 0x100cf9490 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x45c>
100cf9470:     	ldr	x8, [x20]
100cf9474:     	subs	x8, x8, #0x1
100cf9478:     	str	x8, [x20]
100cf947c:     	b.ne	0x100cf9490 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x45c>
100cf9480:     	ldr	x8, [x20, #0x8]
100cf9484:     	ldr	x8, [x8, #0x30]
100cf9488:     	mov	x0, x20
100cf948c:     	blr	x8
100cf9490:     	mov	x0, #0x0                ; =0
100cf9494:     	cbz	x19, 0x100cf94c0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x48c>
100cf9498:     	ldr	x8, [x19]
100cf949c:     	subs	x8, x8, #0x1
100cf94a0:     	str	x8, [x19]
100cf94a4:     	b.ne	0x100cf94c0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x48c>
100cf94a8:     	ldr	x8, [x19, #0x8]
100cf94ac:     	ldr	x8, [x8, #0x30]
100cf94b0:     	mov	x20, x0
100cf94b4:     	mov	x0, x19
100cf94b8:     	blr	x8
100cf94bc:     	mov	x0, x20
100cf94c0:     	ldp	x29, x30, [sp, #0x90]
100cf94c4:     	ldp	x20, x19, [sp, #0x80]
100cf94c8:     	ldp	x22, x21, [sp, #0x70]
100cf94cc:     	ldp	x24, x23, [sp, #0x60]
100cf94d0:     	ldp	x26, x25, [sp, #0x50]
100cf94d4:     	ldp	x28, x27, [sp, #0x40]
100cf94d8:     	add	sp, sp, #0xa0
100cf94dc:     	ret
100cf94e0:     	ldr	x9, [x8, #0x70]
100cf94e4:     	cbz	x9, 0x100cf94fc <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4c8>
100cf94e8:     	ldr	x9, [x9]
100cf94ec:     	cbz	x9, 0x100cf94fc <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4c8>
100cf94f0:     	mov	x0, x19
100cf94f4:     	blr	x9
100cf94f8:     	b	0x100cf9514 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4e0>
100cf94fc:     	ldr	x8, [x8, #0x68]
100cf9500:     	cbz	x8, 0x100cf951c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4e8>
100cf9504:     	ldr	x8, [x8]
100cf9508:     	cbz	x8, 0x100cf951c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x4e8>
100cf950c:     	mov	x0, x19
100cf9510:     	blr	x8
100cf9514:     	cmp	x0, #0x0
100cf9518:     	b.le	0x100cf966c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x638>
100cf951c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9520:     	ldr	x1, [x1, #0x2c0]
100cf9524:     	mov	x0, x19
100cf9528:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100cf952c:     	cmn	w0, #0x1
100cf9530:     	b.eq	0x100cf9610 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x5dc>
100cf9534:     	cbnz	w0, 0x100cf9618 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x5e4>
100cf9538:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf953c:     	add	x8, x8, #0xf78
100cf9540:     	ldr	x2, [x8, #0x10]
100cf9544:     	mov	x0, x23
100cf9548:     	mov	x1, x19
100cf954c:     	mov	x3, #0x0                ; =0
100cf9550:     	bl	0x100cede28 <_LOOKUP_SUBSCRIPT_CONST>
100cf9554:     	cbz	x0, 0x100cf965c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x628>
100cf9558:     	mov	x27, x0
100cf955c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9560:     	ldr	x2, [x8, #0xc28]
100cf9564:     	mov	x0, x23
100cf9568:     	mov	x1, x22
100cf956c:     	mov	x3, x27
100cf9570:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf9574:     	ldr	x8, [x27]
100cf9578:     	subs	x8, x8, #0x1
100cf957c:     	str	x8, [x27]
100cf9580:     	b.ne	0x100cf959c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x568>
100cf9584:     	ldr	x8, [x27, #0x8]
100cf9588:     	ldr	x8, [x8, #0x30]
100cf958c:     	str	w0, [sp, #0x30]
100cf9590:     	mov	x0, x27
100cf9594:     	blr	x8
100cf9598:     	ldr	w0, [sp, #0x30]
100cf959c:     	cbz	w0, 0x100cf965c <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x628>
100cf95a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf95a4:     	add	x8, x8, #0xf78
100cf95a8:     	ldr	x2, [x8, #0x18]
100cf95ac:     	mov	x0, x23
100cf95b0:     	mov	x1, x19
100cf95b4:     	mov	w3, #0x1                ; =1
100cf95b8:     	bl	0x100cede28 <_LOOKUP_SUBSCRIPT_CONST>
100cf95bc:     	cbz	x0, 0x100cf9608 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x5d4>
100cf95c0:     	mov	x27, x0
100cf95c4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf95c8:     	ldr	x2, [x8, #0xc30]
100cf95cc:     	mov	x0, x23
100cf95d0:     	mov	x1, x22
100cf95d4:     	mov	x3, x27
100cf95d8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf95dc:     	ldr	x8, [x27]
100cf95e0:     	subs	x8, x8, #0x1
100cf95e4:     	str	x8, [x27]
100cf95e8:     	b.ne	0x100cf9604 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x5d0>
100cf95ec:     	ldr	x8, [x27, #0x8]
100cf95f0:     	ldr	x8, [x8, #0x30]
100cf95f4:     	str	w0, [sp, #0x30]
100cf95f8:     	mov	x0, x27
100cf95fc:     	blr	x8
100cf9600:     	ldr	w0, [sp, #0x30]
100cf9604:     	cbnz	w0, 0x100cf9678 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x644>
100cf9608:     	mov	w1, #0xcb               ; =203
100cf960c:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf9610:     	mov	w1, #0xc6               ; =198
100cf9614:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf9618:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf961c:     	ldr	x2, [x8, #0xc28]
100cf9620:     	mov	x0, x23
100cf9624:     	mov	x1, x22
100cf9628:     	mov	x3, x19
100cf962c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf9630:     	cbz	w0, 0x100cf9664 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x630>
100cf9634:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9638:     	ldr	x2, [x8, #0xc30]
100cf963c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9640:     	ldr	x3, [x3, #0x388]
100cf9644:     	mov	x0, x23
100cf9648:     	mov	x1, x22
100cf964c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cf9650:     	tbnz	w0, #0x0, 0x100cf9678 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x644>
100cf9654:     	mov	w1, #0xc8               ; =200
100cf9658:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf965c:     	mov	w1, #0xca               ; =202
100cf9660:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf9664:     	mov	w1, #0xc7               ; =199
100cf9668:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf966c:     	cbz	x0, 0x100cf9678 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x644>
100cf9670:     	mov	w1, #0xc5               ; =197
100cf9674:     	b	0x100cf9208 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x1d4>
100cf9678:     	ldr	x8, [x23, #0x38]
100cf967c:     	ldr	x9, [x8, #0x8]
100cf9680:     	ldp	x23, x9, [x9, #0x28]
100cf9684:     	str	x9, [x8, #0x8]
100cf9688:     	mov	w8, #-0x1               ; =-1
100cf968c:     	str	w8, [x23, #0x40]
100cf9690:     	ldr	x0, [x23, #0x10]
100cf9694:     	cbz	x0, 0x100cf96b8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x684>
100cf9698:     	str	xzr, [x23, #0x10]
100cf969c:     	ldr	x8, [x0]
100cf96a0:     	subs	x8, x8, #0x1
100cf96a4:     	str	x8, [x0]
100cf96a8:     	b.ne	0x100cf96b8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x684>
100cf96ac:     	ldr	x8, [x0, #0x8]
100cf96b0:     	ldr	x8, [x8, #0x30]
100cf96b4:     	blr	x8
100cf96b8:     	ldr	x8, [x23]
100cf96bc:     	subs	x8, x8, #0x1
100cf96c0:     	str	x8, [x23]
100cf96c4:     	b.ne	0x100cf96d8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x6a4>
100cf96c8:     	ldr	x8, [x23, #0x8]
100cf96cc:     	ldr	x8, [x8, #0x30]
100cf96d0:     	mov	x0, x23
100cf96d4:     	blr	x8
100cf96d8:     	str	xzr, [x23, #0x88]
100cf96dc:     	ldr	x8, [x26]
100cf96e0:     	add	x8, x8, #0x1
100cf96e4:     	str	x8, [x26]
100cf96e8:     	ldr	x8, [x24]
100cf96ec:     	subs	x8, x8, #0x1
100cf96f0:     	str	x8, [x24]
100cf96f4:     	b.eq	0x100cf9744 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x710>
100cf96f8:     	ldr	x8, [x22]
100cf96fc:     	subs	x8, x8, #0x1
100cf9700:     	str	x8, [x22]
100cf9704:     	b.eq	0x100cf9764 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x730>
100cf9708:     	ldr	x8, [x21]
100cf970c:     	subs	x8, x8, #0x1
100cf9710:     	str	x8, [x21]
100cf9714:     	b.eq	0x100cf9784 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x750>
100cf9718:     	ldr	x8, [x20]
100cf971c:     	subs	x8, x8, #0x1
100cf9720:     	str	x8, [x20]
100cf9724:     	b.eq	0x100cf97a4 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x770>
100cf9728:     	ldr	x8, [x19]
100cf972c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9730:     	ldr	x0, [x0, #0x388]
100cf9734:     	subs	x8, x8, #0x1
100cf9738:     	str	x8, [x19]
100cf973c:     	b.ne	0x100cf94c0 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x48c>
100cf9740:     	b	0x100cf94a8 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x474>
100cf9744:     	ldr	x8, [x24, #0x8]
100cf9748:     	ldr	x8, [x8, #0x30]
100cf974c:     	mov	x0, x24
100cf9750:     	blr	x8
100cf9754:     	ldr	x8, [x22]
100cf9758:     	subs	x8, x8, #0x1
100cf975c:     	str	x8, [x22]
100cf9760:     	b.ne	0x100cf9708 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x6d4>
100cf9764:     	ldr	x8, [x22, #0x8]
100cf9768:     	ldr	x8, [x8, #0x30]
100cf976c:     	mov	x0, x22
100cf9770:     	blr	x8
100cf9774:     	ldr	x8, [x21]
100cf9778:     	subs	x8, x8, #0x1
100cf977c:     	str	x8, [x21]
100cf9780:     	b.ne	0x100cf9718 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x6e4>
100cf9784:     	ldr	x8, [x21, #0x8]
100cf9788:     	ldr	x8, [x8, #0x30]
100cf978c:     	mov	x0, x21
100cf9790:     	blr	x8
100cf9794:     	ldr	x8, [x20]
100cf9798:     	subs	x8, x8, #0x1
100cf979c:     	str	x8, [x20]
100cf97a0:     	b.ne	0x100cf9728 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x6f4>
100cf97a4:     	ldr	x8, [x20, #0x8]
100cf97a8:     	ldr	x8, [x8, #0x30]
100cf97ac:     	mov	x0, x20
100cf97b0:     	blr	x8
100cf97b4:     	b	0x100cf9728 <_impl_backend$services$outbound_http_transport$$$function__12_cert_verify+0x6f4>

0000000100cf97b8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session>:
100cf97b8:     	sub	sp, sp, #0x150
100cf97bc:     	stp	x28, x27, [sp, #0xf0]
100cf97c0:     	stp	x26, x25, [sp, #0x100]
100cf97c4:     	stp	x24, x23, [sp, #0x110]
100cf97c8:     	stp	x22, x21, [sp, #0x120]
100cf97cc:     	stp	x20, x19, [sp, #0x130]
100cf97d0:     	stp	x29, x30, [sp, #0x140]
100cf97d4:     	add	x29, sp, #0x140
100cf97d8:     	mov	x19, x0
100cf97dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf97e0:     	ldr	x8, [x8, #0x10]
100cf97e4:     	ldr	x8, [x8]
100cf97e8:     	stur	x8, [x29, #-0x60]
100cf97ec:     	stp	xzr, xzr, [sp, #0x80]
100cf97f0:     	str	xzr, [sp, #0x90]
100cf97f4:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf97f8:     	ldr	x20, [x28, #0x888]
100cf97fc:     	cbz	x20, 0x100cf983c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x84>
100cf9800:     	ldr	x8, [x20]
100cf9804:     	cmp	x8, #0x2
100cf9808:     	b.lt	0x100cf9818 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x60>
100cf980c:     	sub	x8, x8, #0x1
100cf9810:     	str	x8, [x20]
100cf9814:     	b	0x100cf983c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x84>
100cf9818:     	ldr	x9, [x20, #0x10]
100cf981c:     	cbz	x9, 0x100cf9864 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xac>
100cf9820:     	subs	x8, x8, #0x1
100cf9824:     	str	x8, [x20]
100cf9828:     	b.ne	0x100cf983c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x84>
100cf982c:     	ldr	x8, [x20, #0x8]
100cf9830:     	ldr	x8, [x8, #0x30]
100cf9834:     	mov	x0, x20
100cf9838:     	blr	x8
100cf983c:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9840:     	add	x21, x21, #0x748
100cf9844:     	ldr	x1, [x21]
100cf9848:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf984c:     	ldr	x2, [x8, #0xd10]
100cf9850:     	mov	x0, x19
100cf9854:     	mov	w3, #0x8                ; =8
100cf9858:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cf985c:     	mov	x20, x0
100cf9860:     	str	x0, [x21, #0x140]
100cf9864:     	ldr	x9, [x19, #0x38]
100cf9868:     	add	x10, x20, #0x58
100cf986c:     	ldr	x8, [x9, #0x8]
100cf9870:     	str	x8, [x20, #0x88]
100cf9874:     	str	x10, [x9, #0x8]
100cf9878:     	cbz	x8, 0x100cf98c4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x10c>
100cf987c:     	ldrb	w9, [x8, #0x45]
100cf9880:     	cmp	w9, #0x1
100cf9884:     	b.eq	0x100cf98a4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xec>
100cf9888:     	ldr	x9, [x8, #0x38]
100cf988c:     	ldr	x10, [x8, #0x20]
100cf9890:     	ldrsw	x11, [x10, #0xa8]
100cf9894:     	add	x10, x10, x11, lsl #1
100cf9898:     	add	x10, x10, #0xb8
100cf989c:     	cmp	x9, x10
100cf98a0:     	b.lo	0x100cf98c4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x10c>
100cf98a4:     	ldr	x9, [x20, #0x80]
100cf98a8:     	cbz	x9, 0x100cf98c4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x10c>
100cf98ac:     	ldr	x8, [x8, #0x28]
100cf98b0:     	str	x8, [x9, #0x10]
100cf98b4:     	cbz	x8, 0x100cf98c4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x10c>
100cf98b8:     	ldr	x9, [x8]
100cf98bc:     	add	x9, x9, #0x1
100cf98c0:     	str	x9, [x8]
100cf98c4:     	str	wzr, [x20, #0x40]
100cf98c8:     	ldr	x8, [x20]
100cf98cc:     	add	x8, x8, #0x1
100cf98d0:     	str	x8, [x20]
100cf98d4:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cf98d8:     	cbz	x0, 0x100cfa2e0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xb28>
100cf98dc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf98e0:     	ldr	x25, [x25, #0x388]
100cf98e4:     	cmp	x0, x25
100cf98e8:     	b.eq	0x100cf997c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x1c4>
100cf98ec:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cf98f0:     	cbz	x0, 0x100cfa300 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xb48>
100cf98f4:     	cmp	x0, x25
100cf98f8:     	b.eq	0x100cf99b8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x200>
100cf98fc:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cf9900:     	cbz	x0, 0x100cfa320 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xb68>
100cf9904:     	mov	x21, #0x0               ; =0
100cf9908:     	ldr	x8, [x0]
100cf990c:     	add	x8, x8, #0x1
100cf9910:     	str	x8, [x0]
100cf9914:     	ldr	x8, [x19, #0x38]
100cf9918:     	ldr	x9, [x8, #0x8]
100cf991c:     	ldp	x19, x9, [x9, #0x28]
100cf9920:     	str	x9, [x8, #0x8]
100cf9924:     	mov	w8, #-0x1               ; =-1
100cf9928:     	str	w8, [x19, #0x40]
100cf992c:     	ldr	x8, [x19, #0x10]
100cf9930:     	cbz	x8, 0x100cf9948 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x190>
100cf9934:     	str	xzr, [x19, #0x10]
100cf9938:     	ldr	x9, [x8]
100cf993c:     	subs	x9, x9, #0x1
100cf9940:     	str	x9, [x8]
100cf9944:     	b.eq	0x100cf9ac0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x308>
100cf9948:     	ldr	x8, [x19]
100cf994c:     	subs	x8, x8, #0x1
100cf9950:     	str	x8, [x19]
100cf9954:     	b.ne	0x100cf9970 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x1b8>
100cf9958:     	ldr	x8, [x19, #0x8]
100cf995c:     	ldr	x8, [x8, #0x30]
100cf9960:     	mov	x20, x0
100cf9964:     	mov	x0, x19
100cf9968:     	blr	x8
100cf996c:     	mov	x0, x20
100cf9970:     	str	xzr, [x19, #0x88]
100cf9974:     	cbnz	x21, 0x100cf9d80 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5c8>
100cf9978:     	b	0x100cf9da8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5f0>
100cf997c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9980:     	ldr	x2, [x8, #0xc38]
100cf9984:     	mov	w25, #0xd1              ; =209
100cf9988:     	str	w25, [x20, #0x28]
100cf998c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9990:     	ldr	x8, [x8, #0x110]
100cf9994:     	ldr	x1, [x8]
100cf9998:     	mov	x0, x19
100cf999c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cf99a0:     	str	x0, [sp, #0x80]
100cf99a4:     	add	x1, sp, #0x80
100cf99a8:     	mov	x0, x19
100cf99ac:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cf99b0:     	mov	x21, #0x0               ; =0
100cf99b4:     	b	0x100cf9bc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x408>
100cf99b8:     	bl	0x100cf4a04 <_module_var_accessor_backend$services$outbound_http_transport$_TLS_STATE_LOCK>
100cf99bc:     	cbz	x0, 0x100cfa340 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xb88>
100cf99c0:     	mov	x22, x0
100cf99c4:     	ldr	x8, [x0]
100cf99c8:     	add	x8, x8, #0x1
100cf99cc:     	str	x8, [x0]
100cf99d0:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cf99d4:     	add	x23, x23, #0xf78
100cf99d8:     	ldr	x2, [x23, #0xb0]
100cf99dc:     	mov	x0, x19
100cf99e0:     	mov	x1, x22
100cf99e4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cf99e8:     	mov	x21, x0
100cf99ec:     	cbz	x0, 0x100cf9aec <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x334>
100cf99f0:     	mov	w8, #0xd4               ; =212
100cf99f4:     	str	w8, [x20, #0x28]
100cf99f8:     	mov	x0, x19
100cf99fc:     	mov	x1, x21
100cf9a00:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf9a04:     	mov	x24, x0
100cf9a08:     	ldr	x8, [x21]
100cf9a0c:     	subs	x8, x8, #0x1
100cf9a10:     	str	x8, [x21]
100cf9a14:     	b.eq	0x100cf9af8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x340>
100cf9a18:     	cbz	x24, 0x100cf9b0c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x354>
100cf9a1c:     	ldr	x2, [x23, #0xb8]
100cf9a20:     	mov	x0, x19
100cf9a24:     	mov	x1, x22
100cf9a28:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cf9a2c:     	mov	x23, x0
100cf9a30:     	cbz	x0, 0x100cf9b10 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x358>
100cf9a34:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cf9a38:     	cbz	x0, 0x100cfa35c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xba4>
100cf9a3c:     	cmp	x0, x25
100cf9a40:     	b.eq	0x100cf9e00 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x648>
100cf9a44:     	mov	x21, #0x0               ; =0
100cf9a48:     	mov	w8, #0xd4               ; =212
100cf9a4c:     	str	w8, [x20, #0x28]
100cf9a50:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9a54:     	ldr	x2, [x8, #0xb28]
100cf9a58:     	mov	x0, x19
100cf9a5c:     	mov	x1, x23
100cf9a60:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cf9a64:     	cbz	x0, 0x100cf9b14 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x35c>
100cf9a68:     	ldr	x8, [x0]
100cf9a6c:     	subs	x8, x8, #0x1
100cf9a70:     	str	x8, [x0]
100cf9a74:     	b.ne	0x100cf9a84 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x2cc>
100cf9a78:     	ldr	x8, [x0, #0x8]
100cf9a7c:     	ldr	x8, [x8, #0x30]
100cf9a80:     	blr	x8
100cf9a84:     	ldr	x8, [x22]
100cf9a88:     	subs	x8, x8, #0x1
100cf9a8c:     	str	x8, [x22]
100cf9a90:     	b.eq	0x100cf9f54 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x79c>
100cf9a94:     	ldr	x8, [x24]
100cf9a98:     	subs	x8, x8, #0x1
100cf9a9c:     	str	x8, [x24]
100cf9aa0:     	b.eq	0x100cf9f74 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x7bc>
100cf9aa4:     	ldr	x8, [x23]
100cf9aa8:     	subs	x8, x8, #0x1
100cf9aac:     	str	x8, [x23]
100cf9ab0:     	b.eq	0x100cf9f94 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x7dc>
100cf9ab4:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cf9ab8:     	cbnz	x0, 0x100cf9908 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x150>
100cf9abc:     	b	0x100cf9fac <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x7f4>
100cf9ac0:     	ldr	x9, [x8, #0x8]
100cf9ac4:     	ldr	x9, [x9, #0x30]
100cf9ac8:     	mov	x20, x0
100cf9acc:     	mov	x0, x8
100cf9ad0:     	blr	x9
100cf9ad4:     	mov	x0, x20
100cf9ad8:     	ldr	x8, [x19]
100cf9adc:     	subs	x8, x8, #0x1
100cf9ae0:     	str	x8, [x19]
100cf9ae4:     	b.ne	0x100cf9970 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x1b8>
100cf9ae8:     	b	0x100cf9958 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x1a0>
100cf9aec:     	mov	x23, #0x0               ; =0
100cf9af0:     	mov	x24, #0x0               ; =0
100cf9af4:     	b	0x100cf9b14 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x35c>
100cf9af8:     	ldr	x8, [x21, #0x8]
100cf9afc:     	ldr	x8, [x8, #0x30]
100cf9b00:     	mov	x0, x21
100cf9b04:     	blr	x8
100cf9b08:     	cbnz	x24, 0x100cf9a1c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x264>
100cf9b0c:     	mov	x23, #0x0               ; =0
100cf9b10:     	mov	x21, #0x0               ; =0
100cf9b14:     	ldr	q0, [x19, #0x60]
100cf9b18:     	str	q0, [sp, #0x80]
100cf9b1c:     	ldr	x8, [x19, #0x70]
100cf9b20:     	str	x8, [sp, #0x90]
100cf9b24:     	stp	xzr, xzr, [x19, #0x68]
100cf9b28:     	str	xzr, [x19, #0x60]
100cf9b2c:     	mov	w25, #0xd4              ; =212
100cf9b30:     	ldr	q0, [sp, #0x80]
100cf9b34:     	str	q0, [sp, #0x40]
100cf9b38:     	ldr	x8, [sp, #0x90]
100cf9b3c:     	str	x8, [sp, #0x50]
100cf9b40:     	stp	xzr, xzr, [sp, #0x88]
100cf9b44:     	str	xzr, [sp, #0x80]
100cf9b48:     	ldr	x8, [x22]
100cf9b4c:     	subs	x8, x8, #0x1
100cf9b50:     	str	x8, [x22]
100cf9b54:     	b.ne	0x100cf9b68 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3b0>
100cf9b58:     	ldr	x8, [x22, #0x8]
100cf9b5c:     	ldr	x8, [x8, #0x30]
100cf9b60:     	mov	x0, x22
100cf9b64:     	blr	x8
100cf9b68:     	cbz	x24, 0x100cf9b8c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3d4>
100cf9b6c:     	ldr	x8, [x24]
100cf9b70:     	subs	x8, x8, #0x1
100cf9b74:     	str	x8, [x24]
100cf9b78:     	b.ne	0x100cf9b8c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3d4>
100cf9b7c:     	ldr	x8, [x24, #0x8]
100cf9b80:     	ldr	x8, [x8, #0x30]
100cf9b84:     	mov	x0, x24
100cf9b88:     	blr	x8
100cf9b8c:     	cbz	x23, 0x100cf9bb0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3f8>
100cf9b90:     	ldr	x8, [x23]
100cf9b94:     	subs	x8, x8, #0x1
100cf9b98:     	str	x8, [x23]
100cf9b9c:     	b.ne	0x100cf9bb0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3f8>
100cf9ba0:     	ldr	x8, [x23, #0x8]
100cf9ba4:     	ldr	x8, [x8, #0x30]
100cf9ba8:     	mov	x0, x23
100cf9bac:     	blr	x8
100cf9bb0:     	ldr	q0, [sp, #0x40]
100cf9bb4:     	str	q0, [sp, #0x80]
100cf9bb8:     	ldr	x8, [sp, #0x50]
100cf9bbc:     	str	x8, [sp, #0x90]
100cf9bc0:     	ldr	x22, [sp, #0x90]
100cf9bc4:     	cbz	x22, 0x100cf9bfc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x444>
100cf9bc8:     	ldr	x8, [x22, #0x18]
100cf9bcc:     	cmp	x8, x20
100cf9bd0:     	b.eq	0x100cf9c3c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x484>
100cf9bd4:     	mov	x0, x20
100cf9bd8:     	mov	x1, x25
100cf9bdc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf9be0:     	str	x22, [x0, #0x10]
100cf9be4:     	ldr	x8, [x22]
100cf9be8:     	add	x8, x8, #0x1
100cf9bec:     	str	x8, [x22]
100cf9bf0:     	ldr	x8, [sp, #0x90]
100cf9bf4:     	cbnz	x8, 0x100cf9c10 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x458>
100cf9bf8:     	b	0x100cf9c38 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x480>
100cf9bfc:     	mov	x0, x20
100cf9c00:     	mov	x1, x25
100cf9c04:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cf9c08:     	ldr	x8, [sp, #0x90]
100cf9c0c:     	cbz	x8, 0x100cf9c38 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x480>
100cf9c10:     	ldr	x9, [x8]
100cf9c14:     	subs	x9, x9, #0x1
100cf9c18:     	str	x9, [x8]
100cf9c1c:     	b.ne	0x100cf9c38 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x480>
100cf9c20:     	ldr	x9, [x8, #0x8]
100cf9c24:     	ldr	x9, [x9, #0x30]
100cf9c28:     	mov	x22, x0
100cf9c2c:     	mov	x0, x8
100cf9c30:     	blr	x9
100cf9c34:     	mov	x0, x22
100cf9c38:     	str	x0, [sp, #0x90]
100cf9c3c:     	str	x21, [sp]
100cf9c40:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cf9c44:     	add	x1, x1, #0xb26
100cf9c48:     	mov	x0, x20
100cf9c4c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cf9c50:     	ldr	x0, [x28, #0x888]
100cf9c54:     	cmp	x20, x0
100cf9c58:     	b.ne	0x100cf9c7c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x4c4>
100cf9c5c:     	ldr	x8, [x0]
100cf9c60:     	subs	x8, x8, #0x1
100cf9c64:     	str	x8, [x0]
100cf9c68:     	b.ne	0x100cf9c78 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x4c0>
100cf9c6c:     	ldr	x8, [x0, #0x8]
100cf9c70:     	ldr	x8, [x8, #0x30]
100cf9c74:     	blr	x8
100cf9c78:     	str	xzr, [x28, #0x888]
100cf9c7c:     	ldr	x8, [x19, #0x38]
100cf9c80:     	ldr	x9, [x8, #0x8]
100cf9c84:     	ldp	x20, x9, [x9, #0x28]
100cf9c88:     	str	x9, [x8, #0x8]
100cf9c8c:     	mov	w8, #-0x1               ; =-1
100cf9c90:     	str	w8, [x20, #0x40]
100cf9c94:     	ldr	x0, [x20, #0x10]
100cf9c98:     	cbz	x0, 0x100cf9cb0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x4f8>
100cf9c9c:     	str	xzr, [x20, #0x10]
100cf9ca0:     	ldr	x8, [x0]
100cf9ca4:     	subs	x8, x8, #0x1
100cf9ca8:     	str	x8, [x0]
100cf9cac:     	b.eq	0x100cf9de0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x628>
100cf9cb0:     	ldr	x8, [x20]
100cf9cb4:     	subs	x8, x8, #0x1
100cf9cb8:     	str	x8, [x20]
100cf9cbc:     	b.ne	0x100cf9cd0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x518>
100cf9cc0:     	ldr	x8, [x20, #0x8]
100cf9cc4:     	ldr	x8, [x8, #0x30]
100cf9cc8:     	mov	x0, x20
100cf9ccc:     	blr	x8
100cf9cd0:     	str	xzr, [x20, #0x88]
100cf9cd4:     	ldr	q0, [sp, #0x80]
100cf9cd8:     	str	q0, [sp, #0x20]
100cf9cdc:     	ldr	x8, [sp, #0x90]
100cf9ce0:     	str	x8, [sp, #0x30]
100cf9ce4:     	stp	xzr, xzr, [sp, #0x80]
100cf9ce8:     	str	xzr, [sp, #0x90]
100cf9cec:     	cbz	x21, 0x100cf9d10 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x558>
100cf9cf0:     	ldr	x8, [x21]
100cf9cf4:     	subs	x8, x8, #0x1
100cf9cf8:     	str	x8, [x21]
100cf9cfc:     	b.ne	0x100cf9d10 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x558>
100cf9d00:     	ldr	x8, [x21, #0x8]
100cf9d04:     	ldr	x8, [x8, #0x30]
100cf9d08:     	mov	x0, x21
100cf9d0c:     	blr	x8
100cf9d10:     	ldr	q0, [sp, #0x20]
100cf9d14:     	str	q0, [sp, #0x80]
100cf9d18:     	ldr	x8, [sp, #0x30]
100cf9d1c:     	str	x8, [sp, #0x90]
100cf9d20:     	ldp	x0, x20, [x19, #0x60]
100cf9d24:     	ldr	x21, [x19, #0x70]
100cf9d28:     	ldr	q0, [sp, #0x80]
100cf9d2c:     	str	q0, [x19, #0x60]
100cf9d30:     	str	x8, [x19, #0x70]
100cf9d34:     	cbz	x0, 0x100cf9d54 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x59c>
100cf9d38:     	ldr	x8, [x0]
100cf9d3c:     	subs	x8, x8, #0x1
100cf9d40:     	str	x8, [x0]
100cf9d44:     	b.ne	0x100cf9d54 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x59c>
100cf9d48:     	ldr	x8, [x0, #0x8]
100cf9d4c:     	ldr	x8, [x8, #0x30]
100cf9d50:     	blr	x8
100cf9d54:     	cbz	x20, 0x100cf9d78 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5c0>
100cf9d58:     	ldr	x8, [x20]
100cf9d5c:     	subs	x8, x8, #0x1
100cf9d60:     	str	x8, [x20]
100cf9d64:     	b.ne	0x100cf9d78 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5c0>
100cf9d68:     	ldr	x8, [x20, #0x8]
100cf9d6c:     	ldr	x8, [x8, #0x30]
100cf9d70:     	mov	x0, x20
100cf9d74:     	blr	x8
100cf9d78:     	mov	x0, #0x0                ; =0
100cf9d7c:     	cbz	x21, 0x100cf9da8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5f0>
100cf9d80:     	ldr	x8, [x21]
100cf9d84:     	subs	x8, x8, #0x1
100cf9d88:     	str	x8, [x21]
100cf9d8c:     	b.ne	0x100cf9da8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x5f0>
100cf9d90:     	ldr	x8, [x21, #0x8]
100cf9d94:     	ldr	x8, [x8, #0x30]
100cf9d98:     	mov	x19, x0
100cf9d9c:     	mov	x0, x21
100cf9da0:     	blr	x8
100cf9da4:     	mov	x0, x19
100cf9da8:     	ldur	x8, [x29, #-0x60]
100cf9dac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cf9db0:     	ldr	x9, [x9, #0x10]
100cf9db4:     	ldr	x9, [x9]
100cf9db8:     	cmp	x9, x8
100cf9dbc:     	b.ne	0x100cfa3e8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xc30>
100cf9dc0:     	ldp	x29, x30, [sp, #0x140]
100cf9dc4:     	ldp	x20, x19, [sp, #0x130]
100cf9dc8:     	ldp	x22, x21, [sp, #0x120]
100cf9dcc:     	ldp	x24, x23, [sp, #0x110]
100cf9dd0:     	ldp	x26, x25, [sp, #0x100]
100cf9dd4:     	ldp	x28, x27, [sp, #0xf0]
100cf9dd8:     	add	sp, sp, #0x150
100cf9ddc:     	ret
100cf9de0:     	ldr	x8, [x0, #0x8]
100cf9de4:     	ldr	x8, [x8, #0x30]
100cf9de8:     	blr	x8
100cf9dec:     	ldr	x8, [x20]
100cf9df0:     	subs	x8, x8, #0x1
100cf9df4:     	str	x8, [x20]
100cf9df8:     	b.ne	0x100cf9cd0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x518>
100cf9dfc:     	b	0x100cf9cc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x508>
100cf9e00:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cf9e04:     	cbz	x0, 0x100cfa37c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xbc4>
100cf9e08:     	mov	x1, x0
100cf9e0c:     	mov	w8, #0xd6               ; =214
100cf9e10:     	str	w8, [x20, #0x28]
100cf9e14:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9e18:     	ldr	x2, [x8, #0xc48]
100cf9e1c:     	mov	x0, x19
100cf9e20:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100cf9e24:     	mov	x21, x0
100cf9e28:     	cbz	x0, 0x100cf9fc8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x810>
100cf9e2c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9e30:     	ldr	x2, [x8, #0xc50]
100cf9e34:     	mov	x0, x19
100cf9e38:     	mov	x1, x21
100cf9e3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cf9e40:     	cbz	x0, 0x100cfa06c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8b4>
100cf9e44:     	str	x0, [sp, #0x18]
100cf9e48:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9e4c:     	ldr	x27, [x8, #0xc58]
100cf9e50:     	bl	0x100cfa510 <_module_var_accessor_backend$services$outbound_http_transport$_SharedTlsHttpAdapter>
100cf9e54:     	cbz	x0, 0x100cfa3ac <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xbf4>
100cf9e58:     	mov	x26, x0
100cf9e5c:     	str	x27, [sp, #0x10]
100cf9e60:     	bl	0x100cf56fc <_module_var_accessor_backend$services$outbound_http_transport$get_outbound_ssl_context>
100cf9e64:     	cbz	x0, 0x100cfa3b8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xc00>
100cf9e68:     	mov	x1, x0
100cf9e6c:     	mov	w8, #0xd9               ; =217
100cf9e70:     	str	w8, [x20, #0x28]
100cf9e74:     	mov	x0, x19
100cf9e78:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cf9e7c:     	cbz	x0, 0x100cf9fe8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x830>
100cf9e80:     	mov	x27, x0
100cf9e84:     	mov	w8, #0xd9               ; =217
100cf9e88:     	str	w8, [x20, #0x28]
100cf9e8c:     	stur	x0, [x29, #-0x80]
100cf9e90:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9e94:     	ldr	x3, [x8, #0xc68]
100cf9e98:     	sub	x2, x29, #0x80
100cf9e9c:     	mov	x0, x19
100cf9ea0:     	mov	x1, x26
100cf9ea4:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100cf9ea8:     	mov	x26, x0
100cf9eac:     	ldr	x8, [x27]
100cf9eb0:     	subs	x8, x8, #0x1
100cf9eb4:     	str	x8, [x27]
100cf9eb8:     	b.ne	0x100cf9ecc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x714>
100cf9ebc:     	ldr	x8, [x27, #0x8]
100cf9ec0:     	ldr	x8, [x8, #0x30]
100cf9ec4:     	mov	x0, x27
100cf9ec8:     	blr	x8
100cf9ecc:     	cbz	x26, 0x100cf9fe8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x830>
100cf9ed0:     	mov	w8, #0xd7               ; =215
100cf9ed4:     	str	w8, [x20, #0x28]
100cf9ed8:     	ldp	x8, x27, [sp, #0x10]
100cf9edc:     	stp	x8, x26, [x29, #-0x80]
100cf9ee0:     	sub	x2, x29, #0x80
100cf9ee4:     	mov	x0, x19
100cf9ee8:     	mov	x1, x27
100cf9eec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100cf9ef0:     	mov	x9, x0
100cf9ef4:     	ldr	x8, [x27]
100cf9ef8:     	subs	x8, x8, #0x1
100cf9efc:     	str	x8, [x27]
100cf9f00:     	b.eq	0x100cfa028 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x870>
100cf9f04:     	ldr	x8, [x26]
100cf9f08:     	subs	x8, x8, #0x1
100cf9f0c:     	str	x8, [x26]
100cf9f10:     	b.eq	0x100cfa050 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x898>
100cf9f14:     	cbz	x9, 0x100cfa06c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8b4>
100cf9f18:     	ldr	x8, [x9]
100cf9f1c:     	subs	x8, x8, #0x1
100cf9f20:     	str	x8, [x9]
100cf9f24:     	b.ne	0x100cf9f38 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x780>
100cf9f28:     	ldr	x8, [x9, #0x8]
100cf9f2c:     	ldr	x8, [x8, #0x30]
100cf9f30:     	mov	x0, x9
100cf9f34:     	blr	x8
100cf9f38:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cf9f3c:     	ldr	x0, [x8, #0xd18]
100cf9f40:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9f44:     	ldr	x1, [x8, #0xc40]
100cf9f48:     	mov	x2, x21
100cf9f4c:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cf9f50:     	b	0x100cf9a48 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x290>
100cf9f54:     	ldr	x8, [x22, #0x8]
100cf9f58:     	ldr	x8, [x8, #0x30]
100cf9f5c:     	mov	x0, x22
100cf9f60:     	blr	x8
100cf9f64:     	ldr	x8, [x24]
100cf9f68:     	subs	x8, x8, #0x1
100cf9f6c:     	str	x8, [x24]
100cf9f70:     	b.ne	0x100cf9aa4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x2ec>
100cf9f74:     	ldr	x8, [x24, #0x8]
100cf9f78:     	ldr	x8, [x8, #0x30]
100cf9f7c:     	mov	x0, x24
100cf9f80:     	blr	x8
100cf9f84:     	ldr	x8, [x23]
100cf9f88:     	subs	x8, x8, #0x1
100cf9f8c:     	str	x8, [x23]
100cf9f90:     	b.ne	0x100cf9ab4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x2fc>
100cf9f94:     	ldr	x8, [x23, #0x8]
100cf9f98:     	ldr	x8, [x8, #0x30]
100cf9f9c:     	mov	x0, x23
100cf9fa0:     	blr	x8
100cf9fa4:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cf9fa8:     	cbnz	x0, 0x100cf9908 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x150>
100cf9fac:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cf9fb0:     	ldr	x2, [x8, #0xc40]
100cf9fb4:     	add	x1, sp, #0x80
100cf9fb8:     	mov	x0, x19
100cf9fbc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cf9fc0:     	mov	w25, #0xdc              ; =220
100cf9fc4:     	b	0x100cf9bc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x408>
100cf9fc8:     	ldr	q0, [x19, #0x60]
100cf9fcc:     	str	q0, [sp, #0x80]
100cf9fd0:     	ldr	x8, [x19, #0x70]
100cf9fd4:     	str	x8, [sp, #0x90]
100cf9fd8:     	stp	xzr, xzr, [x19, #0x68]
100cf9fdc:     	str	xzr, [x19, #0x60]
100cf9fe0:     	mov	w1, #0xd6               ; =214
100cf9fe4:     	b	0x100cfa088 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8d0>
100cf9fe8:     	ldr	q0, [x19, #0x60]
100cf9fec:     	str	q0, [sp, #0x80]
100cf9ff0:     	ldr	x8, [x19, #0x70]
100cf9ff4:     	str	x8, [sp, #0x90]
100cf9ff8:     	stp	xzr, xzr, [x19, #0x68]
100cf9ffc:     	str	xzr, [x19, #0x60]
100cfa000:     	ldr	x0, [sp, #0x18]
100cfa004:     	ldr	x8, [x0]
100cfa008:     	subs	x8, x8, #0x1
100cfa00c:     	str	x8, [x0]
100cfa010:     	b.ne	0x100cfa020 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x868>
100cfa014:     	ldr	x8, [x0, #0x8]
100cfa018:     	ldr	x8, [x8, #0x30]
100cfa01c:     	blr	x8
100cfa020:     	mov	w1, #0xd9               ; =217
100cfa024:     	b	0x100cfa088 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8d0>
100cfa028:     	ldr	x8, [x27, #0x8]
100cfa02c:     	ldr	x8, [x8, #0x30]
100cfa030:     	mov	x0, x27
100cfa034:     	mov	x27, x9
100cfa038:     	blr	x8
100cfa03c:     	mov	x9, x27
100cfa040:     	ldr	x8, [x26]
100cfa044:     	subs	x8, x8, #0x1
100cfa048:     	str	x8, [x26]
100cfa04c:     	b.ne	0x100cf9f14 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x75c>
100cfa050:     	ldr	x8, [x26, #0x8]
100cfa054:     	ldr	x8, [x8, #0x30]
100cfa058:     	mov	x0, x26
100cfa05c:     	mov	x26, x9
100cfa060:     	blr	x8
100cfa064:     	mov	x9, x26
100cfa068:     	cbnz	x26, 0x100cf9f18 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x760>
100cfa06c:     	ldr	q0, [x19, #0x60]
100cfa070:     	str	q0, [sp, #0x80]
100cfa074:     	ldr	x8, [x19, #0x70]
100cfa078:     	str	x8, [sp, #0x90]
100cfa07c:     	stp	xzr, xzr, [x19, #0x68]
100cfa080:     	str	xzr, [x19, #0x60]
100cfa084:     	mov	w1, #0xd7               ; =215
100cfa088:     	ldr	q0, [sp, #0x80]
100cfa08c:     	stur	q0, [x29, #-0x80]
100cfa090:     	ldr	x8, [sp, #0x90]
100cfa094:     	stur	x8, [x29, #-0x70]
100cfa098:     	stp	xzr, xzr, [sp, #0x88]
100cfa09c:     	str	xzr, [sp, #0x80]
100cfa0a0:     	ldr	x27, [x19, #0x140]
100cfa0a4:     	cbz	x27, 0x100cfa0b4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8fc>
100cfa0a8:     	ldr	x8, [x27]
100cfa0ac:     	add	x8, x8, #0x1
100cfa0b0:     	str	x8, [x27]
100cfa0b4:     	ldur	x26, [x29, #-0x70]
100cfa0b8:     	mov	x0, x20
100cfa0bc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfa0c0:     	cbz	x26, 0x100cfa0d4 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x91c>
100cfa0c4:     	str	x26, [x0, #0x10]
100cfa0c8:     	ldr	x8, [x26]
100cfa0cc:     	add	x8, x8, #0x1
100cfa0d0:     	str	x8, [x26]
100cfa0d4:     	ldur	x8, [x29, #-0x70]
100cfa0d8:     	cbz	x8, 0x100cfa104 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x94c>
100cfa0dc:     	ldr	x9, [x8]
100cfa0e0:     	subs	x9, x9, #0x1
100cfa0e4:     	str	x9, [x8]
100cfa0e8:     	b.ne	0x100cfa104 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x94c>
100cfa0ec:     	ldr	x9, [x8, #0x8]
100cfa0f0:     	ldr	x9, [x9, #0x30]
100cfa0f4:     	mov	x26, x0
100cfa0f8:     	mov	x0, x8
100cfa0fc:     	blr	x9
100cfa100:     	mov	x0, x26
100cfa104:     	stur	x0, [x29, #-0x70]
100cfa108:     	sub	x1, x29, #0x80
100cfa10c:     	mov	x0, x19
100cfa110:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cfa114:     	ldr	x8, [x19, #0x140]
100cfa118:     	ldr	x1, [x8, #0x8]
100cfa11c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfa120:     	ldr	x8, [x8, #0xc0]
100cfa124:     	ldr	x2, [x8]
100cfa128:     	mov	x0, x19
100cfa12c:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cfa130:     	mov	x26, x0
100cfa134:     	cbz	w0, 0x100cfa1cc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa14>
100cfa138:     	ldr	x8, [x19, #0x140]
100cfa13c:     	ldr	x9, [x8, #0x8]
100cfa140:     	ldr	x10, [x8, #0x28]
100cfa144:     	cmp	x10, #0x0
100cfa148:     	csel	x10, x25, x10, eq
100cfa14c:     	mov	w11, #0xd4              ; =212
100cfa150:     	str	w11, [x20, #0x28]
100cfa154:     	stp	x9, x8, [sp, #0xa0]
100cfa158:     	str	x10, [sp, #0xb0]
100cfa15c:     	add	x2, sp, #0xa0
100cfa160:     	mov	x0, x19
100cfa164:     	mov	x1, x23
100cfa168:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100cfa16c:     	cbz	x0, 0x100cfa1ac <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x9f4>
100cfa170:     	mov	x25, x0
100cfa174:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cfa178:     	ldr	x8, [x25]
100cfa17c:     	subs	x8, x8, #0x1
100cfa180:     	str	x8, [x25]
100cfa184:     	b.ne	0x100cfa1a0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x9e8>
100cfa188:     	ldr	x8, [x25, #0x8]
100cfa18c:     	ldr	x8, [x8, #0x30]
100cfa190:     	str	w0, [sp, #0x18]
100cfa194:     	mov	x0, x25
100cfa198:     	blr	x8
100cfa19c:     	ldr	w0, [sp, #0x18]
100cfa1a0:     	cbz	w0, 0x100cfa1cc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa14>
100cfa1a4:     	cmn	w0, #0x1
100cfa1a8:     	b.ne	0x100cfa2ac <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xaf4>
100cfa1ac:     	ldr	q0, [x19, #0x60]
100cfa1b0:     	str	q0, [sp, #0x80]
100cfa1b4:     	ldr	x8, [x19, #0x70]
100cfa1b8:     	str	x8, [sp, #0x90]
100cfa1bc:     	stp	xzr, xzr, [x19, #0x68]
100cfa1c0:     	str	xzr, [x19, #0x60]
100cfa1c4:     	mov	w25, #0xd4              ; =212
100cfa1c8:     	b	0x100cfa1fc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa44>
100cfa1cc:     	add	x1, sp, #0x80
100cfa1d0:     	mov	x0, x19
100cfa1d4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cfa1d8:     	tbz	w0, #0x0, 0x100cfa39c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xbe4>
100cfa1dc:     	mov	w25, #0x0               ; =0
100cfa1e0:     	ldr	x8, [sp, #0x90]
100cfa1e4:     	cbz	x8, 0x100cfa1fc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa44>
100cfa1e8:     	ldr	x9, [x8, #0x18]
100cfa1ec:     	cmp	x9, x20
100cfa1f0:     	b.ne	0x100cfa1fc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa44>
100cfa1f4:     	ldr	w8, [x8, #0x24]
100cfa1f8:     	str	w8, [x20, #0x28]
100cfa1fc:     	ldr	q0, [sp, #0x80]
100cfa200:     	str	q0, [sp, #0xa0]
100cfa204:     	ldr	x8, [sp, #0x90]
100cfa208:     	str	x8, [sp, #0xb0]
100cfa20c:     	stp	xzr, xzr, [sp, #0x88]
100cfa210:     	str	xzr, [sp, #0x80]
100cfa214:     	ldr	x0, [x19, #0x140]
100cfa218:     	str	x27, [x19, #0x140]
100cfa21c:     	cbz	x0, 0x100cfa23c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa84>
100cfa220:     	ldr	x8, [x0]
100cfa224:     	subs	x8, x8, #0x1
100cfa228:     	str	x8, [x0]
100cfa22c:     	b.ne	0x100cfa23c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa84>
100cfa230:     	ldr	x8, [x0, #0x8]
100cfa234:     	ldr	x8, [x8, #0x30]
100cfa238:     	blr	x8
100cfa23c:     	ldr	q0, [sp, #0xa0]
100cfa240:     	str	q0, [sp, #0x60]
100cfa244:     	ldr	x8, [sp, #0xb0]
100cfa248:     	str	x8, [sp, #0x70]
100cfa24c:     	stp	xzr, xzr, [sp, #0x88]
100cfa250:     	str	xzr, [sp, #0x80]
100cfa254:     	cbz	w26, 0x100cfa26c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xab4>
100cfa258:     	ldr	q0, [sp, #0xa0]
100cfa25c:     	str	q0, [sp, #0x80]
100cfa260:     	ldr	x8, [sp, #0xb0]
100cfa264:     	str	x8, [sp, #0x90]
100cfa268:     	b	0x100cf9b30 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x378>
100cfa26c:     	mov	w8, #0xd4               ; =212
100cfa270:     	str	w8, [x20, #0x28]
100cfa274:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa278:     	ldr	x2, [x8, #0xb28]
100cfa27c:     	mov	x0, x19
100cfa280:     	mov	x1, x23
100cfa284:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cfa288:     	cbz	x0, 0x100cfa2bc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xb04>
100cfa28c:     	ldr	x8, [x0]
100cfa290:     	subs	x8, x8, #0x1
100cfa294:     	str	x8, [x0]
100cfa298:     	b.ne	0x100cfa258 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xaa0>
100cfa29c:     	ldr	x8, [x0, #0x8]
100cfa2a0:     	ldr	x8, [x8, #0x30]
100cfa2a4:     	blr	x8
100cfa2a8:     	b	0x100cfa258 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xaa0>
100cfa2ac:     	ldr	x0, [x19, #0x140]
100cfa2b0:     	str	x27, [x19, #0x140]
100cfa2b4:     	cbnz	x0, 0x100cf9a68 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x2b0>
100cfa2b8:     	b	0x100cf9a84 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x2cc>
100cfa2bc:     	ldr	q0, [x19, #0x60]
100cfa2c0:     	str	q0, [sp, #0x80]
100cfa2c4:     	ldr	x8, [x19, #0x70]
100cfa2c8:     	str	x8, [sp, #0x90]
100cfa2cc:     	stp	xzr, xzr, [x19, #0x68]
100cfa2d0:     	str	xzr, [x19, #0x60]
100cfa2d4:     	add	x0, sp, #0x60
100cfa2d8:     	bl	0x100cf5088 <_RELEASE_ERROR_OCCURRED_STATE>
100cfa2dc:     	b	0x100cf9b2c <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x374>
100cfa2e0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa2e4:     	ldr	x2, [x8, #0xa00]
100cfa2e8:     	add	x1, sp, #0x80
100cfa2ec:     	mov	x0, x19
100cfa2f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa2f4:     	mov	x21, #0x0               ; =0
100cfa2f8:     	mov	w25, #0xd0              ; =208
100cfa2fc:     	b	0x100cf9bc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x408>
100cfa300:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa304:     	ldr	x2, [x8, #0xc40]
100cfa308:     	add	x1, sp, #0x80
100cfa30c:     	mov	x0, x19
100cfa310:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa314:     	mov	x21, #0x0               ; =0
100cfa318:     	mov	w25, #0xd2              ; =210
100cfa31c:     	b	0x100cf9bc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x408>
100cfa320:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa324:     	ldr	x2, [x8, #0xc40]
100cfa328:     	add	x1, sp, #0x80
100cfa32c:     	mov	x0, x19
100cfa330:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa334:     	mov	x21, #0x0               ; =0
100cfa338:     	mov	w25, #0xd3              ; =211
100cfa33c:     	b	0x100cf9bc0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x408>
100cfa340:     	add	x1, sp, #0x80
100cfa344:     	add	x2, sp, #0x40
100cfa348:     	mov	x0, x19
100cfa34c:     	bl	0x1024bcdfc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session.cold.1>
100cfa350:     	mov	x21, #0x0               ; =0
100cfa354:     	mov	w25, #0xd4              ; =212
100cfa358:     	b	0x100cf9bb0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x3f8>
100cfa35c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa360:     	ldr	x2, [x8, #0xc40]
100cfa364:     	add	x1, sp, #0x80
100cfa368:     	mov	x0, x19
100cfa36c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa370:     	mov	x21, #0x0               ; =0
100cfa374:     	mov	w1, #0xd5               ; =213
100cfa378:     	b	0x100cfa088 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8d0>
100cfa37c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa380:     	ldr	x2, [x8, #0xa00]
100cfa384:     	add	x1, sp, #0x80
100cfa388:     	mov	x0, x19
100cfa38c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa390:     	mov	x21, #0x0               ; =0
100cfa394:     	mov	w1, #0xd6               ; =214
100cfa398:     	b	0x100cfa088 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x8d0>
100cfa39c:     	mov	w25, #0xd4              ; =212
100cfa3a0:     	ldr	x8, [sp, #0x90]
100cfa3a4:     	cbnz	x8, 0x100cfa1e8 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa30>
100cfa3a8:     	b	0x100cfa1fc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xa44>
100cfa3ac:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa3b0:     	ldr	x2, [x8, #0xc60]
100cfa3b4:     	b	0x100cfa3c0 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0xc08>
100cfa3b8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa3bc:     	ldr	x2, [x8, #0xb30]
100cfa3c0:     	add	x1, sp, #0x80
100cfa3c4:     	mov	x0, x19
100cfa3c8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfa3cc:     	ldr	x9, [sp, #0x18]
100cfa3d0:     	ldr	x8, [x9]
100cfa3d4:     	subs	x8, x8, #0x1
100cfa3d8:     	str	x8, [x9]
100cfa3dc:     	b.ne	0x100cfa020 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x868>
100cfa3e0:     	ldr	x0, [sp, #0x18]
100cfa3e4:     	b	0x100cfa014 <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session+0x85c>
100cfa3e8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfa634 <_impl_backend$services$outbound_http_transport$$$function__14__request>:
100cfa634:     	sub	sp, sp, #0xc0
100cfa638:     	stp	x28, x27, [sp, #0x60]
100cfa63c:     	stp	x26, x25, [sp, #0x70]
100cfa640:     	stp	x24, x23, [sp, #0x80]
100cfa644:     	stp	x22, x21, [sp, #0x90]
100cfa648:     	stp	x20, x19, [sp, #0xa0]
100cfa64c:     	stp	x29, x30, [sp, #0xb0]
100cfa650:     	add	x29, sp, #0xb0
100cfa654:     	mov	x22, x0
100cfa658:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfa65c:     	ldr	x8, [x8, #0x10]
100cfa660:     	ldr	x8, [x8]
100cfa664:     	str	x8, [sp, #0x58]
100cfa668:     	ldp	x21, x20, [x2]
100cfa66c:     	ldr	x19, [x2, #0x10]
100cfa670:     	stp	xzr, xzr, [sp, #0x20]
100cfa674:     	str	xzr, [sp, #0x30]
100cfa678:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa67c:     	ldr	x23, [x26, #0x8a0]
100cfa680:     	cbz	x23, 0x100cfa6c0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x8c>
100cfa684:     	ldr	x8, [x23]
100cfa688:     	cmp	x8, #0x2
100cfa68c:     	b.lt	0x100cfa69c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x68>
100cfa690:     	sub	x8, x8, #0x1
100cfa694:     	str	x8, [x23]
100cfa698:     	b	0x100cfa6c0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x8c>
100cfa69c:     	ldr	x9, [x23, #0x10]
100cfa6a0:     	cbz	x9, 0x100cfa6e8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0xb4>
100cfa6a4:     	subs	x8, x8, #0x1
100cfa6a8:     	str	x8, [x23]
100cfa6ac:     	b.ne	0x100cfa6c0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x8c>
100cfa6b0:     	ldr	x8, [x23, #0x8]
100cfa6b4:     	ldr	x8, [x8, #0x30]
100cfa6b8:     	mov	x0, x23
100cfa6bc:     	blr	x8
100cfa6c0:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa6c4:     	add	x24, x24, #0x6e8
100cfa6c8:     	ldr	x1, [x24]
100cfa6cc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfa6d0:     	ldr	x2, [x8, #0xd10]
100cfa6d4:     	mov	x0, x22
100cfa6d8:     	mov	w3, #0x18               ; =24
100cfa6dc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfa6e0:     	mov	x23, x0
100cfa6e4:     	str	x0, [x24, #0x1b8]
100cfa6e8:     	ldr	x9, [x22, #0x38]
100cfa6ec:     	add	x10, x23, #0x58
100cfa6f0:     	ldr	x8, [x9, #0x8]
100cfa6f4:     	str	x8, [x23, #0x88]
100cfa6f8:     	str	x10, [x9, #0x8]
100cfa6fc:     	cbz	x8, 0x100cfa748 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x114>
100cfa700:     	ldrb	w9, [x8, #0x45]
100cfa704:     	cmp	w9, #0x1
100cfa708:     	b.eq	0x100cfa728 <_impl_backend$services$outbound_http_transport$$$function__14__request+0xf4>
100cfa70c:     	ldr	x9, [x8, #0x38]
100cfa710:     	ldr	x10, [x8, #0x20]
100cfa714:     	ldrsw	x11, [x10, #0xa8]
100cfa718:     	add	x10, x10, x11, lsl #1
100cfa71c:     	add	x10, x10, #0xb8
100cfa720:     	cmp	x9, x10
100cfa724:     	b.lo	0x100cfa748 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x114>
100cfa728:     	ldr	x9, [x23, #0x80]
100cfa72c:     	cbz	x9, 0x100cfa748 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x114>
100cfa730:     	ldr	x8, [x8, #0x28]
100cfa734:     	str	x8, [x9, #0x10]
100cfa738:     	cbz	x8, 0x100cfa748 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x114>
100cfa73c:     	ldr	x9, [x8]
100cfa740:     	add	x9, x9, #0x1
100cfa744:     	str	x9, [x8]
100cfa748:     	str	wzr, [x23, #0x40]
100cfa74c:     	ldr	x8, [x23]
100cfa750:     	add	x8, x8, #0x1
100cfa754:     	str	x8, [x23]
100cfa758:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa75c:     	ldr	x2, [x8, #0xc70]
100cfa760:     	mov	x0, x22
100cfa764:     	mov	x1, x19
100cfa768:     	bl	0x102569ef8 <_DICT_HAS_ITEM>
100cfa76c:     	cbz	w0, 0x100cfa7e0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x1ac>
100cfa770:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa774:     	ldr	x2, [x8, #0xc78]
100cfa778:     	mov	w24, #0xe3              ; =227
100cfa77c:     	str	w24, [x23, #0x28]
100cfa780:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfa784:     	ldr	x8, [x8, #0x1c0]
100cfa788:     	ldr	x1, [x8]
100cfa78c:     	mov	x0, x22
100cfa790:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cfa794:     	str	x0, [sp, #0x20]
100cfa798:     	add	x1, sp, #0x20
100cfa79c:     	mov	x0, x22
100cfa7a0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cfa7a4:     	ldr	x25, [sp, #0x30]
100cfa7a8:     	cbz	x25, 0x100cfa9d8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3a4>
100cfa7ac:     	ldr	x8, [x25, #0x18]
100cfa7b0:     	cmp	x8, x23
100cfa7b4:     	b.eq	0x100cfaa18 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3e4>
100cfa7b8:     	mov	x0, x23
100cfa7bc:     	mov	x1, x24
100cfa7c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfa7c4:     	str	x25, [x0, #0x10]
100cfa7c8:     	ldr	x8, [x25]
100cfa7cc:     	add	x8, x8, #0x1
100cfa7d0:     	str	x8, [x25]
100cfa7d4:     	ldr	x8, [sp, #0x30]
100cfa7d8:     	cbnz	x8, 0x100cfa9ec <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3b8>
100cfa7dc:     	b	0x100cfaa14 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3e0>
100cfa7e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfa7e4:     	ldr	x0, [x8, #0xd18]
100cfa7e8:     	ldr	x24, [x0, #0x20]
100cfa7ec:     	ldrb	w8, [x24, #0xa]
100cfa7f0:     	cbz	w8, 0x100cfac9c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x668>
100cfa7f4:     	ldr	w8, [x24, #0xc]
100cfa7f8:     	cbz	w8, 0x100cfa81c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x1e8>
100cfa7fc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfa800:     	ldr	w10, [x9, #0xf9c]
100cfa804:     	cmp	w8, w10
100cfa808:     	b.ne	0x100cfa840 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x20c>
100cfa80c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa810:     	ldr	x0, [x8, #0x8a8]
100cfa814:     	tbz	x0, #0x3f, 0x100cfa864 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x230>
100cfa818:     	b	0x100cfacdc <_impl_backend$services$outbound_http_transport$$$function__14__request+0x6a8>
100cfa81c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfa820:     	ldr	w8, [x9, #0xf50]
100cfa824:     	add	w10, w8, #0x1
100cfa828:     	str	w10, [x9, #0xf50]
100cfa82c:     	str	w8, [x24, #0xc]
100cfa830:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfa834:     	ldr	w10, [x9, #0xf9c]
100cfa838:     	cmp	w8, w10
100cfa83c:     	b.eq	0x100cfa80c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x1d8>
100cfa840:     	str	w8, [x9, #0xf9c]
100cfa844:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa848:     	add	x25, x25, #0x8a8
100cfa84c:     	ldr	x1, [x25, #0x3d8]
100cfa850:     	ldr	x2, [x1, #0x18]
100cfa854:     	mov	x0, x24
100cfa858:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cfa85c:     	str	x0, [x25]
100cfa860:     	tbnz	x0, #0x3f, 0x100cfacdc <_impl_backend$services$outbound_http_transport$$$function__14__request+0x6a8>
100cfa864:     	ldrb	w8, [x24, #0x9]
100cfa868:     	mov	w9, #0x1                ; =1
100cfa86c:     	lsl	x8, x9, x8
100cfa870:     	add	x8, x24, x8
100cfa874:     	add	x25, x8, #0x20
100cfa878:     	add	x8, x25, x0, lsl #4
100cfa87c:     	ldr	x1, [x8, #0x8]
100cfa880:     	cbz	x1, 0x100cfacb0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x67c>
100cfa884:     	mov	w8, #0xe4               ; =228
100cfa888:     	str	w8, [x23, #0x28]
100cfa88c:     	mov	x0, x22
100cfa890:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cfa894:     	cbz	x0, 0x100cfa9b4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x380>
100cfa898:     	mov	x25, x0
100cfa89c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfa8a0:     	ldr	x2, [x8, #0xbc8]
100cfa8a4:     	mov	x0, x22
100cfa8a8:     	mov	x1, x25
100cfa8ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfa8b0:     	mov	x24, x0
100cfa8b4:     	ldr	x8, [x25]
100cfa8b8:     	subs	x8, x8, #0x1
100cfa8bc:     	str	x8, [x25]
100cfa8c0:     	b.eq	0x100cfa8cc <_impl_backend$services$outbound_http_transport$$$function__14__request+0x298>
100cfa8c4:     	cbnz	x24, 0x100cfa8e0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x2ac>
100cfa8c8:     	b	0x100cfa9b4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x380>
100cfa8cc:     	ldr	x8, [x25, #0x8]
100cfa8d0:     	ldr	x8, [x8, #0x30]
100cfa8d4:     	mov	x0, x25
100cfa8d8:     	blr	x8
100cfa8dc:     	cbz	x24, 0x100cfa9b4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x380>
100cfa8e0:     	mov	x0, x22
100cfa8e4:     	mov	w1, #0x2                ; =2
100cfa8e8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfa8ec:     	ldr	x8, [x21]
100cfa8f0:     	add	x8, x8, #0x1
100cfa8f4:     	str	x8, [x21]
100cfa8f8:     	str	x21, [x0, #0x18]
100cfa8fc:     	ldr	x8, [x20]
100cfa900:     	add	x8, x8, #0x1
100cfa904:     	str	x8, [x20]
100cfa908:     	str	x20, [x0, #0x20]
100cfa90c:     	ldr	x8, [x19]
100cfa910:     	add	x8, x8, #0x1
100cfa914:     	str	x8, [x19]
100cfa918:     	stp	x24, x0, [sp, #0x40]
100cfa91c:     	str	x19, [sp, #0x50]
100cfa920:     	add	x1, sp, #0x40
100cfa924:     	mov	x0, x22
100cfa928:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfa92c:     	cbz	x0, 0x100cfa9b4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x380>
100cfa930:     	ldr	x8, [x22, #0x38]
100cfa934:     	ldr	x9, [x8, #0x8]
100cfa938:     	ldp	x22, x9, [x9, #0x28]
100cfa93c:     	str	x9, [x8, #0x8]
100cfa940:     	mov	w8, #-0x1               ; =-1
100cfa944:     	str	w8, [x22, #0x40]
100cfa948:     	ldr	x8, [x22, #0x10]
100cfa94c:     	cbz	x8, 0x100cfa97c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x348>
100cfa950:     	str	xzr, [x22, #0x10]
100cfa954:     	ldr	x9, [x8]
100cfa958:     	subs	x9, x9, #0x1
100cfa95c:     	str	x9, [x8]
100cfa960:     	b.ne	0x100cfa97c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x348>
100cfa964:     	ldr	x9, [x8, #0x8]
100cfa968:     	ldr	x9, [x9, #0x30]
100cfa96c:     	mov	x23, x0
100cfa970:     	mov	x0, x8
100cfa974:     	blr	x9
100cfa978:     	mov	x0, x23
100cfa97c:     	ldr	x8, [x22]
100cfa980:     	subs	x8, x8, #0x1
100cfa984:     	str	x8, [x22]
100cfa988:     	b.eq	0x100cfac2c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x5f8>
100cfa98c:     	str	xzr, [x22, #0x88]
100cfa990:     	ldr	x8, [x21]
100cfa994:     	subs	x8, x8, #0x1
100cfa998:     	str	x8, [x21]
100cfa99c:     	b.eq	0x100cfac58 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x624>
100cfa9a0:     	ldr	x8, [x20]
100cfa9a4:     	subs	x8, x8, #0x1
100cfa9a8:     	str	x8, [x20]
100cfa9ac:     	b.ne	0x100cfab38 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x504>
100cfa9b0:     	b	0x100cfac80 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x64c>
100cfa9b4:     	ldr	q0, [x22, #0x60]
100cfa9b8:     	str	q0, [sp, #0x20]
100cfa9bc:     	ldr	x8, [x22, #0x70]
100cfa9c0:     	str	x8, [sp, #0x30]
100cfa9c4:     	stp	xzr, xzr, [x22, #0x68]
100cfa9c8:     	str	xzr, [x22, #0x60]
100cfa9cc:     	mov	w24, #0xe4              ; =228
100cfa9d0:     	ldr	x25, [sp, #0x30]
100cfa9d4:     	cbnz	x25, 0x100cfa7ac <_impl_backend$services$outbound_http_transport$$$function__14__request+0x178>
100cfa9d8:     	mov	x0, x23
100cfa9dc:     	mov	x1, x24
100cfa9e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfa9e4:     	ldr	x8, [sp, #0x30]
100cfa9e8:     	cbz	x8, 0x100cfaa14 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3e0>
100cfa9ec:     	ldr	x9, [x8]
100cfa9f0:     	subs	x9, x9, #0x1
100cfa9f4:     	str	x9, [x8]
100cfa9f8:     	b.ne	0x100cfaa14 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x3e0>
100cfa9fc:     	ldr	x9, [x8, #0x8]
100cfaa00:     	ldr	x9, [x9, #0x30]
100cfaa04:     	mov	x24, x0
100cfaa08:     	mov	x0, x8
100cfaa0c:     	blr	x9
100cfaa10:     	mov	x0, x24
100cfaa14:     	str	x0, [sp, #0x30]
100cfaa18:     	stp	x20, x19, [sp, #0x8]
100cfaa1c:     	str	x21, [sp]
100cfaa20:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfaa24:     	add	x1, x1, #0x97d
100cfaa28:     	mov	x0, x23
100cfaa2c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfaa30:     	ldr	x0, [x26, #0x8a0]
100cfaa34:     	cmp	x23, x0
100cfaa38:     	b.ne	0x100cfaa5c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x428>
100cfaa3c:     	ldr	x8, [x0]
100cfaa40:     	subs	x8, x8, #0x1
100cfaa44:     	str	x8, [x0]
100cfaa48:     	b.ne	0x100cfaa58 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x424>
100cfaa4c:     	ldr	x8, [x0, #0x8]
100cfaa50:     	ldr	x8, [x8, #0x30]
100cfaa54:     	blr	x8
100cfaa58:     	str	xzr, [x26, #0x8a0]
100cfaa5c:     	ldr	x8, [x22, #0x38]
100cfaa60:     	ldr	x9, [x8, #0x8]
100cfaa64:     	ldp	x23, x9, [x9, #0x28]
100cfaa68:     	str	x9, [x8, #0x8]
100cfaa6c:     	mov	w8, #-0x1               ; =-1
100cfaa70:     	str	w8, [x23, #0x40]
100cfaa74:     	ldr	x0, [x23, #0x10]
100cfaa78:     	cbz	x0, 0x100cfaa90 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x45c>
100cfaa7c:     	str	xzr, [x23, #0x10]
100cfaa80:     	ldr	x8, [x0]
100cfaa84:     	subs	x8, x8, #0x1
100cfaa88:     	str	x8, [x0]
100cfaa8c:     	b.eq	0x100cfab98 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x564>
100cfaa90:     	ldr	x8, [x23]
100cfaa94:     	subs	x8, x8, #0x1
100cfaa98:     	str	x8, [x23]
100cfaa9c:     	b.eq	0x100cfabb4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x580>
100cfaaa0:     	str	xzr, [x23, #0x88]
100cfaaa4:     	ldr	x8, [x21]
100cfaaa8:     	subs	x8, x8, #0x1
100cfaaac:     	str	x8, [x21]
100cfaab0:     	b.eq	0x100cfabd8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x5a4>
100cfaab4:     	ldr	x8, [x20]
100cfaab8:     	subs	x8, x8, #0x1
100cfaabc:     	str	x8, [x20]
100cfaac0:     	b.eq	0x100cfabf8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x5c4>
100cfaac4:     	ldr	x8, [x19]
100cfaac8:     	subs	x8, x8, #0x1
100cfaacc:     	str	x8, [x19]
100cfaad0:     	b.eq	0x100cfac18 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x5e4>
100cfaad4:     	ldr	x8, [sp, #0x30]
100cfaad8:     	ldp	x0, x20, [x22, #0x60]
100cfaadc:     	ldr	x19, [x22, #0x70]
100cfaae0:     	ldr	q0, [sp, #0x20]
100cfaae4:     	str	q0, [x22, #0x60]
100cfaae8:     	str	x8, [x22, #0x70]
100cfaaec:     	cbz	x0, 0x100cfab0c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4d8>
100cfaaf0:     	ldr	x8, [x0]
100cfaaf4:     	subs	x8, x8, #0x1
100cfaaf8:     	str	x8, [x0]
100cfaafc:     	b.ne	0x100cfab0c <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4d8>
100cfab00:     	ldr	x8, [x0, #0x8]
100cfab04:     	ldr	x8, [x8, #0x30]
100cfab08:     	blr	x8
100cfab0c:     	cbz	x20, 0x100cfab30 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4fc>
100cfab10:     	ldr	x8, [x20]
100cfab14:     	subs	x8, x8, #0x1
100cfab18:     	str	x8, [x20]
100cfab1c:     	b.ne	0x100cfab30 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4fc>
100cfab20:     	ldr	x8, [x20, #0x8]
100cfab24:     	ldr	x8, [x8, #0x30]
100cfab28:     	mov	x0, x20
100cfab2c:     	blr	x8
100cfab30:     	mov	x0, #0x0                ; =0
100cfab34:     	cbz	x19, 0x100cfab60 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x52c>
100cfab38:     	ldr	x8, [x19]
100cfab3c:     	subs	x8, x8, #0x1
100cfab40:     	str	x8, [x19]
100cfab44:     	b.ne	0x100cfab60 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x52c>
100cfab48:     	ldr	x8, [x19, #0x8]
100cfab4c:     	ldr	x8, [x8, #0x30]
100cfab50:     	mov	x20, x0
100cfab54:     	mov	x0, x19
100cfab58:     	blr	x8
100cfab5c:     	mov	x0, x20
100cfab60:     	ldr	x8, [sp, #0x58]
100cfab64:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfab68:     	ldr	x9, [x9, #0x10]
100cfab6c:     	ldr	x9, [x9]
100cfab70:     	cmp	x9, x8
100cfab74:     	b.ne	0x100cfacf8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x6c4>
100cfab78:     	ldp	x29, x30, [sp, #0xb0]
100cfab7c:     	ldp	x20, x19, [sp, #0xa0]
100cfab80:     	ldp	x22, x21, [sp, #0x90]
100cfab84:     	ldp	x24, x23, [sp, #0x80]
100cfab88:     	ldp	x26, x25, [sp, #0x70]
100cfab8c:     	ldp	x28, x27, [sp, #0x60]
100cfab90:     	add	sp, sp, #0xc0
100cfab94:     	ret
100cfab98:     	ldr	x8, [x0, #0x8]
100cfab9c:     	ldr	x8, [x8, #0x30]
100cfaba0:     	blr	x8
100cfaba4:     	ldr	x8, [x23]
100cfaba8:     	subs	x8, x8, #0x1
100cfabac:     	str	x8, [x23]
100cfabb0:     	b.ne	0x100cfaaa0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x46c>
100cfabb4:     	ldr	x8, [x23, #0x8]
100cfabb8:     	ldr	x8, [x8, #0x30]
100cfabbc:     	mov	x0, x23
100cfabc0:     	blr	x8
100cfabc4:     	str	xzr, [x23, #0x88]
100cfabc8:     	ldr	x8, [x21]
100cfabcc:     	subs	x8, x8, #0x1
100cfabd0:     	str	x8, [x21]
100cfabd4:     	b.ne	0x100cfaab4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x480>
100cfabd8:     	ldr	x8, [x21, #0x8]
100cfabdc:     	ldr	x8, [x8, #0x30]
100cfabe0:     	mov	x0, x21
100cfabe4:     	blr	x8
100cfabe8:     	ldr	x8, [x20]
100cfabec:     	subs	x8, x8, #0x1
100cfabf0:     	str	x8, [x20]
100cfabf4:     	b.ne	0x100cfaac4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x490>
100cfabf8:     	ldr	x8, [x20, #0x8]
100cfabfc:     	ldr	x8, [x8, #0x30]
100cfac00:     	mov	x0, x20
100cfac04:     	blr	x8
100cfac08:     	ldr	x8, [x19]
100cfac0c:     	subs	x8, x8, #0x1
100cfac10:     	str	x8, [x19]
100cfac14:     	b.ne	0x100cfaad4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4a0>
100cfac18:     	ldr	x8, [x19, #0x8]
100cfac1c:     	ldr	x8, [x8, #0x30]
100cfac20:     	mov	x0, x19
100cfac24:     	blr	x8
100cfac28:     	b	0x100cfaad4 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x4a0>
100cfac2c:     	ldr	x8, [x22, #0x8]
100cfac30:     	ldr	x8, [x8, #0x30]
100cfac34:     	mov	x23, x0
100cfac38:     	mov	x0, x22
100cfac3c:     	blr	x8
100cfac40:     	mov	x0, x23
100cfac44:     	str	xzr, [x22, #0x88]
100cfac48:     	ldr	x8, [x21]
100cfac4c:     	subs	x8, x8, #0x1
100cfac50:     	str	x8, [x21]
100cfac54:     	b.ne	0x100cfa9a0 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x36c>
100cfac58:     	ldr	x8, [x21, #0x8]
100cfac5c:     	ldr	x8, [x8, #0x30]
100cfac60:     	mov	x22, x0
100cfac64:     	mov	x0, x21
100cfac68:     	blr	x8
100cfac6c:     	mov	x0, x22
100cfac70:     	ldr	x8, [x20]
100cfac74:     	subs	x8, x8, #0x1
100cfac78:     	str	x8, [x20]
100cfac7c:     	b.ne	0x100cfab38 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x504>
100cfac80:     	ldr	x8, [x20, #0x8]
100cfac84:     	ldr	x8, [x8, #0x30]
100cfac88:     	mov	x21, x0
100cfac8c:     	mov	x0, x20
100cfac90:     	blr	x8
100cfac94:     	mov	x0, x21
100cfac98:     	b	0x100cfab38 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x504>
100cfac9c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfaca0:     	ldr	x1, [x8, #0xc80]
100cfaca4:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cfaca8:     	mov	x1, x0
100cfacac:     	b	0x100cfacd8 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x6a4>
100cfacb0:     	adrp	x27, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfacb4:     	add	x27, x27, #0x8a8
100cfacb8:     	ldr	x1, [x27, #0x3d8]
100cfacbc:     	ldr	x2, [x1, #0x18]
100cfacc0:     	mov	x0, x24
100cfacc4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cfacc8:     	str	x0, [x27]
100cfaccc:     	tbnz	x0, #0x3f, 0x100cfacdc <_impl_backend$services$outbound_http_transport$$$function__14__request+0x6a8>
100cfacd0:     	add	x8, x25, x0, lsl #4
100cfacd4:     	ldr	x1, [x8, #0x8]
100cfacd8:     	cbnz	x1, 0x100cfa884 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x250>
100cfacdc:     	add	x1, sp, #0x20
100cface0:     	add	x2, sp, #0x40
100cface4:     	mov	x0, x22
100cface8:     	bl	0x1024bce24 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1>
100cfacec:     	tbnz	w0, #0x0, 0x100cfa9cc <_impl_backend$services$outbound_http_transport$$$function__14__request+0x398>
100cfacf0:     	ldr	x1, [sp, #0x40]
100cfacf4:     	b	0x100cfa884 <_impl_backend$services$outbound_http_transport$$$function__14__request+0x250>
100cfacf8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfacfc <_impl_backend$services$outbound_http_transport$$$function__15_get>:
100cfacfc:     	sub	sp, sp, #0xa0
100cfad00:     	stp	x26, x25, [sp, #0x50]
100cfad04:     	stp	x24, x23, [sp, #0x60]
100cfad08:     	stp	x22, x21, [sp, #0x70]
100cfad0c:     	stp	x20, x19, [sp, #0x80]
100cfad10:     	stp	x29, x30, [sp, #0x90]
100cfad14:     	add	x29, sp, #0x90
100cfad18:     	mov	x22, x0
100cfad1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfad20:     	ldr	x8, [x8, #0x10]
100cfad24:     	ldr	x8, [x8]
100cfad28:     	str	x8, [sp, #0x48]
100cfad2c:     	ldp	x21, x20, [x2]
100cfad30:     	ldr	x19, [x2, #0x10]
100cfad34:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfad38:     	ldr	x23, [x26, #0x8b0]
100cfad3c:     	cbz	x23, 0x100cfad7c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x80>
100cfad40:     	ldr	x8, [x23]
100cfad44:     	cmp	x8, #0x2
100cfad48:     	b.lt	0x100cfad58 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x5c>
100cfad4c:     	sub	x8, x8, #0x1
100cfad50:     	str	x8, [x23]
100cfad54:     	b	0x100cfad7c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x80>
100cfad58:     	ldr	x9, [x23, #0x10]
100cfad5c:     	cbz	x9, 0x100cfada4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0xa8>
100cfad60:     	subs	x8, x8, #0x1
100cfad64:     	str	x8, [x23]
100cfad68:     	b.ne	0x100cfad7c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x80>
100cfad6c:     	ldr	x8, [x23, #0x8]
100cfad70:     	ldr	x8, [x8, #0x30]
100cfad74:     	mov	x0, x23
100cfad78:     	blr	x8
100cfad7c:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfad80:     	add	x24, x24, #0x728
100cfad84:     	ldr	x1, [x24]
100cfad88:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfad8c:     	ldr	x2, [x8, #0xd10]
100cfad90:     	mov	x0, x22
100cfad94:     	mov	w3, #0x18               ; =24
100cfad98:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfad9c:     	mov	x23, x0
100cfada0:     	str	x0, [x24, #0x188]
100cfada4:     	ldr	x9, [x22, #0x38]
100cfada8:     	add	x10, x23, #0x58
100cfadac:     	ldr	x8, [x9, #0x8]
100cfadb0:     	str	x8, [x23, #0x88]
100cfadb4:     	str	x10, [x9, #0x8]
100cfadb8:     	cbz	x8, 0x100cfae04 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x108>
100cfadbc:     	ldrb	w9, [x8, #0x45]
100cfadc0:     	cmp	w9, #0x1
100cfadc4:     	b.eq	0x100cfade4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0xe8>
100cfadc8:     	ldr	x9, [x8, #0x38]
100cfadcc:     	ldr	x10, [x8, #0x20]
100cfadd0:     	ldrsw	x11, [x10, #0xa8]
100cfadd4:     	add	x10, x10, x11, lsl #1
100cfadd8:     	add	x10, x10, #0xb8
100cfaddc:     	cmp	x9, x10
100cfade0:     	b.lo	0x100cfae04 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x108>
100cfade4:     	ldr	x9, [x23, #0x80]
100cfade8:     	cbz	x9, 0x100cfae04 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x108>
100cfadec:     	ldr	x8, [x8, #0x28]
100cfadf0:     	str	x8, [x9, #0x10]
100cfadf4:     	cbz	x8, 0x100cfae04 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x108>
100cfadf8:     	ldr	x9, [x8]
100cfadfc:     	add	x9, x9, #0x1
100cfae00:     	str	x9, [x8]
100cfae04:     	str	wzr, [x23, #0x40]
100cfae08:     	ldr	x8, [x23]
100cfae0c:     	add	x8, x8, #0x1
100cfae10:     	str	x8, [x23]
100cfae14:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfae18:     	ldr	x2, [x8, #0xc88]
100cfae1c:     	mov	x0, x22
100cfae20:     	mov	x1, x21
100cfae24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfae28:     	cbz	x0, 0x100cfaef4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x1f8>
100cfae2c:     	mov	x24, x0
100cfae30:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfae34:     	ldr	x25, [x8, #0xc90]
100cfae38:     	mov	x0, x22
100cfae3c:     	mov	w1, #0x2                ; =2
100cfae40:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfae44:     	ldr	x8, [x25]
100cfae48:     	add	x8, x8, #0x1
100cfae4c:     	str	x8, [x25]
100cfae50:     	ldr	x8, [x20]
100cfae54:     	add	x8, x8, #0x1
100cfae58:     	str	x8, [x20]
100cfae5c:     	stp	x25, x20, [x0, #0x18]
100cfae60:     	ldr	x8, [x19]
100cfae64:     	add	x8, x8, #0x1
100cfae68:     	str	x8, [x19]
100cfae6c:     	stp	x24, x0, [sp, #0x30]
100cfae70:     	str	x19, [sp, #0x40]
100cfae74:     	add	x1, sp, #0x30
100cfae78:     	mov	x0, x22
100cfae7c:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfae80:     	cbz	x0, 0x100cfaef4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x1f8>
100cfae84:     	mov	x24, x0
100cfae88:     	ldr	x8, [x22, #0x38]
100cfae8c:     	ldr	x9, [x8, #0x8]
100cfae90:     	ldp	x22, x9, [x9, #0x28]
100cfae94:     	str	x9, [x8, #0x8]
100cfae98:     	mov	w8, #-0x1               ; =-1
100cfae9c:     	str	w8, [x22, #0x40]
100cfaea0:     	ldr	x0, [x22, #0x10]
100cfaea4:     	cbz	x0, 0x100cfaebc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x1c0>
100cfaea8:     	str	xzr, [x22, #0x10]
100cfaeac:     	ldr	x8, [x0]
100cfaeb0:     	subs	x8, x8, #0x1
100cfaeb4:     	str	x8, [x0]
100cfaeb8:     	b.eq	0x100cfb12c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x430>
100cfaebc:     	ldr	x8, [x22]
100cfaec0:     	subs	x8, x8, #0x1
100cfaec4:     	str	x8, [x22]
100cfaec8:     	b.eq	0x100cfb148 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x44c>
100cfaecc:     	str	xzr, [x22, #0x88]
100cfaed0:     	ldr	x8, [x21]
100cfaed4:     	subs	x8, x8, #0x1
100cfaed8:     	str	x8, [x21]
100cfaedc:     	b.eq	0x100cfb16c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x470>
100cfaee0:     	ldr	x8, [x20]
100cfaee4:     	subs	x8, x8, #0x1
100cfaee8:     	str	x8, [x20]
100cfaeec:     	b.ne	0x100cfb19c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4a0>
100cfaef0:     	b	0x100cfb18c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x490>
100cfaef4:     	ldr	q0, [x22, #0x60]
100cfaef8:     	str	q0, [sp, #0x20]
100cfaefc:     	ldr	x25, [x22, #0x70]
100cfaf00:     	stp	xzr, xzr, [x22, #0x68]
100cfaf04:     	str	xzr, [x22, #0x60]
100cfaf08:     	cbz	x25, 0x100cfaf48 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x24c>
100cfaf0c:     	ldr	x8, [x25, #0x18]
100cfaf10:     	cmp	x8, x23
100cfaf14:     	b.eq	0x100cfaf5c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x260>
100cfaf18:     	mov	x0, x23
100cfaf1c:     	mov	w1, #0xe7               ; =231
100cfaf20:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfaf24:     	mov	x24, x0
100cfaf28:     	str	x25, [x0, #0x10]
100cfaf2c:     	ldr	x8, [x25]
100cfaf30:     	cbnz	x8, 0x100cfaf60 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x264>
100cfaf34:     	ldr	x8, [x25, #0x8]
100cfaf38:     	ldr	x8, [x8, #0x30]
100cfaf3c:     	mov	x0, x25
100cfaf40:     	blr	x8
100cfaf44:     	b	0x100cfaf60 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x264>
100cfaf48:     	mov	x0, x23
100cfaf4c:     	mov	w1, #0xe7               ; =231
100cfaf50:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfaf54:     	mov	x24, x0
100cfaf58:     	b	0x100cfaf60 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x264>
100cfaf5c:     	mov	x24, x25
100cfaf60:     	stp	x20, x19, [sp, #0x8]
100cfaf64:     	str	x21, [sp]
100cfaf68:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfaf6c:     	add	x1, x1, #0x97d
100cfaf70:     	mov	x0, x23
100cfaf74:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfaf78:     	ldr	x0, [x26, #0x8b0]
100cfaf7c:     	cmp	x23, x0
100cfaf80:     	b.ne	0x100cfafa4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x2a8>
100cfaf84:     	ldr	x8, [x0]
100cfaf88:     	subs	x8, x8, #0x1
100cfaf8c:     	str	x8, [x0]
100cfaf90:     	b.ne	0x100cfafa0 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x2a4>
100cfaf94:     	ldr	x8, [x0, #0x8]
100cfaf98:     	ldr	x8, [x8, #0x30]
100cfaf9c:     	blr	x8
100cfafa0:     	str	xzr, [x26, #0x8b0]
100cfafa4:     	ldr	x8, [x22, #0x38]
100cfafa8:     	ldr	x9, [x8, #0x8]
100cfafac:     	ldp	x23, x9, [x9, #0x28]
100cfafb0:     	str	x9, [x8, #0x8]
100cfafb4:     	mov	w8, #-0x1               ; =-1
100cfafb8:     	str	w8, [x23, #0x40]
100cfafbc:     	ldr	x0, [x23, #0x10]
100cfafc0:     	cbz	x0, 0x100cfafd8 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x2dc>
100cfafc4:     	str	xzr, [x23, #0x10]
100cfafc8:     	ldr	x8, [x0]
100cfafcc:     	subs	x8, x8, #0x1
100cfafd0:     	str	x8, [x0]
100cfafd4:     	b.eq	0x100cfb038 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x33c>
100cfafd8:     	ldr	x8, [x23]
100cfafdc:     	subs	x8, x8, #0x1
100cfafe0:     	str	x8, [x23]
100cfafe4:     	b.eq	0x100cfb054 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x358>
100cfafe8:     	str	xzr, [x23, #0x88]
100cfafec:     	ldr	x8, [x21]
100cfaff0:     	subs	x8, x8, #0x1
100cfaff4:     	str	x8, [x21]
100cfaff8:     	b.eq	0x100cfb078 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x37c>
100cfaffc:     	ldr	x8, [x20]
100cfb000:     	subs	x8, x8, #0x1
100cfb004:     	str	x8, [x20]
100cfb008:     	b.eq	0x100cfb098 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x39c>
100cfb00c:     	ldr	x8, [x19]
100cfb010:     	subs	x8, x8, #0x1
100cfb014:     	str	x8, [x19]
100cfb018:     	b.eq	0x100cfb0b8 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x3bc>
100cfb01c:     	ldp	x0, x20, [x22, #0x60]
100cfb020:     	ldr	x19, [x22, #0x70]
100cfb024:     	ldr	q0, [sp, #0x20]
100cfb028:     	str	q0, [x22, #0x60]
100cfb02c:     	str	x24, [x22, #0x70]
100cfb030:     	cbnz	x0, 0x100cfb0e0 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x3e4>
100cfb034:     	b	0x100cfb0fc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x400>
100cfb038:     	ldr	x8, [x0, #0x8]
100cfb03c:     	ldr	x8, [x8, #0x30]
100cfb040:     	blr	x8
100cfb044:     	ldr	x8, [x23]
100cfb048:     	subs	x8, x8, #0x1
100cfb04c:     	str	x8, [x23]
100cfb050:     	b.ne	0x100cfafe8 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x2ec>
100cfb054:     	ldr	x8, [x23, #0x8]
100cfb058:     	ldr	x8, [x8, #0x30]
100cfb05c:     	mov	x0, x23
100cfb060:     	blr	x8
100cfb064:     	str	xzr, [x23, #0x88]
100cfb068:     	ldr	x8, [x21]
100cfb06c:     	subs	x8, x8, #0x1
100cfb070:     	str	x8, [x21]
100cfb074:     	b.ne	0x100cfaffc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x300>
100cfb078:     	ldr	x8, [x21, #0x8]
100cfb07c:     	ldr	x8, [x8, #0x30]
100cfb080:     	mov	x0, x21
100cfb084:     	blr	x8
100cfb088:     	ldr	x8, [x20]
100cfb08c:     	subs	x8, x8, #0x1
100cfb090:     	str	x8, [x20]
100cfb094:     	b.ne	0x100cfb00c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x310>
100cfb098:     	ldr	x8, [x20, #0x8]
100cfb09c:     	ldr	x8, [x8, #0x30]
100cfb0a0:     	mov	x0, x20
100cfb0a4:     	blr	x8
100cfb0a8:     	ldr	x8, [x19]
100cfb0ac:     	subs	x8, x8, #0x1
100cfb0b0:     	str	x8, [x19]
100cfb0b4:     	b.ne	0x100cfb01c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x320>
100cfb0b8:     	ldr	x8, [x19, #0x8]
100cfb0bc:     	ldr	x8, [x8, #0x30]
100cfb0c0:     	mov	x0, x19
100cfb0c4:     	blr	x8
100cfb0c8:     	ldp	x0, x20, [x22, #0x60]
100cfb0cc:     	ldr	x19, [x22, #0x70]
100cfb0d0:     	ldr	q0, [sp, #0x20]
100cfb0d4:     	str	q0, [x22, #0x60]
100cfb0d8:     	str	x24, [x22, #0x70]
100cfb0dc:     	cbz	x0, 0x100cfb0fc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x400>
100cfb0e0:     	ldr	x8, [x0]
100cfb0e4:     	subs	x8, x8, #0x1
100cfb0e8:     	str	x8, [x0]
100cfb0ec:     	b.ne	0x100cfb0fc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x400>
100cfb0f0:     	ldr	x8, [x0, #0x8]
100cfb0f4:     	ldr	x8, [x8, #0x30]
100cfb0f8:     	blr	x8
100cfb0fc:     	cbz	x20, 0x100cfb120 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x424>
100cfb100:     	ldr	x8, [x20]
100cfb104:     	subs	x8, x8, #0x1
100cfb108:     	str	x8, [x20]
100cfb10c:     	b.ne	0x100cfb120 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x424>
100cfb110:     	ldr	x8, [x20, #0x8]
100cfb114:     	ldr	x8, [x8, #0x30]
100cfb118:     	mov	x0, x20
100cfb11c:     	blr	x8
100cfb120:     	mov	x24, #0x0               ; =0
100cfb124:     	cbnz	x19, 0x100cfb19c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4a0>
100cfb128:     	b	0x100cfb1bc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4c0>
100cfb12c:     	ldr	x8, [x0, #0x8]
100cfb130:     	ldr	x8, [x8, #0x30]
100cfb134:     	blr	x8
100cfb138:     	ldr	x8, [x22]
100cfb13c:     	subs	x8, x8, #0x1
100cfb140:     	str	x8, [x22]
100cfb144:     	b.ne	0x100cfaecc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x1d0>
100cfb148:     	ldr	x8, [x22, #0x8]
100cfb14c:     	ldr	x8, [x8, #0x30]
100cfb150:     	mov	x0, x22
100cfb154:     	blr	x8
100cfb158:     	str	xzr, [x22, #0x88]
100cfb15c:     	ldr	x8, [x21]
100cfb160:     	subs	x8, x8, #0x1
100cfb164:     	str	x8, [x21]
100cfb168:     	b.ne	0x100cfaee0 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x1e4>
100cfb16c:     	ldr	x8, [x21, #0x8]
100cfb170:     	ldr	x8, [x8, #0x30]
100cfb174:     	mov	x0, x21
100cfb178:     	blr	x8
100cfb17c:     	ldr	x8, [x20]
100cfb180:     	subs	x8, x8, #0x1
100cfb184:     	str	x8, [x20]
100cfb188:     	b.ne	0x100cfb19c <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4a0>
100cfb18c:     	ldr	x8, [x20, #0x8]
100cfb190:     	ldr	x8, [x8, #0x30]
100cfb194:     	mov	x0, x20
100cfb198:     	blr	x8
100cfb19c:     	ldr	x8, [x19]
100cfb1a0:     	subs	x8, x8, #0x1
100cfb1a4:     	str	x8, [x19]
100cfb1a8:     	b.ne	0x100cfb1bc <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4c0>
100cfb1ac:     	ldr	x8, [x19, #0x8]
100cfb1b0:     	ldr	x8, [x8, #0x30]
100cfb1b4:     	mov	x0, x19
100cfb1b8:     	blr	x8
100cfb1bc:     	ldr	x8, [sp, #0x48]
100cfb1c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfb1c4:     	ldr	x9, [x9, #0x10]
100cfb1c8:     	ldr	x9, [x9]
100cfb1cc:     	cmp	x9, x8
100cfb1d0:     	b.ne	0x100cfb1f4 <_impl_backend$services$outbound_http_transport$$$function__15_get+0x4f8>
100cfb1d4:     	mov	x0, x24
100cfb1d8:     	ldp	x29, x30, [sp, #0x90]
100cfb1dc:     	ldp	x20, x19, [sp, #0x80]
100cfb1e0:     	ldp	x22, x21, [sp, #0x70]
100cfb1e4:     	ldp	x24, x23, [sp, #0x60]
100cfb1e8:     	ldp	x26, x25, [sp, #0x50]
100cfb1ec:     	add	sp, sp, #0xa0
100cfb1f0:     	ret
100cfb1f4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfb1f8 <_impl_backend$services$outbound_http_transport$$$function__16_post>:
100cfb1f8:     	sub	sp, sp, #0xa0
100cfb1fc:     	stp	x26, x25, [sp, #0x50]
100cfb200:     	stp	x24, x23, [sp, #0x60]
100cfb204:     	stp	x22, x21, [sp, #0x70]
100cfb208:     	stp	x20, x19, [sp, #0x80]
100cfb20c:     	stp	x29, x30, [sp, #0x90]
100cfb210:     	add	x29, sp, #0x90
100cfb214:     	mov	x22, x0
100cfb218:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfb21c:     	ldr	x8, [x8, #0x10]
100cfb220:     	ldr	x8, [x8]
100cfb224:     	str	x8, [sp, #0x48]
100cfb228:     	ldp	x21, x20, [x2]
100cfb22c:     	ldr	x19, [x2, #0x10]
100cfb230:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb234:     	ldr	x23, [x26, #0x8b8]
100cfb238:     	cbz	x23, 0x100cfb278 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x80>
100cfb23c:     	ldr	x8, [x23]
100cfb240:     	cmp	x8, #0x2
100cfb244:     	b.lt	0x100cfb254 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x5c>
100cfb248:     	sub	x8, x8, #0x1
100cfb24c:     	str	x8, [x23]
100cfb250:     	b	0x100cfb278 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x80>
100cfb254:     	ldr	x9, [x23, #0x10]
100cfb258:     	cbz	x9, 0x100cfb2a0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0xa8>
100cfb25c:     	subs	x8, x8, #0x1
100cfb260:     	str	x8, [x23]
100cfb264:     	b.ne	0x100cfb278 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x80>
100cfb268:     	ldr	x8, [x23, #0x8]
100cfb26c:     	ldr	x8, [x8, #0x30]
100cfb270:     	mov	x0, x23
100cfb274:     	blr	x8
100cfb278:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb27c:     	add	x24, x24, #0x778
100cfb280:     	ldr	x1, [x24]
100cfb284:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfb288:     	ldr	x2, [x8, #0xd10]
100cfb28c:     	mov	x0, x22
100cfb290:     	mov	w3, #0x18               ; =24
100cfb294:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfb298:     	mov	x23, x0
100cfb29c:     	str	x0, [x24, #0x140]
100cfb2a0:     	ldr	x9, [x22, #0x38]
100cfb2a4:     	add	x10, x23, #0x58
100cfb2a8:     	ldr	x8, [x9, #0x8]
100cfb2ac:     	str	x8, [x23, #0x88]
100cfb2b0:     	str	x10, [x9, #0x8]
100cfb2b4:     	cbz	x8, 0x100cfb300 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x108>
100cfb2b8:     	ldrb	w9, [x8, #0x45]
100cfb2bc:     	cmp	w9, #0x1
100cfb2c0:     	b.eq	0x100cfb2e0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0xe8>
100cfb2c4:     	ldr	x9, [x8, #0x38]
100cfb2c8:     	ldr	x10, [x8, #0x20]
100cfb2cc:     	ldrsw	x11, [x10, #0xa8]
100cfb2d0:     	add	x10, x10, x11, lsl #1
100cfb2d4:     	add	x10, x10, #0xb8
100cfb2d8:     	cmp	x9, x10
100cfb2dc:     	b.lo	0x100cfb300 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x108>
100cfb2e0:     	ldr	x9, [x23, #0x80]
100cfb2e4:     	cbz	x9, 0x100cfb300 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x108>
100cfb2e8:     	ldr	x8, [x8, #0x28]
100cfb2ec:     	str	x8, [x9, #0x10]
100cfb2f0:     	cbz	x8, 0x100cfb300 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x108>
100cfb2f4:     	ldr	x9, [x8]
100cfb2f8:     	add	x9, x9, #0x1
100cfb2fc:     	str	x9, [x8]
100cfb300:     	str	wzr, [x23, #0x40]
100cfb304:     	ldr	x8, [x23]
100cfb308:     	add	x8, x8, #0x1
100cfb30c:     	str	x8, [x23]
100cfb310:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb314:     	ldr	x2, [x8, #0xc88]
100cfb318:     	mov	x0, x22
100cfb31c:     	mov	x1, x21
100cfb320:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfb324:     	cbz	x0, 0x100cfb3f0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x1f8>
100cfb328:     	mov	x24, x0
100cfb32c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb330:     	ldr	x25, [x8, #0xc98]
100cfb334:     	mov	x0, x22
100cfb338:     	mov	w1, #0x2                ; =2
100cfb33c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfb340:     	ldr	x8, [x25]
100cfb344:     	add	x8, x8, #0x1
100cfb348:     	str	x8, [x25]
100cfb34c:     	ldr	x8, [x20]
100cfb350:     	add	x8, x8, #0x1
100cfb354:     	str	x8, [x20]
100cfb358:     	stp	x25, x20, [x0, #0x18]
100cfb35c:     	ldr	x8, [x19]
100cfb360:     	add	x8, x8, #0x1
100cfb364:     	str	x8, [x19]
100cfb368:     	stp	x24, x0, [sp, #0x30]
100cfb36c:     	str	x19, [sp, #0x40]
100cfb370:     	add	x1, sp, #0x30
100cfb374:     	mov	x0, x22
100cfb378:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfb37c:     	cbz	x0, 0x100cfb3f0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x1f8>
100cfb380:     	mov	x24, x0
100cfb384:     	ldr	x8, [x22, #0x38]
100cfb388:     	ldr	x9, [x8, #0x8]
100cfb38c:     	ldp	x22, x9, [x9, #0x28]
100cfb390:     	str	x9, [x8, #0x8]
100cfb394:     	mov	w8, #-0x1               ; =-1
100cfb398:     	str	w8, [x22, #0x40]
100cfb39c:     	ldr	x0, [x22, #0x10]
100cfb3a0:     	cbz	x0, 0x100cfb3b8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x1c0>
100cfb3a4:     	str	xzr, [x22, #0x10]
100cfb3a8:     	ldr	x8, [x0]
100cfb3ac:     	subs	x8, x8, #0x1
100cfb3b0:     	str	x8, [x0]
100cfb3b4:     	b.eq	0x100cfb628 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x430>
100cfb3b8:     	ldr	x8, [x22]
100cfb3bc:     	subs	x8, x8, #0x1
100cfb3c0:     	str	x8, [x22]
100cfb3c4:     	b.eq	0x100cfb644 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x44c>
100cfb3c8:     	str	xzr, [x22, #0x88]
100cfb3cc:     	ldr	x8, [x21]
100cfb3d0:     	subs	x8, x8, #0x1
100cfb3d4:     	str	x8, [x21]
100cfb3d8:     	b.eq	0x100cfb668 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x470>
100cfb3dc:     	ldr	x8, [x20]
100cfb3e0:     	subs	x8, x8, #0x1
100cfb3e4:     	str	x8, [x20]
100cfb3e8:     	b.ne	0x100cfb698 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4a0>
100cfb3ec:     	b	0x100cfb688 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x490>
100cfb3f0:     	ldr	q0, [x22, #0x60]
100cfb3f4:     	str	q0, [sp, #0x20]
100cfb3f8:     	ldr	x25, [x22, #0x70]
100cfb3fc:     	stp	xzr, xzr, [x22, #0x68]
100cfb400:     	str	xzr, [x22, #0x60]
100cfb404:     	cbz	x25, 0x100cfb444 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x24c>
100cfb408:     	ldr	x8, [x25, #0x18]
100cfb40c:     	cmp	x8, x23
100cfb410:     	b.eq	0x100cfb458 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x260>
100cfb414:     	mov	x0, x23
100cfb418:     	mov	w1, #0xea               ; =234
100cfb41c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfb420:     	mov	x24, x0
100cfb424:     	str	x25, [x0, #0x10]
100cfb428:     	ldr	x8, [x25]
100cfb42c:     	cbnz	x8, 0x100cfb45c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x264>
100cfb430:     	ldr	x8, [x25, #0x8]
100cfb434:     	ldr	x8, [x8, #0x30]
100cfb438:     	mov	x0, x25
100cfb43c:     	blr	x8
100cfb440:     	b	0x100cfb45c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x264>
100cfb444:     	mov	x0, x23
100cfb448:     	mov	w1, #0xea               ; =234
100cfb44c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfb450:     	mov	x24, x0
100cfb454:     	b	0x100cfb45c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x264>
100cfb458:     	mov	x24, x25
100cfb45c:     	stp	x20, x19, [sp, #0x8]
100cfb460:     	str	x21, [sp]
100cfb464:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfb468:     	add	x1, x1, #0x97d
100cfb46c:     	mov	x0, x23
100cfb470:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfb474:     	ldr	x0, [x26, #0x8b8]
100cfb478:     	cmp	x23, x0
100cfb47c:     	b.ne	0x100cfb4a0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x2a8>
100cfb480:     	ldr	x8, [x0]
100cfb484:     	subs	x8, x8, #0x1
100cfb488:     	str	x8, [x0]
100cfb48c:     	b.ne	0x100cfb49c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x2a4>
100cfb490:     	ldr	x8, [x0, #0x8]
100cfb494:     	ldr	x8, [x8, #0x30]
100cfb498:     	blr	x8
100cfb49c:     	str	xzr, [x26, #0x8b8]
100cfb4a0:     	ldr	x8, [x22, #0x38]
100cfb4a4:     	ldr	x9, [x8, #0x8]
100cfb4a8:     	ldp	x23, x9, [x9, #0x28]
100cfb4ac:     	str	x9, [x8, #0x8]
100cfb4b0:     	mov	w8, #-0x1               ; =-1
100cfb4b4:     	str	w8, [x23, #0x40]
100cfb4b8:     	ldr	x0, [x23, #0x10]
100cfb4bc:     	cbz	x0, 0x100cfb4d4 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x2dc>
100cfb4c0:     	str	xzr, [x23, #0x10]
100cfb4c4:     	ldr	x8, [x0]
100cfb4c8:     	subs	x8, x8, #0x1
100cfb4cc:     	str	x8, [x0]
100cfb4d0:     	b.eq	0x100cfb534 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x33c>
100cfb4d4:     	ldr	x8, [x23]
100cfb4d8:     	subs	x8, x8, #0x1
100cfb4dc:     	str	x8, [x23]
100cfb4e0:     	b.eq	0x100cfb550 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x358>
100cfb4e4:     	str	xzr, [x23, #0x88]
100cfb4e8:     	ldr	x8, [x21]
100cfb4ec:     	subs	x8, x8, #0x1
100cfb4f0:     	str	x8, [x21]
100cfb4f4:     	b.eq	0x100cfb574 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x37c>
100cfb4f8:     	ldr	x8, [x20]
100cfb4fc:     	subs	x8, x8, #0x1
100cfb500:     	str	x8, [x20]
100cfb504:     	b.eq	0x100cfb594 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x39c>
100cfb508:     	ldr	x8, [x19]
100cfb50c:     	subs	x8, x8, #0x1
100cfb510:     	str	x8, [x19]
100cfb514:     	b.eq	0x100cfb5b4 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x3bc>
100cfb518:     	ldp	x0, x20, [x22, #0x60]
100cfb51c:     	ldr	x19, [x22, #0x70]
100cfb520:     	ldr	q0, [sp, #0x20]
100cfb524:     	str	q0, [x22, #0x60]
100cfb528:     	str	x24, [x22, #0x70]
100cfb52c:     	cbnz	x0, 0x100cfb5dc <_impl_backend$services$outbound_http_transport$$$function__16_post+0x3e4>
100cfb530:     	b	0x100cfb5f8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x400>
100cfb534:     	ldr	x8, [x0, #0x8]
100cfb538:     	ldr	x8, [x8, #0x30]
100cfb53c:     	blr	x8
100cfb540:     	ldr	x8, [x23]
100cfb544:     	subs	x8, x8, #0x1
100cfb548:     	str	x8, [x23]
100cfb54c:     	b.ne	0x100cfb4e4 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x2ec>
100cfb550:     	ldr	x8, [x23, #0x8]
100cfb554:     	ldr	x8, [x8, #0x30]
100cfb558:     	mov	x0, x23
100cfb55c:     	blr	x8
100cfb560:     	str	xzr, [x23, #0x88]
100cfb564:     	ldr	x8, [x21]
100cfb568:     	subs	x8, x8, #0x1
100cfb56c:     	str	x8, [x21]
100cfb570:     	b.ne	0x100cfb4f8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x300>
100cfb574:     	ldr	x8, [x21, #0x8]
100cfb578:     	ldr	x8, [x8, #0x30]
100cfb57c:     	mov	x0, x21
100cfb580:     	blr	x8
100cfb584:     	ldr	x8, [x20]
100cfb588:     	subs	x8, x8, #0x1
100cfb58c:     	str	x8, [x20]
100cfb590:     	b.ne	0x100cfb508 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x310>
100cfb594:     	ldr	x8, [x20, #0x8]
100cfb598:     	ldr	x8, [x8, #0x30]
100cfb59c:     	mov	x0, x20
100cfb5a0:     	blr	x8
100cfb5a4:     	ldr	x8, [x19]
100cfb5a8:     	subs	x8, x8, #0x1
100cfb5ac:     	str	x8, [x19]
100cfb5b0:     	b.ne	0x100cfb518 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x320>
100cfb5b4:     	ldr	x8, [x19, #0x8]
100cfb5b8:     	ldr	x8, [x8, #0x30]
100cfb5bc:     	mov	x0, x19
100cfb5c0:     	blr	x8
100cfb5c4:     	ldp	x0, x20, [x22, #0x60]
100cfb5c8:     	ldr	x19, [x22, #0x70]
100cfb5cc:     	ldr	q0, [sp, #0x20]
100cfb5d0:     	str	q0, [x22, #0x60]
100cfb5d4:     	str	x24, [x22, #0x70]
100cfb5d8:     	cbz	x0, 0x100cfb5f8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x400>
100cfb5dc:     	ldr	x8, [x0]
100cfb5e0:     	subs	x8, x8, #0x1
100cfb5e4:     	str	x8, [x0]
100cfb5e8:     	b.ne	0x100cfb5f8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x400>
100cfb5ec:     	ldr	x8, [x0, #0x8]
100cfb5f0:     	ldr	x8, [x8, #0x30]
100cfb5f4:     	blr	x8
100cfb5f8:     	cbz	x20, 0x100cfb61c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x424>
100cfb5fc:     	ldr	x8, [x20]
100cfb600:     	subs	x8, x8, #0x1
100cfb604:     	str	x8, [x20]
100cfb608:     	b.ne	0x100cfb61c <_impl_backend$services$outbound_http_transport$$$function__16_post+0x424>
100cfb60c:     	ldr	x8, [x20, #0x8]
100cfb610:     	ldr	x8, [x8, #0x30]
100cfb614:     	mov	x0, x20
100cfb618:     	blr	x8
100cfb61c:     	mov	x24, #0x0               ; =0
100cfb620:     	cbnz	x19, 0x100cfb698 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4a0>
100cfb624:     	b	0x100cfb6b8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4c0>
100cfb628:     	ldr	x8, [x0, #0x8]
100cfb62c:     	ldr	x8, [x8, #0x30]
100cfb630:     	blr	x8
100cfb634:     	ldr	x8, [x22]
100cfb638:     	subs	x8, x8, #0x1
100cfb63c:     	str	x8, [x22]
100cfb640:     	b.ne	0x100cfb3c8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x1d0>
100cfb644:     	ldr	x8, [x22, #0x8]
100cfb648:     	ldr	x8, [x8, #0x30]
100cfb64c:     	mov	x0, x22
100cfb650:     	blr	x8
100cfb654:     	str	xzr, [x22, #0x88]
100cfb658:     	ldr	x8, [x21]
100cfb65c:     	subs	x8, x8, #0x1
100cfb660:     	str	x8, [x21]
100cfb664:     	b.ne	0x100cfb3dc <_impl_backend$services$outbound_http_transport$$$function__16_post+0x1e4>
100cfb668:     	ldr	x8, [x21, #0x8]
100cfb66c:     	ldr	x8, [x8, #0x30]
100cfb670:     	mov	x0, x21
100cfb674:     	blr	x8
100cfb678:     	ldr	x8, [x20]
100cfb67c:     	subs	x8, x8, #0x1
100cfb680:     	str	x8, [x20]
100cfb684:     	b.ne	0x100cfb698 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4a0>
100cfb688:     	ldr	x8, [x20, #0x8]
100cfb68c:     	ldr	x8, [x8, #0x30]
100cfb690:     	mov	x0, x20
100cfb694:     	blr	x8
100cfb698:     	ldr	x8, [x19]
100cfb69c:     	subs	x8, x8, #0x1
100cfb6a0:     	str	x8, [x19]
100cfb6a4:     	b.ne	0x100cfb6b8 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4c0>
100cfb6a8:     	ldr	x8, [x19, #0x8]
100cfb6ac:     	ldr	x8, [x8, #0x30]
100cfb6b0:     	mov	x0, x19
100cfb6b4:     	blr	x8
100cfb6b8:     	ldr	x8, [sp, #0x48]
100cfb6bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfb6c0:     	ldr	x9, [x9, #0x10]
100cfb6c4:     	ldr	x9, [x9]
100cfb6c8:     	cmp	x9, x8
100cfb6cc:     	b.ne	0x100cfb6f0 <_impl_backend$services$outbound_http_transport$$$function__16_post+0x4f8>
100cfb6d0:     	mov	x0, x24
100cfb6d4:     	ldp	x29, x30, [sp, #0x90]
100cfb6d8:     	ldp	x20, x19, [sp, #0x80]
100cfb6dc:     	ldp	x22, x21, [sp, #0x70]
100cfb6e0:     	ldp	x24, x23, [sp, #0x60]
100cfb6e4:     	ldp	x26, x25, [sp, #0x50]
100cfb6e8:     	add	sp, sp, #0xa0
100cfb6ec:     	ret
100cfb6f0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfb6f4 <_impl_backend$services$outbound_http_transport$$$function__17_put>:
100cfb6f4:     	sub	sp, sp, #0xa0
100cfb6f8:     	stp	x26, x25, [sp, #0x50]
100cfb6fc:     	stp	x24, x23, [sp, #0x60]
100cfb700:     	stp	x22, x21, [sp, #0x70]
100cfb704:     	stp	x20, x19, [sp, #0x80]
100cfb708:     	stp	x29, x30, [sp, #0x90]
100cfb70c:     	add	x29, sp, #0x90
100cfb710:     	mov	x22, x0
100cfb714:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfb718:     	ldr	x8, [x8, #0x10]
100cfb71c:     	ldr	x8, [x8]
100cfb720:     	str	x8, [sp, #0x48]
100cfb724:     	ldp	x21, x20, [x2]
100cfb728:     	ldr	x19, [x2, #0x10]
100cfb72c:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb730:     	ldr	x23, [x26, #0x8c0]
100cfb734:     	cbz	x23, 0x100cfb774 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x80>
100cfb738:     	ldr	x8, [x23]
100cfb73c:     	cmp	x8, #0x2
100cfb740:     	b.lt	0x100cfb750 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x5c>
100cfb744:     	sub	x8, x8, #0x1
100cfb748:     	str	x8, [x23]
100cfb74c:     	b	0x100cfb774 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x80>
100cfb750:     	ldr	x9, [x23, #0x10]
100cfb754:     	cbz	x9, 0x100cfb79c <_impl_backend$services$outbound_http_transport$$$function__17_put+0xa8>
100cfb758:     	subs	x8, x8, #0x1
100cfb75c:     	str	x8, [x23]
100cfb760:     	b.ne	0x100cfb774 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x80>
100cfb764:     	ldr	x8, [x23, #0x8]
100cfb768:     	ldr	x8, [x8, #0x30]
100cfb76c:     	mov	x0, x23
100cfb770:     	blr	x8
100cfb774:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb778:     	add	x24, x24, #0x788
100cfb77c:     	ldr	x1, [x24]
100cfb780:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfb784:     	ldr	x2, [x8, #0xd10]
100cfb788:     	mov	x0, x22
100cfb78c:     	mov	w3, #0x18               ; =24
100cfb790:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfb794:     	mov	x23, x0
100cfb798:     	str	x0, [x24, #0x138]
100cfb79c:     	ldr	x9, [x22, #0x38]
100cfb7a0:     	add	x10, x23, #0x58
100cfb7a4:     	ldr	x8, [x9, #0x8]
100cfb7a8:     	str	x8, [x23, #0x88]
100cfb7ac:     	str	x10, [x9, #0x8]
100cfb7b0:     	cbz	x8, 0x100cfb7fc <_impl_backend$services$outbound_http_transport$$$function__17_put+0x108>
100cfb7b4:     	ldrb	w9, [x8, #0x45]
100cfb7b8:     	cmp	w9, #0x1
100cfb7bc:     	b.eq	0x100cfb7dc <_impl_backend$services$outbound_http_transport$$$function__17_put+0xe8>
100cfb7c0:     	ldr	x9, [x8, #0x38]
100cfb7c4:     	ldr	x10, [x8, #0x20]
100cfb7c8:     	ldrsw	x11, [x10, #0xa8]
100cfb7cc:     	add	x10, x10, x11, lsl #1
100cfb7d0:     	add	x10, x10, #0xb8
100cfb7d4:     	cmp	x9, x10
100cfb7d8:     	b.lo	0x100cfb7fc <_impl_backend$services$outbound_http_transport$$$function__17_put+0x108>
100cfb7dc:     	ldr	x9, [x23, #0x80]
100cfb7e0:     	cbz	x9, 0x100cfb7fc <_impl_backend$services$outbound_http_transport$$$function__17_put+0x108>
100cfb7e4:     	ldr	x8, [x8, #0x28]
100cfb7e8:     	str	x8, [x9, #0x10]
100cfb7ec:     	cbz	x8, 0x100cfb7fc <_impl_backend$services$outbound_http_transport$$$function__17_put+0x108>
100cfb7f0:     	ldr	x9, [x8]
100cfb7f4:     	add	x9, x9, #0x1
100cfb7f8:     	str	x9, [x8]
100cfb7fc:     	str	wzr, [x23, #0x40]
100cfb800:     	ldr	x8, [x23]
100cfb804:     	add	x8, x8, #0x1
100cfb808:     	str	x8, [x23]
100cfb80c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb810:     	ldr	x2, [x8, #0xc88]
100cfb814:     	mov	x0, x22
100cfb818:     	mov	x1, x21
100cfb81c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfb820:     	cbz	x0, 0x100cfb8ec <_impl_backend$services$outbound_http_transport$$$function__17_put+0x1f8>
100cfb824:     	mov	x24, x0
100cfb828:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfb82c:     	ldr	x25, [x8, #0xca0]
100cfb830:     	mov	x0, x22
100cfb834:     	mov	w1, #0x2                ; =2
100cfb838:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfb83c:     	ldr	x8, [x25]
100cfb840:     	add	x8, x8, #0x1
100cfb844:     	str	x8, [x25]
100cfb848:     	ldr	x8, [x20]
100cfb84c:     	add	x8, x8, #0x1
100cfb850:     	str	x8, [x20]
100cfb854:     	stp	x25, x20, [x0, #0x18]
100cfb858:     	ldr	x8, [x19]
100cfb85c:     	add	x8, x8, #0x1
100cfb860:     	str	x8, [x19]
100cfb864:     	stp	x24, x0, [sp, #0x30]
100cfb868:     	str	x19, [sp, #0x40]
100cfb86c:     	add	x1, sp, #0x30
100cfb870:     	mov	x0, x22
100cfb874:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfb878:     	cbz	x0, 0x100cfb8ec <_impl_backend$services$outbound_http_transport$$$function__17_put+0x1f8>
100cfb87c:     	mov	x24, x0
100cfb880:     	ldr	x8, [x22, #0x38]
100cfb884:     	ldr	x9, [x8, #0x8]
100cfb888:     	ldp	x22, x9, [x9, #0x28]
100cfb88c:     	str	x9, [x8, #0x8]
100cfb890:     	mov	w8, #-0x1               ; =-1
100cfb894:     	str	w8, [x22, #0x40]
100cfb898:     	ldr	x0, [x22, #0x10]
100cfb89c:     	cbz	x0, 0x100cfb8b4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x1c0>
100cfb8a0:     	str	xzr, [x22, #0x10]
100cfb8a4:     	ldr	x8, [x0]
100cfb8a8:     	subs	x8, x8, #0x1
100cfb8ac:     	str	x8, [x0]
100cfb8b0:     	b.eq	0x100cfbb24 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x430>
100cfb8b4:     	ldr	x8, [x22]
100cfb8b8:     	subs	x8, x8, #0x1
100cfb8bc:     	str	x8, [x22]
100cfb8c0:     	b.eq	0x100cfbb40 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x44c>
100cfb8c4:     	str	xzr, [x22, #0x88]
100cfb8c8:     	ldr	x8, [x21]
100cfb8cc:     	subs	x8, x8, #0x1
100cfb8d0:     	str	x8, [x21]
100cfb8d4:     	b.eq	0x100cfbb64 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x470>
100cfb8d8:     	ldr	x8, [x20]
100cfb8dc:     	subs	x8, x8, #0x1
100cfb8e0:     	str	x8, [x20]
100cfb8e4:     	b.ne	0x100cfbb94 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4a0>
100cfb8e8:     	b	0x100cfbb84 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x490>
100cfb8ec:     	ldr	q0, [x22, #0x60]
100cfb8f0:     	str	q0, [sp, #0x20]
100cfb8f4:     	ldr	x25, [x22, #0x70]
100cfb8f8:     	stp	xzr, xzr, [x22, #0x68]
100cfb8fc:     	str	xzr, [x22, #0x60]
100cfb900:     	cbz	x25, 0x100cfb940 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x24c>
100cfb904:     	ldr	x8, [x25, #0x18]
100cfb908:     	cmp	x8, x23
100cfb90c:     	b.eq	0x100cfb954 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x260>
100cfb910:     	mov	x0, x23
100cfb914:     	mov	w1, #0xed               ; =237
100cfb918:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfb91c:     	mov	x24, x0
100cfb920:     	str	x25, [x0, #0x10]
100cfb924:     	ldr	x8, [x25]
100cfb928:     	cbnz	x8, 0x100cfb958 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x264>
100cfb92c:     	ldr	x8, [x25, #0x8]
100cfb930:     	ldr	x8, [x8, #0x30]
100cfb934:     	mov	x0, x25
100cfb938:     	blr	x8
100cfb93c:     	b	0x100cfb958 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x264>
100cfb940:     	mov	x0, x23
100cfb944:     	mov	w1, #0xed               ; =237
100cfb948:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfb94c:     	mov	x24, x0
100cfb950:     	b	0x100cfb958 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x264>
100cfb954:     	mov	x24, x25
100cfb958:     	stp	x20, x19, [sp, #0x8]
100cfb95c:     	str	x21, [sp]
100cfb960:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfb964:     	add	x1, x1, #0x97d
100cfb968:     	mov	x0, x23
100cfb96c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfb970:     	ldr	x0, [x26, #0x8c0]
100cfb974:     	cmp	x23, x0
100cfb978:     	b.ne	0x100cfb99c <_impl_backend$services$outbound_http_transport$$$function__17_put+0x2a8>
100cfb97c:     	ldr	x8, [x0]
100cfb980:     	subs	x8, x8, #0x1
100cfb984:     	str	x8, [x0]
100cfb988:     	b.ne	0x100cfb998 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x2a4>
100cfb98c:     	ldr	x8, [x0, #0x8]
100cfb990:     	ldr	x8, [x8, #0x30]
100cfb994:     	blr	x8
100cfb998:     	str	xzr, [x26, #0x8c0]
100cfb99c:     	ldr	x8, [x22, #0x38]
100cfb9a0:     	ldr	x9, [x8, #0x8]
100cfb9a4:     	ldp	x23, x9, [x9, #0x28]
100cfb9a8:     	str	x9, [x8, #0x8]
100cfb9ac:     	mov	w8, #-0x1               ; =-1
100cfb9b0:     	str	w8, [x23, #0x40]
100cfb9b4:     	ldr	x0, [x23, #0x10]
100cfb9b8:     	cbz	x0, 0x100cfb9d0 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x2dc>
100cfb9bc:     	str	xzr, [x23, #0x10]
100cfb9c0:     	ldr	x8, [x0]
100cfb9c4:     	subs	x8, x8, #0x1
100cfb9c8:     	str	x8, [x0]
100cfb9cc:     	b.eq	0x100cfba30 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x33c>
100cfb9d0:     	ldr	x8, [x23]
100cfb9d4:     	subs	x8, x8, #0x1
100cfb9d8:     	str	x8, [x23]
100cfb9dc:     	b.eq	0x100cfba4c <_impl_backend$services$outbound_http_transport$$$function__17_put+0x358>
100cfb9e0:     	str	xzr, [x23, #0x88]
100cfb9e4:     	ldr	x8, [x21]
100cfb9e8:     	subs	x8, x8, #0x1
100cfb9ec:     	str	x8, [x21]
100cfb9f0:     	b.eq	0x100cfba70 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x37c>
100cfb9f4:     	ldr	x8, [x20]
100cfb9f8:     	subs	x8, x8, #0x1
100cfb9fc:     	str	x8, [x20]
100cfba00:     	b.eq	0x100cfba90 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x39c>
100cfba04:     	ldr	x8, [x19]
100cfba08:     	subs	x8, x8, #0x1
100cfba0c:     	str	x8, [x19]
100cfba10:     	b.eq	0x100cfbab0 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x3bc>
100cfba14:     	ldp	x0, x20, [x22, #0x60]
100cfba18:     	ldr	x19, [x22, #0x70]
100cfba1c:     	ldr	q0, [sp, #0x20]
100cfba20:     	str	q0, [x22, #0x60]
100cfba24:     	str	x24, [x22, #0x70]
100cfba28:     	cbnz	x0, 0x100cfbad8 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x3e4>
100cfba2c:     	b	0x100cfbaf4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x400>
100cfba30:     	ldr	x8, [x0, #0x8]
100cfba34:     	ldr	x8, [x8, #0x30]
100cfba38:     	blr	x8
100cfba3c:     	ldr	x8, [x23]
100cfba40:     	subs	x8, x8, #0x1
100cfba44:     	str	x8, [x23]
100cfba48:     	b.ne	0x100cfb9e0 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x2ec>
100cfba4c:     	ldr	x8, [x23, #0x8]
100cfba50:     	ldr	x8, [x8, #0x30]
100cfba54:     	mov	x0, x23
100cfba58:     	blr	x8
100cfba5c:     	str	xzr, [x23, #0x88]
100cfba60:     	ldr	x8, [x21]
100cfba64:     	subs	x8, x8, #0x1
100cfba68:     	str	x8, [x21]
100cfba6c:     	b.ne	0x100cfb9f4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x300>
100cfba70:     	ldr	x8, [x21, #0x8]
100cfba74:     	ldr	x8, [x8, #0x30]
100cfba78:     	mov	x0, x21
100cfba7c:     	blr	x8
100cfba80:     	ldr	x8, [x20]
100cfba84:     	subs	x8, x8, #0x1
100cfba88:     	str	x8, [x20]
100cfba8c:     	b.ne	0x100cfba04 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x310>
100cfba90:     	ldr	x8, [x20, #0x8]
100cfba94:     	ldr	x8, [x8, #0x30]
100cfba98:     	mov	x0, x20
100cfba9c:     	blr	x8
100cfbaa0:     	ldr	x8, [x19]
100cfbaa4:     	subs	x8, x8, #0x1
100cfbaa8:     	str	x8, [x19]
100cfbaac:     	b.ne	0x100cfba14 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x320>
100cfbab0:     	ldr	x8, [x19, #0x8]
100cfbab4:     	ldr	x8, [x8, #0x30]
100cfbab8:     	mov	x0, x19
100cfbabc:     	blr	x8
100cfbac0:     	ldp	x0, x20, [x22, #0x60]
100cfbac4:     	ldr	x19, [x22, #0x70]
100cfbac8:     	ldr	q0, [sp, #0x20]
100cfbacc:     	str	q0, [x22, #0x60]
100cfbad0:     	str	x24, [x22, #0x70]
100cfbad4:     	cbz	x0, 0x100cfbaf4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x400>
100cfbad8:     	ldr	x8, [x0]
100cfbadc:     	subs	x8, x8, #0x1
100cfbae0:     	str	x8, [x0]
100cfbae4:     	b.ne	0x100cfbaf4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x400>
100cfbae8:     	ldr	x8, [x0, #0x8]
100cfbaec:     	ldr	x8, [x8, #0x30]
100cfbaf0:     	blr	x8
100cfbaf4:     	cbz	x20, 0x100cfbb18 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x424>
100cfbaf8:     	ldr	x8, [x20]
100cfbafc:     	subs	x8, x8, #0x1
100cfbb00:     	str	x8, [x20]
100cfbb04:     	b.ne	0x100cfbb18 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x424>
100cfbb08:     	ldr	x8, [x20, #0x8]
100cfbb0c:     	ldr	x8, [x8, #0x30]
100cfbb10:     	mov	x0, x20
100cfbb14:     	blr	x8
100cfbb18:     	mov	x24, #0x0               ; =0
100cfbb1c:     	cbnz	x19, 0x100cfbb94 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4a0>
100cfbb20:     	b	0x100cfbbb4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4c0>
100cfbb24:     	ldr	x8, [x0, #0x8]
100cfbb28:     	ldr	x8, [x8, #0x30]
100cfbb2c:     	blr	x8
100cfbb30:     	ldr	x8, [x22]
100cfbb34:     	subs	x8, x8, #0x1
100cfbb38:     	str	x8, [x22]
100cfbb3c:     	b.ne	0x100cfb8c4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x1d0>
100cfbb40:     	ldr	x8, [x22, #0x8]
100cfbb44:     	ldr	x8, [x8, #0x30]
100cfbb48:     	mov	x0, x22
100cfbb4c:     	blr	x8
100cfbb50:     	str	xzr, [x22, #0x88]
100cfbb54:     	ldr	x8, [x21]
100cfbb58:     	subs	x8, x8, #0x1
100cfbb5c:     	str	x8, [x21]
100cfbb60:     	b.ne	0x100cfb8d8 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x1e4>
100cfbb64:     	ldr	x8, [x21, #0x8]
100cfbb68:     	ldr	x8, [x8, #0x30]
100cfbb6c:     	mov	x0, x21
100cfbb70:     	blr	x8
100cfbb74:     	ldr	x8, [x20]
100cfbb78:     	subs	x8, x8, #0x1
100cfbb7c:     	str	x8, [x20]
100cfbb80:     	b.ne	0x100cfbb94 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4a0>
100cfbb84:     	ldr	x8, [x20, #0x8]
100cfbb88:     	ldr	x8, [x8, #0x30]
100cfbb8c:     	mov	x0, x20
100cfbb90:     	blr	x8
100cfbb94:     	ldr	x8, [x19]
100cfbb98:     	subs	x8, x8, #0x1
100cfbb9c:     	str	x8, [x19]
100cfbba0:     	b.ne	0x100cfbbb4 <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4c0>
100cfbba4:     	ldr	x8, [x19, #0x8]
100cfbba8:     	ldr	x8, [x8, #0x30]
100cfbbac:     	mov	x0, x19
100cfbbb0:     	blr	x8
100cfbbb4:     	ldr	x8, [sp, #0x48]
100cfbbb8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfbbbc:     	ldr	x9, [x9, #0x10]
100cfbbc0:     	ldr	x9, [x9]
100cfbbc4:     	cmp	x9, x8
100cfbbc8:     	b.ne	0x100cfbbec <_impl_backend$services$outbound_http_transport$$$function__17_put+0x4f8>
100cfbbcc:     	mov	x0, x24
100cfbbd0:     	ldp	x29, x30, [sp, #0x90]
100cfbbd4:     	ldp	x20, x19, [sp, #0x80]
100cfbbd8:     	ldp	x22, x21, [sp, #0x70]
100cfbbdc:     	ldp	x24, x23, [sp, #0x60]
100cfbbe0:     	ldp	x26, x25, [sp, #0x50]
100cfbbe4:     	add	sp, sp, #0xa0
100cfbbe8:     	ret
100cfbbec:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfbbf0 <_impl_backend$services$outbound_http_transport$$$function__18_patch>:
100cfbbf0:     	sub	sp, sp, #0xa0
100cfbbf4:     	stp	x26, x25, [sp, #0x50]
100cfbbf8:     	stp	x24, x23, [sp, #0x60]
100cfbbfc:     	stp	x22, x21, [sp, #0x70]
100cfbc00:     	stp	x20, x19, [sp, #0x80]
100cfbc04:     	stp	x29, x30, [sp, #0x90]
100cfbc08:     	add	x29, sp, #0x90
100cfbc0c:     	mov	x22, x0
100cfbc10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfbc14:     	ldr	x8, [x8, #0x10]
100cfbc18:     	ldr	x8, [x8]
100cfbc1c:     	str	x8, [sp, #0x48]
100cfbc20:     	ldp	x21, x20, [x2]
100cfbc24:     	ldr	x19, [x2, #0x10]
100cfbc28:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfbc2c:     	ldr	x23, [x26, #0x8c8]
100cfbc30:     	cbz	x23, 0x100cfbc70 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x80>
100cfbc34:     	ldr	x8, [x23]
100cfbc38:     	cmp	x8, #0x2
100cfbc3c:     	b.lt	0x100cfbc4c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x5c>
100cfbc40:     	sub	x8, x8, #0x1
100cfbc44:     	str	x8, [x23]
100cfbc48:     	b	0x100cfbc70 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x80>
100cfbc4c:     	ldr	x9, [x23, #0x10]
100cfbc50:     	cbz	x9, 0x100cfbc98 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0xa8>
100cfbc54:     	subs	x8, x8, #0x1
100cfbc58:     	str	x8, [x23]
100cfbc5c:     	b.ne	0x100cfbc70 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x80>
100cfbc60:     	ldr	x8, [x23, #0x8]
100cfbc64:     	ldr	x8, [x8, #0x30]
100cfbc68:     	mov	x0, x23
100cfbc6c:     	blr	x8
100cfbc70:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfbc74:     	add	x24, x24, #0x770
100cfbc78:     	ldr	x1, [x24]
100cfbc7c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfbc80:     	ldr	x2, [x8, #0xd10]
100cfbc84:     	mov	x0, x22
100cfbc88:     	mov	w3, #0x18               ; =24
100cfbc8c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfbc90:     	mov	x23, x0
100cfbc94:     	str	x0, [x24, #0x158]
100cfbc98:     	ldr	x9, [x22, #0x38]
100cfbc9c:     	add	x10, x23, #0x58
100cfbca0:     	ldr	x8, [x9, #0x8]
100cfbca4:     	str	x8, [x23, #0x88]
100cfbca8:     	str	x10, [x9, #0x8]
100cfbcac:     	cbz	x8, 0x100cfbcf8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x108>
100cfbcb0:     	ldrb	w9, [x8, #0x45]
100cfbcb4:     	cmp	w9, #0x1
100cfbcb8:     	b.eq	0x100cfbcd8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0xe8>
100cfbcbc:     	ldr	x9, [x8, #0x38]
100cfbcc0:     	ldr	x10, [x8, #0x20]
100cfbcc4:     	ldrsw	x11, [x10, #0xa8]
100cfbcc8:     	add	x10, x10, x11, lsl #1
100cfbccc:     	add	x10, x10, #0xb8
100cfbcd0:     	cmp	x9, x10
100cfbcd4:     	b.lo	0x100cfbcf8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x108>
100cfbcd8:     	ldr	x9, [x23, #0x80]
100cfbcdc:     	cbz	x9, 0x100cfbcf8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x108>
100cfbce0:     	ldr	x8, [x8, #0x28]
100cfbce4:     	str	x8, [x9, #0x10]
100cfbce8:     	cbz	x8, 0x100cfbcf8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x108>
100cfbcec:     	ldr	x9, [x8]
100cfbcf0:     	add	x9, x9, #0x1
100cfbcf4:     	str	x9, [x8]
100cfbcf8:     	str	wzr, [x23, #0x40]
100cfbcfc:     	ldr	x8, [x23]
100cfbd00:     	add	x8, x8, #0x1
100cfbd04:     	str	x8, [x23]
100cfbd08:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfbd0c:     	ldr	x2, [x8, #0xc88]
100cfbd10:     	mov	x0, x22
100cfbd14:     	mov	x1, x21
100cfbd18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfbd1c:     	cbz	x0, 0x100cfbde8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x1f8>
100cfbd20:     	mov	x24, x0
100cfbd24:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfbd28:     	ldr	x25, [x8, #0xca8]
100cfbd2c:     	mov	x0, x22
100cfbd30:     	mov	w1, #0x2                ; =2
100cfbd34:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfbd38:     	ldr	x8, [x25]
100cfbd3c:     	add	x8, x8, #0x1
100cfbd40:     	str	x8, [x25]
100cfbd44:     	ldr	x8, [x20]
100cfbd48:     	add	x8, x8, #0x1
100cfbd4c:     	str	x8, [x20]
100cfbd50:     	stp	x25, x20, [x0, #0x18]
100cfbd54:     	ldr	x8, [x19]
100cfbd58:     	add	x8, x8, #0x1
100cfbd5c:     	str	x8, [x19]
100cfbd60:     	stp	x24, x0, [sp, #0x30]
100cfbd64:     	str	x19, [sp, #0x40]
100cfbd68:     	add	x1, sp, #0x30
100cfbd6c:     	mov	x0, x22
100cfbd70:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfbd74:     	cbz	x0, 0x100cfbde8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x1f8>
100cfbd78:     	mov	x24, x0
100cfbd7c:     	ldr	x8, [x22, #0x38]
100cfbd80:     	ldr	x9, [x8, #0x8]
100cfbd84:     	ldp	x22, x9, [x9, #0x28]
100cfbd88:     	str	x9, [x8, #0x8]
100cfbd8c:     	mov	w8, #-0x1               ; =-1
100cfbd90:     	str	w8, [x22, #0x40]
100cfbd94:     	ldr	x0, [x22, #0x10]
100cfbd98:     	cbz	x0, 0x100cfbdb0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x1c0>
100cfbd9c:     	str	xzr, [x22, #0x10]
100cfbda0:     	ldr	x8, [x0]
100cfbda4:     	subs	x8, x8, #0x1
100cfbda8:     	str	x8, [x0]
100cfbdac:     	b.eq	0x100cfc020 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x430>
100cfbdb0:     	ldr	x8, [x22]
100cfbdb4:     	subs	x8, x8, #0x1
100cfbdb8:     	str	x8, [x22]
100cfbdbc:     	b.eq	0x100cfc03c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x44c>
100cfbdc0:     	str	xzr, [x22, #0x88]
100cfbdc4:     	ldr	x8, [x21]
100cfbdc8:     	subs	x8, x8, #0x1
100cfbdcc:     	str	x8, [x21]
100cfbdd0:     	b.eq	0x100cfc060 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x470>
100cfbdd4:     	ldr	x8, [x20]
100cfbdd8:     	subs	x8, x8, #0x1
100cfbddc:     	str	x8, [x20]
100cfbde0:     	b.ne	0x100cfc090 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4a0>
100cfbde4:     	b	0x100cfc080 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x490>
100cfbde8:     	ldr	q0, [x22, #0x60]
100cfbdec:     	str	q0, [sp, #0x20]
100cfbdf0:     	ldr	x25, [x22, #0x70]
100cfbdf4:     	stp	xzr, xzr, [x22, #0x68]
100cfbdf8:     	str	xzr, [x22, #0x60]
100cfbdfc:     	cbz	x25, 0x100cfbe3c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x24c>
100cfbe00:     	ldr	x8, [x25, #0x18]
100cfbe04:     	cmp	x8, x23
100cfbe08:     	b.eq	0x100cfbe50 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x260>
100cfbe0c:     	mov	x0, x23
100cfbe10:     	mov	w1, #0xf0               ; =240
100cfbe14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfbe18:     	mov	x24, x0
100cfbe1c:     	str	x25, [x0, #0x10]
100cfbe20:     	ldr	x8, [x25]
100cfbe24:     	cbnz	x8, 0x100cfbe54 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x264>
100cfbe28:     	ldr	x8, [x25, #0x8]
100cfbe2c:     	ldr	x8, [x8, #0x30]
100cfbe30:     	mov	x0, x25
100cfbe34:     	blr	x8
100cfbe38:     	b	0x100cfbe54 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x264>
100cfbe3c:     	mov	x0, x23
100cfbe40:     	mov	w1, #0xf0               ; =240
100cfbe44:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfbe48:     	mov	x24, x0
100cfbe4c:     	b	0x100cfbe54 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x264>
100cfbe50:     	mov	x24, x25
100cfbe54:     	stp	x20, x19, [sp, #0x8]
100cfbe58:     	str	x21, [sp]
100cfbe5c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfbe60:     	add	x1, x1, #0x97d
100cfbe64:     	mov	x0, x23
100cfbe68:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfbe6c:     	ldr	x0, [x26, #0x8c8]
100cfbe70:     	cmp	x23, x0
100cfbe74:     	b.ne	0x100cfbe98 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x2a8>
100cfbe78:     	ldr	x8, [x0]
100cfbe7c:     	subs	x8, x8, #0x1
100cfbe80:     	str	x8, [x0]
100cfbe84:     	b.ne	0x100cfbe94 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x2a4>
100cfbe88:     	ldr	x8, [x0, #0x8]
100cfbe8c:     	ldr	x8, [x8, #0x30]
100cfbe90:     	blr	x8
100cfbe94:     	str	xzr, [x26, #0x8c8]
100cfbe98:     	ldr	x8, [x22, #0x38]
100cfbe9c:     	ldr	x9, [x8, #0x8]
100cfbea0:     	ldp	x23, x9, [x9, #0x28]
100cfbea4:     	str	x9, [x8, #0x8]
100cfbea8:     	mov	w8, #-0x1               ; =-1
100cfbeac:     	str	w8, [x23, #0x40]
100cfbeb0:     	ldr	x0, [x23, #0x10]
100cfbeb4:     	cbz	x0, 0x100cfbecc <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x2dc>
100cfbeb8:     	str	xzr, [x23, #0x10]
100cfbebc:     	ldr	x8, [x0]
100cfbec0:     	subs	x8, x8, #0x1
100cfbec4:     	str	x8, [x0]
100cfbec8:     	b.eq	0x100cfbf2c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x33c>
100cfbecc:     	ldr	x8, [x23]
100cfbed0:     	subs	x8, x8, #0x1
100cfbed4:     	str	x8, [x23]
100cfbed8:     	b.eq	0x100cfbf48 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x358>
100cfbedc:     	str	xzr, [x23, #0x88]
100cfbee0:     	ldr	x8, [x21]
100cfbee4:     	subs	x8, x8, #0x1
100cfbee8:     	str	x8, [x21]
100cfbeec:     	b.eq	0x100cfbf6c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x37c>
100cfbef0:     	ldr	x8, [x20]
100cfbef4:     	subs	x8, x8, #0x1
100cfbef8:     	str	x8, [x20]
100cfbefc:     	b.eq	0x100cfbf8c <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x39c>
100cfbf00:     	ldr	x8, [x19]
100cfbf04:     	subs	x8, x8, #0x1
100cfbf08:     	str	x8, [x19]
100cfbf0c:     	b.eq	0x100cfbfac <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x3bc>
100cfbf10:     	ldp	x0, x20, [x22, #0x60]
100cfbf14:     	ldr	x19, [x22, #0x70]
100cfbf18:     	ldr	q0, [sp, #0x20]
100cfbf1c:     	str	q0, [x22, #0x60]
100cfbf20:     	str	x24, [x22, #0x70]
100cfbf24:     	cbnz	x0, 0x100cfbfd4 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x3e4>
100cfbf28:     	b	0x100cfbff0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x400>
100cfbf2c:     	ldr	x8, [x0, #0x8]
100cfbf30:     	ldr	x8, [x8, #0x30]
100cfbf34:     	blr	x8
100cfbf38:     	ldr	x8, [x23]
100cfbf3c:     	subs	x8, x8, #0x1
100cfbf40:     	str	x8, [x23]
100cfbf44:     	b.ne	0x100cfbedc <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x2ec>
100cfbf48:     	ldr	x8, [x23, #0x8]
100cfbf4c:     	ldr	x8, [x8, #0x30]
100cfbf50:     	mov	x0, x23
100cfbf54:     	blr	x8
100cfbf58:     	str	xzr, [x23, #0x88]
100cfbf5c:     	ldr	x8, [x21]
100cfbf60:     	subs	x8, x8, #0x1
100cfbf64:     	str	x8, [x21]
100cfbf68:     	b.ne	0x100cfbef0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x300>
100cfbf6c:     	ldr	x8, [x21, #0x8]
100cfbf70:     	ldr	x8, [x8, #0x30]
100cfbf74:     	mov	x0, x21
100cfbf78:     	blr	x8
100cfbf7c:     	ldr	x8, [x20]
100cfbf80:     	subs	x8, x8, #0x1
100cfbf84:     	str	x8, [x20]
100cfbf88:     	b.ne	0x100cfbf00 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x310>
100cfbf8c:     	ldr	x8, [x20, #0x8]
100cfbf90:     	ldr	x8, [x8, #0x30]
100cfbf94:     	mov	x0, x20
100cfbf98:     	blr	x8
100cfbf9c:     	ldr	x8, [x19]
100cfbfa0:     	subs	x8, x8, #0x1
100cfbfa4:     	str	x8, [x19]
100cfbfa8:     	b.ne	0x100cfbf10 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x320>
100cfbfac:     	ldr	x8, [x19, #0x8]
100cfbfb0:     	ldr	x8, [x8, #0x30]
100cfbfb4:     	mov	x0, x19
100cfbfb8:     	blr	x8
100cfbfbc:     	ldp	x0, x20, [x22, #0x60]
100cfbfc0:     	ldr	x19, [x22, #0x70]
100cfbfc4:     	ldr	q0, [sp, #0x20]
100cfbfc8:     	str	q0, [x22, #0x60]
100cfbfcc:     	str	x24, [x22, #0x70]
100cfbfd0:     	cbz	x0, 0x100cfbff0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x400>
100cfbfd4:     	ldr	x8, [x0]
100cfbfd8:     	subs	x8, x8, #0x1
100cfbfdc:     	str	x8, [x0]
100cfbfe0:     	b.ne	0x100cfbff0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x400>
100cfbfe4:     	ldr	x8, [x0, #0x8]
100cfbfe8:     	ldr	x8, [x8, #0x30]
100cfbfec:     	blr	x8
100cfbff0:     	cbz	x20, 0x100cfc014 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x424>
100cfbff4:     	ldr	x8, [x20]
100cfbff8:     	subs	x8, x8, #0x1
100cfbffc:     	str	x8, [x20]
100cfc000:     	b.ne	0x100cfc014 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x424>
100cfc004:     	ldr	x8, [x20, #0x8]
100cfc008:     	ldr	x8, [x8, #0x30]
100cfc00c:     	mov	x0, x20
100cfc010:     	blr	x8
100cfc014:     	mov	x24, #0x0               ; =0
100cfc018:     	cbnz	x19, 0x100cfc090 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4a0>
100cfc01c:     	b	0x100cfc0b0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4c0>
100cfc020:     	ldr	x8, [x0, #0x8]
100cfc024:     	ldr	x8, [x8, #0x30]
100cfc028:     	blr	x8
100cfc02c:     	ldr	x8, [x22]
100cfc030:     	subs	x8, x8, #0x1
100cfc034:     	str	x8, [x22]
100cfc038:     	b.ne	0x100cfbdc0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x1d0>
100cfc03c:     	ldr	x8, [x22, #0x8]
100cfc040:     	ldr	x8, [x8, #0x30]
100cfc044:     	mov	x0, x22
100cfc048:     	blr	x8
100cfc04c:     	str	xzr, [x22, #0x88]
100cfc050:     	ldr	x8, [x21]
100cfc054:     	subs	x8, x8, #0x1
100cfc058:     	str	x8, [x21]
100cfc05c:     	b.ne	0x100cfbdd4 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x1e4>
100cfc060:     	ldr	x8, [x21, #0x8]
100cfc064:     	ldr	x8, [x8, #0x30]
100cfc068:     	mov	x0, x21
100cfc06c:     	blr	x8
100cfc070:     	ldr	x8, [x20]
100cfc074:     	subs	x8, x8, #0x1
100cfc078:     	str	x8, [x20]
100cfc07c:     	b.ne	0x100cfc090 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4a0>
100cfc080:     	ldr	x8, [x20, #0x8]
100cfc084:     	ldr	x8, [x8, #0x30]
100cfc088:     	mov	x0, x20
100cfc08c:     	blr	x8
100cfc090:     	ldr	x8, [x19]
100cfc094:     	subs	x8, x8, #0x1
100cfc098:     	str	x8, [x19]
100cfc09c:     	b.ne	0x100cfc0b0 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4c0>
100cfc0a0:     	ldr	x8, [x19, #0x8]
100cfc0a4:     	ldr	x8, [x8, #0x30]
100cfc0a8:     	mov	x0, x19
100cfc0ac:     	blr	x8
100cfc0b0:     	ldr	x8, [sp, #0x48]
100cfc0b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfc0b8:     	ldr	x9, [x9, #0x10]
100cfc0bc:     	ldr	x9, [x9]
100cfc0c0:     	cmp	x9, x8
100cfc0c4:     	b.ne	0x100cfc0e8 <_impl_backend$services$outbound_http_transport$$$function__18_patch+0x4f8>
100cfc0c8:     	mov	x0, x24
100cfc0cc:     	ldp	x29, x30, [sp, #0x90]
100cfc0d0:     	ldp	x20, x19, [sp, #0x80]
100cfc0d4:     	ldp	x22, x21, [sp, #0x70]
100cfc0d8:     	ldp	x24, x23, [sp, #0x60]
100cfc0dc:     	ldp	x26, x25, [sp, #0x50]
100cfc0e0:     	add	sp, sp, #0xa0
100cfc0e4:     	ret
100cfc0e8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfc0ec <_impl_backend$services$outbound_http_transport$$$function__19_delete>:
100cfc0ec:     	sub	sp, sp, #0xa0
100cfc0f0:     	stp	x26, x25, [sp, #0x50]
100cfc0f4:     	stp	x24, x23, [sp, #0x60]
100cfc0f8:     	stp	x22, x21, [sp, #0x70]
100cfc0fc:     	stp	x20, x19, [sp, #0x80]
100cfc100:     	stp	x29, x30, [sp, #0x90]
100cfc104:     	add	x29, sp, #0x90
100cfc108:     	mov	x22, x0
100cfc10c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfc110:     	ldr	x8, [x8, #0x10]
100cfc114:     	ldr	x8, [x8]
100cfc118:     	str	x8, [sp, #0x48]
100cfc11c:     	ldp	x21, x20, [x2]
100cfc120:     	ldr	x19, [x2, #0x10]
100cfc124:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc128:     	ldr	x23, [x26, #0x8d0]
100cfc12c:     	cbz	x23, 0x100cfc16c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x80>
100cfc130:     	ldr	x8, [x23]
100cfc134:     	cmp	x8, #0x2
100cfc138:     	b.lt	0x100cfc148 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x5c>
100cfc13c:     	sub	x8, x8, #0x1
100cfc140:     	str	x8, [x23]
100cfc144:     	b	0x100cfc16c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x80>
100cfc148:     	ldr	x9, [x23, #0x10]
100cfc14c:     	cbz	x9, 0x100cfc194 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0xa8>
100cfc150:     	subs	x8, x8, #0x1
100cfc154:     	str	x8, [x23]
100cfc158:     	b.ne	0x100cfc16c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x80>
100cfc15c:     	ldr	x8, [x23, #0x8]
100cfc160:     	ldr	x8, [x8, #0x30]
100cfc164:     	mov	x0, x23
100cfc168:     	blr	x8
100cfc16c:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc170:     	add	x24, x24, #0x718
100cfc174:     	ldr	x1, [x24]
100cfc178:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfc17c:     	ldr	x2, [x8, #0xd10]
100cfc180:     	mov	x0, x22
100cfc184:     	mov	w3, #0x18               ; =24
100cfc188:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfc18c:     	mov	x23, x0
100cfc190:     	str	x0, [x24, #0x1b8]
100cfc194:     	ldr	x9, [x22, #0x38]
100cfc198:     	add	x10, x23, #0x58
100cfc19c:     	ldr	x8, [x9, #0x8]
100cfc1a0:     	str	x8, [x23, #0x88]
100cfc1a4:     	str	x10, [x9, #0x8]
100cfc1a8:     	cbz	x8, 0x100cfc1f4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x108>
100cfc1ac:     	ldrb	w9, [x8, #0x45]
100cfc1b0:     	cmp	w9, #0x1
100cfc1b4:     	b.eq	0x100cfc1d4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0xe8>
100cfc1b8:     	ldr	x9, [x8, #0x38]
100cfc1bc:     	ldr	x10, [x8, #0x20]
100cfc1c0:     	ldrsw	x11, [x10, #0xa8]
100cfc1c4:     	add	x10, x10, x11, lsl #1
100cfc1c8:     	add	x10, x10, #0xb8
100cfc1cc:     	cmp	x9, x10
100cfc1d0:     	b.lo	0x100cfc1f4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x108>
100cfc1d4:     	ldr	x9, [x23, #0x80]
100cfc1d8:     	cbz	x9, 0x100cfc1f4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x108>
100cfc1dc:     	ldr	x8, [x8, #0x28]
100cfc1e0:     	str	x8, [x9, #0x10]
100cfc1e4:     	cbz	x8, 0x100cfc1f4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x108>
100cfc1e8:     	ldr	x9, [x8]
100cfc1ec:     	add	x9, x9, #0x1
100cfc1f0:     	str	x9, [x8]
100cfc1f4:     	str	wzr, [x23, #0x40]
100cfc1f8:     	ldr	x8, [x23]
100cfc1fc:     	add	x8, x8, #0x1
100cfc200:     	str	x8, [x23]
100cfc204:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc208:     	ldr	x2, [x8, #0xc88]
100cfc20c:     	mov	x0, x22
100cfc210:     	mov	x1, x21
100cfc214:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfc218:     	cbz	x0, 0x100cfc2e4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x1f8>
100cfc21c:     	mov	x24, x0
100cfc220:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc224:     	ldr	x25, [x8, #0xcb0]
100cfc228:     	mov	x0, x22
100cfc22c:     	mov	w1, #0x2                ; =2
100cfc230:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfc234:     	ldr	x8, [x25]
100cfc238:     	add	x8, x8, #0x1
100cfc23c:     	str	x8, [x25]
100cfc240:     	ldr	x8, [x20]
100cfc244:     	add	x8, x8, #0x1
100cfc248:     	str	x8, [x20]
100cfc24c:     	stp	x25, x20, [x0, #0x18]
100cfc250:     	ldr	x8, [x19]
100cfc254:     	add	x8, x8, #0x1
100cfc258:     	str	x8, [x19]
100cfc25c:     	stp	x24, x0, [sp, #0x30]
100cfc260:     	str	x19, [sp, #0x40]
100cfc264:     	add	x1, sp, #0x30
100cfc268:     	mov	x0, x22
100cfc26c:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfc270:     	cbz	x0, 0x100cfc2e4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x1f8>
100cfc274:     	mov	x24, x0
100cfc278:     	ldr	x8, [x22, #0x38]
100cfc27c:     	ldr	x9, [x8, #0x8]
100cfc280:     	ldp	x22, x9, [x9, #0x28]
100cfc284:     	str	x9, [x8, #0x8]
100cfc288:     	mov	w8, #-0x1               ; =-1
100cfc28c:     	str	w8, [x22, #0x40]
100cfc290:     	ldr	x0, [x22, #0x10]
100cfc294:     	cbz	x0, 0x100cfc2ac <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x1c0>
100cfc298:     	str	xzr, [x22, #0x10]
100cfc29c:     	ldr	x8, [x0]
100cfc2a0:     	subs	x8, x8, #0x1
100cfc2a4:     	str	x8, [x0]
100cfc2a8:     	b.eq	0x100cfc51c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x430>
100cfc2ac:     	ldr	x8, [x22]
100cfc2b0:     	subs	x8, x8, #0x1
100cfc2b4:     	str	x8, [x22]
100cfc2b8:     	b.eq	0x100cfc538 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x44c>
100cfc2bc:     	str	xzr, [x22, #0x88]
100cfc2c0:     	ldr	x8, [x21]
100cfc2c4:     	subs	x8, x8, #0x1
100cfc2c8:     	str	x8, [x21]
100cfc2cc:     	b.eq	0x100cfc55c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x470>
100cfc2d0:     	ldr	x8, [x20]
100cfc2d4:     	subs	x8, x8, #0x1
100cfc2d8:     	str	x8, [x20]
100cfc2dc:     	b.ne	0x100cfc58c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4a0>
100cfc2e0:     	b	0x100cfc57c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x490>
100cfc2e4:     	ldr	q0, [x22, #0x60]
100cfc2e8:     	str	q0, [sp, #0x20]
100cfc2ec:     	ldr	x25, [x22, #0x70]
100cfc2f0:     	stp	xzr, xzr, [x22, #0x68]
100cfc2f4:     	str	xzr, [x22, #0x60]
100cfc2f8:     	cbz	x25, 0x100cfc338 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x24c>
100cfc2fc:     	ldr	x8, [x25, #0x18]
100cfc300:     	cmp	x8, x23
100cfc304:     	b.eq	0x100cfc34c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x260>
100cfc308:     	mov	x0, x23
100cfc30c:     	mov	w1, #0xf3               ; =243
100cfc310:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfc314:     	mov	x24, x0
100cfc318:     	str	x25, [x0, #0x10]
100cfc31c:     	ldr	x8, [x25]
100cfc320:     	cbnz	x8, 0x100cfc350 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x264>
100cfc324:     	ldr	x8, [x25, #0x8]
100cfc328:     	ldr	x8, [x8, #0x30]
100cfc32c:     	mov	x0, x25
100cfc330:     	blr	x8
100cfc334:     	b	0x100cfc350 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x264>
100cfc338:     	mov	x0, x23
100cfc33c:     	mov	w1, #0xf3               ; =243
100cfc340:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfc344:     	mov	x24, x0
100cfc348:     	b	0x100cfc350 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x264>
100cfc34c:     	mov	x24, x25
100cfc350:     	stp	x20, x19, [sp, #0x8]
100cfc354:     	str	x21, [sp]
100cfc358:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfc35c:     	add	x1, x1, #0x97d
100cfc360:     	mov	x0, x23
100cfc364:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfc368:     	ldr	x0, [x26, #0x8d0]
100cfc36c:     	cmp	x23, x0
100cfc370:     	b.ne	0x100cfc394 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x2a8>
100cfc374:     	ldr	x8, [x0]
100cfc378:     	subs	x8, x8, #0x1
100cfc37c:     	str	x8, [x0]
100cfc380:     	b.ne	0x100cfc390 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x2a4>
100cfc384:     	ldr	x8, [x0, #0x8]
100cfc388:     	ldr	x8, [x8, #0x30]
100cfc38c:     	blr	x8
100cfc390:     	str	xzr, [x26, #0x8d0]
100cfc394:     	ldr	x8, [x22, #0x38]
100cfc398:     	ldr	x9, [x8, #0x8]
100cfc39c:     	ldp	x23, x9, [x9, #0x28]
100cfc3a0:     	str	x9, [x8, #0x8]
100cfc3a4:     	mov	w8, #-0x1               ; =-1
100cfc3a8:     	str	w8, [x23, #0x40]
100cfc3ac:     	ldr	x0, [x23, #0x10]
100cfc3b0:     	cbz	x0, 0x100cfc3c8 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x2dc>
100cfc3b4:     	str	xzr, [x23, #0x10]
100cfc3b8:     	ldr	x8, [x0]
100cfc3bc:     	subs	x8, x8, #0x1
100cfc3c0:     	str	x8, [x0]
100cfc3c4:     	b.eq	0x100cfc428 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x33c>
100cfc3c8:     	ldr	x8, [x23]
100cfc3cc:     	subs	x8, x8, #0x1
100cfc3d0:     	str	x8, [x23]
100cfc3d4:     	b.eq	0x100cfc444 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x358>
100cfc3d8:     	str	xzr, [x23, #0x88]
100cfc3dc:     	ldr	x8, [x21]
100cfc3e0:     	subs	x8, x8, #0x1
100cfc3e4:     	str	x8, [x21]
100cfc3e8:     	b.eq	0x100cfc468 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x37c>
100cfc3ec:     	ldr	x8, [x20]
100cfc3f0:     	subs	x8, x8, #0x1
100cfc3f4:     	str	x8, [x20]
100cfc3f8:     	b.eq	0x100cfc488 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x39c>
100cfc3fc:     	ldr	x8, [x19]
100cfc400:     	subs	x8, x8, #0x1
100cfc404:     	str	x8, [x19]
100cfc408:     	b.eq	0x100cfc4a8 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x3bc>
100cfc40c:     	ldp	x0, x20, [x22, #0x60]
100cfc410:     	ldr	x19, [x22, #0x70]
100cfc414:     	ldr	q0, [sp, #0x20]
100cfc418:     	str	q0, [x22, #0x60]
100cfc41c:     	str	x24, [x22, #0x70]
100cfc420:     	cbnz	x0, 0x100cfc4d0 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x3e4>
100cfc424:     	b	0x100cfc4ec <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x400>
100cfc428:     	ldr	x8, [x0, #0x8]
100cfc42c:     	ldr	x8, [x8, #0x30]
100cfc430:     	blr	x8
100cfc434:     	ldr	x8, [x23]
100cfc438:     	subs	x8, x8, #0x1
100cfc43c:     	str	x8, [x23]
100cfc440:     	b.ne	0x100cfc3d8 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x2ec>
100cfc444:     	ldr	x8, [x23, #0x8]
100cfc448:     	ldr	x8, [x8, #0x30]
100cfc44c:     	mov	x0, x23
100cfc450:     	blr	x8
100cfc454:     	str	xzr, [x23, #0x88]
100cfc458:     	ldr	x8, [x21]
100cfc45c:     	subs	x8, x8, #0x1
100cfc460:     	str	x8, [x21]
100cfc464:     	b.ne	0x100cfc3ec <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x300>
100cfc468:     	ldr	x8, [x21, #0x8]
100cfc46c:     	ldr	x8, [x8, #0x30]
100cfc470:     	mov	x0, x21
100cfc474:     	blr	x8
100cfc478:     	ldr	x8, [x20]
100cfc47c:     	subs	x8, x8, #0x1
100cfc480:     	str	x8, [x20]
100cfc484:     	b.ne	0x100cfc3fc <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x310>
100cfc488:     	ldr	x8, [x20, #0x8]
100cfc48c:     	ldr	x8, [x8, #0x30]
100cfc490:     	mov	x0, x20
100cfc494:     	blr	x8
100cfc498:     	ldr	x8, [x19]
100cfc49c:     	subs	x8, x8, #0x1
100cfc4a0:     	str	x8, [x19]
100cfc4a4:     	b.ne	0x100cfc40c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x320>
100cfc4a8:     	ldr	x8, [x19, #0x8]
100cfc4ac:     	ldr	x8, [x8, #0x30]
100cfc4b0:     	mov	x0, x19
100cfc4b4:     	blr	x8
100cfc4b8:     	ldp	x0, x20, [x22, #0x60]
100cfc4bc:     	ldr	x19, [x22, #0x70]
100cfc4c0:     	ldr	q0, [sp, #0x20]
100cfc4c4:     	str	q0, [x22, #0x60]
100cfc4c8:     	str	x24, [x22, #0x70]
100cfc4cc:     	cbz	x0, 0x100cfc4ec <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x400>
100cfc4d0:     	ldr	x8, [x0]
100cfc4d4:     	subs	x8, x8, #0x1
100cfc4d8:     	str	x8, [x0]
100cfc4dc:     	b.ne	0x100cfc4ec <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x400>
100cfc4e0:     	ldr	x8, [x0, #0x8]
100cfc4e4:     	ldr	x8, [x8, #0x30]
100cfc4e8:     	blr	x8
100cfc4ec:     	cbz	x20, 0x100cfc510 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x424>
100cfc4f0:     	ldr	x8, [x20]
100cfc4f4:     	subs	x8, x8, #0x1
100cfc4f8:     	str	x8, [x20]
100cfc4fc:     	b.ne	0x100cfc510 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x424>
100cfc500:     	ldr	x8, [x20, #0x8]
100cfc504:     	ldr	x8, [x8, #0x30]
100cfc508:     	mov	x0, x20
100cfc50c:     	blr	x8
100cfc510:     	mov	x24, #0x0               ; =0
100cfc514:     	cbnz	x19, 0x100cfc58c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4a0>
100cfc518:     	b	0x100cfc5ac <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4c0>
100cfc51c:     	ldr	x8, [x0, #0x8]
100cfc520:     	ldr	x8, [x8, #0x30]
100cfc524:     	blr	x8
100cfc528:     	ldr	x8, [x22]
100cfc52c:     	subs	x8, x8, #0x1
100cfc530:     	str	x8, [x22]
100cfc534:     	b.ne	0x100cfc2bc <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x1d0>
100cfc538:     	ldr	x8, [x22, #0x8]
100cfc53c:     	ldr	x8, [x8, #0x30]
100cfc540:     	mov	x0, x22
100cfc544:     	blr	x8
100cfc548:     	str	xzr, [x22, #0x88]
100cfc54c:     	ldr	x8, [x21]
100cfc550:     	subs	x8, x8, #0x1
100cfc554:     	str	x8, [x21]
100cfc558:     	b.ne	0x100cfc2d0 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x1e4>
100cfc55c:     	ldr	x8, [x21, #0x8]
100cfc560:     	ldr	x8, [x8, #0x30]
100cfc564:     	mov	x0, x21
100cfc568:     	blr	x8
100cfc56c:     	ldr	x8, [x20]
100cfc570:     	subs	x8, x8, #0x1
100cfc574:     	str	x8, [x20]
100cfc578:     	b.ne	0x100cfc58c <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4a0>
100cfc57c:     	ldr	x8, [x20, #0x8]
100cfc580:     	ldr	x8, [x8, #0x30]
100cfc584:     	mov	x0, x20
100cfc588:     	blr	x8
100cfc58c:     	ldr	x8, [x19]
100cfc590:     	subs	x8, x8, #0x1
100cfc594:     	str	x8, [x19]
100cfc598:     	b.ne	0x100cfc5ac <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4c0>
100cfc59c:     	ldr	x8, [x19, #0x8]
100cfc5a0:     	ldr	x8, [x8, #0x30]
100cfc5a4:     	mov	x0, x19
100cfc5a8:     	blr	x8
100cfc5ac:     	ldr	x8, [sp, #0x48]
100cfc5b0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfc5b4:     	ldr	x9, [x9, #0x10]
100cfc5b8:     	ldr	x9, [x9]
100cfc5bc:     	cmp	x9, x8
100cfc5c0:     	b.ne	0x100cfc5e4 <_impl_backend$services$outbound_http_transport$$$function__19_delete+0x4f8>
100cfc5c4:     	mov	x0, x24
100cfc5c8:     	ldp	x29, x30, [sp, #0x90]
100cfc5cc:     	ldp	x20, x19, [sp, #0x80]
100cfc5d0:     	ldp	x22, x21, [sp, #0x70]
100cfc5d4:     	ldp	x24, x23, [sp, #0x60]
100cfc5d8:     	ldp	x26, x25, [sp, #0x50]
100cfc5dc:     	add	sp, sp, #0xa0
100cfc5e0:     	ret
100cfc5e4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfc5e8 <_impl_backend$services$outbound_http_transport$$$function__20_head>:
100cfc5e8:     	sub	sp, sp, #0xa0
100cfc5ec:     	stp	x26, x25, [sp, #0x50]
100cfc5f0:     	stp	x24, x23, [sp, #0x60]
100cfc5f4:     	stp	x22, x21, [sp, #0x70]
100cfc5f8:     	stp	x20, x19, [sp, #0x80]
100cfc5fc:     	stp	x29, x30, [sp, #0x90]
100cfc600:     	add	x29, sp, #0x90
100cfc604:     	mov	x22, x0
100cfc608:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfc60c:     	ldr	x8, [x8, #0x10]
100cfc610:     	ldr	x8, [x8]
100cfc614:     	str	x8, [sp, #0x48]
100cfc618:     	ldp	x21, x20, [x2]
100cfc61c:     	ldr	x19, [x2, #0x10]
100cfc620:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc624:     	ldr	x23, [x26, #0x8d8]
100cfc628:     	cbz	x23, 0x100cfc668 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x80>
100cfc62c:     	ldr	x8, [x23]
100cfc630:     	cmp	x8, #0x2
100cfc634:     	b.lt	0x100cfc644 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x5c>
100cfc638:     	sub	x8, x8, #0x1
100cfc63c:     	str	x8, [x23]
100cfc640:     	b	0x100cfc668 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x80>
100cfc644:     	ldr	x9, [x23, #0x10]
100cfc648:     	cbz	x9, 0x100cfc690 <_impl_backend$services$outbound_http_transport$$$function__20_head+0xa8>
100cfc64c:     	subs	x8, x8, #0x1
100cfc650:     	str	x8, [x23]
100cfc654:     	b.ne	0x100cfc668 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x80>
100cfc658:     	ldr	x8, [x23, #0x8]
100cfc65c:     	ldr	x8, [x8, #0x30]
100cfc660:     	mov	x0, x23
100cfc664:     	blr	x8
100cfc668:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc66c:     	add	x24, x24, #0x750
100cfc670:     	ldr	x1, [x24]
100cfc674:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfc678:     	ldr	x2, [x8, #0xd10]
100cfc67c:     	mov	x0, x22
100cfc680:     	mov	w3, #0x18               ; =24
100cfc684:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfc688:     	mov	x23, x0
100cfc68c:     	str	x0, [x24, #0x188]
100cfc690:     	ldr	x9, [x22, #0x38]
100cfc694:     	add	x10, x23, #0x58
100cfc698:     	ldr	x8, [x9, #0x8]
100cfc69c:     	str	x8, [x23, #0x88]
100cfc6a0:     	str	x10, [x9, #0x8]
100cfc6a4:     	cbz	x8, 0x100cfc6f0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x108>
100cfc6a8:     	ldrb	w9, [x8, #0x45]
100cfc6ac:     	cmp	w9, #0x1
100cfc6b0:     	b.eq	0x100cfc6d0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0xe8>
100cfc6b4:     	ldr	x9, [x8, #0x38]
100cfc6b8:     	ldr	x10, [x8, #0x20]
100cfc6bc:     	ldrsw	x11, [x10, #0xa8]
100cfc6c0:     	add	x10, x10, x11, lsl #1
100cfc6c4:     	add	x10, x10, #0xb8
100cfc6c8:     	cmp	x9, x10
100cfc6cc:     	b.lo	0x100cfc6f0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x108>
100cfc6d0:     	ldr	x9, [x23, #0x80]
100cfc6d4:     	cbz	x9, 0x100cfc6f0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x108>
100cfc6d8:     	ldr	x8, [x8, #0x28]
100cfc6dc:     	str	x8, [x9, #0x10]
100cfc6e0:     	cbz	x8, 0x100cfc6f0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x108>
100cfc6e4:     	ldr	x9, [x8]
100cfc6e8:     	add	x9, x9, #0x1
100cfc6ec:     	str	x9, [x8]
100cfc6f0:     	str	wzr, [x23, #0x40]
100cfc6f4:     	ldr	x8, [x23]
100cfc6f8:     	add	x8, x8, #0x1
100cfc6fc:     	str	x8, [x23]
100cfc700:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc704:     	ldr	x2, [x8, #0xc88]
100cfc708:     	mov	x0, x22
100cfc70c:     	mov	x1, x21
100cfc710:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfc714:     	cbz	x0, 0x100cfc7e0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x1f8>
100cfc718:     	mov	x24, x0
100cfc71c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfc720:     	ldr	x25, [x8, #0xcb8]
100cfc724:     	mov	x0, x22
100cfc728:     	mov	w1, #0x2                ; =2
100cfc72c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfc730:     	ldr	x8, [x25]
100cfc734:     	add	x8, x8, #0x1
100cfc738:     	str	x8, [x25]
100cfc73c:     	ldr	x8, [x20]
100cfc740:     	add	x8, x8, #0x1
100cfc744:     	str	x8, [x20]
100cfc748:     	stp	x25, x20, [x0, #0x18]
100cfc74c:     	ldr	x8, [x19]
100cfc750:     	add	x8, x8, #0x1
100cfc754:     	str	x8, [x19]
100cfc758:     	stp	x24, x0, [sp, #0x30]
100cfc75c:     	str	x19, [sp, #0x40]
100cfc760:     	add	x1, sp, #0x30
100cfc764:     	mov	x0, x22
100cfc768:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfc76c:     	cbz	x0, 0x100cfc7e0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x1f8>
100cfc770:     	mov	x24, x0
100cfc774:     	ldr	x8, [x22, #0x38]
100cfc778:     	ldr	x9, [x8, #0x8]
100cfc77c:     	ldp	x22, x9, [x9, #0x28]
100cfc780:     	str	x9, [x8, #0x8]
100cfc784:     	mov	w8, #-0x1               ; =-1
100cfc788:     	str	w8, [x22, #0x40]
100cfc78c:     	ldr	x0, [x22, #0x10]
100cfc790:     	cbz	x0, 0x100cfc7a8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x1c0>
100cfc794:     	str	xzr, [x22, #0x10]
100cfc798:     	ldr	x8, [x0]
100cfc79c:     	subs	x8, x8, #0x1
100cfc7a0:     	str	x8, [x0]
100cfc7a4:     	b.eq	0x100cfca18 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x430>
100cfc7a8:     	ldr	x8, [x22]
100cfc7ac:     	subs	x8, x8, #0x1
100cfc7b0:     	str	x8, [x22]
100cfc7b4:     	b.eq	0x100cfca34 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x44c>
100cfc7b8:     	str	xzr, [x22, #0x88]
100cfc7bc:     	ldr	x8, [x21]
100cfc7c0:     	subs	x8, x8, #0x1
100cfc7c4:     	str	x8, [x21]
100cfc7c8:     	b.eq	0x100cfca58 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x470>
100cfc7cc:     	ldr	x8, [x20]
100cfc7d0:     	subs	x8, x8, #0x1
100cfc7d4:     	str	x8, [x20]
100cfc7d8:     	b.ne	0x100cfca88 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4a0>
100cfc7dc:     	b	0x100cfca78 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x490>
100cfc7e0:     	ldr	q0, [x22, #0x60]
100cfc7e4:     	str	q0, [sp, #0x20]
100cfc7e8:     	ldr	x25, [x22, #0x70]
100cfc7ec:     	stp	xzr, xzr, [x22, #0x68]
100cfc7f0:     	str	xzr, [x22, #0x60]
100cfc7f4:     	cbz	x25, 0x100cfc834 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x24c>
100cfc7f8:     	ldr	x8, [x25, #0x18]
100cfc7fc:     	cmp	x8, x23
100cfc800:     	b.eq	0x100cfc848 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x260>
100cfc804:     	mov	x0, x23
100cfc808:     	mov	w1, #0xf6               ; =246
100cfc80c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfc810:     	mov	x24, x0
100cfc814:     	str	x25, [x0, #0x10]
100cfc818:     	ldr	x8, [x25]
100cfc81c:     	cbnz	x8, 0x100cfc84c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x264>
100cfc820:     	ldr	x8, [x25, #0x8]
100cfc824:     	ldr	x8, [x8, #0x30]
100cfc828:     	mov	x0, x25
100cfc82c:     	blr	x8
100cfc830:     	b	0x100cfc84c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x264>
100cfc834:     	mov	x0, x23
100cfc838:     	mov	w1, #0xf6               ; =246
100cfc83c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfc840:     	mov	x24, x0
100cfc844:     	b	0x100cfc84c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x264>
100cfc848:     	mov	x24, x25
100cfc84c:     	stp	x20, x19, [sp, #0x8]
100cfc850:     	str	x21, [sp]
100cfc854:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfc858:     	add	x1, x1, #0x97d
100cfc85c:     	mov	x0, x23
100cfc860:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfc864:     	ldr	x0, [x26, #0x8d8]
100cfc868:     	cmp	x23, x0
100cfc86c:     	b.ne	0x100cfc890 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x2a8>
100cfc870:     	ldr	x8, [x0]
100cfc874:     	subs	x8, x8, #0x1
100cfc878:     	str	x8, [x0]
100cfc87c:     	b.ne	0x100cfc88c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x2a4>
100cfc880:     	ldr	x8, [x0, #0x8]
100cfc884:     	ldr	x8, [x8, #0x30]
100cfc888:     	blr	x8
100cfc88c:     	str	xzr, [x26, #0x8d8]
100cfc890:     	ldr	x8, [x22, #0x38]
100cfc894:     	ldr	x9, [x8, #0x8]
100cfc898:     	ldp	x23, x9, [x9, #0x28]
100cfc89c:     	str	x9, [x8, #0x8]
100cfc8a0:     	mov	w8, #-0x1               ; =-1
100cfc8a4:     	str	w8, [x23, #0x40]
100cfc8a8:     	ldr	x0, [x23, #0x10]
100cfc8ac:     	cbz	x0, 0x100cfc8c4 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x2dc>
100cfc8b0:     	str	xzr, [x23, #0x10]
100cfc8b4:     	ldr	x8, [x0]
100cfc8b8:     	subs	x8, x8, #0x1
100cfc8bc:     	str	x8, [x0]
100cfc8c0:     	b.eq	0x100cfc924 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x33c>
100cfc8c4:     	ldr	x8, [x23]
100cfc8c8:     	subs	x8, x8, #0x1
100cfc8cc:     	str	x8, [x23]
100cfc8d0:     	b.eq	0x100cfc940 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x358>
100cfc8d4:     	str	xzr, [x23, #0x88]
100cfc8d8:     	ldr	x8, [x21]
100cfc8dc:     	subs	x8, x8, #0x1
100cfc8e0:     	str	x8, [x21]
100cfc8e4:     	b.eq	0x100cfc964 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x37c>
100cfc8e8:     	ldr	x8, [x20]
100cfc8ec:     	subs	x8, x8, #0x1
100cfc8f0:     	str	x8, [x20]
100cfc8f4:     	b.eq	0x100cfc984 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x39c>
100cfc8f8:     	ldr	x8, [x19]
100cfc8fc:     	subs	x8, x8, #0x1
100cfc900:     	str	x8, [x19]
100cfc904:     	b.eq	0x100cfc9a4 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x3bc>
100cfc908:     	ldp	x0, x20, [x22, #0x60]
100cfc90c:     	ldr	x19, [x22, #0x70]
100cfc910:     	ldr	q0, [sp, #0x20]
100cfc914:     	str	q0, [x22, #0x60]
100cfc918:     	str	x24, [x22, #0x70]
100cfc91c:     	cbnz	x0, 0x100cfc9cc <_impl_backend$services$outbound_http_transport$$$function__20_head+0x3e4>
100cfc920:     	b	0x100cfc9e8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x400>
100cfc924:     	ldr	x8, [x0, #0x8]
100cfc928:     	ldr	x8, [x8, #0x30]
100cfc92c:     	blr	x8
100cfc930:     	ldr	x8, [x23]
100cfc934:     	subs	x8, x8, #0x1
100cfc938:     	str	x8, [x23]
100cfc93c:     	b.ne	0x100cfc8d4 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x2ec>
100cfc940:     	ldr	x8, [x23, #0x8]
100cfc944:     	ldr	x8, [x8, #0x30]
100cfc948:     	mov	x0, x23
100cfc94c:     	blr	x8
100cfc950:     	str	xzr, [x23, #0x88]
100cfc954:     	ldr	x8, [x21]
100cfc958:     	subs	x8, x8, #0x1
100cfc95c:     	str	x8, [x21]
100cfc960:     	b.ne	0x100cfc8e8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x300>
100cfc964:     	ldr	x8, [x21, #0x8]
100cfc968:     	ldr	x8, [x8, #0x30]
100cfc96c:     	mov	x0, x21
100cfc970:     	blr	x8
100cfc974:     	ldr	x8, [x20]
100cfc978:     	subs	x8, x8, #0x1
100cfc97c:     	str	x8, [x20]
100cfc980:     	b.ne	0x100cfc8f8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x310>
100cfc984:     	ldr	x8, [x20, #0x8]
100cfc988:     	ldr	x8, [x8, #0x30]
100cfc98c:     	mov	x0, x20
100cfc990:     	blr	x8
100cfc994:     	ldr	x8, [x19]
100cfc998:     	subs	x8, x8, #0x1
100cfc99c:     	str	x8, [x19]
100cfc9a0:     	b.ne	0x100cfc908 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x320>
100cfc9a4:     	ldr	x8, [x19, #0x8]
100cfc9a8:     	ldr	x8, [x8, #0x30]
100cfc9ac:     	mov	x0, x19
100cfc9b0:     	blr	x8
100cfc9b4:     	ldp	x0, x20, [x22, #0x60]
100cfc9b8:     	ldr	x19, [x22, #0x70]
100cfc9bc:     	ldr	q0, [sp, #0x20]
100cfc9c0:     	str	q0, [x22, #0x60]
100cfc9c4:     	str	x24, [x22, #0x70]
100cfc9c8:     	cbz	x0, 0x100cfc9e8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x400>
100cfc9cc:     	ldr	x8, [x0]
100cfc9d0:     	subs	x8, x8, #0x1
100cfc9d4:     	str	x8, [x0]
100cfc9d8:     	b.ne	0x100cfc9e8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x400>
100cfc9dc:     	ldr	x8, [x0, #0x8]
100cfc9e0:     	ldr	x8, [x8, #0x30]
100cfc9e4:     	blr	x8
100cfc9e8:     	cbz	x20, 0x100cfca0c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x424>
100cfc9ec:     	ldr	x8, [x20]
100cfc9f0:     	subs	x8, x8, #0x1
100cfc9f4:     	str	x8, [x20]
100cfc9f8:     	b.ne	0x100cfca0c <_impl_backend$services$outbound_http_transport$$$function__20_head+0x424>
100cfc9fc:     	ldr	x8, [x20, #0x8]
100cfca00:     	ldr	x8, [x8, #0x30]
100cfca04:     	mov	x0, x20
100cfca08:     	blr	x8
100cfca0c:     	mov	x24, #0x0               ; =0
100cfca10:     	cbnz	x19, 0x100cfca88 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4a0>
100cfca14:     	b	0x100cfcaa8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4c0>
100cfca18:     	ldr	x8, [x0, #0x8]
100cfca1c:     	ldr	x8, [x8, #0x30]
100cfca20:     	blr	x8
100cfca24:     	ldr	x8, [x22]
100cfca28:     	subs	x8, x8, #0x1
100cfca2c:     	str	x8, [x22]
100cfca30:     	b.ne	0x100cfc7b8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x1d0>
100cfca34:     	ldr	x8, [x22, #0x8]
100cfca38:     	ldr	x8, [x8, #0x30]
100cfca3c:     	mov	x0, x22
100cfca40:     	blr	x8
100cfca44:     	str	xzr, [x22, #0x88]
100cfca48:     	ldr	x8, [x21]
100cfca4c:     	subs	x8, x8, #0x1
100cfca50:     	str	x8, [x21]
100cfca54:     	b.ne	0x100cfc7cc <_impl_backend$services$outbound_http_transport$$$function__20_head+0x1e4>
100cfca58:     	ldr	x8, [x21, #0x8]
100cfca5c:     	ldr	x8, [x8, #0x30]
100cfca60:     	mov	x0, x21
100cfca64:     	blr	x8
100cfca68:     	ldr	x8, [x20]
100cfca6c:     	subs	x8, x8, #0x1
100cfca70:     	str	x8, [x20]
100cfca74:     	b.ne	0x100cfca88 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4a0>
100cfca78:     	ldr	x8, [x20, #0x8]
100cfca7c:     	ldr	x8, [x8, #0x30]
100cfca80:     	mov	x0, x20
100cfca84:     	blr	x8
100cfca88:     	ldr	x8, [x19]
100cfca8c:     	subs	x8, x8, #0x1
100cfca90:     	str	x8, [x19]
100cfca94:     	b.ne	0x100cfcaa8 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4c0>
100cfca98:     	ldr	x8, [x19, #0x8]
100cfca9c:     	ldr	x8, [x8, #0x30]
100cfcaa0:     	mov	x0, x19
100cfcaa4:     	blr	x8
100cfcaa8:     	ldr	x8, [sp, #0x48]
100cfcaac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfcab0:     	ldr	x9, [x9, #0x10]
100cfcab4:     	ldr	x9, [x9]
100cfcab8:     	cmp	x9, x8
100cfcabc:     	b.ne	0x100cfcae0 <_impl_backend$services$outbound_http_transport$$$function__20_head+0x4f8>
100cfcac0:     	mov	x0, x24
100cfcac4:     	ldp	x29, x30, [sp, #0x90]
100cfcac8:     	ldp	x20, x19, [sp, #0x80]
100cfcacc:     	ldp	x22, x21, [sp, #0x70]
100cfcad0:     	ldp	x24, x23, [sp, #0x60]
100cfcad4:     	ldp	x26, x25, [sp, #0x50]
100cfcad8:     	add	sp, sp, #0xa0
100cfcadc:     	ret
100cfcae0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfcae4 <_impl_backend$services$outbound_http_transport$$$function__21_options>:
100cfcae4:     	sub	sp, sp, #0xa0
100cfcae8:     	stp	x26, x25, [sp, #0x50]
100cfcaec:     	stp	x24, x23, [sp, #0x60]
100cfcaf0:     	stp	x22, x21, [sp, #0x70]
100cfcaf4:     	stp	x20, x19, [sp, #0x80]
100cfcaf8:     	stp	x29, x30, [sp, #0x90]
100cfcafc:     	add	x29, sp, #0x90
100cfcb00:     	mov	x22, x0
100cfcb04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfcb08:     	ldr	x8, [x8, #0x10]
100cfcb0c:     	ldr	x8, [x8]
100cfcb10:     	str	x8, [sp, #0x48]
100cfcb14:     	ldp	x21, x20, [x2]
100cfcb18:     	ldr	x19, [x2, #0x10]
100cfcb1c:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfcb20:     	ldr	x23, [x26, #0x8e0]
100cfcb24:     	cbz	x23, 0x100cfcb64 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x80>
100cfcb28:     	ldr	x8, [x23]
100cfcb2c:     	cmp	x8, #0x2
100cfcb30:     	b.lt	0x100cfcb40 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x5c>
100cfcb34:     	sub	x8, x8, #0x1
100cfcb38:     	str	x8, [x23]
100cfcb3c:     	b	0x100cfcb64 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x80>
100cfcb40:     	ldr	x9, [x23, #0x10]
100cfcb44:     	cbz	x9, 0x100cfcb8c <_impl_backend$services$outbound_http_transport$$$function__21_options+0xa8>
100cfcb48:     	subs	x8, x8, #0x1
100cfcb4c:     	str	x8, [x23]
100cfcb50:     	b.ne	0x100cfcb64 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x80>
100cfcb54:     	ldr	x8, [x23, #0x8]
100cfcb58:     	ldr	x8, [x8, #0x30]
100cfcb5c:     	mov	x0, x23
100cfcb60:     	blr	x8
100cfcb64:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfcb68:     	add	x24, x24, #0x768
100cfcb6c:     	ldr	x1, [x24]
100cfcb70:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfcb74:     	ldr	x2, [x8, #0xd10]
100cfcb78:     	mov	x0, x22
100cfcb7c:     	mov	w3, #0x18               ; =24
100cfcb80:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfcb84:     	mov	x23, x0
100cfcb88:     	str	x0, [x24, #0x178]
100cfcb8c:     	ldr	x9, [x22, #0x38]
100cfcb90:     	add	x10, x23, #0x58
100cfcb94:     	ldr	x8, [x9, #0x8]
100cfcb98:     	str	x8, [x23, #0x88]
100cfcb9c:     	str	x10, [x9, #0x8]
100cfcba0:     	cbz	x8, 0x100cfcbec <_impl_backend$services$outbound_http_transport$$$function__21_options+0x108>
100cfcba4:     	ldrb	w9, [x8, #0x45]
100cfcba8:     	cmp	w9, #0x1
100cfcbac:     	b.eq	0x100cfcbcc <_impl_backend$services$outbound_http_transport$$$function__21_options+0xe8>
100cfcbb0:     	ldr	x9, [x8, #0x38]
100cfcbb4:     	ldr	x10, [x8, #0x20]
100cfcbb8:     	ldrsw	x11, [x10, #0xa8]
100cfcbbc:     	add	x10, x10, x11, lsl #1
100cfcbc0:     	add	x10, x10, #0xb8
100cfcbc4:     	cmp	x9, x10
100cfcbc8:     	b.lo	0x100cfcbec <_impl_backend$services$outbound_http_transport$$$function__21_options+0x108>
100cfcbcc:     	ldr	x9, [x23, #0x80]
100cfcbd0:     	cbz	x9, 0x100cfcbec <_impl_backend$services$outbound_http_transport$$$function__21_options+0x108>
100cfcbd4:     	ldr	x8, [x8, #0x28]
100cfcbd8:     	str	x8, [x9, #0x10]
100cfcbdc:     	cbz	x8, 0x100cfcbec <_impl_backend$services$outbound_http_transport$$$function__21_options+0x108>
100cfcbe0:     	ldr	x9, [x8]
100cfcbe4:     	add	x9, x9, #0x1
100cfcbe8:     	str	x9, [x8]
100cfcbec:     	str	wzr, [x23, #0x40]
100cfcbf0:     	ldr	x8, [x23]
100cfcbf4:     	add	x8, x8, #0x1
100cfcbf8:     	str	x8, [x23]
100cfcbfc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfcc00:     	ldr	x2, [x8, #0xc88]
100cfcc04:     	mov	x0, x22
100cfcc08:     	mov	x1, x21
100cfcc0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfcc10:     	cbz	x0, 0x100cfccdc <_impl_backend$services$outbound_http_transport$$$function__21_options+0x1f8>
100cfcc14:     	mov	x24, x0
100cfcc18:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfcc1c:     	ldr	x25, [x8, #0xcc0]
100cfcc20:     	mov	x0, x22
100cfcc24:     	mov	w1, #0x2                ; =2
100cfcc28:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfcc2c:     	ldr	x8, [x25]
100cfcc30:     	add	x8, x8, #0x1
100cfcc34:     	str	x8, [x25]
100cfcc38:     	ldr	x8, [x20]
100cfcc3c:     	add	x8, x8, #0x1
100cfcc40:     	str	x8, [x20]
100cfcc44:     	stp	x25, x20, [x0, #0x18]
100cfcc48:     	ldr	x8, [x19]
100cfcc4c:     	add	x8, x8, #0x1
100cfcc50:     	str	x8, [x19]
100cfcc54:     	stp	x24, x0, [sp, #0x30]
100cfcc58:     	str	x19, [sp, #0x40]
100cfcc5c:     	add	x1, sp, #0x30
100cfcc60:     	mov	x0, x22
100cfcc64:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfcc68:     	cbz	x0, 0x100cfccdc <_impl_backend$services$outbound_http_transport$$$function__21_options+0x1f8>
100cfcc6c:     	mov	x24, x0
100cfcc70:     	ldr	x8, [x22, #0x38]
100cfcc74:     	ldr	x9, [x8, #0x8]
100cfcc78:     	ldp	x22, x9, [x9, #0x28]
100cfcc7c:     	str	x9, [x8, #0x8]
100cfcc80:     	mov	w8, #-0x1               ; =-1
100cfcc84:     	str	w8, [x22, #0x40]
100cfcc88:     	ldr	x0, [x22, #0x10]
100cfcc8c:     	cbz	x0, 0x100cfcca4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x1c0>
100cfcc90:     	str	xzr, [x22, #0x10]
100cfcc94:     	ldr	x8, [x0]
100cfcc98:     	subs	x8, x8, #0x1
100cfcc9c:     	str	x8, [x0]
100cfcca0:     	b.eq	0x100cfcf14 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x430>
100cfcca4:     	ldr	x8, [x22]
100cfcca8:     	subs	x8, x8, #0x1
100cfccac:     	str	x8, [x22]
100cfccb0:     	b.eq	0x100cfcf30 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x44c>
100cfccb4:     	str	xzr, [x22, #0x88]
100cfccb8:     	ldr	x8, [x21]
100cfccbc:     	subs	x8, x8, #0x1
100cfccc0:     	str	x8, [x21]
100cfccc4:     	b.eq	0x100cfcf54 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x470>
100cfccc8:     	ldr	x8, [x20]
100cfcccc:     	subs	x8, x8, #0x1
100cfccd0:     	str	x8, [x20]
100cfccd4:     	b.ne	0x100cfcf84 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4a0>
100cfccd8:     	b	0x100cfcf74 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x490>
100cfccdc:     	ldr	q0, [x22, #0x60]
100cfcce0:     	str	q0, [sp, #0x20]
100cfcce4:     	ldr	x25, [x22, #0x70]
100cfcce8:     	stp	xzr, xzr, [x22, #0x68]
100cfccec:     	str	xzr, [x22, #0x60]
100cfccf0:     	cbz	x25, 0x100cfcd30 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x24c>
100cfccf4:     	ldr	x8, [x25, #0x18]
100cfccf8:     	cmp	x8, x23
100cfccfc:     	b.eq	0x100cfcd44 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x260>
100cfcd00:     	mov	x0, x23
100cfcd04:     	mov	w1, #0xf9               ; =249
100cfcd08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfcd0c:     	mov	x24, x0
100cfcd10:     	str	x25, [x0, #0x10]
100cfcd14:     	ldr	x8, [x25]
100cfcd18:     	cbnz	x8, 0x100cfcd48 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x264>
100cfcd1c:     	ldr	x8, [x25, #0x8]
100cfcd20:     	ldr	x8, [x8, #0x30]
100cfcd24:     	mov	x0, x25
100cfcd28:     	blr	x8
100cfcd2c:     	b	0x100cfcd48 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x264>
100cfcd30:     	mov	x0, x23
100cfcd34:     	mov	w1, #0xf9               ; =249
100cfcd38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfcd3c:     	mov	x24, x0
100cfcd40:     	b	0x100cfcd48 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x264>
100cfcd44:     	mov	x24, x25
100cfcd48:     	stp	x20, x19, [sp, #0x8]
100cfcd4c:     	str	x21, [sp]
100cfcd50:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfcd54:     	add	x1, x1, #0x97d
100cfcd58:     	mov	x0, x23
100cfcd5c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfcd60:     	ldr	x0, [x26, #0x8e0]
100cfcd64:     	cmp	x23, x0
100cfcd68:     	b.ne	0x100cfcd8c <_impl_backend$services$outbound_http_transport$$$function__21_options+0x2a8>
100cfcd6c:     	ldr	x8, [x0]
100cfcd70:     	subs	x8, x8, #0x1
100cfcd74:     	str	x8, [x0]
100cfcd78:     	b.ne	0x100cfcd88 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x2a4>
100cfcd7c:     	ldr	x8, [x0, #0x8]
100cfcd80:     	ldr	x8, [x8, #0x30]
100cfcd84:     	blr	x8
100cfcd88:     	str	xzr, [x26, #0x8e0]
100cfcd8c:     	ldr	x8, [x22, #0x38]
100cfcd90:     	ldr	x9, [x8, #0x8]
100cfcd94:     	ldp	x23, x9, [x9, #0x28]
100cfcd98:     	str	x9, [x8, #0x8]
100cfcd9c:     	mov	w8, #-0x1               ; =-1
100cfcda0:     	str	w8, [x23, #0x40]
100cfcda4:     	ldr	x0, [x23, #0x10]
100cfcda8:     	cbz	x0, 0x100cfcdc0 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x2dc>
100cfcdac:     	str	xzr, [x23, #0x10]
100cfcdb0:     	ldr	x8, [x0]
100cfcdb4:     	subs	x8, x8, #0x1
100cfcdb8:     	str	x8, [x0]
100cfcdbc:     	b.eq	0x100cfce20 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x33c>
100cfcdc0:     	ldr	x8, [x23]
100cfcdc4:     	subs	x8, x8, #0x1
100cfcdc8:     	str	x8, [x23]
100cfcdcc:     	b.eq	0x100cfce3c <_impl_backend$services$outbound_http_transport$$$function__21_options+0x358>
100cfcdd0:     	str	xzr, [x23, #0x88]
100cfcdd4:     	ldr	x8, [x21]
100cfcdd8:     	subs	x8, x8, #0x1
100cfcddc:     	str	x8, [x21]
100cfcde0:     	b.eq	0x100cfce60 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x37c>
100cfcde4:     	ldr	x8, [x20]
100cfcde8:     	subs	x8, x8, #0x1
100cfcdec:     	str	x8, [x20]
100cfcdf0:     	b.eq	0x100cfce80 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x39c>
100cfcdf4:     	ldr	x8, [x19]
100cfcdf8:     	subs	x8, x8, #0x1
100cfcdfc:     	str	x8, [x19]
100cfce00:     	b.eq	0x100cfcea0 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x3bc>
100cfce04:     	ldp	x0, x20, [x22, #0x60]
100cfce08:     	ldr	x19, [x22, #0x70]
100cfce0c:     	ldr	q0, [sp, #0x20]
100cfce10:     	str	q0, [x22, #0x60]
100cfce14:     	str	x24, [x22, #0x70]
100cfce18:     	cbnz	x0, 0x100cfcec8 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x3e4>
100cfce1c:     	b	0x100cfcee4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x400>
100cfce20:     	ldr	x8, [x0, #0x8]
100cfce24:     	ldr	x8, [x8, #0x30]
100cfce28:     	blr	x8
100cfce2c:     	ldr	x8, [x23]
100cfce30:     	subs	x8, x8, #0x1
100cfce34:     	str	x8, [x23]
100cfce38:     	b.ne	0x100cfcdd0 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x2ec>
100cfce3c:     	ldr	x8, [x23, #0x8]
100cfce40:     	ldr	x8, [x8, #0x30]
100cfce44:     	mov	x0, x23
100cfce48:     	blr	x8
100cfce4c:     	str	xzr, [x23, #0x88]
100cfce50:     	ldr	x8, [x21]
100cfce54:     	subs	x8, x8, #0x1
100cfce58:     	str	x8, [x21]
100cfce5c:     	b.ne	0x100cfcde4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x300>
100cfce60:     	ldr	x8, [x21, #0x8]
100cfce64:     	ldr	x8, [x8, #0x30]
100cfce68:     	mov	x0, x21
100cfce6c:     	blr	x8
100cfce70:     	ldr	x8, [x20]
100cfce74:     	subs	x8, x8, #0x1
100cfce78:     	str	x8, [x20]
100cfce7c:     	b.ne	0x100cfcdf4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x310>
100cfce80:     	ldr	x8, [x20, #0x8]
100cfce84:     	ldr	x8, [x8, #0x30]
100cfce88:     	mov	x0, x20
100cfce8c:     	blr	x8
100cfce90:     	ldr	x8, [x19]
100cfce94:     	subs	x8, x8, #0x1
100cfce98:     	str	x8, [x19]
100cfce9c:     	b.ne	0x100cfce04 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x320>
100cfcea0:     	ldr	x8, [x19, #0x8]
100cfcea4:     	ldr	x8, [x8, #0x30]
100cfcea8:     	mov	x0, x19
100cfceac:     	blr	x8
100cfceb0:     	ldp	x0, x20, [x22, #0x60]
100cfceb4:     	ldr	x19, [x22, #0x70]
100cfceb8:     	ldr	q0, [sp, #0x20]
100cfcebc:     	str	q0, [x22, #0x60]
100cfcec0:     	str	x24, [x22, #0x70]
100cfcec4:     	cbz	x0, 0x100cfcee4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x400>
100cfcec8:     	ldr	x8, [x0]
100cfcecc:     	subs	x8, x8, #0x1
100cfced0:     	str	x8, [x0]
100cfced4:     	b.ne	0x100cfcee4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x400>
100cfced8:     	ldr	x8, [x0, #0x8]
100cfcedc:     	ldr	x8, [x8, #0x30]
100cfcee0:     	blr	x8
100cfcee4:     	cbz	x20, 0x100cfcf08 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x424>
100cfcee8:     	ldr	x8, [x20]
100cfceec:     	subs	x8, x8, #0x1
100cfcef0:     	str	x8, [x20]
100cfcef4:     	b.ne	0x100cfcf08 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x424>
100cfcef8:     	ldr	x8, [x20, #0x8]
100cfcefc:     	ldr	x8, [x8, #0x30]
100cfcf00:     	mov	x0, x20
100cfcf04:     	blr	x8
100cfcf08:     	mov	x24, #0x0               ; =0
100cfcf0c:     	cbnz	x19, 0x100cfcf84 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4a0>
100cfcf10:     	b	0x100cfcfa4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4c0>
100cfcf14:     	ldr	x8, [x0, #0x8]
100cfcf18:     	ldr	x8, [x8, #0x30]
100cfcf1c:     	blr	x8
100cfcf20:     	ldr	x8, [x22]
100cfcf24:     	subs	x8, x8, #0x1
100cfcf28:     	str	x8, [x22]
100cfcf2c:     	b.ne	0x100cfccb4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x1d0>
100cfcf30:     	ldr	x8, [x22, #0x8]
100cfcf34:     	ldr	x8, [x8, #0x30]
100cfcf38:     	mov	x0, x22
100cfcf3c:     	blr	x8
100cfcf40:     	str	xzr, [x22, #0x88]
100cfcf44:     	ldr	x8, [x21]
100cfcf48:     	subs	x8, x8, #0x1
100cfcf4c:     	str	x8, [x21]
100cfcf50:     	b.ne	0x100cfccc8 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x1e4>
100cfcf54:     	ldr	x8, [x21, #0x8]
100cfcf58:     	ldr	x8, [x8, #0x30]
100cfcf5c:     	mov	x0, x21
100cfcf60:     	blr	x8
100cfcf64:     	ldr	x8, [x20]
100cfcf68:     	subs	x8, x8, #0x1
100cfcf6c:     	str	x8, [x20]
100cfcf70:     	b.ne	0x100cfcf84 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4a0>
100cfcf74:     	ldr	x8, [x20, #0x8]
100cfcf78:     	ldr	x8, [x8, #0x30]
100cfcf7c:     	mov	x0, x20
100cfcf80:     	blr	x8
100cfcf84:     	ldr	x8, [x19]
100cfcf88:     	subs	x8, x8, #0x1
100cfcf8c:     	str	x8, [x19]
100cfcf90:     	b.ne	0x100cfcfa4 <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4c0>
100cfcf94:     	ldr	x8, [x19, #0x8]
100cfcf98:     	ldr	x8, [x8, #0x30]
100cfcf9c:     	mov	x0, x19
100cfcfa0:     	blr	x8
100cfcfa4:     	ldr	x8, [sp, #0x48]
100cfcfa8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfcfac:     	ldr	x9, [x9, #0x10]
100cfcfb0:     	ldr	x9, [x9]
100cfcfb4:     	cmp	x9, x8
100cfcfb8:     	b.ne	0x100cfcfdc <_impl_backend$services$outbound_http_transport$$$function__21_options+0x4f8>
100cfcfbc:     	mov	x0, x24
100cfcfc0:     	ldp	x29, x30, [sp, #0x90]
100cfcfc4:     	ldp	x20, x19, [sp, #0x80]
100cfcfc8:     	ldp	x22, x21, [sp, #0x70]
100cfcfcc:     	ldp	x24, x23, [sp, #0x60]
100cfcfd0:     	ldp	x26, x25, [sp, #0x50]
100cfcfd4:     	add	sp, sp, #0xa0
100cfcfd8:     	ret
100cfcfdc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfcfe0 <_impl_backend$services$outbound_http_transport$$$function__22_request>:
100cfcfe0:     	sub	sp, sp, #0xb0
100cfcfe4:     	stp	x28, x27, [sp, #0x50]
100cfcfe8:     	stp	x26, x25, [sp, #0x60]
100cfcfec:     	stp	x24, x23, [sp, #0x70]
100cfcff0:     	stp	x22, x21, [sp, #0x80]
100cfcff4:     	stp	x20, x19, [sp, #0x90]
100cfcff8:     	stp	x29, x30, [sp, #0xa0]
100cfcffc:     	add	x29, sp, #0xa0
100cfd000:     	mov	x23, x0
100cfd004:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd008:     	ldr	x8, [x8, #0x10]
100cfd00c:     	ldr	x8, [x8]
100cfd010:     	str	x8, [sp, #0x48]
100cfd014:     	ldp	x22, x21, [x2]
100cfd018:     	ldp	x20, x19, [x2, #0x10]
100cfd01c:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd020:     	ldr	x24, [x28, #0x8e8]
100cfd024:     	cbz	x24, 0x100cfd064 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x84>
100cfd028:     	ldr	x8, [x24]
100cfd02c:     	cmp	x8, #0x2
100cfd030:     	b.lt	0x100cfd040 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x60>
100cfd034:     	sub	x8, x8, #0x1
100cfd038:     	str	x8, [x24]
100cfd03c:     	b	0x100cfd064 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x84>
100cfd040:     	ldr	x9, [x24, #0x10]
100cfd044:     	cbz	x9, 0x100cfd08c <_impl_backend$services$outbound_http_transport$$$function__22_request+0xac>
100cfd048:     	subs	x8, x8, #0x1
100cfd04c:     	str	x8, [x24]
100cfd050:     	b.ne	0x100cfd064 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x84>
100cfd054:     	ldr	x8, [x24, #0x8]
100cfd058:     	ldr	x8, [x8, #0x30]
100cfd05c:     	mov	x0, x24
100cfd060:     	blr	x8
100cfd064:     	adrp	x25, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd068:     	add	x25, x25, #0x790
100cfd06c:     	ldr	x1, [x25]
100cfd070:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfd074:     	ldr	x2, [x8, #0xd10]
100cfd078:     	mov	x0, x23
100cfd07c:     	mov	w3, #0x20               ; =32
100cfd080:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfd084:     	mov	x24, x0
100cfd088:     	str	x0, [x25, #0x158]
100cfd08c:     	ldr	x9, [x23, #0x38]
100cfd090:     	add	x10, x24, #0x58
100cfd094:     	ldr	x8, [x9, #0x8]
100cfd098:     	str	x8, [x24, #0x88]
100cfd09c:     	str	x10, [x9, #0x8]
100cfd0a0:     	cbz	x8, 0x100cfd0ec <_impl_backend$services$outbound_http_transport$$$function__22_request+0x10c>
100cfd0a4:     	ldrb	w9, [x8, #0x45]
100cfd0a8:     	cmp	w9, #0x1
100cfd0ac:     	b.eq	0x100cfd0cc <_impl_backend$services$outbound_http_transport$$$function__22_request+0xec>
100cfd0b0:     	ldr	x9, [x8, #0x38]
100cfd0b4:     	ldr	x10, [x8, #0x20]
100cfd0b8:     	ldrsw	x11, [x10, #0xa8]
100cfd0bc:     	add	x10, x10, x11, lsl #1
100cfd0c0:     	add	x10, x10, #0xb8
100cfd0c4:     	cmp	x9, x10
100cfd0c8:     	b.lo	0x100cfd0ec <_impl_backend$services$outbound_http_transport$$$function__22_request+0x10c>
100cfd0cc:     	ldr	x9, [x24, #0x80]
100cfd0d0:     	cbz	x9, 0x100cfd0ec <_impl_backend$services$outbound_http_transport$$$function__22_request+0x10c>
100cfd0d4:     	ldr	x8, [x8, #0x28]
100cfd0d8:     	str	x8, [x9, #0x10]
100cfd0dc:     	cbz	x8, 0x100cfd0ec <_impl_backend$services$outbound_http_transport$$$function__22_request+0x10c>
100cfd0e0:     	ldr	x9, [x8]
100cfd0e4:     	add	x9, x9, #0x1
100cfd0e8:     	str	x9, [x8]
100cfd0ec:     	str	wzr, [x24, #0x40]
100cfd0f0:     	ldr	x8, [x24]
100cfd0f4:     	add	x8, x8, #0x1
100cfd0f8:     	str	x8, [x24]
100cfd0fc:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd100:     	ldr	x2, [x8, #0xc88]
100cfd104:     	mov	x0, x23
100cfd108:     	mov	x1, x22
100cfd10c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfd110:     	cbz	x0, 0x100cfd330 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x350>
100cfd114:     	mov	x25, x0
100cfd118:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd11c:     	ldr	x0, [x0, #0x3a0]
100cfd120:     	cmp	x21, x0
100cfd124:     	b.eq	0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd128:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd12c:     	ldr	x8, [x8, #0x380]
100cfd130:     	cmp	x21, x8
100cfd134:     	b.eq	0x100cfd1d8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1f8>
100cfd138:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd13c:     	ldr	x8, [x8, #0x388]
100cfd140:     	cmp	x21, x8
100cfd144:     	b.eq	0x100cfd1d8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1f8>
100cfd148:     	ldr	x8, [x21, #0x8]
100cfd14c:     	ldr	x9, [x8, #0x60]
100cfd150:     	cbz	x9, 0x100cfd178 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x198>
100cfd154:     	ldr	x9, [x9, #0x48]
100cfd158:     	cbz	x9, 0x100cfd178 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x198>
100cfd15c:     	mov	x0, x21
100cfd160:     	blr	x9
100cfd164:     	sxtw	x8, w0
100cfd168:     	mov	x0, x21
100cfd16c:     	cmp	x8, #0x0
100cfd170:     	b.gt	0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd174:     	b	0x100cfd1d4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1f4>
100cfd178:     	ldr	x9, [x8, #0x70]
100cfd17c:     	cbz	x9, 0x100cfd1a4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1c4>
100cfd180:     	ldr	x9, [x9]
100cfd184:     	cbz	x9, 0x100cfd1a4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1c4>
100cfd188:     	mov	x0, x21
100cfd18c:     	blr	x9
100cfd190:     	mov	x8, x0
100cfd194:     	mov	x0, x21
100cfd198:     	cmp	x8, #0x0
100cfd19c:     	b.gt	0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd1a0:     	b	0x100cfd1d4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x1f4>
100cfd1a4:     	ldr	x8, [x8, #0x68]
100cfd1a8:     	mov	x0, x21
100cfd1ac:     	cbz	x8, 0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd1b0:     	ldr	x8, [x8]
100cfd1b4:     	mov	x0, x21
100cfd1b8:     	cbz	x8, 0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd1bc:     	mov	x0, x21
100cfd1c0:     	blr	x8
100cfd1c4:     	mov	x8, x0
100cfd1c8:     	mov	x0, x21
100cfd1cc:     	cmp	x8, #0x0
100cfd1d0:     	b.gt	0x100cfd1e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x200>
100cfd1d4:     	cbnz	x8, 0x100cfd360 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x380>
100cfd1d8:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd1dc:     	ldr	x0, [x8, #0xc90]
100cfd1e0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cfd1e4:     	cbz	x0, 0x100cfd360 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x380>
100cfd1e8:     	mov	x27, x0
100cfd1ec:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd1f0:     	ldr	x2, [x8, #0xcc8]
100cfd1f4:     	mov	x0, x23
100cfd1f8:     	mov	x1, x27
100cfd1fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfd200:     	mov	x26, x0
100cfd204:     	ldr	x8, [x27]
100cfd208:     	subs	x8, x8, #0x1
100cfd20c:     	str	x8, [x27]
100cfd210:     	b.eq	0x100cfd21c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x23c>
100cfd214:     	cbnz	x26, 0x100cfd230 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x250>
100cfd218:     	b	0x100cfd360 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x380>
100cfd21c:     	ldr	x8, [x27, #0x8]
100cfd220:     	ldr	x8, [x8, #0x30]
100cfd224:     	mov	x0, x27
100cfd228:     	blr	x8
100cfd22c:     	cbz	x26, 0x100cfd360 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x380>
100cfd230:     	mov	w8, #0xfc               ; =252
100cfd234:     	str	w8, [x24, #0x28]
100cfd238:     	mov	x0, x23
100cfd23c:     	mov	x1, x26
100cfd240:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cfd244:     	mov	x27, x0
100cfd248:     	ldr	x8, [x26]
100cfd24c:     	subs	x8, x8, #0x1
100cfd250:     	str	x8, [x26]
100cfd254:     	b.eq	0x100cfd34c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x36c>
100cfd258:     	cbz	x27, 0x100cfd360 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x380>
100cfd25c:     	mov	x0, x23
100cfd260:     	mov	w1, #0x2                ; =2
100cfd264:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100cfd268:     	ldr	x8, [x20]
100cfd26c:     	add	x8, x8, #0x1
100cfd270:     	str	x8, [x20]
100cfd274:     	stp	x27, x20, [x0, #0x18]
100cfd278:     	ldr	x8, [x19]
100cfd27c:     	add	x8, x8, #0x1
100cfd280:     	str	x8, [x19]
100cfd284:     	stp	x25, x0, [sp, #0x30]
100cfd288:     	str	x19, [sp, #0x40]
100cfd28c:     	add	x1, sp, #0x30
100cfd290:     	mov	x0, x23
100cfd294:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
100cfd298:     	cbz	x0, 0x100cfd330 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x350>
100cfd29c:     	ldr	x8, [x23, #0x38]
100cfd2a0:     	ldr	x9, [x8, #0x8]
100cfd2a4:     	ldp	x23, x9, [x9, #0x28]
100cfd2a8:     	str	x9, [x8, #0x8]
100cfd2ac:     	mov	w8, #-0x1               ; =-1
100cfd2b0:     	str	w8, [x23, #0x40]
100cfd2b4:     	ldr	x8, [x23, #0x10]
100cfd2b8:     	mov	x24, x0
100cfd2bc:     	cbz	x8, 0x100cfd2e8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x308>
100cfd2c0:     	str	xzr, [x23, #0x10]
100cfd2c4:     	ldr	x9, [x8]
100cfd2c8:     	subs	x9, x9, #0x1
100cfd2cc:     	str	x9, [x8]
100cfd2d0:     	b.ne	0x100cfd2e8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x308>
100cfd2d4:     	ldr	x9, [x8, #0x8]
100cfd2d8:     	ldr	x9, [x9, #0x30]
100cfd2dc:     	mov	x0, x8
100cfd2e0:     	blr	x9
100cfd2e4:     	mov	x0, x24
100cfd2e8:     	ldr	x8, [x23]
100cfd2ec:     	subs	x8, x8, #0x1
100cfd2f0:     	str	x8, [x23]
100cfd2f4:     	b.eq	0x100cfd648 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x668>
100cfd2f8:     	str	xzr, [x23, #0x88]
100cfd2fc:     	ldr	x8, [x22]
100cfd300:     	subs	x8, x8, #0x1
100cfd304:     	str	x8, [x22]
100cfd308:     	b.eq	0x100cfd670 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x690>
100cfd30c:     	ldr	x8, [x21]
100cfd310:     	subs	x8, x8, #0x1
100cfd314:     	str	x8, [x21]
100cfd318:     	b.eq	0x100cfd694 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x6b4>
100cfd31c:     	ldr	x8, [x20]
100cfd320:     	subs	x8, x8, #0x1
100cfd324:     	str	x8, [x20]
100cfd328:     	b.ne	0x100cfd5e8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x608>
100cfd32c:     	b	0x100cfd6b8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x6d8>
100cfd330:     	ldr	q0, [x23, #0x60]
100cfd334:     	str	q0, [sp, #0x20]
100cfd338:     	ldr	x26, [x23, #0x70]
100cfd33c:     	stp	xzr, xzr, [x23, #0x68]
100cfd340:     	str	xzr, [x23, #0x60]
100cfd344:     	cbnz	x26, 0x100cfd388 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x3a8>
100cfd348:     	b	0x100cfd3e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x400>
100cfd34c:     	ldr	x8, [x26, #0x8]
100cfd350:     	ldr	x8, [x8, #0x30]
100cfd354:     	mov	x0, x26
100cfd358:     	blr	x8
100cfd35c:     	cbnz	x27, 0x100cfd25c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x27c>
100cfd360:     	ldr	q0, [x23, #0x60]
100cfd364:     	str	q0, [sp, #0x20]
100cfd368:     	ldr	x26, [x23, #0x70]
100cfd36c:     	stp	xzr, xzr, [x23, #0x68]
100cfd370:     	str	xzr, [x23, #0x60]
100cfd374:     	ldr	x8, [x25]
100cfd378:     	subs	x8, x8, #0x1
100cfd37c:     	str	x8, [x25]
100cfd380:     	b.eq	0x100cfd3cc <_impl_backend$services$outbound_http_transport$$$function__22_request+0x3ec>
100cfd384:     	cbz	x26, 0x100cfd3e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x400>
100cfd388:     	ldr	x8, [x26, #0x18]
100cfd38c:     	cmp	x8, x24
100cfd390:     	b.eq	0x100cfd3c4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x3e4>
100cfd394:     	mov	x0, x24
100cfd398:     	mov	w1, #0xfc               ; =252
100cfd39c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfd3a0:     	mov	x25, x0
100cfd3a4:     	str	x26, [x0, #0x10]
100cfd3a8:     	ldr	x8, [x26]
100cfd3ac:     	cbnz	x8, 0x100cfd3f0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x410>
100cfd3b0:     	ldr	x8, [x26, #0x8]
100cfd3b4:     	ldr	x8, [x8, #0x30]
100cfd3b8:     	mov	x0, x26
100cfd3bc:     	blr	x8
100cfd3c0:     	b	0x100cfd3f0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x410>
100cfd3c4:     	mov	x25, x26
100cfd3c8:     	b	0x100cfd3f0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x410>
100cfd3cc:     	ldr	x8, [x25, #0x8]
100cfd3d0:     	ldr	x8, [x8, #0x30]
100cfd3d4:     	mov	x0, x25
100cfd3d8:     	blr	x8
100cfd3dc:     	cbnz	x26, 0x100cfd388 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x3a8>
100cfd3e0:     	mov	x0, x24
100cfd3e4:     	mov	w1, #0xfc               ; =252
100cfd3e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfd3ec:     	mov	x25, x0
100cfd3f0:     	stp	x20, x19, [sp, #0x10]
100cfd3f4:     	stp	x22, x21, [sp]
100cfd3f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfd3fc:     	add	x1, x1, #0xc2b
100cfd400:     	mov	x0, x24
100cfd404:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfd408:     	ldr	x0, [x28, #0x8e8]
100cfd40c:     	cmp	x24, x0
100cfd410:     	b.ne	0x100cfd434 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x454>
100cfd414:     	ldr	x8, [x0]
100cfd418:     	subs	x8, x8, #0x1
100cfd41c:     	str	x8, [x0]
100cfd420:     	b.ne	0x100cfd430 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x450>
100cfd424:     	ldr	x8, [x0, #0x8]
100cfd428:     	ldr	x8, [x8, #0x30]
100cfd42c:     	blr	x8
100cfd430:     	str	xzr, [x28, #0x8e8]
100cfd434:     	ldr	x8, [x23, #0x38]
100cfd438:     	ldr	x9, [x8, #0x8]
100cfd43c:     	ldp	x24, x9, [x9, #0x28]
100cfd440:     	str	x9, [x8, #0x8]
100cfd444:     	mov	w8, #-0x1               ; =-1
100cfd448:     	str	w8, [x24, #0x40]
100cfd44c:     	ldr	x0, [x24, #0x10]
100cfd450:     	cbz	x0, 0x100cfd468 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x488>
100cfd454:     	str	xzr, [x24, #0x10]
100cfd458:     	ldr	x8, [x0]
100cfd45c:     	subs	x8, x8, #0x1
100cfd460:     	str	x8, [x0]
100cfd464:     	b.eq	0x100cfd4d8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x4f8>
100cfd468:     	ldr	x8, [x24]
100cfd46c:     	subs	x8, x8, #0x1
100cfd470:     	str	x8, [x24]
100cfd474:     	b.eq	0x100cfd4f4 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x514>
100cfd478:     	str	xzr, [x24, #0x88]
100cfd47c:     	ldr	x8, [x22]
100cfd480:     	subs	x8, x8, #0x1
100cfd484:     	str	x8, [x22]
100cfd488:     	b.eq	0x100cfd518 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x538>
100cfd48c:     	ldr	x8, [x21]
100cfd490:     	subs	x8, x8, #0x1
100cfd494:     	str	x8, [x21]
100cfd498:     	b.eq	0x100cfd538 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x558>
100cfd49c:     	ldr	x8, [x20]
100cfd4a0:     	subs	x8, x8, #0x1
100cfd4a4:     	str	x8, [x20]
100cfd4a8:     	b.eq	0x100cfd558 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x578>
100cfd4ac:     	ldr	x8, [x19]
100cfd4b0:     	subs	x8, x8, #0x1
100cfd4b4:     	str	x8, [x19]
100cfd4b8:     	b.eq	0x100cfd578 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x598>
100cfd4bc:     	ldp	x0, x20, [x23, #0x60]
100cfd4c0:     	ldr	x19, [x23, #0x70]
100cfd4c4:     	ldr	q0, [sp, #0x20]
100cfd4c8:     	str	q0, [x23, #0x60]
100cfd4cc:     	str	x25, [x23, #0x70]
100cfd4d0:     	cbnz	x0, 0x100cfd5a0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x5c0>
100cfd4d4:     	b	0x100cfd5bc <_impl_backend$services$outbound_http_transport$$$function__22_request+0x5dc>
100cfd4d8:     	ldr	x8, [x0, #0x8]
100cfd4dc:     	ldr	x8, [x8, #0x30]
100cfd4e0:     	blr	x8
100cfd4e4:     	ldr	x8, [x24]
100cfd4e8:     	subs	x8, x8, #0x1
100cfd4ec:     	str	x8, [x24]
100cfd4f0:     	b.ne	0x100cfd478 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x498>
100cfd4f4:     	ldr	x8, [x24, #0x8]
100cfd4f8:     	ldr	x8, [x8, #0x30]
100cfd4fc:     	mov	x0, x24
100cfd500:     	blr	x8
100cfd504:     	str	xzr, [x24, #0x88]
100cfd508:     	ldr	x8, [x22]
100cfd50c:     	subs	x8, x8, #0x1
100cfd510:     	str	x8, [x22]
100cfd514:     	b.ne	0x100cfd48c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x4ac>
100cfd518:     	ldr	x8, [x22, #0x8]
100cfd51c:     	ldr	x8, [x8, #0x30]
100cfd520:     	mov	x0, x22
100cfd524:     	blr	x8
100cfd528:     	ldr	x8, [x21]
100cfd52c:     	subs	x8, x8, #0x1
100cfd530:     	str	x8, [x21]
100cfd534:     	b.ne	0x100cfd49c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x4bc>
100cfd538:     	ldr	x8, [x21, #0x8]
100cfd53c:     	ldr	x8, [x8, #0x30]
100cfd540:     	mov	x0, x21
100cfd544:     	blr	x8
100cfd548:     	ldr	x8, [x20]
100cfd54c:     	subs	x8, x8, #0x1
100cfd550:     	str	x8, [x20]
100cfd554:     	b.ne	0x100cfd4ac <_impl_backend$services$outbound_http_transport$$$function__22_request+0x4cc>
100cfd558:     	ldr	x8, [x20, #0x8]
100cfd55c:     	ldr	x8, [x8, #0x30]
100cfd560:     	mov	x0, x20
100cfd564:     	blr	x8
100cfd568:     	ldr	x8, [x19]
100cfd56c:     	subs	x8, x8, #0x1
100cfd570:     	str	x8, [x19]
100cfd574:     	b.ne	0x100cfd4bc <_impl_backend$services$outbound_http_transport$$$function__22_request+0x4dc>
100cfd578:     	ldr	x8, [x19, #0x8]
100cfd57c:     	ldr	x8, [x8, #0x30]
100cfd580:     	mov	x0, x19
100cfd584:     	blr	x8
100cfd588:     	ldp	x0, x20, [x23, #0x60]
100cfd58c:     	ldr	x19, [x23, #0x70]
100cfd590:     	ldr	q0, [sp, #0x20]
100cfd594:     	str	q0, [x23, #0x60]
100cfd598:     	str	x25, [x23, #0x70]
100cfd59c:     	cbz	x0, 0x100cfd5bc <_impl_backend$services$outbound_http_transport$$$function__22_request+0x5dc>
100cfd5a0:     	ldr	x8, [x0]
100cfd5a4:     	subs	x8, x8, #0x1
100cfd5a8:     	str	x8, [x0]
100cfd5ac:     	b.ne	0x100cfd5bc <_impl_backend$services$outbound_http_transport$$$function__22_request+0x5dc>
100cfd5b0:     	ldr	x8, [x0, #0x8]
100cfd5b4:     	ldr	x8, [x8, #0x30]
100cfd5b8:     	blr	x8
100cfd5bc:     	cbz	x20, 0x100cfd5e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x600>
100cfd5c0:     	ldr	x8, [x20]
100cfd5c4:     	subs	x8, x8, #0x1
100cfd5c8:     	str	x8, [x20]
100cfd5cc:     	b.ne	0x100cfd5e0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x600>
100cfd5d0:     	ldr	x8, [x20, #0x8]
100cfd5d4:     	ldr	x8, [x8, #0x30]
100cfd5d8:     	mov	x0, x20
100cfd5dc:     	blr	x8
100cfd5e0:     	mov	x0, #0x0                ; =0
100cfd5e4:     	cbz	x19, 0x100cfd610 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x630>
100cfd5e8:     	ldr	x8, [x19]
100cfd5ec:     	subs	x8, x8, #0x1
100cfd5f0:     	str	x8, [x19]
100cfd5f4:     	b.ne	0x100cfd610 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x630>
100cfd5f8:     	ldr	x8, [x19, #0x8]
100cfd5fc:     	ldr	x8, [x8, #0x30]
100cfd600:     	mov	x20, x0
100cfd604:     	mov	x0, x19
100cfd608:     	blr	x8
100cfd60c:     	mov	x0, x20
100cfd610:     	ldr	x8, [sp, #0x48]
100cfd614:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd618:     	ldr	x9, [x9, #0x10]
100cfd61c:     	ldr	x9, [x9]
100cfd620:     	cmp	x9, x8
100cfd624:     	b.ne	0x100cfd6d0 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x6f0>
100cfd628:     	ldp	x29, x30, [sp, #0xa0]
100cfd62c:     	ldp	x20, x19, [sp, #0x90]
100cfd630:     	ldp	x22, x21, [sp, #0x80]
100cfd634:     	ldp	x24, x23, [sp, #0x70]
100cfd638:     	ldp	x26, x25, [sp, #0x60]
100cfd63c:     	ldp	x28, x27, [sp, #0x50]
100cfd640:     	add	sp, sp, #0xb0
100cfd644:     	ret
100cfd648:     	ldr	x8, [x23, #0x8]
100cfd64c:     	ldr	x8, [x8, #0x30]
100cfd650:     	mov	x0, x23
100cfd654:     	blr	x8
100cfd658:     	mov	x0, x24
100cfd65c:     	str	xzr, [x23, #0x88]
100cfd660:     	ldr	x8, [x22]
100cfd664:     	subs	x8, x8, #0x1
100cfd668:     	str	x8, [x22]
100cfd66c:     	b.ne	0x100cfd30c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x32c>
100cfd670:     	ldr	x8, [x22, #0x8]
100cfd674:     	ldr	x8, [x8, #0x30]
100cfd678:     	mov	x0, x22
100cfd67c:     	blr	x8
100cfd680:     	mov	x0, x24
100cfd684:     	ldr	x8, [x21]
100cfd688:     	subs	x8, x8, #0x1
100cfd68c:     	str	x8, [x21]
100cfd690:     	b.ne	0x100cfd31c <_impl_backend$services$outbound_http_transport$$$function__22_request+0x33c>
100cfd694:     	ldr	x8, [x21, #0x8]
100cfd698:     	ldr	x8, [x8, #0x30]
100cfd69c:     	mov	x0, x21
100cfd6a0:     	blr	x8
100cfd6a4:     	mov	x0, x24
100cfd6a8:     	ldr	x8, [x20]
100cfd6ac:     	subs	x8, x8, #0x1
100cfd6b0:     	str	x8, [x20]
100cfd6b4:     	b.ne	0x100cfd5e8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x608>
100cfd6b8:     	ldr	x8, [x20, #0x8]
100cfd6bc:     	ldr	x8, [x8, #0x30]
100cfd6c0:     	mov	x0, x20
100cfd6c4:     	blr	x8
100cfd6c8:     	mov	x0, x24
100cfd6cc:     	b	0x100cfd5e8 <_impl_backend$services$outbound_http_transport$$$function__22_request+0x608>
100cfd6d0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cfd6d4 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions>:
100cfd6d4:     	sub	sp, sp, #0x70
100cfd6d8:     	stp	x24, x23, [sp, #0x30]
100cfd6dc:     	stp	x22, x21, [sp, #0x40]
100cfd6e0:     	stp	x20, x19, [sp, #0x50]
100cfd6e4:     	stp	x29, x30, [sp, #0x60]
100cfd6e8:     	add	x29, sp, #0x60
100cfd6ec:     	mov	x20, x0
100cfd6f0:     	ldr	x19, [x2]
100cfd6f4:     	stp	xzr, xzr, [sp, #0x10]
100cfd6f8:     	str	xzr, [sp, #0x20]
100cfd6fc:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd700:     	ldr	x21, [x23, #0x8f0]
100cfd704:     	cbz	x21, 0x100cfd744 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x70>
100cfd708:     	ldr	x8, [x21]
100cfd70c:     	cmp	x8, #0x2
100cfd710:     	b.lt	0x100cfd720 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x4c>
100cfd714:     	sub	x8, x8, #0x1
100cfd718:     	str	x8, [x21]
100cfd71c:     	b	0x100cfd744 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x70>
100cfd720:     	ldr	x9, [x21, #0x10]
100cfd724:     	cbz	x9, 0x100cfd76c <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x98>
100cfd728:     	subs	x8, x8, #0x1
100cfd72c:     	str	x8, [x21]
100cfd730:     	b.ne	0x100cfd744 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x70>
100cfd734:     	ldr	x8, [x21, #0x8]
100cfd738:     	ldr	x8, [x8, #0x30]
100cfd73c:     	mov	x0, x21
100cfd740:     	blr	x8
100cfd744:     	adrp	x22, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd748:     	add	x22, x22, #0x720
100cfd74c:     	ldr	x1, [x22]
100cfd750:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfd754:     	ldr	x2, [x8, #0xd10]
100cfd758:     	mov	x0, x20
100cfd75c:     	mov	w3, #0x8                ; =8
100cfd760:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfd764:     	mov	x21, x0
100cfd768:     	str	x0, [x22, #0x1d0]
100cfd76c:     	ldr	x9, [x20, #0x38]
100cfd770:     	add	x10, x21, #0x58
100cfd774:     	ldr	x8, [x9, #0x8]
100cfd778:     	str	x8, [x21, #0x88]
100cfd77c:     	str	x10, [x9, #0x8]
100cfd780:     	cbz	x8, 0x100cfd7cc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0xf8>
100cfd784:     	ldrb	w9, [x8, #0x45]
100cfd788:     	cmp	w9, #0x1
100cfd78c:     	b.eq	0x100cfd7ac <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0xd8>
100cfd790:     	ldr	x9, [x8, #0x38]
100cfd794:     	ldr	x10, [x8, #0x20]
100cfd798:     	ldrsw	x11, [x10, #0xa8]
100cfd79c:     	add	x10, x10, x11, lsl #1
100cfd7a0:     	add	x10, x10, #0xb8
100cfd7a4:     	cmp	x9, x10
100cfd7a8:     	b.lo	0x100cfd7cc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0xf8>
100cfd7ac:     	ldr	x9, [x21, #0x80]
100cfd7b0:     	cbz	x9, 0x100cfd7cc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0xf8>
100cfd7b4:     	ldr	x8, [x8, #0x28]
100cfd7b8:     	str	x8, [x9, #0x10]
100cfd7bc:     	cbz	x8, 0x100cfd7cc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0xf8>
100cfd7c0:     	ldr	x9, [x8]
100cfd7c4:     	add	x9, x9, #0x1
100cfd7c8:     	str	x9, [x8]
100cfd7cc:     	str	wzr, [x21, #0x40]
100cfd7d0:     	ldr	x8, [x21]
100cfd7d4:     	add	x8, x8, #0x1
100cfd7d8:     	str	x8, [x21]
100cfd7dc:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cfd7e0:     	cbz	x0, 0x100cfd9a0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x2cc>
100cfd7e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd7e8:     	ldr	x8, [x8, #0x388]
100cfd7ec:     	cmp	x0, x8
100cfd7f0:     	b.eq	0x100cfd884 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x1b0>
100cfd7f4:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cfd7f8:     	cbz	x0, 0x100cfdb88 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x4b4>
100cfd7fc:     	mov	x1, x0
100cfd800:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd804:     	ldr	x2, [x8, #0xcd0]
100cfd808:     	mov	x0, x20
100cfd80c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cfd810:     	cbz	x0, 0x100cfd8c4 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x1f0>
100cfd814:     	ldr	x8, [x20, #0x38]
100cfd818:     	ldr	x9, [x8, #0x8]
100cfd81c:     	ldp	x20, x9, [x9, #0x28]
100cfd820:     	str	x9, [x8, #0x8]
100cfd824:     	mov	w8, #-0x1               ; =-1
100cfd828:     	str	w8, [x20, #0x40]
100cfd82c:     	ldr	x8, [x20, #0x10]
100cfd830:     	cbz	x8, 0x100cfd848 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x174>
100cfd834:     	str	xzr, [x20, #0x10]
100cfd838:     	ldr	x9, [x8]
100cfd83c:     	subs	x9, x9, #0x1
100cfd840:     	str	x9, [x8]
100cfd844:     	b.eq	0x100cfd91c <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x248>
100cfd848:     	ldr	x8, [x20]
100cfd84c:     	subs	x8, x8, #0x1
100cfd850:     	str	x8, [x20]
100cfd854:     	b.eq	0x100cfd944 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x270>
100cfd858:     	str	xzr, [x20, #0x88]
100cfd85c:     	ldr	x8, [x19]
100cfd860:     	subs	x8, x8, #0x1
100cfd864:     	str	x8, [x19]
100cfd868:     	b.eq	0x100cfd970 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x29c>
100cfd86c:     	ldp	x29, x30, [sp, #0x60]
100cfd870:     	ldp	x20, x19, [sp, #0x50]
100cfd874:     	ldp	x22, x21, [sp, #0x40]
100cfd878:     	ldp	x24, x23, [sp, #0x30]
100cfd87c:     	add	sp, sp, #0x70
100cfd880:     	ret
100cfd884:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd888:     	ldr	x2, [x8, #0xc38]
100cfd88c:     	mov	w22, #0x101             ; =257
100cfd890:     	str	w22, [x21, #0x28]
100cfd894:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfd898:     	ldr	x8, [x8, #0x110]
100cfd89c:     	ldr	x1, [x8]
100cfd8a0:     	mov	x0, x20
100cfd8a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cfd8a8:     	str	x0, [sp, #0x10]
100cfd8ac:     	add	x1, sp, #0x10
100cfd8b0:     	mov	x0, x20
100cfd8b4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cfd8b8:     	ldr	x24, [sp, #0x20]
100cfd8bc:     	cbnz	x24, 0x100cfd8e8 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x214>
100cfd8c0:     	b	0x100cfd9c0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x2ec>
100cfd8c4:     	ldr	q0, [x20, #0x60]
100cfd8c8:     	str	q0, [sp, #0x10]
100cfd8cc:     	ldr	x8, [x20, #0x70]
100cfd8d0:     	str	x8, [sp, #0x20]
100cfd8d4:     	stp	xzr, xzr, [x20, #0x68]
100cfd8d8:     	str	xzr, [x20, #0x60]
100cfd8dc:     	mov	w22, #0x102             ; =258
100cfd8e0:     	mov	x24, x8
100cfd8e4:     	cbz	x8, 0x100cfd9c0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x2ec>
100cfd8e8:     	ldr	x8, [x24, #0x18]
100cfd8ec:     	cmp	x8, x21
100cfd8f0:     	b.eq	0x100cfda00 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x32c>
100cfd8f4:     	mov	x0, x21
100cfd8f8:     	mov	x1, x22
100cfd8fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfd900:     	str	x24, [x0, #0x10]
100cfd904:     	ldr	x8, [x24]
100cfd908:     	add	x8, x8, #0x1
100cfd90c:     	str	x8, [x24]
100cfd910:     	ldr	x8, [sp, #0x20]
100cfd914:     	cbnz	x8, 0x100cfd9d4 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x300>
100cfd918:     	b	0x100cfd9fc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x328>
100cfd91c:     	ldr	x9, [x8, #0x8]
100cfd920:     	ldr	x9, [x9, #0x30]
100cfd924:     	mov	x21, x0
100cfd928:     	mov	x0, x8
100cfd92c:     	blr	x9
100cfd930:     	mov	x0, x21
100cfd934:     	ldr	x8, [x20]
100cfd938:     	subs	x8, x8, #0x1
100cfd93c:     	str	x8, [x20]
100cfd940:     	b.ne	0x100cfd858 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x184>
100cfd944:     	ldr	x8, [x20, #0x8]
100cfd948:     	ldr	x8, [x8, #0x30]
100cfd94c:     	mov	x21, x0
100cfd950:     	mov	x0, x20
100cfd954:     	blr	x8
100cfd958:     	mov	x0, x21
100cfd95c:     	str	xzr, [x20, #0x88]
100cfd960:     	ldr	x8, [x19]
100cfd964:     	subs	x8, x8, #0x1
100cfd968:     	str	x8, [x19]
100cfd96c:     	b.ne	0x100cfd86c <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x198>
100cfd970:     	ldr	x8, [x19, #0x8]
100cfd974:     	ldr	x8, [x8, #0x30]
100cfd978:     	mov	x20, x0
100cfd97c:     	mov	x0, x19
100cfd980:     	blr	x8
100cfd984:     	mov	x0, x20
100cfd988:     	ldp	x29, x30, [sp, #0x60]
100cfd98c:     	ldp	x20, x19, [sp, #0x50]
100cfd990:     	ldp	x22, x21, [sp, #0x40]
100cfd994:     	ldp	x24, x23, [sp, #0x30]
100cfd998:     	add	sp, sp, #0x70
100cfd99c:     	ret
100cfd9a0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfd9a4:     	ldr	x2, [x8, #0xa00]
100cfd9a8:     	add	x1, sp, #0x10
100cfd9ac:     	mov	x0, x20
100cfd9b0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfd9b4:     	mov	w22, #0x100             ; =256
100cfd9b8:     	ldr	x24, [sp, #0x20]
100cfd9bc:     	cbnz	x24, 0x100cfd8e8 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x214>
100cfd9c0:     	mov	x0, x21
100cfd9c4:     	mov	x1, x22
100cfd9c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfd9cc:     	ldr	x8, [sp, #0x20]
100cfd9d0:     	cbz	x8, 0x100cfd9fc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x328>
100cfd9d4:     	ldr	x9, [x8]
100cfd9d8:     	subs	x9, x9, #0x1
100cfd9dc:     	str	x9, [x8]
100cfd9e0:     	b.ne	0x100cfd9fc <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x328>
100cfd9e4:     	ldr	x9, [x8, #0x8]
100cfd9e8:     	ldr	x9, [x9, #0x30]
100cfd9ec:     	mov	x22, x0
100cfd9f0:     	mov	x0, x8
100cfd9f4:     	blr	x9
100cfd9f8:     	mov	x0, x22
100cfd9fc:     	str	x0, [sp, #0x20]
100cfda00:     	str	x19, [sp]
100cfda04:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cfda08:     	add	x1, x1, #0xb26
100cfda0c:     	mov	x0, x21
100cfda10:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfda14:     	ldr	x0, [x23, #0x8f0]
100cfda18:     	cmp	x21, x0
100cfda1c:     	b.ne	0x100cfda40 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x36c>
100cfda20:     	ldr	x8, [x0]
100cfda24:     	subs	x8, x8, #0x1
100cfda28:     	str	x8, [x0]
100cfda2c:     	b.ne	0x100cfda3c <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x368>
100cfda30:     	ldr	x8, [x0, #0x8]
100cfda34:     	ldr	x8, [x8, #0x30]
100cfda38:     	blr	x8
100cfda3c:     	str	xzr, [x23, #0x8f0]
100cfda40:     	ldr	x8, [x20, #0x38]
100cfda44:     	ldr	x9, [x8, #0x8]
100cfda48:     	ldp	x21, x9, [x9, #0x28]
100cfda4c:     	str	x9, [x8, #0x8]
100cfda50:     	mov	w8, #-0x1               ; =-1
100cfda54:     	str	w8, [x21, #0x40]
100cfda58:     	ldr	x0, [x21, #0x10]
100cfda5c:     	cbz	x0, 0x100cfda74 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3a0>
100cfda60:     	str	xzr, [x21, #0x10]
100cfda64:     	ldr	x8, [x0]
100cfda68:     	subs	x8, x8, #0x1
100cfda6c:     	str	x8, [x0]
100cfda70:     	b.eq	0x100cfdb34 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x460>
100cfda74:     	ldr	x8, [x21]
100cfda78:     	subs	x8, x8, #0x1
100cfda7c:     	str	x8, [x21]
100cfda80:     	b.eq	0x100cfdb50 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x47c>
100cfda84:     	str	xzr, [x21, #0x88]
100cfda88:     	ldr	x8, [x19]
100cfda8c:     	subs	x8, x8, #0x1
100cfda90:     	str	x8, [x19]
100cfda94:     	b.eq	0x100cfdb74 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x4a0>
100cfda98:     	ldr	x8, [sp, #0x20]
100cfda9c:     	ldp	x0, x21, [x20, #0x60]
100cfdaa0:     	ldr	x19, [x20, #0x70]
100cfdaa4:     	ldr	q0, [sp, #0x10]
100cfdaa8:     	str	q0, [x20, #0x60]
100cfdaac:     	str	x8, [x20, #0x70]
100cfdab0:     	cbz	x0, 0x100cfdad0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3fc>
100cfdab4:     	ldr	x8, [x0]
100cfdab8:     	subs	x8, x8, #0x1
100cfdabc:     	str	x8, [x0]
100cfdac0:     	b.ne	0x100cfdad0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3fc>
100cfdac4:     	ldr	x8, [x0, #0x8]
100cfdac8:     	ldr	x8, [x8, #0x30]
100cfdacc:     	blr	x8
100cfdad0:     	cbz	x21, 0x100cfdaf4 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x420>
100cfdad4:     	ldr	x8, [x21]
100cfdad8:     	subs	x8, x8, #0x1
100cfdadc:     	str	x8, [x21]
100cfdae0:     	b.ne	0x100cfdaf4 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x420>
100cfdae4:     	ldr	x8, [x21, #0x8]
100cfdae8:     	ldr	x8, [x8, #0x30]
100cfdaec:     	mov	x0, x21
100cfdaf0:     	blr	x8
100cfdaf4:     	cbz	x19, 0x100cfdb18 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x444>
100cfdaf8:     	ldr	x8, [x19]
100cfdafc:     	subs	x8, x8, #0x1
100cfdb00:     	str	x8, [x19]
100cfdb04:     	b.ne	0x100cfdb18 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x444>
100cfdb08:     	ldr	x8, [x19, #0x8]
100cfdb0c:     	ldr	x8, [x8, #0x30]
100cfdb10:     	mov	x0, x19
100cfdb14:     	blr	x8
100cfdb18:     	mov	x0, #0x0                ; =0
100cfdb1c:     	ldp	x29, x30, [sp, #0x60]
100cfdb20:     	ldp	x20, x19, [sp, #0x50]
100cfdb24:     	ldp	x22, x21, [sp, #0x40]
100cfdb28:     	ldp	x24, x23, [sp, #0x30]
100cfdb2c:     	add	sp, sp, #0x70
100cfdb30:     	ret
100cfdb34:     	ldr	x8, [x0, #0x8]
100cfdb38:     	ldr	x8, [x8, #0x30]
100cfdb3c:     	blr	x8
100cfdb40:     	ldr	x8, [x21]
100cfdb44:     	subs	x8, x8, #0x1
100cfdb48:     	str	x8, [x21]
100cfdb4c:     	b.ne	0x100cfda84 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3b0>
100cfdb50:     	ldr	x8, [x21, #0x8]
100cfdb54:     	ldr	x8, [x8, #0x30]
100cfdb58:     	mov	x0, x21
100cfdb5c:     	blr	x8
100cfdb60:     	str	xzr, [x21, #0x88]
100cfdb64:     	ldr	x8, [x19]
100cfdb68:     	subs	x8, x8, #0x1
100cfdb6c:     	str	x8, [x19]
100cfdb70:     	b.ne	0x100cfda98 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3c4>
100cfdb74:     	ldr	x8, [x19, #0x8]
100cfdb78:     	ldr	x8, [x8, #0x30]
100cfdb7c:     	mov	x0, x19
100cfdb80:     	blr	x8
100cfdb84:     	b	0x100cfda98 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x3c4>
100cfdb88:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdb8c:     	ldr	x2, [x8, #0xa00]
100cfdb90:     	add	x1, sp, #0x10
100cfdb94:     	mov	x0, x20
100cfdb98:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfdb9c:     	mov	w22, #0x102             ; =258
100cfdba0:     	ldr	x24, [sp, #0x20]
100cfdba4:     	cbnz	x24, 0x100cfd8e8 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x214>
100cfdba8:     	b	0x100cfd9c0 <_impl_backend$services$outbound_http_transport$$$function__23_exceptions+0x2ec>

0000000100cfdbac <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client>:
100cfdbac:     	sub	sp, sp, #0x60
100cfdbb0:     	stp	x24, x23, [sp, #0x20]
100cfdbb4:     	stp	x22, x21, [sp, #0x30]
100cfdbb8:     	stp	x20, x19, [sp, #0x40]
100cfdbbc:     	stp	x29, x30, [sp, #0x50]
100cfdbc0:     	add	x29, sp, #0x50
100cfdbc4:     	mov	x19, x0
100cfdbc8:     	stp	xzr, xzr, [sp]
100cfdbcc:     	str	xzr, [sp, #0x10]
100cfdbd0:     	adrp	x22, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdbd4:     	ldr	x20, [x22, #0x8f8]
100cfdbd8:     	cbz	x20, 0x100cfdc18 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x6c>
100cfdbdc:     	ldr	x8, [x20]
100cfdbe0:     	cmp	x8, #0x2
100cfdbe4:     	b.lt	0x100cfdbf4 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x48>
100cfdbe8:     	sub	x8, x8, #0x1
100cfdbec:     	str	x8, [x20]
100cfdbf0:     	b	0x100cfdc18 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x6c>
100cfdbf4:     	ldr	x9, [x20, #0x10]
100cfdbf8:     	cbz	x9, 0x100cfdc40 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x94>
100cfdbfc:     	subs	x8, x8, #0x1
100cfdc00:     	str	x8, [x20]
100cfdc04:     	b.ne	0x100cfdc18 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x6c>
100cfdc08:     	ldr	x8, [x20, #0x8]
100cfdc0c:     	ldr	x8, [x8, #0x30]
100cfdc10:     	mov	x0, x20
100cfdc14:     	blr	x8
100cfdc18:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdc1c:     	add	x21, x21, #0x740
100cfdc20:     	ldr	x1, [x21]
100cfdc24:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfdc28:     	ldr	x2, [x8, #0xd10]
100cfdc2c:     	mov	x0, x19
100cfdc30:     	mov	x3, #0x0                ; =0
100cfdc34:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfdc38:     	mov	x20, x0
100cfdc3c:     	str	x0, [x21, #0x1b8]
100cfdc40:     	ldr	x9, [x19, #0x38]
100cfdc44:     	add	x10, x20, #0x58
100cfdc48:     	ldr	x8, [x9, #0x8]
100cfdc4c:     	str	x8, [x20, #0x88]
100cfdc50:     	str	x10, [x9, #0x8]
100cfdc54:     	cbz	x8, 0x100cfdca0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0xf4>
100cfdc58:     	ldrb	w9, [x8, #0x45]
100cfdc5c:     	cmp	w9, #0x1
100cfdc60:     	b.eq	0x100cfdc80 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0xd4>
100cfdc64:     	ldr	x9, [x8, #0x38]
100cfdc68:     	ldr	x10, [x8, #0x20]
100cfdc6c:     	ldrsw	x11, [x10, #0xa8]
100cfdc70:     	add	x10, x10, x11, lsl #1
100cfdc74:     	add	x10, x10, #0xb8
100cfdc78:     	cmp	x9, x10
100cfdc7c:     	b.lo	0x100cfdca0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0xf4>
100cfdc80:     	ldr	x9, [x20, #0x80]
100cfdc84:     	cbz	x9, 0x100cfdca0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0xf4>
100cfdc88:     	ldr	x8, [x8, #0x28]
100cfdc8c:     	str	x8, [x9, #0x10]
100cfdc90:     	cbz	x8, 0x100cfdca0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0xf4>
100cfdc94:     	ldr	x9, [x8]
100cfdc98:     	add	x9, x9, #0x1
100cfdc9c:     	str	x9, [x8]
100cfdca0:     	str	wzr, [x20, #0x40]
100cfdca4:     	ldr	x8, [x20]
100cfdca8:     	add	x8, x8, #0x1
100cfdcac:     	str	x8, [x20]
100cfdcb0:     	bl	0x100cf36a0 <_module_var_accessor_backend$services$outbound_http_transport$requests>
100cfdcb4:     	cbz	x0, 0x100cfe018 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x46c>
100cfdcb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfdcbc:     	ldr	x8, [x8, #0x388]
100cfdcc0:     	cmp	x0, x8
100cfdcc4:     	b.eq	0x100cfdd04 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x158>
100cfdcc8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfdccc:     	ldr	x0, [x8, #0xd18]
100cfdcd0:     	ldr	x21, [x0, #0x20]
100cfdcd4:     	ldrb	w8, [x21, #0xa]
100cfdcd8:     	cbz	w8, 0x100cfe034 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x488>
100cfdcdc:     	ldr	w8, [x21, #0xc]
100cfdce0:     	cbz	w8, 0x100cfdd74 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x1c8>
100cfdce4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfdce8:     	ldr	w10, [x9, #0xfa0]
100cfdcec:     	cmp	w8, w10
100cfdcf0:     	b.ne	0x100cfdd98 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x1ec>
100cfdcf4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdcf8:     	ldr	x0, [x8, #0x900]
100cfdcfc:     	tbz	x0, #0x3f, 0x100cfddbc <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x210>
100cfdd00:     	b	0x100cfe070 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x4c4>
100cfdd04:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdd08:     	ldr	x2, [x8, #0xc38]
100cfdd0c:     	mov	w21, #0x10a             ; =266
100cfdd10:     	str	w21, [x20, #0x28]
100cfdd14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfdd18:     	ldr	x8, [x8, #0x110]
100cfdd1c:     	ldr	x1, [x8]
100cfdd20:     	mov	x0, x19
100cfdd24:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cfdd28:     	str	x0, [sp]
100cfdd2c:     	mov	x1, sp
100cfdd30:     	mov	x0, x19
100cfdd34:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100cfdd38:     	ldr	x23, [sp, #0x10]
100cfdd3c:     	cbz	x23, 0x100cfde60 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2b4>
100cfdd40:     	ldr	x8, [x23, #0x18]
100cfdd44:     	cmp	x8, x20
100cfdd48:     	b.eq	0x100cfdea0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2f4>
100cfdd4c:     	mov	x0, x20
100cfdd50:     	mov	x1, x21
100cfdd54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfdd58:     	str	x23, [x0, #0x10]
100cfdd5c:     	ldr	x8, [x23]
100cfdd60:     	add	x8, x8, #0x1
100cfdd64:     	str	x8, [x23]
100cfdd68:     	ldr	x8, [sp, #0x10]
100cfdd6c:     	cbnz	x8, 0x100cfde74 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2c8>
100cfdd70:     	b	0x100cfde9c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2f0>
100cfdd74:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfdd78:     	ldr	w8, [x9, #0xf50]
100cfdd7c:     	add	w10, w8, #0x1
100cfdd80:     	str	w10, [x9, #0xf50]
100cfdd84:     	str	w8, [x21, #0xc]
100cfdd88:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100cfdd8c:     	ldr	w10, [x9, #0xfa0]
100cfdd90:     	cmp	w8, w10
100cfdd94:     	b.eq	0x100cfdcf4 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x148>
100cfdd98:     	str	w8, [x9, #0xfa0]
100cfdd9c:     	adrp	x23, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfdda0:     	add	x23, x23, #0x900
100cfdda4:     	ldr	x1, [x23, #0x3d8]
100cfdda8:     	ldr	x2, [x1, #0x18]
100cfddac:     	mov	x0, x21
100cfddb0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cfddb4:     	str	x0, [x23]
100cfddb8:     	tbnz	x0, #0x3f, 0x100cfe070 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x4c4>
100cfddbc:     	ldrb	w8, [x21, #0x9]
100cfddc0:     	mov	w9, #0x1                ; =1
100cfddc4:     	lsl	x8, x9, x8
100cfddc8:     	add	x8, x21, x8
100cfddcc:     	add	x23, x8, #0x20
100cfddd0:     	add	x8, x23, x0, lsl #4
100cfddd4:     	ldr	x0, [x8, #0x8]
100cfddd8:     	cbz	x0, 0x100cfe044 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x498>
100cfdddc:     	ldr	x8, [x0]
100cfdde0:     	add	x8, x8, #0x1
100cfdde4:     	str	x8, [x0]
100cfdde8:     	ldr	x8, [x19, #0x38]
100cfddec:     	ldr	x9, [x8, #0x8]
100cfddf0:     	ldp	x19, x9, [x9, #0x28]
100cfddf4:     	str	x9, [x8, #0x8]
100cfddf8:     	mov	w8, #-0x1               ; =-1
100cfddfc:     	str	w8, [x19, #0x40]
100cfde00:     	ldr	x8, [x19, #0x10]
100cfde04:     	cbz	x8, 0x100cfde1c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x270>
100cfde08:     	str	xzr, [x19, #0x10]
100cfde0c:     	ldr	x9, [x8]
100cfde10:     	subs	x9, x9, #0x1
100cfde14:     	str	x9, [x8]
100cfde18:     	b.eq	0x100cfdfcc <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x420>
100cfde1c:     	ldr	x8, [x19]
100cfde20:     	subs	x8, x8, #0x1
100cfde24:     	str	x8, [x19]
100cfde28:     	b.ne	0x100cfde44 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x298>
100cfde2c:     	ldr	x8, [x19, #0x8]
100cfde30:     	ldr	x8, [x8, #0x30]
100cfde34:     	mov	x20, x0
100cfde38:     	mov	x0, x19
100cfde3c:     	blr	x8
100cfde40:     	mov	x0, x20
100cfde44:     	str	xzr, [x19, #0x88]
100cfde48:     	ldp	x29, x30, [sp, #0x50]
100cfde4c:     	ldp	x20, x19, [sp, #0x40]
100cfde50:     	ldp	x22, x21, [sp, #0x30]
100cfde54:     	ldp	x24, x23, [sp, #0x20]
100cfde58:     	add	sp, sp, #0x60
100cfde5c:     	ret
100cfde60:     	mov	x0, x20
100cfde64:     	mov	x1, x21
100cfde68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfde6c:     	ldr	x8, [sp, #0x10]
100cfde70:     	cbz	x8, 0x100cfde9c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2f0>
100cfde74:     	ldr	x9, [x8]
100cfde78:     	subs	x9, x9, #0x1
100cfde7c:     	str	x9, [x8]
100cfde80:     	b.ne	0x100cfde9c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x2f0>
100cfde84:     	ldr	x9, [x8, #0x8]
100cfde88:     	ldr	x9, [x9, #0x30]
100cfde8c:     	mov	x21, x0
100cfde90:     	mov	x0, x8
100cfde94:     	blr	x9
100cfde98:     	mov	x0, x21
100cfde9c:     	str	x0, [sp, #0x10]
100cfdea0:     	mov	x0, x20
100cfdea4:     	mov	x1, #0x0                ; =0
100cfdea8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfdeac:     	ldr	x0, [x22, #0x8f8]
100cfdeb0:     	cmp	x20, x0
100cfdeb4:     	b.ne	0x100cfded8 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x32c>
100cfdeb8:     	ldr	x8, [x0]
100cfdebc:     	subs	x8, x8, #0x1
100cfdec0:     	str	x8, [x0]
100cfdec4:     	b.ne	0x100cfded4 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x328>
100cfdec8:     	ldr	x8, [x0, #0x8]
100cfdecc:     	ldr	x8, [x8, #0x30]
100cfded0:     	blr	x8
100cfded4:     	str	xzr, [x22, #0x8f8]
100cfded8:     	ldr	x8, [x19, #0x38]
100cfdedc:     	ldr	x9, [x8, #0x8]
100cfdee0:     	ldp	x20, x9, [x9, #0x28]
100cfdee4:     	str	x9, [x8, #0x8]
100cfdee8:     	mov	w8, #-0x1               ; =-1
100cfdeec:     	str	w8, [x20, #0x40]
100cfdef0:     	ldr	x0, [x20, #0x10]
100cfdef4:     	cbz	x0, 0x100cfdf0c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x360>
100cfdef8:     	str	xzr, [x20, #0x10]
100cfdefc:     	ldr	x8, [x0]
100cfdf00:     	subs	x8, x8, #0x1
100cfdf04:     	str	x8, [x0]
100cfdf08:     	b.eq	0x100cfdff8 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x44c>
100cfdf0c:     	ldr	x8, [x20]
100cfdf10:     	subs	x8, x8, #0x1
100cfdf14:     	str	x8, [x20]
100cfdf18:     	b.ne	0x100cfdf2c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x380>
100cfdf1c:     	ldr	x8, [x20, #0x8]
100cfdf20:     	ldr	x8, [x8, #0x30]
100cfdf24:     	mov	x0, x20
100cfdf28:     	blr	x8
100cfdf2c:     	str	xzr, [x20, #0x88]
100cfdf30:     	ldr	x8, [sp, #0x10]
100cfdf34:     	ldp	x0, x21, [x19, #0x60]
100cfdf38:     	ldr	x20, [x19, #0x70]
100cfdf3c:     	ldr	q0, [sp]
100cfdf40:     	str	q0, [x19, #0x60]
100cfdf44:     	str	x8, [x19, #0x70]
100cfdf48:     	cbz	x0, 0x100cfdf68 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x3bc>
100cfdf4c:     	ldr	x8, [x0]
100cfdf50:     	subs	x8, x8, #0x1
100cfdf54:     	str	x8, [x0]
100cfdf58:     	b.ne	0x100cfdf68 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x3bc>
100cfdf5c:     	ldr	x8, [x0, #0x8]
100cfdf60:     	ldr	x8, [x8, #0x30]
100cfdf64:     	blr	x8
100cfdf68:     	cbz	x21, 0x100cfdf8c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x3e0>
100cfdf6c:     	ldr	x8, [x21]
100cfdf70:     	subs	x8, x8, #0x1
100cfdf74:     	str	x8, [x21]
100cfdf78:     	b.ne	0x100cfdf8c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x3e0>
100cfdf7c:     	ldr	x8, [x21, #0x8]
100cfdf80:     	ldr	x8, [x8, #0x30]
100cfdf84:     	mov	x0, x21
100cfdf88:     	blr	x8
100cfdf8c:     	cbz	x20, 0x100cfdfb0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x404>
100cfdf90:     	ldr	x8, [x20]
100cfdf94:     	subs	x8, x8, #0x1
100cfdf98:     	str	x8, [x20]
100cfdf9c:     	b.ne	0x100cfdfb0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x404>
100cfdfa0:     	ldr	x8, [x20, #0x8]
100cfdfa4:     	ldr	x8, [x8, #0x30]
100cfdfa8:     	mov	x0, x20
100cfdfac:     	blr	x8
100cfdfb0:     	mov	x0, #0x0                ; =0
100cfdfb4:     	ldp	x29, x30, [sp, #0x50]
100cfdfb8:     	ldp	x20, x19, [sp, #0x40]
100cfdfbc:     	ldp	x22, x21, [sp, #0x30]
100cfdfc0:     	ldp	x24, x23, [sp, #0x20]
100cfdfc4:     	add	sp, sp, #0x60
100cfdfc8:     	ret
100cfdfcc:     	ldr	x9, [x8, #0x8]
100cfdfd0:     	ldr	x9, [x9, #0x30]
100cfdfd4:     	mov	x20, x0
100cfdfd8:     	mov	x0, x8
100cfdfdc:     	blr	x9
100cfdfe0:     	mov	x0, x20
100cfdfe4:     	ldr	x8, [x19]
100cfdfe8:     	subs	x8, x8, #0x1
100cfdfec:     	str	x8, [x19]
100cfdff0:     	b.ne	0x100cfde44 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x298>
100cfdff4:     	b	0x100cfde2c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x280>
100cfdff8:     	ldr	x8, [x0, #0x8]
100cfdffc:     	ldr	x8, [x8, #0x30]
100cfe000:     	blr	x8
100cfe004:     	ldr	x8, [x20]
100cfe008:     	subs	x8, x8, #0x1
100cfe00c:     	str	x8, [x20]
100cfe010:     	b.ne	0x100cfdf2c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x380>
100cfe014:     	b	0x100cfdf1c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x370>
100cfe018:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe01c:     	ldr	x2, [x8, #0xa00]
100cfe020:     	mov	x1, sp
100cfe024:     	mov	x0, x19
100cfe028:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfe02c:     	mov	w21, #0x109             ; =265
100cfe030:     	b	0x100cfdd38 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x18c>
100cfe034:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe038:     	ldr	x1, [x8, #0xcd8]
100cfe03c:     	bl	0x100ced49c <_GET_STRING_DICT_VALUE>
100cfe040:     	b	0x100cfe06c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x4c0>
100cfe044:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe048:     	add	x24, x24, #0x900
100cfe04c:     	ldr	x1, [x24, #0x3d8]
100cfe050:     	ldr	x2, [x1, #0x18]
100cfe054:     	mov	x0, x21
100cfe058:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100cfe05c:     	str	x0, [x24]
100cfe060:     	tbnz	x0, #0x3f, 0x100cfe070 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x4c4>
100cfe064:     	add	x8, x23, x0, lsl #4
100cfe068:     	ldr	x0, [x8, #0x8]
100cfe06c:     	cbnz	x0, 0x100cfdddc <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x230>
100cfe070:     	mov	x1, sp
100cfe074:     	add	x2, sp, #0x18
100cfe078:     	mov	x0, x19
100cfe07c:     	bl	0x1024bceb0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1>
100cfe080:     	tbz	w0, #0x0, 0x100cfe08c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x4e0>
100cfe084:     	mov	w21, #0x10b             ; =267
100cfe088:     	b	0x100cfdd38 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x18c>
100cfe08c:     	ldr	x0, [sp, #0x18]
100cfe090:     	b	0x100cfdddc <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client+0x230>

0000000100cfe094 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests>:
100cfe094:     	sub	sp, sp, #0x160
100cfe098:     	stp	x28, x27, [sp, #0x100]
100cfe09c:     	stp	x26, x25, [sp, #0x110]
100cfe0a0:     	stp	x24, x23, [sp, #0x120]
100cfe0a4:     	stp	x22, x21, [sp, #0x130]
100cfe0a8:     	stp	x20, x19, [sp, #0x140]
100cfe0ac:     	stp	x29, x30, [sp, #0x150]
100cfe0b0:     	add	x29, sp, #0x150
100cfe0b4:     	mov	x19, x0
100cfe0b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe0bc:     	ldr	x8, [x8, #0x10]
100cfe0c0:     	ldr	x8, [x8]
100cfe0c4:     	stur	x8, [x29, #-0x60]
100cfe0c8:     	stp	xzr, xzr, [x29, #-0xa0]
100cfe0cc:     	stur	xzr, [x29, #-0x90]
100cfe0d0:     	adrp	x26, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe0d4:     	ldr	x20, [x26, #0x908]
100cfe0d8:     	cbz	x20, 0x100cfe118 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x84>
100cfe0dc:     	ldr	x8, [x20]
100cfe0e0:     	cmp	x8, #0x2
100cfe0e4:     	b.lt	0x100cfe0f4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x60>
100cfe0e8:     	sub	x8, x8, #0x1
100cfe0ec:     	str	x8, [x20]
100cfe0f0:     	b	0x100cfe118 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x84>
100cfe0f4:     	ldr	x9, [x20, #0x10]
100cfe0f8:     	cbz	x9, 0x100cfe140 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xac>
100cfe0fc:     	subs	x8, x8, #0x1
100cfe100:     	str	x8, [x20]
100cfe104:     	b.ne	0x100cfe118 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x84>
100cfe108:     	ldr	x8, [x20, #0x8]
100cfe10c:     	ldr	x8, [x8, #0x30]
100cfe110:     	mov	x0, x20
100cfe114:     	blr	x8
100cfe118:     	adrp	x21, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe11c:     	add	x21, x21, #0x6f0
100cfe120:     	ldr	x1, [x21]
100cfe124:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cfe128:     	ldr	x2, [x8, #0xd10]
100cfe12c:     	mov	x0, x19
100cfe130:     	mov	x3, #0x0                ; =0
100cfe134:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cfe138:     	mov	x20, x0
100cfe13c:     	str	x0, [x21, #0x218]
100cfe140:     	ldr	x9, [x19, #0x38]
100cfe144:     	add	x10, x20, #0x58
100cfe148:     	ldr	x8, [x9, #0x8]
100cfe14c:     	str	x8, [x20, #0x88]
100cfe150:     	str	x10, [x9, #0x8]
100cfe154:     	cbz	x8, 0x100cfe1a0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x10c>
100cfe158:     	ldrb	w9, [x8, #0x45]
100cfe15c:     	cmp	w9, #0x1
100cfe160:     	b.eq	0x100cfe180 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xec>
100cfe164:     	ldr	x9, [x8, #0x38]
100cfe168:     	ldr	x10, [x8, #0x20]
100cfe16c:     	ldrsw	x11, [x10, #0xa8]
100cfe170:     	add	x10, x10, x11, lsl #1
100cfe174:     	add	x10, x10, #0xb8
100cfe178:     	cmp	x9, x10
100cfe17c:     	b.lo	0x100cfe1a0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x10c>
100cfe180:     	ldr	x9, [x20, #0x80]
100cfe184:     	cbz	x9, 0x100cfe1a0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x10c>
100cfe188:     	ldr	x8, [x8, #0x28]
100cfe18c:     	str	x8, [x9, #0x10]
100cfe190:     	cbz	x8, 0x100cfe1a0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x10c>
100cfe194:     	ldr	x9, [x8]
100cfe198:     	add	x9, x9, #0x1
100cfe19c:     	str	x9, [x8]
100cfe1a0:     	str	wzr, [x20, #0x40]
100cfe1a4:     	ldr	x8, [x20]
100cfe1a8:     	add	x8, x8, #0x1
100cfe1ac:     	str	x8, [x20]
100cfe1b0:     	bl	0x100cf4a04 <_module_var_accessor_backend$services$outbound_http_transport$_TLS_STATE_LOCK>
100cfe1b4:     	cbz	x0, 0x100cfeaa4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa10>
100cfe1b8:     	mov	x21, x0
100cfe1bc:     	ldr	x8, [x0]
100cfe1c0:     	add	x8, x8, #0x1
100cfe1c4:     	str	x8, [x0]
100cfe1c8:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cfe1cc:     	add	x24, x24, #0xf78
100cfe1d0:     	ldr	x2, [x24, #0xb0]
100cfe1d4:     	mov	x0, x19
100cfe1d8:     	mov	x1, x21
100cfe1dc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cfe1e0:     	mov	x22, x0
100cfe1e4:     	cbz	x0, 0x100cfe28c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x1f8>
100cfe1e8:     	mov	w8, #0x110              ; =272
100cfe1ec:     	str	w8, [x20, #0x28]
100cfe1f0:     	mov	x0, x19
100cfe1f4:     	mov	x1, x22
100cfe1f8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cfe1fc:     	mov	x23, x0
100cfe200:     	ldr	x8, [x22]
100cfe204:     	subs	x8, x8, #0x1
100cfe208:     	str	x8, [x22]
100cfe20c:     	b.eq	0x100cfe294 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x200>
100cfe210:     	cbz	x23, 0x100cfe2a8 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x214>
100cfe214:     	ldr	x2, [x24, #0xb8]
100cfe218:     	mov	x0, x19
100cfe21c:     	mov	x1, x21
100cfe220:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100cfe224:     	mov	x22, x0
100cfe228:     	cbz	x0, 0x100cfe498 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x404>
100cfe22c:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cfe230:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe234:     	ldr	x8, [x8, #0x388]
100cfe238:     	cbz	x0, 0x100cfead0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa3c>
100cfe23c:     	mov	x27, x8
100cfe240:     	cmp	x0, x8
100cfe244:     	b.eq	0x100cfe384 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x2f0>
100cfe248:     	bl	0x100cfa3ec <_module_var_accessor_backend$services$outbound_http_transport$_REQUESTS_SESSION>
100cfe24c:     	cbz	x0, 0x100cfeaf0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa5c>
100cfe250:     	mov	x1, x0
100cfe254:     	mov	w8, #0x113              ; =275
100cfe258:     	str	w8, [x20, #0x28]
100cfe25c:     	ldr	x2, [x24, #0x230]
100cfe260:     	mov	x0, x19
100cfe264:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100cfe268:     	cbz	x0, 0x100cfe2b0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x21c>
100cfe26c:     	ldr	x8, [x0]
100cfe270:     	subs	x8, x8, #0x1
100cfe274:     	str	x8, [x0]
100cfe278:     	b.ne	0x100cfe384 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x2f0>
100cfe27c:     	ldr	x8, [x0, #0x8]
100cfe280:     	ldr	x8, [x8, #0x30]
100cfe284:     	blr	x8
100cfe288:     	b	0x100cfe384 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x2f0>
100cfe28c:     	mov	x23, #0x0               ; =0
100cfe290:     	b	0x100cfe498 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x404>
100cfe294:     	ldr	x8, [x22, #0x8]
100cfe298:     	ldr	x8, [x8, #0x30]
100cfe29c:     	mov	x0, x22
100cfe2a0:     	blr	x8
100cfe2a4:     	cbnz	x23, 0x100cfe214 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x180>
100cfe2a8:     	mov	x22, #0x0               ; =0
100cfe2ac:     	b	0x100cfe498 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x404>
100cfe2b0:     	ldr	q0, [x19, #0x60]
100cfe2b4:     	stur	q0, [x29, #-0xa0]
100cfe2b8:     	ldr	x8, [x19, #0x70]
100cfe2bc:     	stur	x8, [x29, #-0x90]
100cfe2c0:     	stp	xzr, xzr, [x19, #0x68]
100cfe2c4:     	str	xzr, [x19, #0x60]
100cfe2c8:     	ldur	q0, [x29, #-0xa0]
100cfe2cc:     	str	q0, [sp, #0x90]
100cfe2d0:     	ldur	x8, [x29, #-0x90]
100cfe2d4:     	str	x8, [sp, #0xa0]
100cfe2d8:     	stp	xzr, xzr, [x29, #-0x98]
100cfe2dc:     	stur	xzr, [x29, #-0xa0]
100cfe2e0:     	ldr	x24, [x19, #0x140]
100cfe2e4:     	cbz	x24, 0x100cfe2f4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x260>
100cfe2e8:     	ldr	x8, [x24]
100cfe2ec:     	add	x8, x8, #0x1
100cfe2f0:     	str	x8, [x24]
100cfe2f4:     	ldr	x25, [sp, #0xa0]
100cfe2f8:     	mov	x0, x20
100cfe2fc:     	mov	w1, #0x113              ; =275
100cfe300:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfe304:     	cbz	x25, 0x100cfe318 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x284>
100cfe308:     	str	x25, [x0, #0x10]
100cfe30c:     	ldr	x8, [x25]
100cfe310:     	add	x8, x8, #0x1
100cfe314:     	str	x8, [x25]
100cfe318:     	ldr	x8, [sp, #0xa0]
100cfe31c:     	cbz	x8, 0x100cfe348 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x2b4>
100cfe320:     	ldr	x9, [x8]
100cfe324:     	subs	x9, x9, #0x1
100cfe328:     	str	x9, [x8]
100cfe32c:     	b.ne	0x100cfe348 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x2b4>
100cfe330:     	ldr	x9, [x8, #0x8]
100cfe334:     	ldr	x9, [x9, #0x30]
100cfe338:     	mov	x25, x0
100cfe33c:     	mov	x0, x8
100cfe340:     	blr	x9
100cfe344:     	mov	x0, x25
100cfe348:     	str	x0, [sp, #0xa0]
100cfe34c:     	add	x1, sp, #0x90
100cfe350:     	mov	x0, x19
100cfe354:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cfe358:     	ldr	x8, [x19, #0x140]
100cfe35c:     	ldr	x1, [x8, #0x8]
100cfe360:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe364:     	ldr	x8, [x8, #0xe0]
100cfe368:     	ldr	x2, [x8]
100cfe36c:     	mov	x0, x19
100cfe370:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cfe374:     	cbz	w0, 0x100cfe7b4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x720>
100cfe378:     	ldr	x0, [x19, #0x140]
100cfe37c:     	str	x24, [x19, #0x140]
100cfe380:     	cbnz	x0, 0x100cfe26c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x1d8>
100cfe384:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
100cfe388:     	ldr	x0, [x25, #0xd18]
100cfe38c:     	adrp	x28, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfe390:     	add	x28, x28, #0xad0
100cfe394:     	ldr	x1, [x28, #0x170]
100cfe398:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe39c:     	ldr	x24, [x24, #0x388]
100cfe3a0:     	mov	x2, x24
100cfe3a4:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cfe3a8:     	ldr	x0, [x25, #0xd18]
100cfe3ac:     	ldr	x1, [x28]
100cfe3b0:     	mov	x2, x24
100cfe3b4:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cfe3b8:     	ldr	x0, [x25, #0xd18]
100cfe3bc:     	ldr	x1, [x28, #0x18]
100cfe3c0:     	mov	x2, x24
100cfe3c4:     	bl	0x100ced37c <_UPDATE_STRING_DICT0>
100cfe3c8:     	mov	w8, #0x110              ; =272
100cfe3cc:     	str	w8, [x20, #0x28]
100cfe3d0:     	ldr	x2, [x28, #0x58]
100cfe3d4:     	mov	x0, x19
100cfe3d8:     	mov	x1, x22
100cfe3dc:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cfe3e0:     	cbz	x0, 0x100cfe498 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x404>
100cfe3e4:     	ldr	x8, [x0]
100cfe3e8:     	subs	x8, x8, #0x1
100cfe3ec:     	str	x8, [x0]
100cfe3f0:     	b.ne	0x100cfe400 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x36c>
100cfe3f4:     	ldr	x8, [x0, #0x8]
100cfe3f8:     	ldr	x8, [x8, #0x30]
100cfe3fc:     	blr	x8
100cfe400:     	ldr	x8, [x19, #0x38]
100cfe404:     	ldr	x9, [x8, #0x8]
100cfe408:     	ldp	x19, x9, [x9, #0x28]
100cfe40c:     	str	x9, [x8, #0x8]
100cfe410:     	mov	w8, #-0x1               ; =-1
100cfe414:     	str	w8, [x19, #0x40]
100cfe418:     	ldr	x0, [x19, #0x10]
100cfe41c:     	cbz	x0, 0x100cfe440 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3ac>
100cfe420:     	str	xzr, [x19, #0x10]
100cfe424:     	ldr	x8, [x0]
100cfe428:     	subs	x8, x8, #0x1
100cfe42c:     	str	x8, [x0]
100cfe430:     	b.ne	0x100cfe440 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3ac>
100cfe434:     	ldr	x8, [x0, #0x8]
100cfe438:     	ldr	x8, [x8, #0x30]
100cfe43c:     	blr	x8
100cfe440:     	ldr	x8, [x19]
100cfe444:     	subs	x8, x8, #0x1
100cfe448:     	str	x8, [x19]
100cfe44c:     	b.eq	0x100cfe73c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x6a8>
100cfe450:     	str	xzr, [x19, #0x88]
100cfe454:     	ldr	x8, [x21]
100cfe458:     	subs	x8, x8, #0x1
100cfe45c:     	str	x8, [x21]
100cfe460:     	b.eq	0x100cfe760 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x6cc>
100cfe464:     	ldr	x8, [x23]
100cfe468:     	subs	x8, x8, #0x1
100cfe46c:     	str	x8, [x23]
100cfe470:     	b.eq	0x100cfe780 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x6ec>
100cfe474:     	ldr	x8, [x22]
100cfe478:     	subs	x8, x8, #0x1
100cfe47c:     	str	x8, [x22]
100cfe480:     	b.eq	0x100cfe7a0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x70c>
100cfe484:     	mov	x0, x27
100cfe488:     	ldr	x8, [x27]
100cfe48c:     	add	x8, x8, #0x1
100cfe490:     	str	x8, [x27]
100cfe494:     	b	0x100cfe6e4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x650>
100cfe498:     	ldr	q0, [x19, #0x60]
100cfe49c:     	stur	q0, [x29, #-0xa0]
100cfe4a0:     	ldr	x8, [x19, #0x70]
100cfe4a4:     	stur	x8, [x29, #-0x90]
100cfe4a8:     	stp	xzr, xzr, [x19, #0x68]
100cfe4ac:     	str	xzr, [x19, #0x60]
100cfe4b0:     	mov	w24, #0x110             ; =272
100cfe4b4:     	ldur	q0, [x29, #-0xa0]
100cfe4b8:     	str	q0, [sp, #0x10]
100cfe4bc:     	ldur	x8, [x29, #-0x90]
100cfe4c0:     	str	x8, [sp, #0x20]
100cfe4c4:     	stp	xzr, xzr, [x29, #-0x98]
100cfe4c8:     	stur	xzr, [x29, #-0xa0]
100cfe4cc:     	ldr	x8, [x21]
100cfe4d0:     	subs	x8, x8, #0x1
100cfe4d4:     	str	x8, [x21]
100cfe4d8:     	b.ne	0x100cfe4ec <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x458>
100cfe4dc:     	ldr	x8, [x21, #0x8]
100cfe4e0:     	ldr	x8, [x8, #0x30]
100cfe4e4:     	mov	x0, x21
100cfe4e8:     	blr	x8
100cfe4ec:     	cbz	x23, 0x100cfe510 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x47c>
100cfe4f0:     	ldr	x8, [x23]
100cfe4f4:     	subs	x8, x8, #0x1
100cfe4f8:     	str	x8, [x23]
100cfe4fc:     	b.ne	0x100cfe510 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x47c>
100cfe500:     	ldr	x8, [x23, #0x8]
100cfe504:     	ldr	x8, [x8, #0x30]
100cfe508:     	mov	x0, x23
100cfe50c:     	blr	x8
100cfe510:     	cbz	x22, 0x100cfe524 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x490>
100cfe514:     	ldr	x8, [x22]
100cfe518:     	subs	x8, x8, #0x1
100cfe51c:     	str	x8, [x22]
100cfe520:     	b.eq	0x100cfe56c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x4d8>
100cfe524:     	ldr	q0, [sp, #0x10]
100cfe528:     	stur	q0, [x29, #-0xa0]
100cfe52c:     	ldr	x21, [sp, #0x20]
100cfe530:     	stur	x21, [x29, #-0x90]
100cfe534:     	cbz	x21, 0x100cfe590 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x4fc>
100cfe538:     	ldr	x8, [x21, #0x18]
100cfe53c:     	cmp	x8, x20
100cfe540:     	b.eq	0x100cfe5d0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x53c>
100cfe544:     	mov	x0, x20
100cfe548:     	mov	x1, x24
100cfe54c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfe550:     	str	x21, [x0, #0x10]
100cfe554:     	ldr	x8, [x21]
100cfe558:     	add	x8, x8, #0x1
100cfe55c:     	str	x8, [x21]
100cfe560:     	ldur	x8, [x29, #-0x90]
100cfe564:     	cbnz	x8, 0x100cfe5a4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x510>
100cfe568:     	b	0x100cfe5cc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x538>
100cfe56c:     	ldr	x8, [x22, #0x8]
100cfe570:     	ldr	x8, [x8, #0x30]
100cfe574:     	mov	x0, x22
100cfe578:     	blr	x8
100cfe57c:     	ldr	q0, [sp, #0x10]
100cfe580:     	stur	q0, [x29, #-0xa0]
100cfe584:     	ldr	x21, [sp, #0x20]
100cfe588:     	stur	x21, [x29, #-0x90]
100cfe58c:     	cbnz	x21, 0x100cfe538 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x4a4>
100cfe590:     	mov	x0, x20
100cfe594:     	mov	x1, x24
100cfe598:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfe59c:     	ldur	x8, [x29, #-0x90]
100cfe5a0:     	cbz	x8, 0x100cfe5cc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x538>
100cfe5a4:     	ldr	x9, [x8]
100cfe5a8:     	subs	x9, x9, #0x1
100cfe5ac:     	str	x9, [x8]
100cfe5b0:     	b.ne	0x100cfe5cc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x538>
100cfe5b4:     	ldr	x9, [x8, #0x8]
100cfe5b8:     	ldr	x9, [x9, #0x30]
100cfe5bc:     	mov	x21, x0
100cfe5c0:     	mov	x0, x8
100cfe5c4:     	blr	x9
100cfe5c8:     	mov	x0, x21
100cfe5cc:     	stur	x0, [x29, #-0x90]
100cfe5d0:     	mov	x0, x20
100cfe5d4:     	mov	x1, #0x0                ; =0
100cfe5d8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cfe5dc:     	ldr	x0, [x26, #0x908]
100cfe5e0:     	cmp	x20, x0
100cfe5e4:     	b.ne	0x100cfe608 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x574>
100cfe5e8:     	ldr	x8, [x0]
100cfe5ec:     	subs	x8, x8, #0x1
100cfe5f0:     	str	x8, [x0]
100cfe5f4:     	b.ne	0x100cfe604 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x570>
100cfe5f8:     	ldr	x8, [x0, #0x8]
100cfe5fc:     	ldr	x8, [x8, #0x30]
100cfe600:     	blr	x8
100cfe604:     	str	xzr, [x26, #0x908]
100cfe608:     	ldr	x8, [x19, #0x38]
100cfe60c:     	ldr	x9, [x8, #0x8]
100cfe610:     	ldp	x20, x9, [x9, #0x28]
100cfe614:     	str	x9, [x8, #0x8]
100cfe618:     	mov	w8, #-0x1               ; =-1
100cfe61c:     	str	w8, [x20, #0x40]
100cfe620:     	ldr	x0, [x20, #0x10]
100cfe624:     	cbz	x0, 0x100cfe63c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x5a8>
100cfe628:     	str	xzr, [x20, #0x10]
100cfe62c:     	ldr	x8, [x0]
100cfe630:     	subs	x8, x8, #0x1
100cfe634:     	str	x8, [x0]
100cfe638:     	b.eq	0x100cfe71c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x688>
100cfe63c:     	ldr	x8, [x20]
100cfe640:     	subs	x8, x8, #0x1
100cfe644:     	str	x8, [x20]
100cfe648:     	b.ne	0x100cfe65c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x5c8>
100cfe64c:     	ldr	x8, [x20, #0x8]
100cfe650:     	ldr	x8, [x8, #0x30]
100cfe654:     	mov	x0, x20
100cfe658:     	blr	x8
100cfe65c:     	str	xzr, [x20, #0x88]
100cfe660:     	ldur	x8, [x29, #-0x90]
100cfe664:     	ldp	x0, x21, [x19, #0x60]
100cfe668:     	ldr	x20, [x19, #0x70]
100cfe66c:     	ldur	q0, [x29, #-0xa0]
100cfe670:     	str	q0, [x19, #0x60]
100cfe674:     	str	x8, [x19, #0x70]
100cfe678:     	cbz	x0, 0x100cfe698 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x604>
100cfe67c:     	ldr	x8, [x0]
100cfe680:     	subs	x8, x8, #0x1
100cfe684:     	str	x8, [x0]
100cfe688:     	b.ne	0x100cfe698 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x604>
100cfe68c:     	ldr	x8, [x0, #0x8]
100cfe690:     	ldr	x8, [x8, #0x30]
100cfe694:     	blr	x8
100cfe698:     	cbz	x21, 0x100cfe6bc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x628>
100cfe69c:     	ldr	x8, [x21]
100cfe6a0:     	subs	x8, x8, #0x1
100cfe6a4:     	str	x8, [x21]
100cfe6a8:     	b.ne	0x100cfe6bc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x628>
100cfe6ac:     	ldr	x8, [x21, #0x8]
100cfe6b0:     	ldr	x8, [x8, #0x30]
100cfe6b4:     	mov	x0, x21
100cfe6b8:     	blr	x8
100cfe6bc:     	cbz	x20, 0x100cfe6e0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x64c>
100cfe6c0:     	ldr	x8, [x20]
100cfe6c4:     	subs	x8, x8, #0x1
100cfe6c8:     	str	x8, [x20]
100cfe6cc:     	b.ne	0x100cfe6e0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x64c>
100cfe6d0:     	ldr	x8, [x20, #0x8]
100cfe6d4:     	ldr	x8, [x8, #0x30]
100cfe6d8:     	mov	x0, x20
100cfe6dc:     	blr	x8
100cfe6e0:     	mov	x0, #0x0                ; =0
100cfe6e4:     	ldur	x8, [x29, #-0x60]
100cfe6e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe6ec:     	ldr	x9, [x9, #0x10]
100cfe6f0:     	ldr	x9, [x9]
100cfe6f4:     	cmp	x9, x8
100cfe6f8:     	b.ne	0x100cfeb28 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa94>
100cfe6fc:     	ldp	x29, x30, [sp, #0x150]
100cfe700:     	ldp	x20, x19, [sp, #0x140]
100cfe704:     	ldp	x22, x21, [sp, #0x130]
100cfe708:     	ldp	x24, x23, [sp, #0x120]
100cfe70c:     	ldp	x26, x25, [sp, #0x110]
100cfe710:     	ldp	x28, x27, [sp, #0x100]
100cfe714:     	add	sp, sp, #0x160
100cfe718:     	ret
100cfe71c:     	ldr	x8, [x0, #0x8]
100cfe720:     	ldr	x8, [x8, #0x30]
100cfe724:     	blr	x8
100cfe728:     	ldr	x8, [x20]
100cfe72c:     	subs	x8, x8, #0x1
100cfe730:     	str	x8, [x20]
100cfe734:     	b.ne	0x100cfe65c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x5c8>
100cfe738:     	b	0x100cfe64c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x5b8>
100cfe73c:     	ldr	x8, [x19, #0x8]
100cfe740:     	ldr	x8, [x8, #0x30]
100cfe744:     	mov	x0, x19
100cfe748:     	blr	x8
100cfe74c:     	str	xzr, [x19, #0x88]
100cfe750:     	ldr	x8, [x21]
100cfe754:     	subs	x8, x8, #0x1
100cfe758:     	str	x8, [x21]
100cfe75c:     	b.ne	0x100cfe464 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3d0>
100cfe760:     	ldr	x8, [x21, #0x8]
100cfe764:     	ldr	x8, [x8, #0x30]
100cfe768:     	mov	x0, x21
100cfe76c:     	blr	x8
100cfe770:     	ldr	x8, [x23]
100cfe774:     	subs	x8, x8, #0x1
100cfe778:     	str	x8, [x23]
100cfe77c:     	b.ne	0x100cfe474 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3e0>
100cfe780:     	ldr	x8, [x23, #0x8]
100cfe784:     	ldr	x8, [x8, #0x30]
100cfe788:     	mov	x0, x23
100cfe78c:     	blr	x8
100cfe790:     	ldr	x8, [x22]
100cfe794:     	subs	x8, x8, #0x1
100cfe798:     	str	x8, [x22]
100cfe79c:     	b.ne	0x100cfe484 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3f0>
100cfe7a0:     	ldr	x8, [x22, #0x8]
100cfe7a4:     	ldr	x8, [x8, #0x30]
100cfe7a8:     	mov	x0, x22
100cfe7ac:     	blr	x8
100cfe7b0:     	b	0x100cfe484 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x3f0>
100cfe7b4:     	sub	x1, x29, #0xa0
100cfe7b8:     	mov	x0, x19
100cfe7bc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cfe7c0:     	tbz	w0, #0x0, 0x100cfeb08 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa74>
100cfe7c4:     	mov	w1, #0x0                ; =0
100cfe7c8:     	ldur	x8, [x29, #-0x90]
100cfe7cc:     	cbz	x8, 0x100cfe7e4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x750>
100cfe7d0:     	ldr	x9, [x8, #0x18]
100cfe7d4:     	cmp	x9, x20
100cfe7d8:     	b.ne	0x100cfe7e4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x750>
100cfe7dc:     	ldr	w8, [x8, #0x24]
100cfe7e0:     	str	w8, [x20, #0x28]
100cfe7e4:     	ldur	q0, [x29, #-0xa0]
100cfe7e8:     	str	q0, [sp, #0x70]
100cfe7ec:     	ldur	x8, [x29, #-0x90]
100cfe7f0:     	str	x8, [sp, #0x80]
100cfe7f4:     	stp	xzr, xzr, [x29, #-0x98]
100cfe7f8:     	stur	xzr, [x29, #-0xa0]
100cfe7fc:     	ldr	x0, [x19, #0x140]
100cfe800:     	str	x24, [x19, #0x140]
100cfe804:     	cbz	x0, 0x100cfe82c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x798>
100cfe808:     	ldr	x8, [x0]
100cfe80c:     	subs	x8, x8, #0x1
100cfe810:     	str	x8, [x0]
100cfe814:     	b.ne	0x100cfe82c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x798>
100cfe818:     	ldr	x8, [x0, #0x8]
100cfe81c:     	ldr	x8, [x8, #0x30]
100cfe820:     	mov	x24, x1
100cfe824:     	blr	x8
100cfe828:     	mov	x1, x24
100cfe82c:     	ldr	q0, [sp, #0x70]
100cfe830:     	stur	q0, [x29, #-0xa0]
100cfe834:     	ldr	x8, [sp, #0x80]
100cfe838:     	stur	x8, [x29, #-0x90]
100cfe83c:     	ldur	q0, [x29, #-0xa0]
100cfe840:     	str	q0, [sp, #0x50]
100cfe844:     	ldur	x8, [x29, #-0x90]
100cfe848:     	str	x8, [sp, #0x60]
100cfe84c:     	stp	xzr, xzr, [x29, #-0x98]
100cfe850:     	stur	xzr, [x29, #-0xa0]
100cfe854:     	ldr	x28, [x19, #0x140]
100cfe858:     	cbz	x28, 0x100cfe868 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x7d4>
100cfe85c:     	ldr	x8, [x28]
100cfe860:     	add	x8, x8, #0x1
100cfe864:     	str	x8, [x28]
100cfe868:     	ldr	x24, [sp, #0x60]
100cfe86c:     	cbz	x24, 0x100cfe890 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x7fc>
100cfe870:     	cbz	w1, 0x100cfe8cc <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x838>
100cfe874:     	mov	x0, x20
100cfe878:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfe87c:     	str	x24, [x0, #0x10]
100cfe880:     	ldr	x8, [x24]
100cfe884:     	add	x8, x8, #0x1
100cfe888:     	str	x8, [x24]
100cfe88c:     	b	0x100cfe898 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x804>
100cfe890:     	mov	x0, x20
100cfe894:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cfe898:     	ldr	x8, [sp, #0x60]
100cfe89c:     	cbz	x8, 0x100cfe8c8 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x834>
100cfe8a0:     	ldr	x9, [x8]
100cfe8a4:     	subs	x9, x9, #0x1
100cfe8a8:     	str	x9, [x8]
100cfe8ac:     	b.ne	0x100cfe8c8 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x834>
100cfe8b0:     	ldr	x9, [x8, #0x8]
100cfe8b4:     	ldr	x9, [x9, #0x30]
100cfe8b8:     	mov	x24, x0
100cfe8bc:     	mov	x0, x8
100cfe8c0:     	blr	x9
100cfe8c4:     	mov	x0, x24
100cfe8c8:     	str	x0, [sp, #0x60]
100cfe8cc:     	add	x1, sp, #0x50
100cfe8d0:     	mov	x0, x19
100cfe8d4:     	bl	0x100ced6c0 <_PUBLISH_CURRENT_EXCEPTION>
100cfe8d8:     	ldr	x8, [x19, #0x140]
100cfe8dc:     	ldr	x1, [x8, #0x8]
100cfe8e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cfe8e4:     	ldr	x8, [x8, #0xc0]
100cfe8e8:     	ldr	x2, [x8]
100cfe8ec:     	mov	x0, x19
100cfe8f0:     	bl	0x100ced800 <_EXCEPTION_MATCH_BOOL>
100cfe8f4:     	mov	x25, x0
100cfe8f8:     	cbz	w0, 0x100cfe990 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x8fc>
100cfe8fc:     	ldr	x8, [x19, #0x140]
100cfe900:     	ldr	x9, [x8, #0x8]
100cfe904:     	ldr	x10, [x8, #0x28]
100cfe908:     	cmp	x10, #0x0
100cfe90c:     	csel	x10, x27, x10, eq
100cfe910:     	mov	w11, #0x110             ; =272
100cfe914:     	str	w11, [x20, #0x28]
100cfe918:     	stp	x9, x8, [x29, #-0x80]
100cfe91c:     	stur	x10, [x29, #-0x70]
100cfe920:     	sub	x2, x29, #0x80
100cfe924:     	mov	x0, x19
100cfe928:     	mov	x1, x22
100cfe92c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100cfe930:     	cbz	x0, 0x100cfe970 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x8dc>
100cfe934:     	mov	x24, x0
100cfe938:     	bl	0x100cedd68 <_CHECK_IF_TRUE>
100cfe93c:     	ldr	x8, [x24]
100cfe940:     	subs	x8, x8, #0x1
100cfe944:     	str	x8, [x24]
100cfe948:     	b.ne	0x100cfe964 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x8d0>
100cfe94c:     	ldr	x8, [x24, #0x8]
100cfe950:     	ldr	x8, [x8, #0x30]
100cfe954:     	str	w0, [sp, #0xc]
100cfe958:     	mov	x0, x24
100cfe95c:     	blr	x8
100cfe960:     	ldr	w0, [sp, #0xc]
100cfe964:     	cbz	w0, 0x100cfe990 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x8fc>
100cfe968:     	cmn	w0, #0x1
100cfe96c:     	b.ne	0x100cfea70 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x9dc>
100cfe970:     	ldr	q0, [x19, #0x60]
100cfe974:     	stur	q0, [x29, #-0xa0]
100cfe978:     	ldr	x8, [x19, #0x70]
100cfe97c:     	stur	x8, [x29, #-0x90]
100cfe980:     	stp	xzr, xzr, [x19, #0x68]
100cfe984:     	str	xzr, [x19, #0x60]
100cfe988:     	mov	w24, #0x110             ; =272
100cfe98c:     	b	0x100cfe9c0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x92c>
100cfe990:     	sub	x1, x29, #0xa0
100cfe994:     	mov	x0, x19
100cfe998:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100cfe99c:     	tbz	w0, #0x0, 0x100cfeb18 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0xa84>
100cfe9a0:     	mov	w24, #0x0               ; =0
100cfe9a4:     	ldur	x8, [x29, #-0x90]
100cfe9a8:     	cbz	x8, 0x100cfe9c0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x92c>
100cfe9ac:     	ldr	x9, [x8, #0x18]
100cfe9b0:     	cmp	x9, x20
100cfe9b4:     	b.ne	0x100cfe9c0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x92c>
100cfe9b8:     	ldr	w8, [x8, #0x24]
100cfe9bc:     	str	w8, [x20, #0x28]
100cfe9c0:     	ldur	q0, [x29, #-0xa0]
100cfe9c4:     	stur	q0, [x29, #-0x80]
100cfe9c8:     	ldur	x8, [x29, #-0x90]
100cfe9cc:     	stur	x8, [x29, #-0x70]
100cfe9d0:     	stp	xzr, xzr, [x29, #-0x98]
100cfe9d4:     	stur	xzr, [x29, #-0xa0]
100cfe9d8:     	ldr	x0, [x19, #0x140]
100cfe9dc:     	str	x28, [x19, #0x140]
100cfe9e0:     	cbz	x0, 0x100cfea00 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x96c>
100cfe9e4:     	ldr	x8, [x0]
100cfe9e8:     	subs	x8, x8, #0x1
100cfe9ec:     	str	x8, [x0]
100cfe9f0:     	b.ne	0x100cfea00 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x96c>
100cfe9f4:     	ldr	x8, [x0, #0x8]
100cfe9f8:     	ldr	x8, [x8, #0x30]
100cfe9fc:     	blr	x8
100cfea00:     	ldur	q0, [x29, #-0x80]
100cfea04:     	str	q0, [sp, #0x30]
100cfea08:     	ldur	x8, [x29, #-0x70]
100cfea0c:     	str	x8, [sp, #0x40]
100cfea10:     	stp	xzr, xzr, [x29, #-0x98]
100cfea14:     	stur	xzr, [x29, #-0xa0]
100cfea18:     	cbz	w25, 0x100cfea30 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x99c>
100cfea1c:     	ldur	q0, [x29, #-0x80]
100cfea20:     	stur	q0, [x29, #-0xa0]
100cfea24:     	ldur	x8, [x29, #-0x70]
100cfea28:     	stur	x8, [x29, #-0x90]
100cfea2c:     	b	0x100cfe4b4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x420>
100cfea30:     	mov	w8, #0x110              ; =272
100cfea34:     	str	w8, [x20, #0x28]
100cfea38:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfea3c:     	ldr	x2, [x8, #0xb28]
100cfea40:     	mov	x0, x19
100cfea44:     	mov	x1, x22
100cfea48:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100cfea4c:     	cbz	x0, 0x100cfea80 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x9ec>
100cfea50:     	ldr	x8, [x0]
100cfea54:     	subs	x8, x8, #0x1
100cfea58:     	str	x8, [x0]
100cfea5c:     	b.ne	0x100cfea1c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x988>
100cfea60:     	ldr	x8, [x0, #0x8]
100cfea64:     	ldr	x8, [x8, #0x30]
100cfea68:     	blr	x8
100cfea6c:     	b	0x100cfea1c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x988>
100cfea70:     	ldr	x0, [x19, #0x140]
100cfea74:     	str	x28, [x19, #0x140]
100cfea78:     	cbnz	x0, 0x100cfe3e4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x350>
100cfea7c:     	b	0x100cfe400 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x36c>
100cfea80:     	ldr	q0, [x19, #0x60]
100cfea84:     	stur	q0, [x29, #-0xa0]
100cfea88:     	ldr	x8, [x19, #0x70]
100cfea8c:     	stur	x8, [x29, #-0x90]
100cfea90:     	stp	xzr, xzr, [x19, #0x68]
100cfea94:     	str	xzr, [x19, #0x60]
100cfea98:     	add	x0, sp, #0x30
100cfea9c:     	bl	0x100cf5088 <_RELEASE_ERROR_OCCURRED_STATE>
100cfeaa0:     	b	0x100cfe4b0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x41c>
100cfeaa4:     	sub	x1, x29, #0xa0
100cfeaa8:     	add	x2, sp, #0x10
100cfeaac:     	mov	x0, x19
100cfeab0:     	bl	0x1024bcf3c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests.cold.1>
100cfeab4:     	mov	w24, #0x110             ; =272
100cfeab8:     	ldr	q0, [sp, #0x10]
100cfeabc:     	stur	q0, [x29, #-0xa0]
100cfeac0:     	ldr	x21, [sp, #0x20]
100cfeac4:     	stur	x21, [x29, #-0x90]
100cfeac8:     	cbnz	x21, 0x100cfe538 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x4a4>
100cfeacc:     	b	0x100cfe590 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x4fc>
100cfead0:     	mov	x27, x8
100cfead4:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfead8:     	ldr	x2, [x8, #0xc40]
100cfeadc:     	sub	x1, x29, #0xa0
100cfeae0:     	mov	x0, x19
100cfeae4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfeae8:     	mov	w1, #0x111              ; =273
100cfeaec:     	b	0x100cfe83c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x7a8>
100cfeaf0:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
100cfeaf4:     	ldr	x2, [x8, #0xc40]
100cfeaf8:     	sub	x1, x29, #0xa0
100cfeafc:     	mov	x0, x19
100cfeb00:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cfeb04:     	b	0x100cfe2c8 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x234>
100cfeb08:     	mov	w1, #0x112              ; =274
100cfeb0c:     	ldur	x8, [x29, #-0x90]
100cfeb10:     	cbnz	x8, 0x100cfe7d0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x73c>
100cfeb14:     	b	0x100cfe7e4 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x750>
100cfeb18:     	mov	w24, #0x110             ; =272
100cfeb1c:     	ldur	x8, [x29, #-0x90]
100cfeb20:     	cbnz	x8, 0x100cfe9ac <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x918>
100cfeb24:     	b	0x100cfe9c0 <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests+0x92c>
100cfeb28:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024bcae4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1>:
1024bcae4:     	sub	sp, sp, #0x50
1024bcae8:     	stp	x24, x23, [sp, #0x10]
1024bcaec:     	stp	x22, x21, [sp, #0x20]
1024bcaf0:     	stp	x20, x19, [sp, #0x30]
1024bcaf4:     	stp	x29, x30, [sp, #0x40]
1024bcaf8:     	add	x29, sp, #0x40
1024bcafc:     	bl	0x100cfeba0 <_OUTLINED_FUNCTION_7>
1024bcb00:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bcb04:     	add	x8, x8, #0x390
1024bcb08:     	ldr	x22, [x8]
1024bcb0c:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcb10:     	ldr	x23, [x24, #0x970]
1024bcb14:     	bl	0x100cfec58 <_OUTLINED_FUNCTION_17>
1024bcb18:     	b.ne	0x1024bcb30 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x4c>
1024bcb1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bcb20:     	ldr	x8, [x8, #0x2c0]
1024bcb24:     	ldr	x8, [x8, #0x78]
1024bcb28:     	bl	0x100cfebe8 <_OUTLINED_FUNCTION_10>
1024bcb2c:     	mov	x2, x0
1024bcb30:     	bl	0x100cfec4c <_OUTLINED_FUNCTION_16>
1024bcb34:     	cbz	w8, 0x1024bcb68 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x84>
1024bcb38:     	bl	0x100cfeb40 <_OUTLINED_FUNCTION_1>
1024bcb3c:     	ldr	x8, [sp, #0x8]
1024bcb40:     	cbz	x8, 0x1024bcb54 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x70>
1024bcb44:     	bl	0x100cfec40 <_OUTLINED_FUNCTION_15>
1024bcb48:     	cbz	x8, 0x1024bcb54 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x70>
1024bcb4c:     	mov	w0, #0x0                ; =0
1024bcb50:     	b	0x1024bcb60 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x7c>
1024bcb54:     	ldr	x2, [x24, #0x970]
1024bcb58:     	bl	0x100cfeb60 <_OUTLINED_FUNCTION_3>
1024bcb5c:     	mov	w0, #0x1                ; =1
1024bcb60:     	ldp	x29, x30, [sp, #0x40]
1024bcb64:     	b	0x100cfeb2c <_OUTLINED_FUNCTION_0>
1024bcb68:     	bl	0x100cfeb50 <_OUTLINED_FUNCTION_2>
1024bcb6c:     	b	0x1024bcb3c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.1+0x58>

00000001024bcb70 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2>:
1024bcb70:     	sub	sp, sp, #0x50
1024bcb74:     	stp	x24, x23, [sp, #0x10]
1024bcb78:     	stp	x22, x21, [sp, #0x20]
1024bcb7c:     	stp	x20, x19, [sp, #0x30]
1024bcb80:     	stp	x29, x30, [sp, #0x40]
1024bcb84:     	add	x29, sp, #0x40
1024bcb88:     	bl	0x100cfeba0 <_OUTLINED_FUNCTION_7>
1024bcb8c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bcb90:     	add	x8, x8, #0x390
1024bcb94:     	ldr	x22, [x8]
1024bcb98:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcb9c:     	ldr	x23, [x24, #0x978]
1024bcba0:     	bl	0x100cfec58 <_OUTLINED_FUNCTION_17>
1024bcba4:     	b.ne	0x1024bcbbc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x4c>
1024bcba8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bcbac:     	ldr	x8, [x8, #0x2c0]
1024bcbb0:     	ldr	x8, [x8, #0x78]
1024bcbb4:     	bl	0x100cfebe8 <_OUTLINED_FUNCTION_10>
1024bcbb8:     	mov	x2, x0
1024bcbbc:     	bl	0x100cfec4c <_OUTLINED_FUNCTION_16>
1024bcbc0:     	cbz	w8, 0x1024bcbf4 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x84>
1024bcbc4:     	bl	0x100cfeb40 <_OUTLINED_FUNCTION_1>
1024bcbc8:     	ldr	x8, [sp, #0x8]
1024bcbcc:     	cbz	x8, 0x1024bcbe0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x70>
1024bcbd0:     	bl	0x100cfec40 <_OUTLINED_FUNCTION_15>
1024bcbd4:     	cbz	x8, 0x1024bcbe0 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x70>
1024bcbd8:     	mov	w0, #0x0                ; =0
1024bcbdc:     	b	0x1024bcbec <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x7c>
1024bcbe0:     	ldr	x2, [x24, #0x978]
1024bcbe4:     	bl	0x100cfeb60 <_OUTLINED_FUNCTION_3>
1024bcbe8:     	mov	w0, #0x1                ; =1
1024bcbec:     	ldp	x29, x30, [sp, #0x40]
1024bcbf0:     	b	0x100cfeb2c <_OUTLINED_FUNCTION_0>
1024bcbf4:     	bl	0x100cfeb50 <_OUTLINED_FUNCTION_2>
1024bcbf8:     	b	0x1024bcbc8 <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.2+0x58>

00000001024bcbfc <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.3>:
1024bcbfc:     	stp	x20, x19, [sp, #-0x20]!
1024bcc00:     	stp	x29, x30, [sp, #0x10]
1024bcc04:     	add	x29, sp, #0x10
1024bcc08:     	mov	x19, x2
1024bcc0c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcc10:     	ldr	x2, [x8, #0x940]
1024bcc14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024bcc18:     	ldr	x8, [x19]
1024bcc1c:     	subs	x8, x8, #0x1
1024bcc20:     	str	x8, [x19]
1024bcc24:     	b.ne	0x1024bcc2c <_impl_backend$services$outbound_http_transport$$$function__3__build_outbound_ssl_context.cold.3+0x30>
1024bcc28:     	bl	0x100cfeb90 <_OUTLINED_FUNCTION_6>
1024bcc2c:     	ldp	x29, x30, [sp, #0x10]
1024bcc30:     	b	0x100cfebf0 <_OUTLINED_FUNCTION_11>

00000001024bcc4c <_impl_backend$services$outbound_http_transport$$$function__4_get_outbound_ssl_context.cold.1>:
1024bcc4c:     	stp	x20, x19, [sp, #-0x20]!
1024bcc50:     	stp	x29, x30, [sp, #0x10]
1024bcc54:     	add	x29, sp, #0x10
1024bcc58:     	bl	0x100cfec88 <_OUTLINED_FUNCTION_20>
1024bcc5c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcc60:     	ldr	x2, [x8, #0xad8]
1024bcc64:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024bcc68:     	bl	0x100cfeb6c <_OUTLINED_FUNCTION_4>
1024bcc6c:     	ldp	x29, x30, [sp, #0x10]
1024bcc70:     	b	0x100cfebf0 <_OUTLINED_FUNCTION_11>

00000001024bcd70 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1>:
1024bcd70:     	sub	sp, sp, #0x50
1024bcd74:     	stp	x24, x23, [sp, #0x10]
1024bcd78:     	stp	x22, x21, [sp, #0x20]
1024bcd7c:     	stp	x20, x19, [sp, #0x30]
1024bcd80:     	stp	x29, x30, [sp, #0x40]
1024bcd84:     	add	x29, sp, #0x40
1024bcd88:     	bl	0x100cfeba0 <_OUTLINED_FUNCTION_7>
1024bcd8c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bcd90:     	add	x8, x8, #0x390
1024bcd94:     	ldr	x22, [x8]
1024bcd98:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcd9c:     	ldr	x23, [x24, #0xbc0]
1024bcda0:     	bl	0x100cfec58 <_OUTLINED_FUNCTION_17>
1024bcda4:     	b.ne	0x1024bcdbc <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x4c>
1024bcda8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bcdac:     	ldr	x8, [x8, #0x2c0]
1024bcdb0:     	ldr	x8, [x8, #0x78]
1024bcdb4:     	bl	0x100cfebe8 <_OUTLINED_FUNCTION_10>
1024bcdb8:     	mov	x2, x0
1024bcdbc:     	bl	0x100cfec4c <_OUTLINED_FUNCTION_16>
1024bcdc0:     	cbz	w8, 0x1024bcdf4 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x84>
1024bcdc4:     	bl	0x100cfeb40 <_OUTLINED_FUNCTION_1>
1024bcdc8:     	ldr	x8, [sp, #0x8]
1024bcdcc:     	cbz	x8, 0x1024bcde0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x70>
1024bcdd0:     	bl	0x100cfec40 <_OUTLINED_FUNCTION_15>
1024bcdd4:     	cbz	x8, 0x1024bcde0 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x70>
1024bcdd8:     	mov	w0, #0x0                ; =0
1024bcddc:     	b	0x1024bcdec <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x7c>
1024bcde0:     	ldr	x2, [x24, #0xbc0]
1024bcde4:     	bl	0x100cfeb60 <_OUTLINED_FUNCTION_3>
1024bcde8:     	mov	w0, #0x1                ; =1
1024bcdec:     	ldp	x29, x30, [sp, #0x40]
1024bcdf0:     	b	0x100cfeb2c <_OUTLINED_FUNCTION_0>
1024bcdf4:     	bl	0x100cfeb50 <_OUTLINED_FUNCTION_2>
1024bcdf8:     	b	0x1024bcdc8 <_impl_backend$services$outbound_http_transport$$$function__7_urlopen.cold.1+0x58>

00000001024bcdfc <_impl_backend$services$outbound_http_transport$$$function__13_get_requests_session.cold.1>:
1024bcdfc:     	stp	x20, x19, [sp, #-0x20]!
1024bce00:     	stp	x29, x30, [sp, #0x10]
1024bce04:     	add	x29, sp, #0x10
1024bce08:     	bl	0x100cfec88 <_OUTLINED_FUNCTION_20>
1024bce0c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bce10:     	ldr	x2, [x8, #0xad8]
1024bce14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024bce18:     	bl	0x100cfeb6c <_OUTLINED_FUNCTION_4>
1024bce1c:     	ldp	x29, x30, [sp, #0x10]
1024bce20:     	b	0x100cfebf0 <_OUTLINED_FUNCTION_11>

00000001024bce24 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1>:
1024bce24:     	sub	sp, sp, #0x50
1024bce28:     	stp	x24, x23, [sp, #0x10]
1024bce2c:     	stp	x22, x21, [sp, #0x20]
1024bce30:     	stp	x20, x19, [sp, #0x30]
1024bce34:     	stp	x29, x30, [sp, #0x40]
1024bce38:     	add	x29, sp, #0x40
1024bce3c:     	bl	0x100cfeba0 <_OUTLINED_FUNCTION_7>
1024bce40:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bce44:     	add	x8, x8, #0x390
1024bce48:     	ldr	x22, [x8]
1024bce4c:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bce50:     	ldr	x23, [x24, #0xc80]
1024bce54:     	bl	0x100cfec58 <_OUTLINED_FUNCTION_17>
1024bce58:     	b.ne	0x1024bce70 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x4c>
1024bce5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bce60:     	ldr	x8, [x8, #0x2c0]
1024bce64:     	ldr	x8, [x8, #0x78]
1024bce68:     	bl	0x100cfebe8 <_OUTLINED_FUNCTION_10>
1024bce6c:     	mov	x2, x0
1024bce70:     	bl	0x100cfec4c <_OUTLINED_FUNCTION_16>
1024bce74:     	cbz	w8, 0x1024bcea8 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x84>
1024bce78:     	bl	0x100cfeb40 <_OUTLINED_FUNCTION_1>
1024bce7c:     	ldr	x8, [sp, #0x8]
1024bce80:     	cbz	x8, 0x1024bce94 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x70>
1024bce84:     	bl	0x100cfec40 <_OUTLINED_FUNCTION_15>
1024bce88:     	cbz	x8, 0x1024bce94 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x70>
1024bce8c:     	mov	w0, #0x0                ; =0
1024bce90:     	b	0x1024bcea0 <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x7c>
1024bce94:     	ldr	x2, [x24, #0xc80]
1024bce98:     	bl	0x100cfeb60 <_OUTLINED_FUNCTION_3>
1024bce9c:     	mov	w0, #0x1                ; =1
1024bcea0:     	ldp	x29, x30, [sp, #0x40]
1024bcea4:     	b	0x100cfeb2c <_OUTLINED_FUNCTION_0>
1024bcea8:     	bl	0x100cfeb50 <_OUTLINED_FUNCTION_2>
1024bceac:     	b	0x1024bce7c <_impl_backend$services$outbound_http_transport$$$function__14__request.cold.1+0x58>

00000001024bceb0 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1>:
1024bceb0:     	sub	sp, sp, #0x50
1024bceb4:     	stp	x24, x23, [sp, #0x10]
1024bceb8:     	stp	x22, x21, [sp, #0x20]
1024bcebc:     	stp	x20, x19, [sp, #0x30]
1024bcec0:     	stp	x29, x30, [sp, #0x40]
1024bcec4:     	add	x29, sp, #0x40
1024bcec8:     	bl	0x100cfeba0 <_OUTLINED_FUNCTION_7>
1024bcecc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bced0:     	add	x8, x8, #0x390
1024bced4:     	ldr	x22, [x8]
1024bced8:     	adrp	x24, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcedc:     	ldr	x23, [x24, #0xcd8]
1024bcee0:     	bl	0x100cfec58 <_OUTLINED_FUNCTION_17>
1024bcee4:     	b.ne	0x1024bcefc <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x4c>
1024bcee8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bceec:     	ldr	x8, [x8, #0x2c0]
1024bcef0:     	ldr	x8, [x8, #0x78]
1024bcef4:     	bl	0x100cfebe8 <_OUTLINED_FUNCTION_10>
1024bcef8:     	mov	x2, x0
1024bcefc:     	bl	0x100cfec4c <_OUTLINED_FUNCTION_16>
1024bcf00:     	cbz	w8, 0x1024bcf34 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x84>
1024bcf04:     	bl	0x100cfeb40 <_OUTLINED_FUNCTION_1>
1024bcf08:     	ldr	x8, [sp, #0x8]
1024bcf0c:     	cbz	x8, 0x1024bcf20 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x70>
1024bcf10:     	bl	0x100cfec40 <_OUTLINED_FUNCTION_15>
1024bcf14:     	cbz	x8, 0x1024bcf20 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x70>
1024bcf18:     	mov	w0, #0x0                ; =0
1024bcf1c:     	b	0x1024bcf2c <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x7c>
1024bcf20:     	ldr	x2, [x24, #0xcd8]
1024bcf24:     	bl	0x100cfeb60 <_OUTLINED_FUNCTION_3>
1024bcf28:     	mov	w0, #0x1                ; =1
1024bcf2c:     	ldp	x29, x30, [sp, #0x40]
1024bcf30:     	b	0x100cfeb2c <_OUTLINED_FUNCTION_0>
1024bcf34:     	bl	0x100cfeb50 <_OUTLINED_FUNCTION_2>
1024bcf38:     	b	0x1024bcf08 <_impl_backend$services$outbound_http_transport$$$function__24_get_requests_client.cold.1+0x58>

00000001024bcf3c <_impl_backend$services$outbound_http_transport$$$function__25__reset_outbound_tls_state_for_tests.cold.1>:
1024bcf3c:     	stp	x20, x19, [sp, #-0x20]!
1024bcf40:     	stp	x29, x30, [sp, #0x10]
1024bcf44:     	add	x29, sp, #0x10
1024bcf48:     	bl	0x100cfec88 <_OUTLINED_FUNCTION_20>
1024bcf4c:     	adrp	x8, 0x10261c000 <__MergedGlobals.146+0x8b8>
1024bcf50:     	ldr	x2, [x8, #0xad8]
1024bcf54:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024bcf58:     	bl	0x100cfeb6c <_OUTLINED_FUNCTION_4>
1024bcf5c:     	ldp	x29, x30, [sp, #0x10]
1024bcf60:     	b	0x100cfebf0 <_OUTLINED_FUNCTION_11>

