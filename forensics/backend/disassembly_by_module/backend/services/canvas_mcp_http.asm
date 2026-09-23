; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_mcp_http
; NOT original source code.

0000000100788cd0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server>:
100788cd0:     	sub	sp, sp, #0x130
100788cd4:     	stp	x28, x27, [sp, #0xd0]
100788cd8:     	stp	x26, x25, [sp, #0xe0]
100788cdc:     	stp	x24, x23, [sp, #0xf0]
100788ce0:     	stp	x22, x21, [sp, #0x100]
100788ce4:     	stp	x20, x19, [sp, #0x110]
100788ce8:     	stp	x29, x30, [sp, #0x120]
100788cec:     	add	x29, sp, #0x120
100788cf0:     	mov	x19, x2
100788cf4:     	mov	x20, x0
100788cf8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100788cfc:     	ldr	x8, [x8, #0x10]
100788d00:     	ldr	x8, [x8]
100788d04:     	stur	x8, [x29, #-0x60]
100788d08:     	ldr	x0, [x2]
100788d0c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100788d10:     	mov	x28, x0
100788d14:     	ldr	x19, [x19, #0x8]
100788d18:     	stp	xzr, xzr, [sp, #0x80]
100788d1c:     	str	xzr, [sp, #0x90]
100788d20:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
100788d24:     	ldr	x22, [x25, #0xb30]
100788d28:     	cbz	x22, 0x100788d68 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x98>
100788d2c:     	ldr	x8, [x22]
100788d30:     	cmp	x8, #0x2
100788d34:     	b.lt	0x100788d44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x74>
100788d38:     	sub	x8, x8, #0x1
100788d3c:     	str	x8, [x22]
100788d40:     	b	0x100788d68 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x98>
100788d44:     	ldr	x9, [x22, #0x10]
100788d48:     	cbz	x9, 0x100788d90 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xc0>
100788d4c:     	subs	x8, x8, #0x1
100788d50:     	str	x8, [x22]
100788d54:     	b.ne	0x100788d68 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x98>
100788d58:     	ldr	x8, [x22, #0x8]
100788d5c:     	ldr	x8, [x8, #0x30]
100788d60:     	mov	x0, x22
100788d64:     	blr	x8
100788d68:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100788d6c:     	add	x21, x21, #0xb20
100788d70:     	ldr	x1, [x21]
100788d74:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100788d78:     	ldr	x2, [x8, #0xa50]
100788d7c:     	mov	x0, x20
100788d80:     	mov	w3, #0x20               ; =32
100788d84:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100788d88:     	mov	x22, x0
100788d8c:     	str	x0, [x21, #0x10]
100788d90:     	ldr	x9, [x20, #0x38]
100788d94:     	add	x10, x22, #0x58
100788d98:     	ldr	x8, [x9, #0x8]
100788d9c:     	str	x8, [x22, #0x88]
100788da0:     	str	x10, [x9, #0x8]
100788da4:     	cbz	x8, 0x100788df0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x120>
100788da8:     	ldrb	w9, [x8, #0x45]
100788dac:     	cmp	w9, #0x1
100788db0:     	b.eq	0x100788dd0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x100>
100788db4:     	ldr	x9, [x8, #0x38]
100788db8:     	ldr	x10, [x8, #0x20]
100788dbc:     	ldrsw	x11, [x10, #0xa8]
100788dc0:     	add	x10, x10, x11, lsl #1
100788dc4:     	add	x10, x10, #0xb8
100788dc8:     	cmp	x9, x10
100788dcc:     	b.lo	0x100788df0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x120>
100788dd0:     	ldr	x9, [x22, #0x80]
100788dd4:     	cbz	x9, 0x100788df0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x120>
100788dd8:     	ldr	x8, [x8, #0x28]
100788ddc:     	str	x8, [x9, #0x10]
100788de0:     	cbz	x8, 0x100788df0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x120>
100788de4:     	ldr	x9, [x8]
100788de8:     	add	x9, x9, #0x1
100788dec:     	str	x9, [x8]
100788df0:     	str	wzr, [x22, #0x40]
100788df4:     	ldr	x8, [x22]
100788df8:     	add	x8, x8, #0x1
100788dfc:     	str	x8, [x22]
100788e00:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100788e04:     	ldr	x0, [x8, #0xa58]
100788e08:     	ldr	x23, [x0, #0x20]
100788e0c:     	ldrb	w8, [x23, #0xa]
100788e10:     	cbz	w8, 0x100788ed0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x200>
100788e14:     	ldr	w8, [x23, #0xc]
100788e18:     	cbz	w8, 0x100788e3c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x16c>
100788e1c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100788e20:     	ldr	w10, [x9, #0x9d8]
100788e24:     	cmp	w8, w10
100788e28:     	b.ne	0x100788e60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x190>
100788e2c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100788e30:     	ldr	x0, [x8, #0xb38]
100788e34:     	tbz	x0, #0x3f, 0x100788e84 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1b4>
100788e38:     	b	0x100788ee4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x214>
100788e3c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100788e40:     	ldr	w8, [x9, #0x9dc]
100788e44:     	add	w10, w8, #0x1
100788e48:     	str	w10, [x9, #0x9dc]
100788e4c:     	str	w8, [x23, #0xc]
100788e50:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100788e54:     	ldr	w10, [x9, #0x9d8]
100788e58:     	cmp	w8, w10
100788e5c:     	b.eq	0x100788e2c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x15c>
100788e60:     	str	w8, [x9, #0x9d8]
100788e64:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100788e68:     	add	x21, x21, #0xb38
100788e6c:     	ldr	x1, [x21, #0x58]
100788e70:     	ldr	x2, [x1, #0x18]
100788e74:     	mov	x0, x23
100788e78:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100788e7c:     	str	x0, [x21]
100788e80:     	tbnz	x0, #0x3f, 0x100788ee4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x214>
100788e84:     	ldrb	w8, [x23, #0x9]
100788e88:     	mov	w9, #0x1                ; =1
100788e8c:     	lsl	x8, x9, x8
100788e90:     	add	x8, x23, x8
100788e94:     	add	x24, x8, #0x20
100788e98:     	add	x8, x24, x0, lsl #4
100788e9c:     	ldr	x21, [x8, #0x8]
100788ea0:     	cbnz	x21, 0x100788f48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x278>
100788ea4:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100788ea8:     	add	x21, x21, #0xb38
100788eac:     	ldr	x1, [x21, #0x58]
100788eb0:     	ldr	x2, [x1, #0x18]
100788eb4:     	mov	x0, x23
100788eb8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100788ebc:     	str	x0, [x21]
100788ec0:     	tbnz	x0, #0x3f, 0x100788ee4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x214>
100788ec4:     	add	x8, x24, x0, lsl #4
100788ec8:     	ldr	x21, [x8, #0x8]
100788ecc:     	b	0x100788ee0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x210>
100788ed0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100788ed4:     	ldr	x1, [x8, #0xb90]
100788ed8:     	bl	0x1007889c0 <_GET_STRING_DICT_VALUE>
100788edc:     	mov	x21, x0
100788ee0:     	cbnz	x21, 0x100788f48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x278>
100788ee4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100788ee8:     	add	x8, x8, #0x390
100788eec:     	ldr	x21, [x8]
100788ef0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100788ef4:     	ldr	x23, [x8, #0xb90]
100788ef8:     	ldr	x2, [x23, #0x18]
100788efc:     	cmn	x2, #0x1
100788f00:     	b.ne	0x100788f1c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x24c>
100788f04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100788f08:     	ldr	x8, [x8, #0x2c0]
100788f0c:     	ldr	x8, [x8, #0x78]
100788f10:     	mov	x0, x23
100788f14:     	blr	x8
100788f18:     	mov	x2, x0
100788f1c:     	ldr	x8, [x21, #0x20]
100788f20:     	ldrb	w8, [x8, #0xa]
100788f24:     	cbz	w8, 0x1007899d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd00>
100788f28:     	sub	x3, x29, #0x80
100788f2c:     	mov	x0, x21
100788f30:     	mov	x1, x23
100788f34:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100788f38:     	ldur	x8, [x29, #-0x80]
100788f3c:     	cbz	x8, 0x1007899e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd18>
100788f40:     	ldr	x21, [x8]
100788f44:     	cbz	x21, 0x1007899e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd18>
100788f48:     	mov	x0, x20
100788f4c:     	mov	w1, #0x1                ; =1
100788f50:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100788f54:     	mov	x25, x0
100788f58:     	ldr	x8, [x21]
100788f5c:     	add	x8, x8, #0x1
100788f60:     	str	x8, [x21]
100788f64:     	str	x21, [x0, #0x18]
100788f68:     	ldr	x8, [x0]
100788f6c:     	add	x8, x8, #0x1
100788f70:     	str	x8, [x0]
100788f74:     	stur	x0, [x29, #-0x80]
100788f78:     	sub	x1, x29, #0x80
100788f7c:     	mov	x0, x20
100788f80:     	bl	0x102489998 <_impl___main__$$$helper_function__mro_entries_conversion>
100788f84:     	mov	x24, x0
100788f88:     	cbz	x0, 0x100788ff4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x324>
100788f8c:     	mov	x0, x20
100788f90:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100788f94:     	mov	x23, x0
100788f98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100788f9c:     	ldr	x8, [x8, #0x3a0]
100788fa0:     	cmp	x24, x8
100788fa4:     	b.eq	0x100789048 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x378>
100788fa8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100788fac:     	ldr	x8, [x8, #0x380]
100788fb0:     	cmp	x24, x8
100788fb4:     	b.eq	0x1007890b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3e4>
100788fb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100788fbc:     	ldr	x8, [x8, #0x388]
100788fc0:     	cmp	x24, x8
100788fc4:     	b.eq	0x1007890b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3e4>
100788fc8:     	ldr	x8, [x24, #0x8]
100788fcc:     	ldr	x9, [x8, #0x60]
100788fd0:     	cbz	x9, 0x100789004 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x334>
100788fd4:     	ldr	x9, [x9, #0x48]
100788fd8:     	cbz	x9, 0x100789004 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x334>
100788fdc:     	mov	x0, x24
100788fe0:     	blr	x9
100788fe4:     	sxtw	x0, w0
100788fe8:     	cmp	x0, #0x0
100788fec:     	b.gt	0x100789048 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x378>
100788ff0:     	b	0x1007890a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3d4>
100788ff4:     	mov	x27, #0x0               ; =0
100788ff8:     	mov	x26, #0x0               ; =0
100788ffc:     	mov	x23, #0x0               ; =0
100789000:     	b	0x1007891c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f8>
100789004:     	ldr	x9, [x8, #0x70]
100789008:     	cbz	x9, 0x100789028 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x358>
10078900c:     	ldr	x9, [x9]
100789010:     	cbz	x9, 0x100789028 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x358>
100789014:     	mov	x0, x24
100789018:     	blr	x9
10078901c:     	cmp	x0, #0x0
100789020:     	b.gt	0x100789048 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x378>
100789024:     	b	0x1007890a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3d4>
100789028:     	ldr	x8, [x8, #0x68]
10078902c:     	cbz	x8, 0x100789048 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x378>
100789030:     	ldr	x8, [x8]
100789034:     	cbz	x8, 0x100789048 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x378>
100789038:     	mov	x0, x24
10078903c:     	blr	x8
100789040:     	cmp	x0, #0x0
100789044:     	b.le	0x1007890a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3d4>
100789048:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078904c:     	add	x8, x8, #0xf78
100789050:     	ldr	x2, [x8, #0x10]
100789054:     	mov	x0, x20
100789058:     	mov	x1, x24
10078905c:     	bl	0x10078a4ec <_LOOKUP_SUBSCRIPT_CONST>
100789060:     	mov	x26, x0
100789064:     	cbz	x0, 0x1007891c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f4>
100789068:     	mov	x0, x26
10078906c:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100789070:     	mov	x21, x0
100789074:     	ldr	x8, [x26]
100789078:     	subs	x8, x8, #0x1
10078907c:     	str	x8, [x26]
100789080:     	b.eq	0x10078908c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3bc>
100789084:     	cbnz	x21, 0x1007890c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3f8>
100789088:     	b	0x1007890a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3d8>
10078908c:     	ldr	x8, [x26, #0x8]
100789090:     	ldr	x8, [x8, #0x30]
100789094:     	mov	x0, x26
100789098:     	blr	x8
10078909c:     	cbnz	x21, 0x1007890c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3f8>
1007890a0:     	b	0x1007890a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3d8>
1007890a4:     	cbz	x0, 0x1007890b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x3e4>
1007890a8:     	mov	x27, #0x0               ; =0
1007890ac:     	mov	x26, #0x0               ; =0
1007890b0:     	b	0x1007891c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f8>
1007890b4:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007890b8:     	ldr	x21, [x21, #0x2b8]
1007890bc:     	ldr	x8, [x21]
1007890c0:     	add	x8, x8, #0x1
1007890c4:     	str	x8, [x21]
1007890c8:     	mov	x0, x20
1007890cc:     	mov	x1, x21
1007890d0:     	mov	x2, x24
1007890d4:     	bl	0x10256b9fc <_SELECT_METACLASS>
1007890d8:     	mov	x26, x0
1007890dc:     	ldr	x8, [x21]
1007890e0:     	subs	x8, x8, #0x1
1007890e4:     	str	x8, [x21]
1007890e8:     	b.eq	0x1007890f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x424>
1007890ec:     	cbnz	x26, 0x100789108 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x438>
1007890f0:     	b	0x1007891c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f4>
1007890f4:     	ldr	x8, [x21, #0x8]
1007890f8:     	ldr	x8, [x8, #0x30]
1007890fc:     	mov	x0, x21
100789100:     	blr	x8
100789104:     	cbz	x26, 0x1007891c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f4>
100789108:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10078910c:     	ldr	x2, [x21, #0xb98]
100789110:     	mov	x0, x20
100789114:     	mov	x1, x26
100789118:     	bl	0x10240f0f8 <_HAS_ATTR_BOOL2>
10078911c:     	cbz	w0, 0x100789300 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x630>
100789120:     	cmn	w0, #0x1
100789124:     	b.eq	0x1007891c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f4>
100789128:     	ldr	x2, [x21, #0xb98]
10078912c:     	mov	x0, x20
100789130:     	mov	x1, x26
100789134:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100789138:     	cbz	x0, 0x1007891c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f4>
10078913c:     	mov	x21, x0
100789140:     	str	x28, [sp, #0x38]
100789144:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789148:     	ldr	x27, [x8, #0xba0]
10078914c:     	mov	x0, x20
100789150:     	mov	w1, #0x2                ; =2
100789154:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100789158:     	mov	x28, x0
10078915c:     	ldr	x8, [x27]
100789160:     	add	x8, x8, #0x1
100789164:     	str	x8, [x27]
100789168:     	str	x27, [x0, #0x18]
10078916c:     	ldr	x8, [x24]
100789170:     	add	x8, x8, #0x1
100789174:     	str	x8, [x24]
100789178:     	str	x24, [x0, #0x20]
10078917c:     	mov	w8, #0xc                ; =12
100789180:     	str	w8, [x22, #0x28]
100789184:     	mov	x0, x20
100789188:     	mov	x1, x21
10078918c:     	mov	x2, x28
100789190:     	mov	x3, x23
100789194:     	bl	0x10078a780 <_CALL_FUNCTION>
100789198:     	mov	x27, x0
10078919c:     	ldr	x8, [x21]
1007891a0:     	subs	x8, x8, #0x1
1007891a4:     	str	x8, [x21]
1007891a8:     	b.eq	0x1007893b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x6e4>
1007891ac:     	ldr	x8, [x28]
1007891b0:     	subs	x8, x8, #0x1
1007891b4:     	str	x8, [x28]
1007891b8:     	b.eq	0x1007893d4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x704>
1007891bc:     	cbnz	x27, 0x1007893e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x718>
1007891c0:     	b	0x100789558 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x888>
1007891c4:     	mov	x27, #0x0               ; =0
1007891c8:     	ldr	q0, [x20, #0x60]
1007891cc:     	str	q0, [sp, #0x80]
1007891d0:     	ldr	x8, [x20, #0x70]
1007891d4:     	str	x8, [sp, #0x90]
1007891d8:     	stp	xzr, xzr, [x20, #0x68]
1007891dc:     	str	xzr, [x20, #0x60]
1007891e0:     	ldr	q0, [sp, #0x80]
1007891e4:     	str	q0, [sp, #0x60]
1007891e8:     	ldr	x8, [sp, #0x90]
1007891ec:     	str	x8, [sp, #0x70]
1007891f0:     	stp	xzr, xzr, [sp, #0x88]
1007891f4:     	str	xzr, [sp, #0x80]
1007891f8:     	ldr	x8, [x25]
1007891fc:     	subs	x8, x8, #0x1
100789200:     	str	x8, [x25]
100789204:     	b.ne	0x100789218 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x548>
100789208:     	ldr	x8, [x25, #0x8]
10078920c:     	ldr	x8, [x8, #0x30]
100789210:     	mov	x0, x25
100789214:     	blr	x8
100789218:     	cbz	x24, 0x10078923c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x56c>
10078921c:     	ldr	x8, [x24]
100789220:     	subs	x8, x8, #0x1
100789224:     	str	x8, [x24]
100789228:     	b.ne	0x10078923c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x56c>
10078922c:     	ldr	x8, [x24, #0x8]
100789230:     	ldr	x8, [x8, #0x30]
100789234:     	mov	x0, x24
100789238:     	blr	x8
10078923c:     	cbz	x23, 0x100789260 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x590>
100789240:     	ldr	x8, [x23]
100789244:     	subs	x8, x8, #0x1
100789248:     	str	x8, [x23]
10078924c:     	b.ne	0x100789260 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x590>
100789250:     	ldr	x8, [x23, #0x8]
100789254:     	ldr	x8, [x8, #0x30]
100789258:     	mov	x0, x23
10078925c:     	blr	x8
100789260:     	cbz	x26, 0x100789284 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x5b4>
100789264:     	ldr	x8, [x26]
100789268:     	subs	x8, x8, #0x1
10078926c:     	str	x8, [x26]
100789270:     	b.ne	0x100789284 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x5b4>
100789274:     	ldr	x8, [x26, #0x8]
100789278:     	ldr	x8, [x8, #0x30]
10078927c:     	mov	x0, x26
100789280:     	blr	x8
100789284:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
100789288:     	cbz	x27, 0x1007892ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x5dc>
10078928c:     	ldr	x8, [x27]
100789290:     	subs	x8, x8, #0x1
100789294:     	str	x8, [x27]
100789298:     	b.ne	0x1007892ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x5dc>
10078929c:     	ldr	x8, [x27, #0x8]
1007892a0:     	ldr	x8, [x8, #0x30]
1007892a4:     	mov	x0, x27
1007892a8:     	blr	x8
1007892ac:     	mov	x24, #0x0               ; =0
1007892b0:     	mov	x23, #0x0               ; =0
1007892b4:     	ldr	q0, [sp, #0x60]
1007892b8:     	str	q0, [sp, #0x80]
1007892bc:     	ldr	x8, [sp, #0x70]
1007892c0:     	str	x8, [sp, #0x90]
1007892c4:     	mov	w1, #0xc                ; =12
1007892c8:     	mov	x21, x8
1007892cc:     	cbz	x8, 0x10078a154 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1484>
1007892d0:     	ldr	x8, [x21, #0x18]
1007892d4:     	cmp	x8, x22
1007892d8:     	b.eq	0x10078a190 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x14c0>
1007892dc:     	mov	x0, x22
1007892e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007892e4:     	str	x21, [x0, #0x10]
1007892e8:     	ldr	x8, [x21]
1007892ec:     	add	x8, x8, #0x1
1007892f0:     	str	x8, [x21]
1007892f4:     	ldr	x8, [sp, #0x90]
1007892f8:     	cbnz	x8, 0x10078a164 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1494>
1007892fc:     	b	0x10078a18c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x14bc>
100789300:     	mov	x0, x20
100789304:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100789308:     	mov	x27, x0
10078930c:     	ldr	x8, [x27]
100789310:     	add	x8, x8, #0x1
100789314:     	str	x8, [x27]
100789318:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078931c:     	ldr	x2, [x8, #0xbc0]
100789320:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100789324:     	add	x8, x8, #0xf78
100789328:     	ldr	x1, [x8, #0x58]
10078932c:     	mov	x0, x27
100789330:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100789334:     	cbnz	w0, 0x100789350 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x680>
100789338:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078933c:     	add	x8, x8, #0xbc8
100789340:     	ldp	x2, x1, [x8]
100789344:     	mov	x0, x27
100789348:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
10078934c:     	cbz	w0, 0x100789578 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x8a8>
100789350:     	ldr	q0, [x20, #0x60]
100789354:     	str	q0, [sp, #0x80]
100789358:     	ldr	x8, [x20, #0x70]
10078935c:     	str	x8, [sp, #0x90]
100789360:     	stp	xzr, xzr, [x20, #0x68]
100789364:     	str	xzr, [x20, #0x60]
100789368:     	ldr	q0, [sp, #0x80]
10078936c:     	stur	q0, [x29, #-0x80]
100789370:     	ldr	x8, [sp, #0x90]
100789374:     	stur	x8, [x29, #-0x70]
100789378:     	stp	xzr, xzr, [sp, #0x88]
10078937c:     	str	xzr, [sp, #0x80]
100789380:     	ldr	x8, [x27]
100789384:     	subs	x8, x8, #0x1
100789388:     	str	x8, [x27]
10078938c:     	b.ne	0x1007893a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x6d0>
100789390:     	ldr	x8, [x27, #0x8]
100789394:     	ldr	x8, [x8, #0x30]
100789398:     	mov	x0, x27
10078939c:     	blr	x8
1007893a0:     	ldur	q0, [x29, #-0x80]
1007893a4:     	str	q0, [sp, #0x80]
1007893a8:     	ldur	x8, [x29, #-0x70]
1007893ac:     	str	x8, [sp, #0x90]
1007893b0:     	b	0x1007891e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x510>
1007893b4:     	ldr	x8, [x21, #0x8]
1007893b8:     	ldr	x8, [x8, #0x30]
1007893bc:     	mov	x0, x21
1007893c0:     	blr	x8
1007893c4:     	ldr	x8, [x28]
1007893c8:     	subs	x8, x8, #0x1
1007893cc:     	str	x8, [x28]
1007893d0:     	b.ne	0x1007891bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4ec>
1007893d4:     	ldr	x8, [x28, #0x8]
1007893d8:     	ldr	x8, [x8, #0x30]
1007893dc:     	mov	x0, x28
1007893e0:     	blr	x8
1007893e4:     	cbz	x27, 0x100789558 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x888>
1007893e8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007893ec:     	ldr	x2, [x8, #0xba8]
1007893f0:     	mov	x0, x20
1007893f4:     	mov	x1, x27
1007893f8:     	bl	0x10240f0f8 <_HAS_ATTR_BOOL2>
1007893fc:     	cmn	w0, #0x1
100789400:     	ldr	x28, [sp, #0x38]
100789404:     	b.eq	0x1007891c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f8>
100789408:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078940c:     	ldr	x8, [x8, #0x380]
100789410:     	cmp	w0, #0x0
100789414:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100789418:     	ldr	x9, [x9, #0x3a0]
10078941c:     	csel	x0, x8, x9, eq
100789420:     	bl	0x10078a42c <_CHECK_IF_TRUE>
100789424:     	cbnz	w0, 0x10078930c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x63c>
100789428:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078942c:     	add	x8, x8, #0xbb0
100789430:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100789434:     	add	x9, x9, #0xf78
100789438:     	ldr	x2, [x9, #0x68]
10078943c:     	ldp	x9, x3, [x8]
100789440:     	str	x9, [sp, #0x30]
100789444:     	mov	x0, x20
100789448:     	mov	x1, x26
10078944c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100789450:     	cbz	x0, 0x1007891c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x4f8>
100789454:     	mov	x21, x0
100789458:     	mov	x0, x20
10078945c:     	mov	w1, #0x2                ; =2
100789460:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100789464:     	mov	x28, x0
100789468:     	str	x21, [x0, #0x18]
10078946c:     	mov	x0, x27
100789470:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100789474:     	mov	x21, x0
100789478:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078947c:     	add	x8, x8, #0xf78
100789480:     	ldr	x2, [x8, #0x68]
100789484:     	mov	x0, x20
100789488:     	mov	x1, x21
10078948c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100789490:     	ldr	x8, [x21]
100789494:     	subs	x8, x8, #0x1
100789498:     	str	x8, [x21]
10078949c:     	b.ne	0x1007894b8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x7e8>
1007894a0:     	ldr	x8, [x21, #0x8]
1007894a4:     	ldr	x8, [x8, #0x30]
1007894a8:     	str	x0, [sp, #0x28]
1007894ac:     	mov	x0, x21
1007894b0:     	blr	x8
1007894b4:     	ldr	x0, [sp, #0x28]
1007894b8:     	cbz	x0, 0x100789848 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xb78>
1007894bc:     	str	x0, [x28, #0x20]
1007894c0:     	ldr	x0, [sp, #0x30]
1007894c4:     	mov	x1, x28
1007894c8:     	bl	0x1024264dc <_BINARY_OPERATION_MOD_OBJECT_UNICODE_TUPLE>
1007894cc:     	mov	x21, x0
1007894d0:     	ldr	x8, [x28]
1007894d4:     	subs	x8, x8, #0x1
1007894d8:     	str	x8, [x28]
1007894dc:     	b.ne	0x1007894f0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x820>
1007894e0:     	ldr	x8, [x28, #0x8]
1007894e4:     	ldr	x8, [x8, #0x30]
1007894e8:     	mov	x0, x28
1007894ec:     	blr	x8
1007894f0:     	cbz	x21, 0x100789558 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x888>
1007894f4:     	mov	w8, #0xc                ; =12
1007894f8:     	str	w8, [x22, #0x28]
1007894fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100789500:     	ldr	x8, [x8, #0x1c0]
100789504:     	ldr	x1, [x8]
100789508:     	mov	x0, x20
10078950c:     	mov	x2, x21
100789510:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100789514:     	ldr	x8, [x21]
100789518:     	subs	x8, x8, #0x1
10078951c:     	str	x8, [x21]
100789520:     	ldr	x28, [sp, #0x38]
100789524:     	b.ne	0x100789544 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x874>
100789528:     	ldr	x8, [x21, #0x8]
10078952c:     	ldr	x8, [x8, #0x30]
100789530:     	mov	x28, x0
100789534:     	mov	x0, x21
100789538:     	blr	x8
10078953c:     	mov	x0, x28
100789540:     	ldr	x28, [sp, #0x38]
100789544:     	str	x0, [sp, #0x80]
100789548:     	add	x1, sp, #0x80
10078954c:     	mov	x0, x20
100789550:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100789554:     	b	0x1007891e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x510>
100789558:     	ldr	q0, [x20, #0x60]
10078955c:     	str	q0, [sp, #0x80]
100789560:     	ldr	x8, [x20, #0x70]
100789564:     	str	x8, [sp, #0x90]
100789568:     	stp	xzr, xzr, [x20, #0x68]
10078956c:     	str	xzr, [x20, #0x60]
100789570:     	ldr	x28, [sp, #0x38]
100789574:     	b	0x1007891e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x510>
100789578:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078957c:     	ldr	x0, [x8, #0xb28]
100789580:     	cbz	x0, 0x1007895bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x8ec>
100789584:     	ldr	x8, [x0]
100789588:     	cmp	x8, #0x2
10078958c:     	b.lt	0x10078959c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x8cc>
100789590:     	sub	x8, x8, #0x1
100789594:     	str	x8, [x0]
100789598:     	b	0x1007895bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x8ec>
10078959c:     	ldr	x9, [x0, #0x10]
1007895a0:     	cbz	x9, 0x1007895e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x914>
1007895a4:     	subs	x8, x8, #0x1
1007895a8:     	str	x8, [x0]
1007895ac:     	b.ne	0x1007895bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x8ec>
1007895b0:     	ldr	x8, [x0, #0x8]
1007895b4:     	ldr	x8, [x8, #0x30]
1007895b8:     	blr	x8
1007895bc:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
1007895c0:     	add	x21, x21, #0xaf0
1007895c4:     	ldr	x1, [x21]
1007895c8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007895cc:     	ldr	x2, [x8, #0xa50]
1007895d0:     	mov	x0, x20
1007895d4:     	mov	x3, #0x0                ; =0
1007895d8:     	mov	w4, #0x8                ; =8
1007895dc:     	bl	0x102407e94 <_MAKE_CLASS_FRAME>
1007895e0:     	str	x0, [x21, #0x38]
1007895e4:     	mov	x21, x0
1007895e8:     	mov	x1, x27
1007895ec:     	bl	0x1024076ac <_Nuitka_Frame_AssignLocals>
1007895f0:     	ldr	x0, [x20, #0x38]
1007895f4:     	str	x21, [sp, #0x30]
1007895f8:     	mov	x1, x21
1007895fc:     	bl	0x100788b74 <_pushFrameStackCompiledFrame>
100789600:     	bl	0x10078a924 <_MAKE_FUNCTION_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__1_log_message>
100789604:     	mov	x21, x0
100789608:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078960c:     	ldr	x1, [x8, #0xbd8]
100789610:     	mov	x0, x27
100789614:     	mov	x2, x21
100789618:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
10078961c:     	ldr	x9, [x21]
100789620:     	subs	x9, x9, #0x1
100789624:     	str	x9, [x21]
100789628:     	b.ne	0x100789648 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x978>
10078962c:     	mov	x8, x21
100789630:     	ldr	x9, [x21, #0x8]
100789634:     	ldr	x9, [x9, #0x30]
100789638:     	mov	x21, x0
10078963c:     	mov	x0, x8
100789640:     	blr	x9
100789644:     	mov	x0, x21
100789648:     	str	x28, [sp, #0x38]
10078964c:     	cbz	w0, 0x10078969c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9cc>
100789650:     	ldr	q0, [x20, #0x60]
100789654:     	str	q0, [sp, #0x80]
100789658:     	ldr	x21, [x20, #0x70]
10078965c:     	str	x21, [sp, #0x90]
100789660:     	stp	xzr, xzr, [x20, #0x68]
100789664:     	str	xzr, [x20, #0x60]
100789668:     	mov	w1, #0xd                ; =13
10078966c:     	ldr	x0, [sp, #0x30]
100789670:     	cbz	x21, 0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
100789674:     	ldr	x8, [x21, #0x18]
100789678:     	cmp	x8, x0
10078967c:     	b.eq	0x100789758 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa88>
100789680:     	bl	0x102443930 <_MAKE_TRACEBACK>
100789684:     	mov	x28, x0
100789688:     	str	x21, [x0, #0x10]
10078968c:     	ldr	x8, [x21]
100789690:     	add	x8, x8, #0x1
100789694:     	str	x8, [x21]
100789698:     	b	0x10078972c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa5c>
10078969c:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
1007896a0:     	add	x28, x28, #0xbe8
1007896a4:     	ldr	x0, [x28]
1007896a8:     	ldr	x8, [x0]
1007896ac:     	add	x8, x8, #0x1
1007896b0:     	str	x8, [x0]
1007896b4:     	bl	0x10078a970 <_MAKE_FUNCTION_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply>
1007896b8:     	mov	x21, x0
1007896bc:     	ldr	x1, [x28, #0x8]
1007896c0:     	mov	x0, x27
1007896c4:     	mov	x2, x21
1007896c8:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
1007896cc:     	ldr	x9, [x21]
1007896d0:     	subs	x9, x9, #0x1
1007896d4:     	str	x9, [x21]
1007896d8:     	b.ne	0x1007896f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa28>
1007896dc:     	mov	x8, x21
1007896e0:     	ldr	x9, [x21, #0x8]
1007896e4:     	ldr	x9, [x9, #0x30]
1007896e8:     	mov	x21, x0
1007896ec:     	mov	x0, x8
1007896f0:     	blr	x9
1007896f4:     	mov	x0, x21
1007896f8:     	ldr	x28, [sp, #0x38]
1007896fc:     	cbz	w0, 0x1007897c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xaf0>
100789700:     	ldr	q0, [x20, #0x60]
100789704:     	str	q0, [sp, #0x80]
100789708:     	ldr	x21, [x20, #0x70]
10078970c:     	str	x21, [sp, #0x90]
100789710:     	stp	xzr, xzr, [x20, #0x68]
100789714:     	str	xzr, [x20, #0x60]
100789718:     	mov	w1, #0x10               ; =16
10078971c:     	ldr	x0, [sp, #0x30]
100789720:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
100789724:     	bl	0x102443930 <_MAKE_TRACEBACK>
100789728:     	mov	x28, x0
10078972c:     	ldr	x0, [sp, #0x90]
100789730:     	cbz	x0, 0x100789750 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa80>
100789734:     	ldr	x8, [x0]
100789738:     	subs	x8, x8, #0x1
10078973c:     	str	x8, [x0]
100789740:     	b.ne	0x100789750 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa80>
100789744:     	ldr	x8, [x0, #0x8]
100789748:     	ldr	x8, [x8, #0x30]
10078974c:     	blr	x8
100789750:     	str	x28, [sp, #0x90]
100789754:     	ldp	x0, x28, [sp, #0x30]
100789758:     	str	xzr, [sp]
10078975c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100789760:     	add	x1, x1, #0xb26
100789764:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100789768:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
10078976c:     	ldr	x0, [x9, #0xb28]
100789770:     	ldr	x8, [sp, #0x30]
100789774:     	mov	x21, x8
100789778:     	cmp	x8, x0
10078977c:     	b.ne	0x1007897ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xadc>
100789780:     	ldr	x8, [x0]
100789784:     	subs	x8, x8, #0x1
100789788:     	str	x8, [x0]
10078978c:     	b.ne	0x1007897a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xad4>
100789790:     	ldr	x8, [x0, #0x8]
100789794:     	ldr	x8, [x8, #0x30]
100789798:     	mov	x21, x9
10078979c:     	blr	x8
1007897a0:     	mov	x9, x21
1007897a4:     	str	xzr, [x9, #0xb28]
1007897a8:     	ldr	x21, [sp, #0x30]
1007897ac:     	ldr	x0, [x20, #0x38]
1007897b0:     	bl	0x100788be4 <_popFrameStack>
1007897b4:     	mov	x0, x21
1007897b8:     	bl	0x1024076c0 <_Nuitka_Frame_ClearLocals>
1007897bc:     	b	0x100789368 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x698>
1007897c0:     	stur	x28, [x29, #-0x80]
1007897c4:     	ldr	x8, [x28]
1007897c8:     	add	x8, x8, #0x1
1007897cc:     	str	x8, [x28]
1007897d0:     	sub	x0, x29, #0x80
1007897d4:     	bl	0x10078a9c0 <_MAKE_FUNCTION_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated>
1007897d8:     	mov	x21, x0
1007897dc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007897e0:     	ldr	x1, [x8, #0xc00]
1007897e4:     	mov	x0, x27
1007897e8:     	mov	x2, x21
1007897ec:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
1007897f0:     	ldr	x9, [x21]
1007897f4:     	subs	x9, x9, #0x1
1007897f8:     	str	x9, [x21]
1007897fc:     	b.ne	0x10078981c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xb4c>
100789800:     	mov	x8, x21
100789804:     	ldr	x9, [x21, #0x8]
100789808:     	ldr	x9, [x9, #0x30]
10078980c:     	mov	x21, x0
100789810:     	mov	x0, x8
100789814:     	blr	x9
100789818:     	mov	x0, x21
10078981c:     	cbz	w0, 0x100789888 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xbb8>
100789820:     	ldr	q0, [x20, #0x60]
100789824:     	str	q0, [sp, #0x80]
100789828:     	ldr	x21, [x20, #0x70]
10078982c:     	str	x21, [sp, #0x90]
100789830:     	stp	xzr, xzr, [x20, #0x68]
100789834:     	str	xzr, [x20, #0x60]
100789838:     	mov	w1, #0x1d               ; =29
10078983c:     	ldr	x0, [sp, #0x30]
100789840:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
100789844:     	b	0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
100789848:     	ldr	q0, [x20, #0x60]
10078984c:     	str	q0, [sp, #0x80]
100789850:     	ldr	x8, [x20, #0x70]
100789854:     	str	x8, [sp, #0x90]
100789858:     	stp	xzr, xzr, [x20, #0x68]
10078985c:     	str	xzr, [x20, #0x60]
100789860:     	ldr	x8, [x28]
100789864:     	subs	x8, x8, #0x1
100789868:     	str	x8, [x28]
10078986c:     	b.ne	0x100789880 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xbb0>
100789870:     	ldr	x8, [x28, #0x8]
100789874:     	ldr	x8, [x8, #0x30]
100789878:     	mov	x0, x28
10078987c:     	blr	x8
100789880:     	ldr	x28, [sp, #0x38]
100789884:     	b	0x1007891e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x510>
100789888:     	bl	0x10078aa14 <_MAKE_FUNCTION_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET>
10078988c:     	mov	x21, x0
100789890:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100789894:     	ldr	x1, [x28, #0xc10]
100789898:     	mov	x0, x27
10078989c:     	mov	x2, x21
1007898a0:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
1007898a4:     	ldr	x9, [x21]
1007898a8:     	subs	x9, x9, #0x1
1007898ac:     	str	x9, [x21]
1007898b0:     	b.ne	0x1007898d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xc00>
1007898b4:     	mov	x8, x21
1007898b8:     	ldr	x9, [x21, #0x8]
1007898bc:     	ldr	x9, [x9, #0x30]
1007898c0:     	mov	x21, x0
1007898c4:     	mov	x0, x8
1007898c8:     	blr	x9
1007898cc:     	mov	x0, x21
1007898d0:     	cbz	w0, 0x1007898fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xc2c>
1007898d4:     	ldr	q0, [x20, #0x60]
1007898d8:     	str	q0, [sp, #0x80]
1007898dc:     	ldr	x21, [x20, #0x70]
1007898e0:     	str	x21, [sp, #0x90]
1007898e4:     	stp	xzr, xzr, [x20, #0x68]
1007898e8:     	str	xzr, [x20, #0x60]
1007898ec:     	mov	w1, #0x2d               ; =45
1007898f0:     	ldp	x0, x28, [sp, #0x30]
1007898f4:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
1007898f8:     	b	0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
1007898fc:     	ldr	x1, [x28, #0xc10]
100789900:     	mov	x0, x27
100789904:     	bl	0x102592ca0 <dyld_stub_binder+0x102592ca0>
100789908:     	cbz	x0, 0x1007899fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd2c>
10078990c:     	mov	x21, x0
100789910:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789914:     	ldr	x1, [x8, #0xc20]
100789918:     	mov	x0, x27
10078991c:     	mov	x2, x21
100789920:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100789924:     	mov	x28, x0
100789928:     	ldr	x8, [x21]
10078992c:     	subs	x8, x8, #0x1
100789930:     	str	x8, [x21]
100789934:     	b.ne	0x100789948 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xc78>
100789938:     	ldr	x8, [x21, #0x8]
10078993c:     	ldr	x8, [x8, #0x30]
100789940:     	mov	x0, x21
100789944:     	blr	x8
100789948:     	cbnz	w28, 0x100789a08 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd38>
10078994c:     	ldr	x9, [sp, #0x38]
100789950:     	stur	x9, [x29, #-0x80]
100789954:     	ldr	x8, [x9]
100789958:     	add	x8, x8, #0x1
10078995c:     	str	x8, [x9]
100789960:     	sub	x0, x29, #0x80
100789964:     	bl	0x10078ab7c <_MAKE_FUNCTION_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST>
100789968:     	mov	x21, x0
10078996c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789970:     	ldr	x1, [x8, #0xc28]
100789974:     	mov	x0, x27
100789978:     	mov	x2, x21
10078997c:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100789980:     	mov	x28, x0
100789984:     	ldr	x8, [x21]
100789988:     	subs	x8, x8, #0x1
10078998c:     	str	x8, [x21]
100789990:     	b.ne	0x1007899a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xcd4>
100789994:     	ldr	x8, [x21, #0x8]
100789998:     	ldr	x8, [x8, #0x30]
10078999c:     	mov	x0, x21
1007899a0:     	blr	x8
1007899a4:     	cbz	w28, 0x100789a30 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xd60>
1007899a8:     	ldr	q0, [x20, #0x60]
1007899ac:     	str	q0, [sp, #0x80]
1007899b0:     	ldr	x21, [x20, #0x70]
1007899b4:     	str	x21, [sp, #0x90]
1007899b8:     	stp	xzr, xzr, [x20, #0x68]
1007899bc:     	str	xzr, [x20, #0x60]
1007899c0:     	mov	w1, #0x33               ; =51
1007899c4:     	ldp	x0, x28, [sp, #0x30]
1007899c8:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
1007899cc:     	b	0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
1007899d0:     	sub	x3, x29, #0x80
1007899d4:     	mov	x0, x21
1007899d8:     	mov	x1, x23
1007899dc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1007899e0:     	ldur	x8, [x29, #-0x80]
1007899e4:     	cbnz	x8, 0x100788f40 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x270>
1007899e8:     	add	x1, sp, #0x80
1007899ec:     	add	x2, sp, #0x60
1007899f0:     	mov	x0, x20
1007899f4:     	bl	0x10249c200 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server.cold.2>
1007899f8:     	b	0x1007892ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x5dc>
1007899fc:     	mov	x0, x20
100789a00:     	bl	0x10078aa64 <_CHECK_AND_CLEAR_KEY_ERROR_OCCURRED>
100789a04:     	cbnz	w0, 0x100789ecc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x11fc>
100789a08:     	ldr	q0, [x20, #0x60]
100789a0c:     	str	q0, [sp, #0x80]
100789a10:     	ldr	x21, [x20, #0x70]
100789a14:     	str	x21, [sp, #0x90]
100789a18:     	stp	xzr, xzr, [x20, #0x68]
100789a1c:     	str	xzr, [x20, #0x60]
100789a20:     	mov	w1, #0x31               ; =49
100789a24:     	ldp	x0, x28, [sp, #0x30]
100789a28:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
100789a2c:     	b	0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
100789a30:     	ldr	x0, [x20, #0x38]
100789a34:     	bl	0x100788be4 <_popFrameStack>
100789a38:     	ldr	x0, [sp, #0x30]
100789a3c:     	bl	0x1024076c0 <_Nuitka_Frame_ClearLocals>
100789a40:     	mov	x0, x24
100789a44:     	mov	x1, x25
100789a48:     	bl	0x10258a9e0 <_RICH_COMPARE_NE_NBOOL_OBJECT_TUPLE>
100789a4c:     	cmn	w0, #0x1
100789a50:     	b.eq	0x100789bb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xee0>
100789a54:     	cmp	w0, #0x1
100789a58:     	b.ne	0x100789a74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xda4>
100789a5c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789a60:     	ldr	x1, [x8, #0xc38]
100789a64:     	mov	x0, x27
100789a68:     	mov	x2, x25
100789a6c:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100789a70:     	cbnz	w0, 0x100789bb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xee0>
100789a74:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789a78:     	ldr	x1, [x8, #0xba0]
100789a7c:     	mov	x0, x20
100789a80:     	mov	x2, x24
100789a84:     	mov	x3, x27
100789a88:     	bl	0x10078abd0 <_MAKE_TUPLE3>
100789a8c:     	mov	x21, x0
100789a90:     	mov	x0, x20
100789a94:     	mov	x1, x26
100789a98:     	mov	x2, x21
100789a9c:     	mov	x3, x23
100789aa0:     	bl	0x10078a780 <_CALL_FUNCTION>
100789aa4:     	str	x0, [sp, #0x30]
100789aa8:     	ldr	x8, [x21]
100789aac:     	subs	x8, x8, #0x1
100789ab0:     	str	x8, [x21]
100789ab4:     	b.ne	0x100789ac8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xdf8>
100789ab8:     	ldr	x8, [x21, #0x8]
100789abc:     	ldr	x8, [x8, #0x30]
100789ac0:     	mov	x0, x21
100789ac4:     	blr	x8
100789ac8:     	ldr	x8, [sp, #0x30]
100789acc:     	cbz	x8, 0x100789bb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xee0>
100789ad0:     	ldr	x8, [sp, #0x30]
100789ad4:     	ldr	x9, [x8]
100789ad8:     	add	x9, x9, #0x1
100789adc:     	str	x9, [x8]
100789ae0:     	ldr	x8, [x27]
100789ae4:     	subs	x8, x8, #0x1
100789ae8:     	str	x8, [x27]
100789aec:     	b.eq	0x100789d04 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1034>
100789af0:     	ldr	x8, [sp, #0x30]
100789af4:     	ldr	x9, [x8]
100789af8:     	subs	x9, x9, #0x1
100789afc:     	str	x9, [x8]
100789b00:     	b.eq	0x100789d28 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1058>
100789b04:     	ldr	x8, [x25]
100789b08:     	subs	x8, x8, #0x1
100789b0c:     	str	x8, [x25]
100789b10:     	b.eq	0x100789d48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1078>
100789b14:     	ldr	x8, [x24]
100789b18:     	subs	x8, x8, #0x1
100789b1c:     	str	x8, [x24]
100789b20:     	b.eq	0x100789d68 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1098>
100789b24:     	ldr	x8, [x23]
100789b28:     	subs	x8, x8, #0x1
100789b2c:     	str	x8, [x23]
100789b30:     	b.eq	0x100789d88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x10b8>
100789b34:     	ldr	x8, [x26]
100789b38:     	subs	x8, x8, #0x1
100789b3c:     	str	x8, [x26]
100789b40:     	b.eq	0x100789da8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x10d8>
100789b44:     	ldr	x8, [x27]
100789b48:     	subs	x8, x8, #0x1
100789b4c:     	str	x8, [x27]
100789b50:     	b.eq	0x100789dc8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x10f8>
100789b54:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100789b58:     	ldr	x0, [x0, #0x388]
100789b5c:     	ldr	x8, [x0]
100789b60:     	cbz	x8, 0x100789de8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1118>
100789b64:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100789b68:     	ldr	x0, [x8, #0xa58]
100789b6c:     	ldr	x23, [x0, #0x20]
100789b70:     	ldrb	w8, [x23, #0xa]
100789b74:     	cbz	w8, 0x100789e08 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1138>
100789b78:     	ldr	w8, [x23, #0xc]
100789b7c:     	cbnz	w8, 0x100789b94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xec4>
100789b80:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100789b84:     	ldr	w8, [x9, #0x9dc]
100789b88:     	add	w10, w8, #0x1
100789b8c:     	str	w10, [x9, #0x9dc]
100789b90:     	str	w8, [x23, #0xc]
100789b94:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100789b98:     	ldr	w10, [x9, #0x9f0]
100789b9c:     	cmp	w8, w10
100789ba0:     	b.ne	0x100789bd0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xf00>
100789ba4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789ba8:     	ldr	x0, [x8, #0xb80]
100789bac:     	b	0x100789bf0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xf20>
100789bb0:     	ldr	q0, [x20, #0x60]
100789bb4:     	str	q0, [sp, #0x80]
100789bb8:     	ldr	x8, [x20, #0x70]
100789bbc:     	str	x8, [sp, #0x90]
100789bc0:     	stp	xzr, xzr, [x20, #0x68]
100789bc4:     	str	xzr, [x20, #0x60]
100789bc8:     	ldr	x28, [sp, #0x38]
100789bcc:     	b	0x100789368 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x698>
100789bd0:     	str	w8, [x9, #0x9f0]
100789bd4:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100789bd8:     	add	x21, x21, #0xb80
100789bdc:     	ldr	x1, [x21, #0xc0]
100789be0:     	ldr	x2, [x1, #0x18]
100789be4:     	mov	x0, x23
100789be8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100789bec:     	str	x0, [x21]
100789bf0:     	tbnz	x0, #0x3f, 0x100789f1c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x124c>
100789bf4:     	ldrb	w8, [x23, #0x9]
100789bf8:     	mov	w9, #0x1                ; =1
100789bfc:     	lsl	x8, x9, x8
100789c00:     	add	x8, x23, x8
100789c04:     	add	x21, x8, #0x20
100789c08:     	add	x8, x21, x0, lsl #4
100789c0c:     	ldr	x24, [x8, #0x8]
100789c10:     	cbz	x24, 0x100789ef0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1220>
100789c14:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789c18:     	ldr	x23, [x8, #0xc48]
100789c1c:     	mov	x0, x20
100789c20:     	mov	w1, #0x2                ; =2
100789c24:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100789c28:     	mov	x21, x0
100789c2c:     	ldr	x8, [x23]
100789c30:     	add	x8, x8, #0x1
100789c34:     	str	x8, [x23]
100789c38:     	str	x23, [x0, #0x18]
100789c3c:     	ldr	x8, [x19]
100789c40:     	add	x8, x8, #0x1
100789c44:     	str	x8, [x19]
100789c48:     	str	x19, [x0, #0x20]
100789c4c:     	mov	w8, #0x66               ; =102
100789c50:     	str	w8, [x22, #0x28]
100789c54:     	ldr	x8, [sp, #0x30]
100789c58:     	stp	x0, x8, [x29, #-0x80]
100789c5c:     	sub	x2, x29, #0x80
100789c60:     	mov	x0, x20
100789c64:     	mov	x1, x24
100789c68:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100789c6c:     	mov	x23, x0
100789c70:     	ldr	x8, [x21]
100789c74:     	subs	x8, x8, #0x1
100789c78:     	str	x8, [x21]
100789c7c:     	b.ne	0x100789c90 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xfc0>
100789c80:     	ldr	x8, [x21, #0x8]
100789c84:     	ldr	x8, [x8, #0x30]
100789c88:     	mov	x0, x21
100789c8c:     	blr	x8
100789c90:     	cbz	x23, 0x100789e1c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x114c>
100789c94:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789c98:     	ldr	x2, [x8, #0xc50]
100789c9c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100789ca0:     	ldr	x24, [x24, #0x3a0]
100789ca4:     	mov	x0, x20
100789ca8:     	mov	x1, x23
100789cac:     	mov	x3, x24
100789cb0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100789cb4:     	tbz	w0, #0x0, 0x100789e3c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x116c>
100789cb8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100789cbc:     	ldr	x0, [x8, #0xa58]
100789cc0:     	ldr	x25, [x0, #0x20]
100789cc4:     	ldrb	w8, [x25, #0xa]
100789cc8:     	cbz	w8, 0x100789f40 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1270>
100789ccc:     	ldr	w8, [x25, #0xc]
100789cd0:     	cbnz	w8, 0x100789ce8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1018>
100789cd4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100789cd8:     	ldr	w8, [x9, #0x9dc]
100789cdc:     	add	w10, w8, #0x1
100789ce0:     	str	w10, [x9, #0x9dc]
100789ce4:     	str	w8, [x25, #0xc]
100789ce8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100789cec:     	ldr	w10, [x9, #0x9f4]
100789cf0:     	cmp	w8, w10
100789cf4:     	b.ne	0x100789e5c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x118c>
100789cf8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789cfc:     	ldr	x0, [x8, #0xb88]
100789d00:     	b	0x100789e7c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x11ac>
100789d04:     	ldr	x8, [x27, #0x8]
100789d08:     	ldr	x8, [x8, #0x30]
100789d0c:     	mov	x0, x27
100789d10:     	blr	x8
100789d14:     	ldr	x8, [sp, #0x30]
100789d18:     	ldr	x9, [x8]
100789d1c:     	subs	x9, x9, #0x1
100789d20:     	str	x9, [x8]
100789d24:     	b.ne	0x100789b04 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe34>
100789d28:     	ldr	x0, [sp, #0x30]
100789d2c:     	ldr	x8, [x0, #0x8]
100789d30:     	ldr	x8, [x8, #0x30]
100789d34:     	blr	x8
100789d38:     	ldr	x8, [x25]
100789d3c:     	subs	x8, x8, #0x1
100789d40:     	str	x8, [x25]
100789d44:     	b.ne	0x100789b14 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe44>
100789d48:     	ldr	x8, [x25, #0x8]
100789d4c:     	ldr	x8, [x8, #0x30]
100789d50:     	mov	x0, x25
100789d54:     	blr	x8
100789d58:     	ldr	x8, [x24]
100789d5c:     	subs	x8, x8, #0x1
100789d60:     	str	x8, [x24]
100789d64:     	b.ne	0x100789b24 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe54>
100789d68:     	ldr	x8, [x24, #0x8]
100789d6c:     	ldr	x8, [x8, #0x30]
100789d70:     	mov	x0, x24
100789d74:     	blr	x8
100789d78:     	ldr	x8, [x23]
100789d7c:     	subs	x8, x8, #0x1
100789d80:     	str	x8, [x23]
100789d84:     	b.ne	0x100789b34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe64>
100789d88:     	ldr	x8, [x23, #0x8]
100789d8c:     	ldr	x8, [x8, #0x30]
100789d90:     	mov	x0, x23
100789d94:     	blr	x8
100789d98:     	ldr	x8, [x26]
100789d9c:     	subs	x8, x8, #0x1
100789da0:     	str	x8, [x26]
100789da4:     	b.ne	0x100789b44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe74>
100789da8:     	ldr	x8, [x26, #0x8]
100789dac:     	ldr	x8, [x8, #0x30]
100789db0:     	mov	x0, x26
100789db4:     	blr	x8
100789db8:     	ldr	x8, [x27]
100789dbc:     	subs	x8, x8, #0x1
100789dc0:     	str	x8, [x27]
100789dc4:     	b.ne	0x100789b54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe84>
100789dc8:     	ldr	x8, [x27, #0x8]
100789dcc:     	ldr	x8, [x8, #0x30]
100789dd0:     	mov	x0, x27
100789dd4:     	blr	x8
100789dd8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100789ddc:     	ldr	x0, [x0, #0x388]
100789de0:     	ldr	x8, [x0]
100789de4:     	cbnz	x8, 0x100789b64 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xe94>
100789de8:     	ldr	x8, [x0, #0x8]
100789dec:     	ldr	x8, [x8, #0x30]
100789df0:     	blr	x8
100789df4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100789df8:     	ldr	x0, [x8, #0xa58]
100789dfc:     	ldr	x23, [x0, #0x20]
100789e00:     	ldrb	w8, [x23, #0xa]
100789e04:     	cbnz	w8, 0x100789b78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xea8>
100789e08:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789e0c:     	ldr	x1, [x8, #0xc40]
100789e10:     	bl	0x1007889c0 <_GET_STRING_DICT_VALUE>
100789e14:     	mov	x24, x0
100789e18:     	b	0x100789f18 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1248>
100789e1c:     	ldr	q0, [x20, #0x60]
100789e20:     	str	q0, [sp, #0x80]
100789e24:     	ldr	x8, [x20, #0x70]
100789e28:     	str	x8, [sp, #0x90]
100789e2c:     	stp	xzr, xzr, [x20, #0x68]
100789e30:     	str	xzr, [x20, #0x60]
100789e34:     	mov	w1, #0x66               ; =102
100789e38:     	b	0x10078a144 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1474>
100789e3c:     	ldr	q0, [x20, #0x60]
100789e40:     	str	q0, [sp, #0x80]
100789e44:     	ldr	x8, [x20, #0x70]
100789e48:     	str	x8, [sp, #0x90]
100789e4c:     	stp	xzr, xzr, [x20, #0x68]
100789e50:     	str	xzr, [x20, #0x60]
100789e54:     	mov	w1, #0x67               ; =103
100789e58:     	b	0x10078a144 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1474>
100789e5c:     	str	w8, [x9, #0x9f4]
100789e60:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100789e64:     	add	x21, x21, #0xb88
100789e68:     	ldr	x1, [x21, #0xd0]
100789e6c:     	ldr	x2, [x1, #0x18]
100789e70:     	mov	x0, x25
100789e74:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100789e78:     	str	x0, [x21]
100789e7c:     	tbnz	x0, #0x3f, 0x100789f54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1284>
100789e80:     	ldrb	w8, [x25, #0x9]
100789e84:     	mov	w9, #0x1                ; =1
100789e88:     	lsl	x8, x9, x8
100789e8c:     	add	x8, x25, x8
100789e90:     	add	x21, x8, #0x20
100789e94:     	add	x8, x21, x0, lsl #4
100789e98:     	ldr	x1, [x8, #0x8]
100789e9c:     	cbnz	x1, 0x100789f74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x12a4>
100789ea0:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
100789ea4:     	add	x26, x26, #0xb88
100789ea8:     	ldr	x1, [x26, #0xd0]
100789eac:     	ldr	x2, [x1, #0x18]
100789eb0:     	mov	x0, x25
100789eb4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100789eb8:     	str	x0, [x26]
100789ebc:     	tbnz	x0, #0x3f, 0x100789f54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1284>
100789ec0:     	add	x8, x21, x0, lsl #4
100789ec4:     	ldr	x1, [x8, #0x8]
100789ec8:     	b	0x100789f50 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1280>
100789ecc:     	ldr	x2, [x28, #0xc10]
100789ed0:     	add	x1, sp, #0x80
100789ed4:     	mov	x0, x20
100789ed8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100789edc:     	mov	w1, #0x31               ; =49
100789ee0:     	ldr	x21, [sp, #0x90]
100789ee4:     	ldp	x0, x28, [sp, #0x30]
100789ee8:     	cbnz	x21, 0x100789674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x9a4>
100789eec:     	b	0x100789724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xa54>
100789ef0:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
100789ef4:     	add	x24, x24, #0xb80
100789ef8:     	ldr	x1, [x24, #0xc0]
100789efc:     	ldr	x2, [x1, #0x18]
100789f00:     	mov	x0, x23
100789f04:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100789f08:     	str	x0, [x24]
100789f0c:     	tbnz	x0, #0x3f, 0x100789f1c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x124c>
100789f10:     	add	x8, x21, x0, lsl #4
100789f14:     	ldr	x24, [x8, #0x8]
100789f18:     	cbnz	x24, 0x100789c14 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xf44>
100789f1c:     	add	x1, sp, #0x80
100789f20:     	sub	x2, x29, #0x80
100789f24:     	mov	x0, x20
100789f28:     	bl	0x10249c12c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server.cold.1>
100789f2c:     	tbz	w0, #0x0, 0x100789f38 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1268>
100789f30:     	mov	x23, #0x0               ; =0
100789f34:     	b	0x100789e34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1164>
100789f38:     	ldur	x24, [x29, #-0x80]
100789f3c:     	b	0x100789c14 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0xf44>
100789f40:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789f44:     	ldr	x1, [x8, #0xc58]
100789f48:     	bl	0x1007889c0 <_GET_STRING_DICT_VALUE>
100789f4c:     	mov	x1, x0
100789f50:     	cbnz	x1, 0x100789f74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x12a4>
100789f54:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100789f58:     	add	x8, x8, #0x390
100789f5c:     	ldr	x0, [x8]
100789f60:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
100789f64:     	ldr	x1, [x21, #0xc58]
100789f68:     	bl	0x1007889c0 <_GET_STRING_DICT_VALUE>
100789f6c:     	mov	x1, x0
100789f70:     	cbz	x0, 0x10078a418 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1748>
100789f74:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789f78:     	ldr	x2, [x8, #0xc60]
100789f7c:     	mov	x0, x20
100789f80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100789f84:     	cbz	x0, 0x10078a128 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1458>
100789f88:     	mov	x25, x0
100789f8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789f90:     	ldr	x2, [x8, #0xc68]
100789f94:     	mov	x0, x20
100789f98:     	mov	x1, x23
100789f9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100789fa0:     	cbz	x0, 0x10078a004 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1334>
100789fa4:     	mov	x26, x0
100789fa8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100789fac:     	add	x8, x8, #0xc70
100789fb0:     	ldr	x9, [x8]
100789fb4:     	mov	w10, #0x68              ; =104
100789fb8:     	str	w10, [x22, #0x28]
100789fbc:     	stp	x0, x9, [x29, #-0x80]
100789fc0:     	stur	x24, [x29, #-0x70]
100789fc4:     	ldr	x3, [x8, #0x8]
100789fc8:     	sub	x2, x29, #0x80
100789fcc:     	mov	x0, x20
100789fd0:     	mov	x1, x25
100789fd4:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100789fd8:     	mov	x24, x0
100789fdc:     	ldr	x8, [x25]
100789fe0:     	subs	x8, x8, #0x1
100789fe4:     	str	x8, [x25]
100789fe8:     	b.eq	0x10078a040 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1370>
100789fec:     	ldr	x8, [x26]
100789ff0:     	subs	x8, x8, #0x1
100789ff4:     	str	x8, [x26]
100789ff8:     	b.eq	0x10078a060 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1390>
100789ffc:     	cbnz	x24, 0x10078a074 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x13a4>
10078a000:     	b	0x10078a128 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1458>
10078a004:     	ldr	q0, [x20, #0x60]
10078a008:     	str	q0, [sp, #0x80]
10078a00c:     	ldr	x8, [x20, #0x70]
10078a010:     	str	x8, [sp, #0x90]
10078a014:     	stp	xzr, xzr, [x20, #0x68]
10078a018:     	str	xzr, [x20, #0x60]
10078a01c:     	ldr	x8, [x25]
10078a020:     	subs	x8, x8, #0x1
10078a024:     	str	x8, [x25]
10078a028:     	b.ne	0x10078a140 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1470>
10078a02c:     	ldr	x8, [x25, #0x8]
10078a030:     	ldr	x8, [x8, #0x30]
10078a034:     	mov	x0, x25
10078a038:     	blr	x8
10078a03c:     	b	0x10078a140 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1470>
10078a040:     	ldr	x8, [x25, #0x8]
10078a044:     	ldr	x8, [x8, #0x30]
10078a048:     	mov	x0, x25
10078a04c:     	blr	x8
10078a050:     	ldr	x8, [x26]
10078a054:     	subs	x8, x8, #0x1
10078a058:     	str	x8, [x26]
10078a05c:     	b.ne	0x100789ffc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x132c>
10078a060:     	ldr	x8, [x26, #0x8]
10078a064:     	ldr	x8, [x8, #0x30]
10078a068:     	mov	x0, x26
10078a06c:     	blr	x8
10078a070:     	cbz	x24, 0x10078a128 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1458>
10078a074:     	mov	w8, #0x68               ; =104
10078a078:     	str	w8, [x22, #0x28]
10078a07c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078a080:     	ldr	x2, [x8, #0xc80]
10078a084:     	mov	x0, x20
10078a088:     	mov	x1, x24
10078a08c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10078a090:     	mov	x21, x0
10078a094:     	ldr	x8, [x24]
10078a098:     	subs	x8, x8, #0x1
10078a09c:     	str	x8, [x24]
10078a0a0:     	b.ne	0x10078a0b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x13e4>
10078a0a4:     	ldr	x8, [x24, #0x8]
10078a0a8:     	ldr	x8, [x8, #0x30]
10078a0ac:     	mov	x0, x24
10078a0b0:     	blr	x8
10078a0b4:     	cbz	x21, 0x10078a128 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1458>
10078a0b8:     	ldr	x8, [x21]
10078a0bc:     	subs	x8, x8, #0x1
10078a0c0:     	str	x8, [x21]
10078a0c4:     	b.ne	0x10078a0d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1408>
10078a0c8:     	ldr	x8, [x21, #0x8]
10078a0cc:     	ldr	x8, [x8, #0x30]
10078a0d0:     	mov	x0, x21
10078a0d4:     	blr	x8
10078a0d8:     	ldr	x0, [x20, #0x38]
10078a0dc:     	bl	0x100788be4 <_popFrameStack>
10078a0e0:     	ldr	x8, [x23]
10078a0e4:     	add	x8, x8, #0x1
10078a0e8:     	str	x8, [x23]
10078a0ec:     	ldr	x9, [sp, #0x38]
10078a0f0:     	ldr	x8, [x9]
10078a0f4:     	subs	x8, x8, #0x1
10078a0f8:     	str	x8, [x9]
10078a0fc:     	b.eq	0x10078a3c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x16f0>
10078a100:     	ldr	x8, [sp, #0x30]
10078a104:     	ldr	x9, [x8]
10078a108:     	subs	x9, x9, #0x1
10078a10c:     	str	x9, [x8]
10078a110:     	b.eq	0x10078a3e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1714>
10078a114:     	ldr	x8, [x23]
10078a118:     	subs	x8, x8, #0x1
10078a11c:     	str	x8, [x23]
10078a120:     	b.ne	0x10078a340 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1670>
10078a124:     	b	0x10078a404 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1734>
10078a128:     	ldr	q0, [x20, #0x60]
10078a12c:     	str	q0, [sp, #0x80]
10078a130:     	ldr	x8, [x20, #0x70]
10078a134:     	str	x8, [sp, #0x90]
10078a138:     	stp	xzr, xzr, [x20, #0x68]
10078a13c:     	str	xzr, [x20, #0x60]
10078a140:     	mov	w1, #0x68               ; =104
10078a144:     	ldp	x24, x28, [sp, #0x30]
10078a148:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10078a14c:     	ldr	x21, [sp, #0x90]
10078a150:     	cbnz	x21, 0x1007892d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x600>
10078a154:     	mov	x0, x22
10078a158:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078a15c:     	ldr	x8, [sp, #0x90]
10078a160:     	cbz	x8, 0x10078a18c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x14bc>
10078a164:     	ldr	x9, [x8]
10078a168:     	subs	x9, x9, #0x1
10078a16c:     	str	x9, [x8]
10078a170:     	b.ne	0x10078a18c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x14bc>
10078a174:     	ldr	x9, [x8, #0x8]
10078a178:     	ldr	x9, [x9, #0x30]
10078a17c:     	mov	x21, x0
10078a180:     	mov	x0, x8
10078a184:     	blr	x9
10078a188:     	mov	x0, x21
10078a18c:     	str	x0, [sp, #0x90]
10078a190:     	stp	x24, x23, [sp, #0x10]
10078a194:     	stp	x28, x19, [sp]
10078a198:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10078a19c:     	add	x1, x1, #0x377
10078a1a0:     	mov	x0, x22
10078a1a4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078a1a8:     	ldr	x0, [x25, #0xb30]
10078a1ac:     	cmp	x22, x0
10078a1b0:     	b.ne	0x10078a1d4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1504>
10078a1b4:     	ldr	x8, [x0]
10078a1b8:     	subs	x8, x8, #0x1
10078a1bc:     	str	x8, [x0]
10078a1c0:     	b.ne	0x10078a1d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1500>
10078a1c4:     	ldr	x8, [x0, #0x8]
10078a1c8:     	ldr	x8, [x8, #0x30]
10078a1cc:     	blr	x8
10078a1d0:     	str	xzr, [x25, #0xb30]
10078a1d4:     	ldr	x8, [x20, #0x38]
10078a1d8:     	ldr	x9, [x8, #0x8]
10078a1dc:     	ldp	x21, x9, [x9, #0x28]
10078a1e0:     	str	x9, [x8, #0x8]
10078a1e4:     	mov	w8, #-0x1               ; =-1
10078a1e8:     	str	w8, [x21, #0x40]
10078a1ec:     	ldr	x0, [x21, #0x10]
10078a1f0:     	cbz	x0, 0x10078a208 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1538>
10078a1f4:     	str	xzr, [x21, #0x10]
10078a1f8:     	ldr	x8, [x0]
10078a1fc:     	subs	x8, x8, #0x1
10078a200:     	str	x8, [x0]
10078a204:     	b.eq	0x10078a39c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x16cc>
10078a208:     	ldr	x8, [x21]
10078a20c:     	subs	x8, x8, #0x1
10078a210:     	str	x8, [x21]
10078a214:     	b.ne	0x10078a228 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1558>
10078a218:     	ldr	x8, [x21, #0x8]
10078a21c:     	ldr	x8, [x8, #0x30]
10078a220:     	mov	x0, x21
10078a224:     	blr	x8
10078a228:     	str	xzr, [x21, #0x88]
10078a22c:     	ldr	q0, [sp, #0x80]
10078a230:     	str	q0, [sp, #0x40]
10078a234:     	ldr	x8, [sp, #0x90]
10078a238:     	str	x8, [sp, #0x50]
10078a23c:     	stp	xzr, xzr, [sp, #0x80]
10078a240:     	str	xzr, [sp, #0x90]
10078a244:     	ldr	x8, [x28]
10078a248:     	subs	x8, x8, #0x1
10078a24c:     	str	x8, [x28]
10078a250:     	b.ne	0x10078a264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1594>
10078a254:     	ldr	x8, [x28, #0x8]
10078a258:     	ldr	x8, [x8, #0x30]
10078a25c:     	mov	x0, x28
10078a260:     	blr	x8
10078a264:     	cbz	x24, 0x10078a288 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x15b8>
10078a268:     	ldr	x8, [x24]
10078a26c:     	subs	x8, x8, #0x1
10078a270:     	str	x8, [x24]
10078a274:     	b.ne	0x10078a288 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x15b8>
10078a278:     	ldr	x8, [x24, #0x8]
10078a27c:     	ldr	x8, [x8, #0x30]
10078a280:     	mov	x0, x24
10078a284:     	blr	x8
10078a288:     	cbz	x23, 0x10078a2ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x15dc>
10078a28c:     	ldr	x8, [x23]
10078a290:     	subs	x8, x8, #0x1
10078a294:     	str	x8, [x23]
10078a298:     	b.ne	0x10078a2ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x15dc>
10078a29c:     	ldr	x8, [x23, #0x8]
10078a2a0:     	ldr	x8, [x8, #0x30]
10078a2a4:     	mov	x0, x23
10078a2a8:     	blr	x8
10078a2ac:     	ldr	q0, [sp, #0x40]
10078a2b0:     	str	q0, [sp, #0x80]
10078a2b4:     	ldr	x8, [sp, #0x50]
10078a2b8:     	str	x8, [sp, #0x90]
10078a2bc:     	ldr	x8, [x19]
10078a2c0:     	subs	x8, x8, #0x1
10078a2c4:     	str	x8, [x19]
10078a2c8:     	b.ne	0x10078a2dc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x160c>
10078a2cc:     	ldr	x8, [x19, #0x8]
10078a2d0:     	ldr	x8, [x8, #0x30]
10078a2d4:     	mov	x0, x19
10078a2d8:     	blr	x8
10078a2dc:     	ldr	x8, [sp, #0x90]
10078a2e0:     	ldp	x0, x21, [x20, #0x60]
10078a2e4:     	ldr	x19, [x20, #0x70]
10078a2e8:     	ldr	q0, [sp, #0x80]
10078a2ec:     	str	q0, [x20, #0x60]
10078a2f0:     	str	x8, [x20, #0x70]
10078a2f4:     	cbz	x0, 0x10078a314 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1644>
10078a2f8:     	ldr	x8, [x0]
10078a2fc:     	subs	x8, x8, #0x1
10078a300:     	str	x8, [x0]
10078a304:     	b.ne	0x10078a314 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1644>
10078a308:     	ldr	x8, [x0, #0x8]
10078a30c:     	ldr	x8, [x8, #0x30]
10078a310:     	blr	x8
10078a314:     	cbz	x21, 0x10078a338 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1668>
10078a318:     	ldr	x8, [x21]
10078a31c:     	subs	x8, x8, #0x1
10078a320:     	str	x8, [x21]
10078a324:     	b.ne	0x10078a338 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1668>
10078a328:     	ldr	x8, [x21, #0x8]
10078a32c:     	ldr	x8, [x8, #0x30]
10078a330:     	mov	x0, x21
10078a334:     	blr	x8
10078a338:     	mov	x23, #0x0               ; =0
10078a33c:     	cbz	x19, 0x10078a360 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1690>
10078a340:     	ldr	x8, [x19]
10078a344:     	subs	x8, x8, #0x1
10078a348:     	str	x8, [x19]
10078a34c:     	b.ne	0x10078a360 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1690>
10078a350:     	ldr	x8, [x19, #0x8]
10078a354:     	ldr	x8, [x8, #0x30]
10078a358:     	mov	x0, x19
10078a35c:     	blr	x8
10078a360:     	ldur	x8, [x29, #-0x60]
10078a364:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078a368:     	ldr	x9, [x9, #0x10]
10078a36c:     	ldr	x9, [x9]
10078a370:     	cmp	x9, x8
10078a374:     	b.ne	0x10078a3bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x16ec>
10078a378:     	mov	x0, x23
10078a37c:     	ldp	x29, x30, [sp, #0x120]
10078a380:     	ldp	x20, x19, [sp, #0x110]
10078a384:     	ldp	x22, x21, [sp, #0x100]
10078a388:     	ldp	x24, x23, [sp, #0xf0]
10078a38c:     	ldp	x26, x25, [sp, #0xe0]
10078a390:     	ldp	x28, x27, [sp, #0xd0]
10078a394:     	add	sp, sp, #0x130
10078a398:     	ret
10078a39c:     	ldr	x8, [x0, #0x8]
10078a3a0:     	ldr	x8, [x8, #0x30]
10078a3a4:     	blr	x8
10078a3a8:     	ldr	x8, [x21]
10078a3ac:     	subs	x8, x8, #0x1
10078a3b0:     	str	x8, [x21]
10078a3b4:     	b.ne	0x10078a228 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1558>
10078a3b8:     	b	0x10078a218 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1548>
10078a3bc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10078a3c0:     	ldr	x0, [sp, #0x38]
10078a3c4:     	ldr	x8, [x0, #0x8]
10078a3c8:     	ldr	x8, [x8, #0x30]
10078a3cc:     	blr	x8
10078a3d0:     	ldr	x8, [sp, #0x30]
10078a3d4:     	ldr	x9, [x8]
10078a3d8:     	subs	x9, x9, #0x1
10078a3dc:     	str	x9, [x8]
10078a3e0:     	b.ne	0x10078a114 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1444>
10078a3e4:     	ldr	x0, [sp, #0x30]
10078a3e8:     	ldr	x8, [x0, #0x8]
10078a3ec:     	ldr	x8, [x8, #0x30]
10078a3f0:     	blr	x8
10078a3f4:     	ldr	x8, [x23]
10078a3f8:     	subs	x8, x8, #0x1
10078a3fc:     	str	x8, [x23]
10078a400:     	b.ne	0x10078a340 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1670>
10078a404:     	ldr	x8, [x23, #0x8]
10078a408:     	ldr	x8, [x8, #0x30]
10078a40c:     	mov	x0, x23
10078a410:     	blr	x8
10078a414:     	b	0x10078a340 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1670>
10078a418:     	ldr	x2, [x21, #0xc58]
10078a41c:     	add	x1, sp, #0x80
10078a420:     	mov	x0, x20
10078a424:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078a428:     	b	0x10078a140 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server+0x1470>

000000010078acfc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply>:
10078acfc:     	sub	sp, sp, #0x110
10078ad00:     	stp	x28, x27, [sp, #0xb0]
10078ad04:     	stp	x26, x25, [sp, #0xc0]
10078ad08:     	stp	x24, x23, [sp, #0xd0]
10078ad0c:     	stp	x22, x21, [sp, #0xe0]
10078ad10:     	stp	x20, x19, [sp, #0xf0]
10078ad14:     	stp	x29, x30, [sp, #0x100]
10078ad18:     	add	x29, sp, #0x100
10078ad1c:     	mov	x21, x0
10078ad20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ad24:     	ldr	x8, [x8, #0x10]
10078ad28:     	ldr	x8, [x8]
10078ad2c:     	stur	x8, [x29, #-0x60]
10078ad30:     	ldp	x22, x20, [x2]
10078ad34:     	ldr	x19, [x2, #0x10]
10078ad38:     	stp	xzr, xzr, [sp, #0x60]
10078ad3c:     	str	xzr, [sp, #0x70]
10078ad40:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078ad44:     	ldr	x23, [x26, #0xb40]
10078ad48:     	cbz	x23, 0x10078ad88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8c>
10078ad4c:     	ldr	x8, [x23]
10078ad50:     	cmp	x8, #0x2
10078ad54:     	b.lt	0x10078ad64 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x68>
10078ad58:     	sub	x8, x8, #0x1
10078ad5c:     	str	x8, [x23]
10078ad60:     	b	0x10078ad88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8c>
10078ad64:     	ldr	x9, [x23, #0x10]
10078ad68:     	cbz	x9, 0x10078adb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb4>
10078ad6c:     	subs	x8, x8, #0x1
10078ad70:     	str	x8, [x23]
10078ad74:     	b.ne	0x10078ad88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8c>
10078ad78:     	ldr	x8, [x23, #0x8]
10078ad7c:     	ldr	x8, [x8, #0x30]
10078ad80:     	mov	x0, x23
10078ad84:     	blr	x8
10078ad88:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
10078ad8c:     	add	x24, x24, #0xb18
10078ad90:     	ldr	x1, [x24]
10078ad94:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078ad98:     	ldr	x2, [x8, #0xa50]
10078ad9c:     	mov	x0, x21
10078ada0:     	mov	w3, #0x20               ; =32
10078ada4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10078ada8:     	mov	x23, x0
10078adac:     	str	x0, [x24, #0x28]
10078adb0:     	ldr	x9, [x21, #0x38]
10078adb4:     	add	x10, x23, #0x58
10078adb8:     	ldr	x8, [x9, #0x8]
10078adbc:     	str	x8, [x23, #0x88]
10078adc0:     	str	x10, [x9, #0x8]
10078adc4:     	cbz	x8, 0x10078ae10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x114>
10078adc8:     	ldrb	w9, [x8, #0x45]
10078adcc:     	cmp	w9, #0x1
10078add0:     	b.eq	0x10078adf0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xf4>
10078add4:     	ldr	x9, [x8, #0x38]
10078add8:     	ldr	x10, [x8, #0x20]
10078addc:     	ldrsw	x11, [x10, #0xa8]
10078ade0:     	add	x10, x10, x11, lsl #1
10078ade4:     	add	x10, x10, #0xb8
10078ade8:     	cmp	x9, x10
10078adec:     	b.lo	0x10078ae10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x114>
10078adf0:     	ldr	x9, [x23, #0x80]
10078adf4:     	cbz	x9, 0x10078ae10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x114>
10078adf8:     	ldr	x8, [x8, #0x28]
10078adfc:     	str	x8, [x9, #0x10]
10078ae00:     	cbz	x8, 0x10078ae10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x114>
10078ae04:     	ldr	x9, [x8]
10078ae08:     	add	x9, x9, #0x1
10078ae0c:     	str	x9, [x8]
10078ae10:     	str	wzr, [x23, #0x40]
10078ae14:     	ldr	x8, [x23]
10078ae18:     	add	x8, x8, #0x1
10078ae1c:     	str	x8, [x23]
10078ae20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ae24:     	ldr	x8, [x8, #0x388]
10078ae28:     	cmp	x19, x8
10078ae2c:     	b.eq	0x10078ae9c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x1a0>
10078ae30:     	bl	0x10078b954 <_module_var_accessor_backend$services$canvas_mcp_http$json>
10078ae34:     	cbz	x0, 0x10078b68c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x990>
10078ae38:     	mov	x1, x0
10078ae3c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ae40:     	ldr	x2, [x8, #0xc90]
10078ae44:     	mov	x0, x21
10078ae48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078ae4c:     	cbz	x0, 0x10078af44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x248>
10078ae50:     	mov	x25, x0
10078ae54:     	mov	w8, #0x11               ; =17
10078ae58:     	str	w8, [x23, #0x28]
10078ae5c:     	str	x19, [sp, #0x80]
10078ae60:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ae64:     	add	x8, x8, #0xc98
10078ae68:     	ldp	x9, x4, [x8]
10078ae6c:     	add	x2, sp, #0x80
10078ae70:     	add	x3, x9, #0x18
10078ae74:     	mov	x0, x21
10078ae78:     	mov	x1, x25
10078ae7c:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10078ae80:     	mov	x24, x0
10078ae84:     	ldr	x8, [x25]
10078ae88:     	subs	x8, x8, #0x1
10078ae8c:     	str	x8, [x25]
10078ae90:     	b.eq	0x10078aeb8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x1bc>
10078ae94:     	cbnz	x24, 0x10078aecc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x1d0>
10078ae98:     	b	0x10078af48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x24c>
10078ae9c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078aea0:     	add	x8, x8, #0xf78
10078aea4:     	ldr	x24, [x8, #0x50]
10078aea8:     	ldr	x8, [x24]
10078aeac:     	add	x8, x8, #0x1
10078aeb0:     	str	x8, [x24]
10078aeb4:     	b	0x10078af84 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x288>
10078aeb8:     	ldr	x8, [x25, #0x8]
10078aebc:     	ldr	x8, [x8, #0x30]
10078aec0:     	mov	x0, x25
10078aec4:     	blr	x8
10078aec8:     	cbz	x24, 0x10078af48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x24c>
10078aecc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078aed0:     	ldr	x2, [x8, #0xca8]
10078aed4:     	mov	x0, x21
10078aed8:     	mov	x1, x24
10078aedc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078aee0:     	mov	x25, x0
10078aee4:     	ldr	x8, [x24]
10078aee8:     	subs	x8, x8, #0x1
10078aeec:     	str	x8, [x24]
10078aef0:     	b.eq	0x10078af30 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x234>
10078aef4:     	cbz	x25, 0x10078af44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x248>
10078aef8:     	mov	w8, #0x11               ; =17
10078aefc:     	str	w8, [x23, #0x28]
10078af00:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078af04:     	ldr	x2, [x8, #0xcb0]
10078af08:     	mov	x0, x21
10078af0c:     	mov	x1, x25
10078af10:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078af14:     	mov	x24, x0
10078af18:     	ldr	x8, [x25]
10078af1c:     	subs	x8, x8, #0x1
10078af20:     	str	x8, [x25]
10078af24:     	b.eq	0x10078af70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x274>
10078af28:     	cbnz	x24, 0x10078af84 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x288>
10078af2c:     	b	0x10078af48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x24c>
10078af30:     	ldr	x8, [x24, #0x8]
10078af34:     	ldr	x8, [x8, #0x30]
10078af38:     	mov	x0, x24
10078af3c:     	blr	x8
10078af40:     	cbnz	x25, 0x10078aef8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x1fc>
10078af44:     	mov	x24, #0x0               ; =0
10078af48:     	ldr	q0, [x21, #0x60]
10078af4c:     	str	q0, [sp, #0x60]
10078af50:     	ldr	x8, [x21, #0x70]
10078af54:     	str	x8, [sp, #0x70]
10078af58:     	stp	xzr, xzr, [x21, #0x68]
10078af5c:     	str	xzr, [x21, #0x60]
10078af60:     	mov	w1, #0x11               ; =17
10078af64:     	mov	x25, x8
10078af68:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078af6c:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078af70:     	ldr	x8, [x25, #0x8]
10078af74:     	ldr	x8, [x8, #0x30]
10078af78:     	mov	x0, x25
10078af7c:     	blr	x8
10078af80:     	cbz	x24, 0x10078af48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x24c>
10078af84:     	mov	w8, #0x12               ; =18
10078af88:     	str	w8, [x23, #0x28]
10078af8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078af90:     	ldr	x2, [x8, #0xcb8]
10078af94:     	mov	x0, x21
10078af98:     	mov	x1, x22
10078af9c:     	mov	x3, x20
10078afa0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078afa4:     	cbz	x0, 0x10078b2e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x5ec>
10078afa8:     	ldr	x8, [x0]
10078afac:     	subs	x8, x8, #0x1
10078afb0:     	str	x8, [x0]
10078afb4:     	b.ne	0x10078afc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x2c8>
10078afb8:     	ldr	x8, [x0, #0x8]
10078afbc:     	ldr	x8, [x8, #0x30]
10078afc0:     	blr	x8
10078afc4:     	mov	w8, #0x13               ; =19
10078afc8:     	str	w8, [x23, #0x28]
10078afcc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078afd0:     	add	x8, x8, #0xcc0
10078afd4:     	ldp	x2, x8, [x8]
10078afd8:     	add	x3, x8, #0x18
10078afdc:     	mov	x0, x21
10078afe0:     	mov	x1, x22
10078afe4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078afe8:     	cbz	x0, 0x10078b310 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x614>
10078afec:     	ldr	x8, [x0]
10078aff0:     	subs	x8, x8, #0x1
10078aff4:     	str	x8, [x0]
10078aff8:     	b.eq	0x10078b338 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x63c>
10078affc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b000:     	ldr	x2, [x8, #0xcc0]
10078b004:     	mov	x0, x21
10078b008:     	mov	x1, x22
10078b00c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078b010:     	cbz	x0, 0x10078b35c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x660>
10078b014:     	mov	x25, x0
10078b018:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b01c:     	ldr	x28, [x8, #0xcd0]
10078b020:     	mov	x0, x21
10078b024:     	mov	x1, x24
10078b028:     	bl	0x10256fa2c <_BUILTIN_LEN>
10078b02c:     	cbz	x0, 0x10078b384 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x688>
10078b030:     	mov	x27, x0
10078b034:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10078b038:     	mov	x26, x0
10078b03c:     	ldr	x8, [x27]
10078b040:     	subs	x8, x8, #0x1
10078b044:     	str	x8, [x27]
10078b048:     	b.ne	0x10078b05c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x360>
10078b04c:     	ldr	x8, [x27, #0x8]
10078b050:     	ldr	x8, [x8, #0x30]
10078b054:     	mov	x0, x27
10078b058:     	blr	x8
10078b05c:     	cbz	x26, 0x10078b3bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x6c0>
10078b060:     	mov	w8, #0x14               ; =20
10078b064:     	str	w8, [x23, #0x28]
10078b068:     	stp	x28, x26, [sp, #0x80]
10078b06c:     	add	x2, sp, #0x80
10078b070:     	mov	x0, x21
10078b074:     	mov	x1, x25
10078b078:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078b07c:     	mov	x27, x0
10078b080:     	ldr	x8, [x25]
10078b084:     	subs	x8, x8, #0x1
10078b088:     	str	x8, [x25]
10078b08c:     	b.eq	0x10078b3f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x6fc>
10078b090:     	ldr	x8, [x26]
10078b094:     	subs	x8, x8, #0x1
10078b098:     	str	x8, [x26]
10078b09c:     	b.eq	0x10078b418 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x71c>
10078b0a0:     	cbz	x27, 0x10078b42c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x730>
10078b0a4:     	ldr	x8, [x27]
10078b0a8:     	subs	x8, x8, #0x1
10078b0ac:     	str	x8, [x27]
10078b0b0:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078b0b4:     	b.ne	0x10078b0c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x3cc>
10078b0b8:     	ldr	x8, [x27, #0x8]
10078b0bc:     	ldr	x8, [x8, #0x30]
10078b0c0:     	mov	x0, x27
10078b0c4:     	blr	x8
10078b0c8:     	mov	w8, #0x15               ; =21
10078b0cc:     	str	w8, [x23, #0x28]
10078b0d0:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10078b0d4:     	add	x25, x25, #0xcc0
10078b0d8:     	ldr	x2, [x25]
10078b0dc:     	ldr	x8, [x25, #0x18]
10078b0e0:     	add	x3, x8, #0x18
10078b0e4:     	mov	x0, x21
10078b0e8:     	mov	x1, x22
10078b0ec:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078b0f0:     	cbz	x0, 0x10078b478 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x77c>
10078b0f4:     	ldr	x8, [x0]
10078b0f8:     	subs	x8, x8, #0x1
10078b0fc:     	str	x8, [x0]
10078b100:     	b.ne	0x10078b110 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x414>
10078b104:     	ldr	x8, [x0, #0x8]
10078b108:     	ldr	x8, [x8, #0x30]
10078b10c:     	blr	x8
10078b110:     	mov	w8, #0x16               ; =22
10078b114:     	str	w8, [x23, #0x28]
10078b118:     	ldr	x2, [x25]
10078b11c:     	ldr	x8, [x25, #0x20]
10078b120:     	add	x3, x8, #0x18
10078b124:     	mov	x0, x21
10078b128:     	mov	x1, x22
10078b12c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078b130:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078b134:     	ldr	x27, [x27, #0x388]
10078b138:     	cbz	x0, 0x10078b4a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x7a4>
10078b13c:     	ldr	x8, [x0]
10078b140:     	subs	x8, x8, #0x1
10078b144:     	str	x8, [x0]
10078b148:     	b.ne	0x10078b158 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x45c>
10078b14c:     	ldr	x8, [x0, #0x8]
10078b150:     	ldr	x8, [x8, #0x30]
10078b154:     	blr	x8
10078b158:     	mov	w8, #0x17               ; =23
10078b15c:     	str	w8, [x23, #0x28]
10078b160:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b164:     	ldr	x2, [x8, #0xce8]
10078b168:     	mov	x0, x21
10078b16c:     	mov	x1, x22
10078b170:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10078b174:     	cbz	x0, 0x10078b4c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x7cc>
10078b178:     	ldr	x8, [x0]
10078b17c:     	subs	x8, x8, #0x1
10078b180:     	str	x8, [x0]
10078b184:     	b.ne	0x10078b194 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x498>
10078b188:     	ldr	x8, [x0, #0x8]
10078b18c:     	ldr	x8, [x8, #0x30]
10078b190:     	blr	x8
10078b194:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b198:     	ldr	x2, [x8, #0xcf0]
10078b19c:     	mov	x0, x21
10078b1a0:     	mov	x1, x22
10078b1a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078b1a8:     	cbz	x0, 0x10078b1fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x500>
10078b1ac:     	mov	x25, x0
10078b1b0:     	mov	w8, #0x19               ; =25
10078b1b4:     	str	w8, [x23, #0x28]
10078b1b8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b1bc:     	ldr	x2, [x8, #0xcf8]
10078b1c0:     	mov	x0, x21
10078b1c4:     	mov	x1, x25
10078b1c8:     	mov	x3, x24
10078b1cc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078b1d0:     	ldr	x8, [x25]
10078b1d4:     	subs	x8, x8, #0x1
10078b1d8:     	str	x8, [x25]
10078b1dc:     	b.ne	0x10078b1f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x4fc>
10078b1e0:     	ldr	x8, [x25, #0x8]
10078b1e4:     	ldr	x8, [x8, #0x30]
10078b1e8:     	mov	x26, x0
10078b1ec:     	mov	x0, x25
10078b1f0:     	blr	x8
10078b1f4:     	mov	x0, x26
10078b1f8:     	cbnz	x0, 0x10078b5c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8cc>
10078b1fc:     	mov	x26, x21
10078b200:     	ldr	q0, [x26, #0x60]!
10078b204:     	str	q0, [sp, #0x60]
10078b208:     	ldr	x8, [x26, #0x10]
10078b20c:     	stp	xzr, xzr, [x26]
10078b210:     	str	xzr, [x26, #0x10]
10078b214:     	str	x8, [sp, #0x90]
10078b218:     	ldr	q0, [sp, #0x60]
10078b21c:     	str	q0, [sp, #0x80]
10078b220:     	stp	xzr, xzr, [sp, #0x68]
10078b224:     	str	xzr, [sp, #0x60]
10078b228:     	ldr	x25, [x26, #0xe0]
10078b22c:     	cbz	x25, 0x10078b23c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x540>
10078b230:     	ldr	x8, [x25]
10078b234:     	add	x8, x8, #0x1
10078b238:     	str	x8, [x25]
10078b23c:     	ldr	x27, [sp, #0x90]
10078b240:     	mov	x0, x23
10078b244:     	mov	w1, #0x19               ; =25
10078b248:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078b24c:     	cbz	x27, 0x10078b260 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x564>
10078b250:     	str	x27, [x0, #0x10]
10078b254:     	ldr	x8, [x27]
10078b258:     	add	x8, x8, #0x1
10078b25c:     	str	x8, [x27]
10078b260:     	ldr	x8, [sp, #0x90]
10078b264:     	cbz	x8, 0x10078b290 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x594>
10078b268:     	ldr	x9, [x8]
10078b26c:     	subs	x9, x9, #0x1
10078b270:     	str	x9, [x8]
10078b274:     	b.ne	0x10078b290 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x594>
10078b278:     	ldr	x9, [x8, #0x8]
10078b27c:     	ldr	x9, [x9, #0x30]
10078b280:     	mov	x27, x0
10078b284:     	mov	x0, x8
10078b288:     	blr	x9
10078b28c:     	mov	x0, x27
10078b290:     	str	x0, [sp, #0x90]
10078b294:     	add	x1, sp, #0x80
10078b298:     	mov	x0, x21
10078b29c:     	bl	0x10078ba78 <_PUBLISH_CURRENT_EXCEPTION>
10078b2a0:     	ldr	x8, [x21, #0x140]
10078b2a4:     	ldr	x1, [x8, #0x8]
10078b2a8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b2ac:     	ldr	x2, [x8, #0xd00]
10078b2b0:     	mov	x0, x21
10078b2b4:     	bl	0x10078bbb8 <_EXCEPTION_MATCH_BOOL>
10078b2b8:     	cbz	w0, 0x10078b4f0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x7f4>
10078b2bc:     	cmn	w0, #0x1
10078b2c0:     	b.ne	0x10078b5b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8b8>
10078b2c4:     	ldr	q0, [x21, #0x60]
10078b2c8:     	str	q0, [sp, #0x60]
10078b2cc:     	ldr	x8, [x21, #0x70]
10078b2d0:     	str	x8, [sp, #0x70]
10078b2d4:     	stp	xzr, xzr, [x26, #0x8]
10078b2d8:     	str	xzr, [x26]
10078b2dc:     	mov	w1, #0x1a               ; =26
10078b2e0:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078b2e4:     	b	0x10078b524 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x828>
10078b2e8:     	ldr	q0, [x21, #0x60]
10078b2ec:     	str	q0, [sp, #0x60]
10078b2f0:     	ldr	x8, [x21, #0x70]
10078b2f4:     	str	x8, [sp, #0x70]
10078b2f8:     	stp	xzr, xzr, [x21, #0x68]
10078b2fc:     	str	xzr, [x21, #0x60]
10078b300:     	mov	w1, #0x12               ; =18
10078b304:     	mov	x25, x8
10078b308:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b30c:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b310:     	ldr	q0, [x21, #0x60]
10078b314:     	str	q0, [sp, #0x60]
10078b318:     	ldr	x8, [x21, #0x70]
10078b31c:     	str	x8, [sp, #0x70]
10078b320:     	stp	xzr, xzr, [x21, #0x68]
10078b324:     	str	xzr, [x21, #0x60]
10078b328:     	mov	w1, #0x13               ; =19
10078b32c:     	mov	x25, x8
10078b330:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b334:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b338:     	ldr	x8, [x0, #0x8]
10078b33c:     	ldr	x8, [x8, #0x30]
10078b340:     	blr	x8
10078b344:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b348:     	ldr	x2, [x8, #0xcc0]
10078b34c:     	mov	x0, x21
10078b350:     	mov	x1, x22
10078b354:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078b358:     	cbnz	x0, 0x10078b014 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x318>
10078b35c:     	ldr	q0, [x21, #0x60]
10078b360:     	str	q0, [sp, #0x60]
10078b364:     	ldr	x8, [x21, #0x70]
10078b368:     	str	x8, [sp, #0x70]
10078b36c:     	stp	xzr, xzr, [x21, #0x68]
10078b370:     	str	xzr, [x21, #0x60]
10078b374:     	mov	w1, #0x14               ; =20
10078b378:     	mov	x25, x8
10078b37c:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b380:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b384:     	ldr	q0, [x21, #0x60]
10078b388:     	str	q0, [sp, #0x60]
10078b38c:     	ldr	x8, [x21, #0x70]
10078b390:     	str	x8, [sp, #0x70]
10078b394:     	stp	xzr, xzr, [x21, #0x68]
10078b398:     	str	xzr, [x21, #0x60]
10078b39c:     	ldr	x8, [x25]
10078b3a0:     	subs	x8, x8, #0x1
10078b3a4:     	str	x8, [x25]
10078b3a8:     	b.eq	0x10078b458 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x75c>
10078b3ac:     	mov	w1, #0x14               ; =20
10078b3b0:     	ldr	x25, [sp, #0x70]
10078b3b4:     	cbnz	x25, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b3b8:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b3bc:     	ldr	q0, [x21, #0x60]
10078b3c0:     	str	q0, [sp, #0x60]
10078b3c4:     	ldr	x8, [x21, #0x70]
10078b3c8:     	str	x8, [sp, #0x70]
10078b3cc:     	stp	xzr, xzr, [x21, #0x68]
10078b3d0:     	str	xzr, [x21, #0x60]
10078b3d4:     	ldr	x8, [x25]
10078b3d8:     	subs	x8, x8, #0x1
10078b3dc:     	str	x8, [x25]
10078b3e0:     	b.ne	0x10078b444 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x748>
10078b3e4:     	ldr	x8, [x25, #0x8]
10078b3e8:     	ldr	x8, [x8, #0x30]
10078b3ec:     	mov	x0, x25
10078b3f0:     	blr	x8
10078b3f4:     	b	0x10078b444 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x748>
10078b3f8:     	ldr	x8, [x25, #0x8]
10078b3fc:     	ldr	x8, [x8, #0x30]
10078b400:     	mov	x0, x25
10078b404:     	blr	x8
10078b408:     	ldr	x8, [x26]
10078b40c:     	subs	x8, x8, #0x1
10078b410:     	str	x8, [x26]
10078b414:     	b.ne	0x10078b0a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x3a4>
10078b418:     	ldr	x8, [x26, #0x8]
10078b41c:     	ldr	x8, [x8, #0x30]
10078b420:     	mov	x0, x26
10078b424:     	blr	x8
10078b428:     	cbnz	x27, 0x10078b0a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x3a8>
10078b42c:     	ldr	q0, [x21, #0x60]
10078b430:     	str	q0, [sp, #0x60]
10078b434:     	ldr	x8, [x21, #0x70]
10078b438:     	str	x8, [sp, #0x70]
10078b43c:     	stp	xzr, xzr, [x21, #0x68]
10078b440:     	str	xzr, [x21, #0x60]
10078b444:     	mov	w1, #0x14               ; =20
10078b448:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078b44c:     	ldr	x25, [sp, #0x70]
10078b450:     	cbnz	x25, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b454:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b458:     	ldr	x8, [x25, #0x8]
10078b45c:     	ldr	x8, [x8, #0x30]
10078b460:     	mov	x0, x25
10078b464:     	blr	x8
10078b468:     	mov	w1, #0x14               ; =20
10078b46c:     	ldr	x25, [sp, #0x70]
10078b470:     	cbnz	x25, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b474:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b478:     	ldr	q0, [x21, #0x60]
10078b47c:     	str	q0, [sp, #0x60]
10078b480:     	ldr	x8, [x21, #0x70]
10078b484:     	str	x8, [sp, #0x70]
10078b488:     	stp	xzr, xzr, [x21, #0x68]
10078b48c:     	str	xzr, [x21, #0x60]
10078b490:     	mov	w1, #0x15               ; =21
10078b494:     	mov	x25, x8
10078b498:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b49c:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b4a0:     	ldr	q0, [x21, #0x60]
10078b4a4:     	str	q0, [sp, #0x60]
10078b4a8:     	ldr	x8, [x21, #0x70]
10078b4ac:     	str	x8, [sp, #0x70]
10078b4b0:     	stp	xzr, xzr, [x21, #0x68]
10078b4b4:     	str	xzr, [x21, #0x60]
10078b4b8:     	mov	w1, #0x16               ; =22
10078b4bc:     	mov	x25, x8
10078b4c0:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b4c4:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b4c8:     	ldr	q0, [x21, #0x60]
10078b4cc:     	str	q0, [sp, #0x60]
10078b4d0:     	ldr	x8, [x21, #0x70]
10078b4d4:     	str	x8, [sp, #0x70]
10078b4d8:     	stp	xzr, xzr, [x21, #0x68]
10078b4dc:     	str	xzr, [x21, #0x60]
10078b4e0:     	mov	w1, #0x17               ; =23
10078b4e4:     	mov	x25, x8
10078b4e8:     	cbnz	x8, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b4ec:     	b	0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b4f0:     	add	x1, sp, #0x60
10078b4f4:     	mov	x0, x21
10078b4f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078b4fc:     	tbz	w0, #0x0, 0x10078b940 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xc44>
10078b500:     	mov	w1, #0x0                ; =0
10078b504:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078b508:     	ldr	x8, [sp, #0x70]
10078b50c:     	cbz	x8, 0x10078b524 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x828>
10078b510:     	ldr	x9, [x8, #0x18]
10078b514:     	cmp	x9, x23
10078b518:     	b.ne	0x10078b524 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x828>
10078b51c:     	ldr	w8, [x8, #0x24]
10078b520:     	str	w8, [x23, #0x28]
10078b524:     	ldr	q0, [sp, #0x60]
10078b528:     	str	q0, [sp, #0x40]
10078b52c:     	ldr	x8, [sp, #0x70]
10078b530:     	str	x8, [sp, #0x50]
10078b534:     	stp	xzr, xzr, [sp, #0x68]
10078b538:     	str	xzr, [sp, #0x60]
10078b53c:     	ldr	x0, [x21, #0x140]
10078b540:     	str	x25, [x21, #0x140]
10078b544:     	cbz	x0, 0x10078b56c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x870>
10078b548:     	ldr	x8, [x0]
10078b54c:     	subs	x8, x8, #0x1
10078b550:     	str	x8, [x0]
10078b554:     	b.ne	0x10078b56c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x870>
10078b558:     	ldr	x8, [x0, #0x8]
10078b55c:     	ldr	x8, [x8, #0x30]
10078b560:     	mov	x25, x1
10078b564:     	blr	x8
10078b568:     	mov	x1, x25
10078b56c:     	ldr	q0, [sp, #0x40]
10078b570:     	str	q0, [sp, #0x60]
10078b574:     	ldr	x8, [sp, #0x50]
10078b578:     	str	x8, [sp, #0x70]
10078b57c:     	mov	x25, x8
10078b580:     	cbz	x8, 0x10078b6b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9b4>
10078b584:     	ldr	x8, [x25, #0x18]
10078b588:     	cmp	x8, x23
10078b58c:     	b.eq	0x10078b6ec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9f0>
10078b590:     	mov	x0, x23
10078b594:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078b598:     	str	x25, [x0, #0x10]
10078b59c:     	ldr	x8, [x25]
10078b5a0:     	add	x8, x8, #0x1
10078b5a4:     	str	x8, [x25]
10078b5a8:     	ldr	x8, [sp, #0x70]
10078b5ac:     	cbnz	x8, 0x10078b6c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9c4>
10078b5b0:     	b	0x10078b6e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9ec>
10078b5b4:     	ldr	x0, [x21, #0x140]
10078b5b8:     	str	x25, [x21, #0x140]
10078b5bc:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078b5c0:     	ldr	x27, [x27, #0x388]
10078b5c4:     	cbz	x0, 0x10078b5e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8e8>
10078b5c8:     	ldr	x8, [x0]
10078b5cc:     	subs	x8, x8, #0x1
10078b5d0:     	str	x8, [x0]
10078b5d4:     	b.ne	0x10078b5e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x8e8>
10078b5d8:     	ldr	x8, [x0, #0x8]
10078b5dc:     	ldr	x8, [x8, #0x30]
10078b5e0:     	blr	x8
10078b5e4:     	ldr	x0, [x21, #0x38]
10078b5e8:     	bl	0x100788be4 <_popFrameStack>
10078b5ec:     	ldr	x8, [x27]
10078b5f0:     	add	x8, x8, #0x1
10078b5f4:     	str	x8, [x27]
10078b5f8:     	ldr	x8, [x24]
10078b5fc:     	subs	x8, x8, #0x1
10078b600:     	str	x8, [x24]
10078b604:     	b.eq	0x10078b638 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x93c>
10078b608:     	ldr	x8, [x22]
10078b60c:     	subs	x8, x8, #0x1
10078b610:     	str	x8, [x22]
10078b614:     	b.eq	0x10078b658 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x95c>
10078b618:     	ldr	x8, [x20]
10078b61c:     	subs	x8, x8, #0x1
10078b620:     	str	x8, [x20]
10078b624:     	b.eq	0x10078b678 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x97c>
10078b628:     	ldr	x8, [x19]
10078b62c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078b630:     	ldr	x0, [x0, #0x388]
10078b634:     	b	0x10078b86c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb70>
10078b638:     	ldr	x8, [x24, #0x8]
10078b63c:     	ldr	x8, [x8, #0x30]
10078b640:     	mov	x0, x24
10078b644:     	blr	x8
10078b648:     	ldr	x8, [x22]
10078b64c:     	subs	x8, x8, #0x1
10078b650:     	str	x8, [x22]
10078b654:     	b.ne	0x10078b618 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x91c>
10078b658:     	ldr	x8, [x22, #0x8]
10078b65c:     	ldr	x8, [x8, #0x30]
10078b660:     	mov	x0, x22
10078b664:     	blr	x8
10078b668:     	ldr	x8, [x20]
10078b66c:     	subs	x8, x8, #0x1
10078b670:     	str	x8, [x20]
10078b674:     	b.ne	0x10078b628 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x92c>
10078b678:     	ldr	x8, [x20, #0x8]
10078b67c:     	ldr	x8, [x8, #0x30]
10078b680:     	mov	x0, x20
10078b684:     	blr	x8
10078b688:     	b	0x10078b628 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x92c>
10078b68c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078b690:     	ldr	x2, [x8, #0xc88]
10078b694:     	add	x1, sp, #0x60
10078b698:     	mov	x0, x21
10078b69c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078b6a0:     	mov	x24, #0x0               ; =0
10078b6a4:     	mov	w1, #0x11               ; =17
10078b6a8:     	ldr	x25, [sp, #0x70]
10078b6ac:     	cbnz	x25, 0x10078b584 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x888>
10078b6b0:     	mov	x0, x23
10078b6b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078b6b8:     	ldr	x8, [sp, #0x70]
10078b6bc:     	cbz	x8, 0x10078b6e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9ec>
10078b6c0:     	ldr	x9, [x8]
10078b6c4:     	subs	x9, x9, #0x1
10078b6c8:     	str	x9, [x8]
10078b6cc:     	b.ne	0x10078b6e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x9ec>
10078b6d0:     	ldr	x9, [x8, #0x8]
10078b6d4:     	ldr	x9, [x9, #0x30]
10078b6d8:     	mov	x25, x0
10078b6dc:     	mov	x0, x8
10078b6e0:     	blr	x9
10078b6e4:     	mov	x0, x25
10078b6e8:     	str	x0, [sp, #0x70]
10078b6ec:     	stp	x19, x24, [sp, #0x10]
10078b6f0:     	stp	x22, x20, [sp]
10078b6f4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10078b6f8:     	add	x1, x1, #0xc2b
10078b6fc:     	mov	x0, x23
10078b700:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078b704:     	ldr	x0, [x26, #0xb40]
10078b708:     	cmp	x23, x0
10078b70c:     	b.ne	0x10078b730 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa34>
10078b710:     	ldr	x8, [x0]
10078b714:     	subs	x8, x8, #0x1
10078b718:     	str	x8, [x0]
10078b71c:     	b.ne	0x10078b72c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa30>
10078b720:     	ldr	x8, [x0, #0x8]
10078b724:     	ldr	x8, [x8, #0x30]
10078b728:     	blr	x8
10078b72c:     	str	xzr, [x26, #0xb40]
10078b730:     	ldr	x8, [x21, #0x38]
10078b734:     	ldr	x9, [x8, #0x8]
10078b738:     	ldp	x23, x9, [x9, #0x28]
10078b73c:     	str	x9, [x8, #0x8]
10078b740:     	mov	w8, #-0x1               ; =-1
10078b744:     	str	w8, [x23, #0x40]
10078b748:     	ldr	x0, [x23, #0x10]
10078b74c:     	cbz	x0, 0x10078b764 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa68>
10078b750:     	str	xzr, [x23, #0x10]
10078b754:     	ldr	x8, [x0]
10078b758:     	subs	x8, x8, #0x1
10078b75c:     	str	x8, [x0]
10078b760:     	b.eq	0x10078b91c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xc20>
10078b764:     	ldr	x8, [x23]
10078b768:     	subs	x8, x8, #0x1
10078b76c:     	str	x8, [x23]
10078b770:     	b.ne	0x10078b784 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa88>
10078b774:     	ldr	x8, [x23, #0x8]
10078b778:     	ldr	x8, [x8, #0x30]
10078b77c:     	mov	x0, x23
10078b780:     	blr	x8
10078b784:     	str	xzr, [x23, #0x88]
10078b788:     	ldr	q0, [sp, #0x60]
10078b78c:     	str	q0, [sp, #0x20]
10078b790:     	ldr	x8, [sp, #0x70]
10078b794:     	str	x8, [sp, #0x30]
10078b798:     	stp	xzr, xzr, [sp, #0x60]
10078b79c:     	str	xzr, [sp, #0x70]
10078b7a0:     	cbz	x24, 0x10078b7c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xac8>
10078b7a4:     	ldr	x8, [x24]
10078b7a8:     	subs	x8, x8, #0x1
10078b7ac:     	str	x8, [x24]
10078b7b0:     	b.ne	0x10078b7c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xac8>
10078b7b4:     	ldr	x8, [x24, #0x8]
10078b7b8:     	ldr	x8, [x8, #0x30]
10078b7bc:     	mov	x0, x24
10078b7c0:     	blr	x8
10078b7c4:     	ldr	q0, [sp, #0x20]
10078b7c8:     	str	q0, [sp, #0x60]
10078b7cc:     	ldr	x8, [sp, #0x30]
10078b7d0:     	str	x8, [sp, #0x70]
10078b7d4:     	ldr	x8, [x22]
10078b7d8:     	subs	x8, x8, #0x1
10078b7dc:     	str	x8, [x22]
10078b7e0:     	b.eq	0x10078b8c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xbcc>
10078b7e4:     	ldr	x8, [x20]
10078b7e8:     	subs	x8, x8, #0x1
10078b7ec:     	str	x8, [x20]
10078b7f0:     	b.eq	0x10078b8e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xbec>
10078b7f4:     	ldr	x8, [x19]
10078b7f8:     	subs	x8, x8, #0x1
10078b7fc:     	str	x8, [x19]
10078b800:     	b.eq	0x10078b908 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xc0c>
10078b804:     	ldr	x8, [sp, #0x70]
10078b808:     	ldp	x0, x20, [x21, #0x60]
10078b80c:     	ldr	x19, [x21, #0x70]
10078b810:     	ldr	q0, [sp, #0x60]
10078b814:     	str	q0, [x21, #0x60]
10078b818:     	str	x8, [x21, #0x70]
10078b81c:     	cbz	x0, 0x10078b83c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb40>
10078b820:     	ldr	x8, [x0]
10078b824:     	subs	x8, x8, #0x1
10078b828:     	str	x8, [x0]
10078b82c:     	b.ne	0x10078b83c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb40>
10078b830:     	ldr	x8, [x0, #0x8]
10078b834:     	ldr	x8, [x8, #0x30]
10078b838:     	blr	x8
10078b83c:     	cbz	x20, 0x10078b860 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb64>
10078b840:     	ldr	x8, [x20]
10078b844:     	subs	x8, x8, #0x1
10078b848:     	str	x8, [x20]
10078b84c:     	b.ne	0x10078b860 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb64>
10078b850:     	ldr	x8, [x20, #0x8]
10078b854:     	ldr	x8, [x8, #0x30]
10078b858:     	mov	x0, x20
10078b85c:     	blr	x8
10078b860:     	mov	x0, #0x0                ; =0
10078b864:     	cbz	x19, 0x10078b890 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb94>
10078b868:     	ldr	x8, [x19]
10078b86c:     	subs	x8, x8, #0x1
10078b870:     	str	x8, [x19]
10078b874:     	b.ne	0x10078b890 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb94>
10078b878:     	ldr	x8, [x19, #0x8]
10078b87c:     	ldr	x8, [x8, #0x30]
10078b880:     	mov	x20, x0
10078b884:     	mov	x0, x19
10078b888:     	blr	x8
10078b88c:     	mov	x0, x20
10078b890:     	ldur	x8, [x29, #-0x60]
10078b894:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078b898:     	ldr	x9, [x9, #0x10]
10078b89c:     	ldr	x9, [x9]
10078b8a0:     	cmp	x9, x8
10078b8a4:     	b.ne	0x10078b93c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xc40>
10078b8a8:     	ldp	x29, x30, [sp, #0x100]
10078b8ac:     	ldp	x20, x19, [sp, #0xf0]
10078b8b0:     	ldp	x22, x21, [sp, #0xe0]
10078b8b4:     	ldp	x24, x23, [sp, #0xd0]
10078b8b8:     	ldp	x26, x25, [sp, #0xc0]
10078b8bc:     	ldp	x28, x27, [sp, #0xb0]
10078b8c0:     	add	sp, sp, #0x110
10078b8c4:     	ret
10078b8c8:     	ldr	x8, [x22, #0x8]
10078b8cc:     	ldr	x8, [x8, #0x30]
10078b8d0:     	mov	x0, x22
10078b8d4:     	blr	x8
10078b8d8:     	ldr	x8, [x20]
10078b8dc:     	subs	x8, x8, #0x1
10078b8e0:     	str	x8, [x20]
10078b8e4:     	b.ne	0x10078b7f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xaf8>
10078b8e8:     	ldr	x8, [x20, #0x8]
10078b8ec:     	ldr	x8, [x8, #0x30]
10078b8f0:     	mov	x0, x20
10078b8f4:     	blr	x8
10078b8f8:     	ldr	x8, [x19]
10078b8fc:     	subs	x8, x8, #0x1
10078b900:     	str	x8, [x19]
10078b904:     	b.ne	0x10078b804 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb08>
10078b908:     	ldr	x8, [x19, #0x8]
10078b90c:     	ldr	x8, [x8, #0x30]
10078b910:     	mov	x0, x19
10078b914:     	blr	x8
10078b918:     	b	0x10078b804 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xb08>
10078b91c:     	ldr	x8, [x0, #0x8]
10078b920:     	ldr	x8, [x8, #0x30]
10078b924:     	blr	x8
10078b928:     	ldr	x8, [x23]
10078b92c:     	subs	x8, x8, #0x1
10078b930:     	str	x8, [x23]
10078b934:     	b.ne	0x10078b784 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa88>
10078b938:     	b	0x10078b774 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0xa78>
10078b93c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10078b940:     	mov	w1, #0x18               ; =24
10078b944:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078b948:     	ldr	x8, [sp, #0x70]
10078b94c:     	cbnz	x8, 0x10078b510 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x814>
10078b950:     	b	0x10078b524 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__2_reply+0x828>

000000010078bcec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated>:
10078bcec:     	sub	sp, sp, #0x160
10078bcf0:     	stp	x28, x27, [sp, #0x100]
10078bcf4:     	stp	x26, x25, [sp, #0x110]
10078bcf8:     	stp	x24, x23, [sp, #0x120]
10078bcfc:     	stp	x22, x21, [sp, #0x130]
10078bd00:     	stp	x20, x19, [sp, #0x140]
10078bd04:     	stp	x29, x30, [sp, #0x150]
10078bd08:     	add	x29, sp, #0x150
10078bd0c:     	mov	x21, x1
10078bd10:     	mov	x20, x0
10078bd14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078bd18:     	ldr	x8, [x8, #0x10]
10078bd1c:     	ldr	x8, [x8]
10078bd20:     	stur	x8, [x29, #-0x60]
10078bd24:     	ldr	x19, [x2]
10078bd28:     	stp	xzr, xzr, [sp, #0x90]
10078bd2c:     	str	xzr, [sp, #0xa0]
10078bd30:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10078bd34:     	ldr	x22, [x27, #0xb50]
10078bd38:     	cbz	x22, 0x10078bd78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x8c>
10078bd3c:     	ldr	x8, [x22]
10078bd40:     	cmp	x8, #0x2
10078bd44:     	b.lt	0x10078bd54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x68>
10078bd48:     	sub	x8, x8, #0x1
10078bd4c:     	str	x8, [x22]
10078bd50:     	b	0x10078bd78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x8c>
10078bd54:     	ldr	x9, [x22, #0x10]
10078bd58:     	cbz	x9, 0x10078bda0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb4>
10078bd5c:     	subs	x8, x8, #0x1
10078bd60:     	str	x8, [x22]
10078bd64:     	b.ne	0x10078bd78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x8c>
10078bd68:     	ldr	x8, [x22, #0x8]
10078bd6c:     	ldr	x8, [x8, #0x30]
10078bd70:     	mov	x0, x22
10078bd74:     	blr	x8
10078bd78:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
10078bd7c:     	add	x23, x23, #0xaf8
10078bd80:     	ldr	x1, [x23]
10078bd84:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078bd88:     	ldr	x2, [x8, #0xa50]
10078bd8c:     	mov	x0, x20
10078bd90:     	mov	w3, #0x28               ; =40
10078bd94:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10078bd98:     	mov	x22, x0
10078bd9c:     	str	x0, [x23, #0x58]
10078bda0:     	ldr	x9, [x20, #0x38]
10078bda4:     	add	x10, x22, #0x58
10078bda8:     	ldr	x8, [x9, #0x8]
10078bdac:     	str	x8, [x22, #0x88]
10078bdb0:     	str	x10, [x9, #0x8]
10078bdb4:     	cbz	x8, 0x10078be00 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x114>
10078bdb8:     	ldrb	w9, [x8, #0x45]
10078bdbc:     	cmp	w9, #0x1
10078bdc0:     	b.eq	0x10078bde0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xf4>
10078bdc4:     	ldr	x9, [x8, #0x38]
10078bdc8:     	ldr	x10, [x8, #0x20]
10078bdcc:     	ldrsw	x11, [x10, #0xa8]
10078bdd0:     	add	x10, x10, x11, lsl #1
10078bdd4:     	add	x10, x10, #0xb8
10078bdd8:     	cmp	x9, x10
10078bddc:     	b.lo	0x10078be00 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x114>
10078bde0:     	ldr	x9, [x22, #0x80]
10078bde4:     	cbz	x9, 0x10078be00 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x114>
10078bde8:     	ldr	x8, [x8, #0x28]
10078bdec:     	str	x8, [x9, #0x10]
10078bdf0:     	cbz	x8, 0x10078be00 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x114>
10078bdf4:     	ldr	x9, [x8]
10078bdf8:     	add	x9, x9, #0x1
10078bdfc:     	str	x9, [x8]
10078be00:     	str	wzr, [x22, #0x40]
10078be04:     	ldr	x8, [x22]
10078be08:     	add	x8, x8, #0x1
10078be0c:     	str	x8, [x22]
10078be10:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078be14:     	add	x26, x26, #0xf78
10078be18:     	ldr	x2, [x26, #0x1d0]
10078be1c:     	mov	x0, x20
10078be20:     	mov	x1, x19
10078be24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078be28:     	mov	x23, x0
10078be2c:     	cbz	x0, 0x10078be70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x184>
10078be30:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078be34:     	ldr	x1, [x8, #0xd08]
10078be38:     	mov	x0, x23
10078be3c:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10078be40:     	mov	x24, x0
10078be44:     	ldr	x8, [x23]
10078be48:     	subs	x8, x8, #0x1
10078be4c:     	str	x8, [x23]
10078be50:     	b.eq	0x10078be94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x1a8>
10078be54:     	cmp	w24, #0x1
10078be58:     	b.eq	0x10078beac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x1c0>
10078be5c:     	cmn	w24, #0x1
10078be60:     	b.ne	0x10078bfc8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x2dc>
10078be64:     	mov	x24, #0x0               ; =0
10078be68:     	mov	x23, #0x0               ; =0
10078be6c:     	b	0x10078be74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x188>
10078be70:     	mov	x24, #0x0               ; =0
10078be74:     	ldr	q0, [x20, #0x60]
10078be78:     	str	q0, [sp, #0x90]
10078be7c:     	ldr	x25, [x20, #0x70]
10078be80:     	str	x25, [sp, #0xa0]
10078be84:     	stp	xzr, xzr, [x20, #0x68]
10078be88:     	str	xzr, [x20, #0x60]
10078be8c:     	mov	w1, #0x1e               ; =30
10078be90:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078be94:     	ldr	x8, [x23, #0x8]
10078be98:     	ldr	x8, [x8, #0x30]
10078be9c:     	mov	x0, x23
10078bea0:     	blr	x8
10078bea4:     	cmp	w24, #0x1
10078bea8:     	b.ne	0x10078be5c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x170>
10078beac:     	mov	w8, #0x1f               ; =31
10078beb0:     	str	w8, [x22, #0x28]
10078beb4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078beb8:     	add	x8, x8, #0xbf0
10078bebc:     	ldr	x2, [x8]
10078bec0:     	ldr	x8, [x8, #0x120]
10078bec4:     	ldr	x3, [x8, #0x18]
10078bec8:     	mov	x0, x20
10078becc:     	mov	x1, x19
10078bed0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078bed4:     	cbz	x0, 0x10078c03c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x350>
10078bed8:     	ldr	x8, [x0]
10078bedc:     	subs	x8, x8, #0x1
10078bee0:     	str	x8, [x0]
10078bee4:     	b.ne	0x10078bef4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x208>
10078bee8:     	ldr	x8, [x0, #0x8]
10078beec:     	ldr	x8, [x8, #0x30]
10078bef0:     	blr	x8
10078bef4:     	mov	x21, #0x0               ; =0
10078bef8:     	mov	x23, #0x0               ; =0
10078befc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078bf00:     	ldr	x8, [x8, #0x388]
10078bf04:     	ldr	x9, [x8]
10078bf08:     	add	x9, x9, #0x1
10078bf0c:     	str	x9, [x8]
10078bf10:     	ldr	x8, [x20, #0x38]
10078bf14:     	ldr	x9, [x8, #0x8]
10078bf18:     	ldp	x20, x9, [x9, #0x28]
10078bf1c:     	str	x9, [x8, #0x8]
10078bf20:     	mov	w8, #-0x1               ; =-1
10078bf24:     	str	w8, [x20, #0x40]
10078bf28:     	ldr	x0, [x20, #0x10]
10078bf2c:     	cbz	x0, 0x10078bf50 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x264>
10078bf30:     	str	xzr, [x20, #0x10]
10078bf34:     	ldr	x8, [x0]
10078bf38:     	subs	x8, x8, #0x1
10078bf3c:     	str	x8, [x0]
10078bf40:     	b.ne	0x10078bf50 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x264>
10078bf44:     	ldr	x8, [x0, #0x8]
10078bf48:     	ldr	x8, [x8, #0x30]
10078bf4c:     	blr	x8
10078bf50:     	ldr	x8, [x20]
10078bf54:     	subs	x8, x8, #0x1
10078bf58:     	str	x8, [x20]
10078bf5c:     	b.ne	0x10078bf70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x284>
10078bf60:     	ldr	x8, [x20, #0x8]
10078bf64:     	ldr	x8, [x8, #0x30]
10078bf68:     	mov	x0, x20
10078bf6c:     	blr	x8
10078bf70:     	str	xzr, [x20, #0x88]
10078bf74:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078bf78:     	ldr	x24, [x24, #0x388]
10078bf7c:     	cbz	x23, 0x10078bfa0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x2b4>
10078bf80:     	ldr	x8, [x23]
10078bf84:     	subs	x8, x8, #0x1
10078bf88:     	str	x8, [x23]
10078bf8c:     	b.ne	0x10078bfa0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x2b4>
10078bf90:     	ldr	x8, [x23, #0x8]
10078bf94:     	ldr	x8, [x8, #0x30]
10078bf98:     	mov	x0, x23
10078bf9c:     	blr	x8
10078bfa0:     	cbz	x21, 0x10078c434 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x748>
10078bfa4:     	ldr	x8, [x21]
10078bfa8:     	subs	x8, x8, #0x1
10078bfac:     	str	x8, [x21]
10078bfb0:     	b.ne	0x10078c434 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x748>
10078bfb4:     	ldr	x8, [x21, #0x8]
10078bfb8:     	ldr	x8, [x8, #0x30]
10078bfbc:     	mov	x0, x21
10078bfc0:     	blr	x8
10078bfc4:     	b	0x10078c434 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x748>
10078bfc8:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
10078bfcc:     	add	x23, x23, #0xd18
10078bfd0:     	ldr	x25, [x23]
10078bfd4:     	mov	x0, x20
10078bfd8:     	mov	w1, #0x2                ; =2
10078bfdc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10078bfe0:     	mov	x24, x0
10078bfe4:     	ldr	x8, [x25]
10078bfe8:     	add	x8, x8, #0x1
10078bfec:     	str	x8, [x25]
10078bff0:     	str	x25, [x0, #0x18]
10078bff4:     	ldr	x2, [x23, #0x8]
10078bff8:     	mov	x0, x20
10078bffc:     	mov	x1, x19
10078c000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c004:     	cbz	x0, 0x10078c1e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4f8>
10078c008:     	mov	x25, x0
10078c00c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c010:     	ldr	x2, [x8, #0xd28]
10078c014:     	mov	x0, x20
10078c018:     	mov	x1, x25
10078c01c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c020:     	mov	x23, x0
10078c024:     	ldr	x8, [x25]
10078c028:     	subs	x8, x8, #0x1
10078c02c:     	str	x8, [x25]
10078c030:     	b.eq	0x10078c064 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x378>
10078c034:     	cbnz	x23, 0x10078c078 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x38c>
10078c038:     	b	0x10078c1e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4f8>
10078c03c:     	mov	x24, #0x0               ; =0
10078c040:     	mov	x23, #0x0               ; =0
10078c044:     	ldr	q0, [x20, #0x60]
10078c048:     	str	q0, [sp, #0x90]
10078c04c:     	ldr	x25, [x20, #0x70]
10078c050:     	str	x25, [sp, #0xa0]
10078c054:     	stp	xzr, xzr, [x20, #0x68]
10078c058:     	str	xzr, [x20, #0x60]
10078c05c:     	mov	w1, #0x1f               ; =31
10078c060:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078c064:     	ldr	x8, [x25, #0x8]
10078c068:     	ldr	x8, [x8, #0x30]
10078c06c:     	mov	x0, x25
10078c070:     	blr	x8
10078c074:     	cbz	x23, 0x10078c1e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4f8>
10078c078:     	ldr	x2, [x26, #0x48]
10078c07c:     	mov	x0, x20
10078c080:     	mov	x1, x23
10078c084:     	bl	0x10241882c <_BUILTIN_FORMAT>
10078c088:     	mov	x25, x0
10078c08c:     	ldr	x8, [x23]
10078c090:     	subs	x8, x8, #0x1
10078c094:     	str	x8, [x23]
10078c098:     	b.ne	0x10078c0ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x3c0>
10078c09c:     	ldr	x8, [x23, #0x8]
10078c0a0:     	ldr	x8, [x8, #0x30]
10078c0a4:     	mov	x0, x23
10078c0a8:     	blr	x8
10078c0ac:     	cbz	x25, 0x10078c1e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4f8>
10078c0b0:     	str	x25, [x24, #0x20]
10078c0b4:     	ldr	x0, [x26, #0x48]
10078c0b8:     	mov	x1, x24
10078c0bc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10078c0c0:     	mov	x23, x0
10078c0c4:     	ldr	x8, [x24]
10078c0c8:     	subs	x8, x8, #0x1
10078c0cc:     	str	x8, [x24]
10078c0d0:     	b.ne	0x10078c0e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x3f8>
10078c0d4:     	ldr	x8, [x24, #0x8]
10078c0d8:     	ldr	x8, [x8, #0x30]
10078c0dc:     	mov	x0, x24
10078c0e0:     	blr	x8
10078c0e4:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
10078c0e8:     	ldr	x2, [x28, #0xd30]
10078c0ec:     	mov	x0, x20
10078c0f0:     	mov	x1, x19
10078c0f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c0f8:     	cbz	x0, 0x10078c1c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d4>
10078c0fc:     	mov	x25, x0
10078c100:     	ldr	x2, [x26, #0x160]
10078c104:     	mov	x0, x20
10078c108:     	mov	x1, x25
10078c10c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c110:     	mov	x24, x0
10078c114:     	ldr	x8, [x25]
10078c118:     	subs	x8, x8, #0x1
10078c11c:     	str	x8, [x25]
10078c120:     	b.ne	0x10078c134 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x448>
10078c124:     	ldr	x8, [x25, #0x8]
10078c128:     	ldr	x8, [x8, #0x30]
10078c12c:     	mov	x0, x25
10078c130:     	blr	x8
10078c134:     	cbz	x24, 0x10078c1c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d8>
10078c138:     	mov	w8, #0x22               ; =34
10078c13c:     	str	w8, [x22, #0x28]
10078c140:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c144:     	ldr	x2, [x8, #0xd38]
10078c148:     	mov	x0, x20
10078c14c:     	mov	x1, x24
10078c150:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078c154:     	mov	x25, x0
10078c158:     	ldr	x8, [x24]
10078c15c:     	subs	x8, x8, #0x1
10078c160:     	str	x8, [x24]
10078c164:     	b.ne	0x10078c178 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x48c>
10078c168:     	ldr	x8, [x24, #0x8]
10078c16c:     	ldr	x8, [x8, #0x30]
10078c170:     	mov	x0, x24
10078c174:     	blr	x8
10078c178:     	cbz	x25, 0x10078c1c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d4>
10078c17c:     	mov	x0, x25
10078c180:     	mov	x1, x23
10078c184:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10078c188:     	ldr	x8, [x25]
10078c18c:     	subs	x8, x8, #0x1
10078c190:     	str	x8, [x25]
10078c194:     	b.ne	0x10078c1b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4c4>
10078c198:     	ldr	x8, [x25, #0x8]
10078c19c:     	ldr	x8, [x8, #0x30]
10078c1a0:     	mov	x24, x0
10078c1a4:     	mov	x0, x25
10078c1a8:     	blr	x8
10078c1ac:     	mov	x0, x24
10078c1b0:     	cmp	w0, #0x1
10078c1b4:     	b.eq	0x10078c580 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x894>
10078c1b8:     	cmn	w0, #0x1
10078c1bc:     	b.ne	0x10078c4b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x7c4>
10078c1c0:     	mov	x24, #0x0               ; =0
10078c1c4:     	ldr	q0, [x20, #0x60]
10078c1c8:     	str	q0, [sp, #0x90]
10078c1cc:     	ldr	x25, [x20, #0x70]
10078c1d0:     	str	x25, [sp, #0xa0]
10078c1d4:     	stp	xzr, xzr, [x20, #0x68]
10078c1d8:     	str	xzr, [x20, #0x60]
10078c1dc:     	mov	w1, #0x22               ; =34
10078c1e0:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078c1e4:     	mov	x8, x20
10078c1e8:     	ldr	x10, [x8, #0x60]!
10078c1ec:     	ldp	x9, x25, [x20, #0x68]
10078c1f0:     	stp	x10, x9, [sp, #0x90]
10078c1f4:     	str	x25, [sp, #0xa0]
10078c1f8:     	stp	xzr, xzr, [x8, #0x8]
10078c1fc:     	str	xzr, [x8]
10078c200:     	ldr	x8, [x24]
10078c204:     	subs	x8, x8, #0x1
10078c208:     	str	x8, [x24]
10078c20c:     	b.ne	0x10078c220 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x534>
10078c210:     	ldr	x8, [x24, #0x8]
10078c214:     	ldr	x8, [x8, #0x30]
10078c218:     	mov	x0, x24
10078c21c:     	blr	x8
10078c220:     	mov	x24, #0x0               ; =0
10078c224:     	mov	x23, #0x0               ; =0
10078c228:     	mov	w1, #0x21               ; =33
10078c22c:     	cbz	x25, 0x10078c260 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x574>
10078c230:     	ldr	x8, [x25, #0x18]
10078c234:     	cmp	x8, x22
10078c238:     	b.eq	0x10078c29c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5b0>
10078c23c:     	mov	x0, x22
10078c240:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078c244:     	str	x25, [x0, #0x10]
10078c248:     	ldr	x8, [x25]
10078c24c:     	add	x8, x8, #0x1
10078c250:     	str	x8, [x25]
10078c254:     	ldr	x8, [sp, #0xa0]
10078c258:     	cbnz	x8, 0x10078c270 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x584>
10078c25c:     	b	0x10078c298 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5ac>
10078c260:     	mov	x0, x22
10078c264:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078c268:     	ldr	x8, [sp, #0xa0]
10078c26c:     	cbz	x8, 0x10078c298 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5ac>
10078c270:     	ldr	x9, [x8]
10078c274:     	subs	x9, x9, #0x1
10078c278:     	str	x9, [x8]
10078c27c:     	b.ne	0x10078c298 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5ac>
10078c280:     	ldr	x9, [x8, #0x8]
10078c284:     	ldr	x9, [x9, #0x30]
10078c288:     	mov	x25, x0
10078c28c:     	mov	x0, x8
10078c290:     	blr	x9
10078c294:     	mov	x0, x25
10078c298:     	str	x0, [sp, #0xa0]
10078c29c:     	ldr	x8, [x21, #0xd8]
10078c2a0:     	stp	xzr, x8, [sp, #0x18]
10078c2a4:     	stp	x23, x24, [sp, #0x8]
10078c2a8:     	str	x19, [sp]
10078c2ac:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10078c2b0:     	add	x1, x1, #0x257
10078c2b4:     	mov	x0, x22
10078c2b8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078c2bc:     	ldr	x0, [x27, #0xb50]
10078c2c0:     	cmp	x22, x0
10078c2c4:     	b.ne	0x10078c2e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5fc>
10078c2c8:     	ldr	x8, [x0]
10078c2cc:     	subs	x8, x8, #0x1
10078c2d0:     	str	x8, [x0]
10078c2d4:     	b.ne	0x10078c2e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x5f8>
10078c2d8:     	ldr	x8, [x0, #0x8]
10078c2dc:     	ldr	x8, [x8, #0x30]
10078c2e0:     	blr	x8
10078c2e4:     	str	xzr, [x27, #0xb50]
10078c2e8:     	ldr	x8, [x20, #0x38]
10078c2ec:     	ldr	x9, [x8, #0x8]
10078c2f0:     	ldp	x21, x9, [x9, #0x28]
10078c2f4:     	str	x9, [x8, #0x8]
10078c2f8:     	mov	w8, #-0x1               ; =-1
10078c2fc:     	str	w8, [x21, #0x40]
10078c300:     	ldr	x0, [x21, #0x10]
10078c304:     	cbz	x0, 0x10078c31c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x630>
10078c308:     	str	xzr, [x21, #0x10]
10078c30c:     	ldr	x8, [x0]
10078c310:     	subs	x8, x8, #0x1
10078c314:     	str	x8, [x0]
10078c318:     	b.eq	0x10078c490 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x7a4>
10078c31c:     	ldr	x8, [x21]
10078c320:     	subs	x8, x8, #0x1
10078c324:     	str	x8, [x21]
10078c328:     	b.ne	0x10078c33c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x650>
10078c32c:     	ldr	x8, [x21, #0x8]
10078c330:     	ldr	x8, [x8, #0x30]
10078c334:     	mov	x0, x21
10078c338:     	blr	x8
10078c33c:     	str	xzr, [x21, #0x88]
10078c340:     	ldr	q0, [sp, #0x90]
10078c344:     	str	q0, [sp, #0x50]
10078c348:     	ldr	x8, [sp, #0xa0]
10078c34c:     	str	x8, [sp, #0x60]
10078c350:     	stp	xzr, xzr, [sp, #0x90]
10078c354:     	str	xzr, [sp, #0xa0]
10078c358:     	cbz	x23, 0x10078c37c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x690>
10078c35c:     	ldr	x8, [x23]
10078c360:     	subs	x8, x8, #0x1
10078c364:     	str	x8, [x23]
10078c368:     	b.ne	0x10078c37c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x690>
10078c36c:     	ldr	x8, [x23, #0x8]
10078c370:     	ldr	x8, [x8, #0x30]
10078c374:     	mov	x0, x23
10078c378:     	blr	x8
10078c37c:     	cbz	x24, 0x10078c3a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x6b4>
10078c380:     	ldr	x8, [x24]
10078c384:     	subs	x8, x8, #0x1
10078c388:     	str	x8, [x24]
10078c38c:     	b.ne	0x10078c3a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x6b4>
10078c390:     	ldr	x8, [x24, #0x8]
10078c394:     	ldr	x8, [x8, #0x30]
10078c398:     	mov	x0, x24
10078c39c:     	blr	x8
10078c3a0:     	ldr	q0, [sp, #0x50]
10078c3a4:     	str	q0, [sp, #0x90]
10078c3a8:     	ldr	x8, [sp, #0x60]
10078c3ac:     	str	x8, [sp, #0xa0]
10078c3b0:     	ldr	x8, [x19]
10078c3b4:     	subs	x8, x8, #0x1
10078c3b8:     	str	x8, [x19]
10078c3bc:     	b.ne	0x10078c3d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x6e4>
10078c3c0:     	ldr	x8, [x19, #0x8]
10078c3c4:     	ldr	x8, [x8, #0x30]
10078c3c8:     	mov	x0, x19
10078c3cc:     	blr	x8
10078c3d0:     	ldr	x8, [sp, #0xa0]
10078c3d4:     	ldp	x0, x21, [x20, #0x60]
10078c3d8:     	ldr	x19, [x20, #0x70]
10078c3dc:     	ldr	q0, [sp, #0x90]
10078c3e0:     	str	q0, [x20, #0x60]
10078c3e4:     	str	x8, [x20, #0x70]
10078c3e8:     	cbz	x0, 0x10078c408 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x71c>
10078c3ec:     	ldr	x8, [x0]
10078c3f0:     	subs	x8, x8, #0x1
10078c3f4:     	str	x8, [x0]
10078c3f8:     	b.ne	0x10078c408 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x71c>
10078c3fc:     	ldr	x8, [x0, #0x8]
10078c400:     	ldr	x8, [x8, #0x30]
10078c404:     	blr	x8
10078c408:     	cbz	x21, 0x10078c42c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x740>
10078c40c:     	ldr	x8, [x21]
10078c410:     	subs	x8, x8, #0x1
10078c414:     	str	x8, [x21]
10078c418:     	b.ne	0x10078c42c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x740>
10078c41c:     	ldr	x8, [x21, #0x8]
10078c420:     	ldr	x8, [x8, #0x30]
10078c424:     	mov	x0, x21
10078c428:     	blr	x8
10078c42c:     	mov	x24, #0x0               ; =0
10078c430:     	cbz	x19, 0x10078c454 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x768>
10078c434:     	ldr	x8, [x19]
10078c438:     	subs	x8, x8, #0x1
10078c43c:     	str	x8, [x19]
10078c440:     	b.ne	0x10078c454 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x768>
10078c444:     	ldr	x8, [x19, #0x8]
10078c448:     	ldr	x8, [x8, #0x30]
10078c44c:     	mov	x0, x19
10078c450:     	blr	x8
10078c454:     	ldur	x8, [x29, #-0x60]
10078c458:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078c45c:     	ldr	x9, [x9, #0x10]
10078c460:     	ldr	x9, [x9]
10078c464:     	cmp	x9, x8
10078c468:     	b.ne	0x10078cbbc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xed0>
10078c46c:     	mov	x0, x24
10078c470:     	ldp	x29, x30, [sp, #0x150]
10078c474:     	ldp	x20, x19, [sp, #0x140]
10078c478:     	ldp	x22, x21, [sp, #0x130]
10078c47c:     	ldp	x24, x23, [sp, #0x120]
10078c480:     	ldp	x26, x25, [sp, #0x110]
10078c484:     	ldp	x28, x27, [sp, #0x100]
10078c488:     	add	sp, sp, #0x160
10078c48c:     	ret
10078c490:     	ldr	x8, [x0, #0x8]
10078c494:     	ldr	x8, [x8, #0x30]
10078c498:     	blr	x8
10078c49c:     	ldr	x8, [x21]
10078c4a0:     	subs	x8, x8, #0x1
10078c4a4:     	str	x8, [x21]
10078c4a8:     	b.ne	0x10078c33c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x650>
10078c4ac:     	b	0x10078c32c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x640>
10078c4b0:     	ldr	x2, [x28, #0xd30]
10078c4b4:     	mov	x0, x20
10078c4b8:     	mov	x1, x19
10078c4bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c4c0:     	mov	x24, x0
10078c4c4:     	cbz	x0, 0x10078c1c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d8>
10078c4c8:     	ldr	x2, [x26, #0x160]
10078c4cc:     	mov	x0, x20
10078c4d0:     	mov	x1, x24
10078c4d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c4d8:     	mov	x25, x0
10078c4dc:     	ldr	x8, [x24]
10078c4e0:     	subs	x8, x8, #0x1
10078c4e4:     	str	x8, [x24]
10078c4e8:     	b.ne	0x10078c4fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x810>
10078c4ec:     	ldr	x8, [x24, #0x8]
10078c4f0:     	ldr	x8, [x8, #0x30]
10078c4f4:     	mov	x0, x24
10078c4f8:     	blr	x8
10078c4fc:     	cbz	x25, 0x10078c1c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d4>
10078c500:     	mov	w8, #0x22               ; =34
10078c504:     	str	w8, [x22, #0x28]
10078c508:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c50c:     	ldr	x2, [x8, #0xd40]
10078c510:     	mov	x0, x20
10078c514:     	mov	x1, x25
10078c518:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078c51c:     	mov	x24, x0
10078c520:     	ldr	x8, [x25]
10078c524:     	subs	x8, x8, #0x1
10078c528:     	str	x8, [x25]
10078c52c:     	b.ne	0x10078c540 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x854>
10078c530:     	ldr	x8, [x25, #0x8]
10078c534:     	ldr	x8, [x8, #0x30]
10078c538:     	mov	x0, x25
10078c53c:     	blr	x8
10078c540:     	cbz	x24, 0x10078c1c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x4d8>
10078c544:     	mov	x0, x24
10078c548:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078c54c:     	cmn	w0, #0x1
10078c550:     	b.eq	0x10078c630 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x944>
10078c554:     	ldr	x8, [x24]
10078c558:     	subs	x8, x8, #0x1
10078c55c:     	str	x8, [x24]
10078c560:     	b.ne	0x10078c57c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x890>
10078c564:     	ldr	x8, [x24, #0x8]
10078c568:     	ldr	x8, [x8, #0x30]
10078c56c:     	mov	x25, x0
10078c570:     	mov	x0, x24
10078c574:     	blr	x8
10078c578:     	mov	x0, x25
10078c57c:     	cbz	w0, 0x10078c674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x988>
10078c580:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10078c584:     	add	x25, x25, #0xbf0
10078c588:     	ldp	x26, x1, [x25, #0x158]
10078c58c:     	mov	x0, x20
10078c590:     	bl	0x10240e0dc <_DICT_COPY>
10078c594:     	mov	x24, x0
10078c598:     	mov	w8, #0x23               ; =35
10078c59c:     	str	w8, [x22, #0x28]
10078c5a0:     	stp	x26, x0, [x29, #-0x80]
10078c5a4:     	ldr	x2, [x25]
10078c5a8:     	sub	x3, x29, #0x80
10078c5ac:     	mov	x0, x20
10078c5b0:     	mov	x1, x19
10078c5b4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078c5b8:     	ldr	x9, [x24]
10078c5bc:     	subs	x9, x9, #0x1
10078c5c0:     	str	x9, [x24]
10078c5c4:     	b.ne	0x10078c5e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x8f8>
10078c5c8:     	mov	x8, x24
10078c5cc:     	ldr	x9, [x24, #0x8]
10078c5d0:     	ldr	x9, [x9, #0x30]
10078c5d4:     	mov	x24, x0
10078c5d8:     	mov	x0, x8
10078c5dc:     	blr	x9
10078c5e0:     	mov	x0, x24
10078c5e4:     	cbz	x0, 0x10078c60c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x920>
10078c5e8:     	ldr	x8, [x0]
10078c5ec:     	subs	x8, x8, #0x1
10078c5f0:     	str	x8, [x0]
10078c5f4:     	b.ne	0x10078c604 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x918>
10078c5f8:     	ldr	x8, [x0, #0x8]
10078c5fc:     	ldr	x8, [x8, #0x30]
10078c600:     	blr	x8
10078c604:     	mov	x21, #0x0               ; =0
10078c608:     	b	0x10078befc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x210>
10078c60c:     	mov	x24, #0x0               ; =0
10078c610:     	ldr	q0, [x20, #0x60]
10078c614:     	str	q0, [sp, #0x90]
10078c618:     	ldr	x25, [x20, #0x70]
10078c61c:     	str	x25, [sp, #0xa0]
10078c620:     	stp	xzr, xzr, [x20, #0x68]
10078c624:     	str	xzr, [x20, #0x60]
10078c628:     	mov	w1, #0x23               ; =35
10078c62c:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078c630:     	ldr	q0, [x20, #0x60]
10078c634:     	str	q0, [sp, #0x90]
10078c638:     	ldr	x25, [x20, #0x70]
10078c63c:     	str	x25, [sp, #0xa0]
10078c640:     	stp	xzr, xzr, [x20, #0x68]
10078c644:     	str	xzr, [x20, #0x60]
10078c648:     	ldr	x8, [x24]
10078c64c:     	subs	x8, x8, #0x1
10078c650:     	str	x8, [x24]
10078c654:     	b.ne	0x10078c668 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x97c>
10078c658:     	ldr	x8, [x24, #0x8]
10078c65c:     	ldr	x8, [x8, #0x30]
10078c660:     	mov	x0, x24
10078c664:     	blr	x8
10078c668:     	mov	x24, #0x0               ; =0
10078c66c:     	mov	w1, #0x22               ; =34
10078c670:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078c674:     	ldr	x2, [x28, #0xd30]
10078c678:     	mov	x0, x20
10078c67c:     	mov	x1, x19
10078c680:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c684:     	cbz	x0, 0x10078c7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xad0>
10078c688:     	mov	x25, x0
10078c68c:     	ldr	x2, [x26, #0x160]
10078c690:     	mov	x0, x20
10078c694:     	mov	x1, x25
10078c698:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c69c:     	mov	x24, x0
10078c6a0:     	ldr	x8, [x25]
10078c6a4:     	subs	x8, x8, #0x1
10078c6a8:     	str	x8, [x25]
10078c6ac:     	b.ne	0x10078c6c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x9d4>
10078c6b0:     	ldr	x8, [x25, #0x8]
10078c6b4:     	ldr	x8, [x8, #0x30]
10078c6b8:     	mov	x0, x25
10078c6bc:     	blr	x8
10078c6c0:     	cbz	x24, 0x10078c7c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xad4>
10078c6c4:     	mov	w8, #0x25               ; =37
10078c6c8:     	str	w8, [x22, #0x28]
10078c6cc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c6d0:     	ldr	x2, [x8, #0xd58]
10078c6d4:     	mov	x0, x20
10078c6d8:     	mov	x1, x24
10078c6dc:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10078c6e0:     	mov	x25, x0
10078c6e4:     	ldr	x8, [x24]
10078c6e8:     	subs	x8, x8, #0x1
10078c6ec:     	str	x8, [x24]
10078c6f0:     	b.ne	0x10078c704 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xa18>
10078c6f4:     	ldr	x8, [x24, #0x8]
10078c6f8:     	ldr	x8, [x8, #0x30]
10078c6fc:     	mov	x0, x24
10078c700:     	blr	x8
10078c704:     	cbz	x25, 0x10078c7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xad0>
10078c708:     	mov	w8, #0x25               ; =37
10078c70c:     	str	w8, [x22, #0x28]
10078c710:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c714:     	add	x8, x8, #0xd60
10078c718:     	ldp	x2, x8, [x8]
10078c71c:     	ldr	x3, [x8, #0x18]
10078c720:     	mov	x0, x20
10078c724:     	mov	x1, x25
10078c728:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078c72c:     	mov	x24, x0
10078c730:     	ldr	x8, [x25]
10078c734:     	subs	x8, x8, #0x1
10078c738:     	str	x8, [x25]
10078c73c:     	b.ne	0x10078c750 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xa64>
10078c740:     	ldr	x8, [x25, #0x8]
10078c744:     	ldr	x8, [x8, #0x30]
10078c748:     	mov	x0, x25
10078c74c:     	blr	x8
10078c750:     	cbz	x24, 0x10078c7c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xad4>
10078c754:     	ldr	x8, [x21, #0xd8]
10078c758:     	ldr	x1, [x8, #0x10]
10078c75c:     	cbz	x1, 0x10078c7e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xaf4>
10078c760:     	mov	w8, #0x27               ; =39
10078c764:     	str	w8, [x22, #0x28]
10078c768:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c76c:     	ldr	x2, [x8, #0xd78]
10078c770:     	mov	x0, x20
10078c774:     	mov	x3, x24
10078c778:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078c77c:     	cbz	x0, 0x10078c834 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb48>
10078c780:     	ldr	x8, [x0]
10078c784:     	subs	x8, x8, #0x1
10078c788:     	str	x8, [x0]
10078c78c:     	b.ne	0x10078c79c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xab0>
10078c790:     	ldr	x8, [x0, #0x8]
10078c794:     	ldr	x8, [x8, #0x30]
10078c798:     	blr	x8
10078c79c:     	ldr	x0, [x20, #0x38]
10078c7a0:     	bl	0x100788be4 <_popFrameStack>
10078c7a4:     	ldr	x8, [x24]
10078c7a8:     	add	x8, x8, #0x1
10078c7ac:     	str	x8, [x24]
10078c7b0:     	mov	x21, x24
10078c7b4:     	cbnz	x23, 0x10078bf80 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x294>
10078c7b8:     	b	0x10078bfa0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x2b4>
10078c7bc:     	mov	x24, #0x0               ; =0
10078c7c0:     	ldr	q0, [x20, #0x60]
10078c7c4:     	str	q0, [sp, #0x90]
10078c7c8:     	ldr	x25, [x20, #0x70]
10078c7cc:     	str	x25, [sp, #0xa0]
10078c7d0:     	stp	xzr, xzr, [x20, #0x68]
10078c7d4:     	str	xzr, [x20, #0x60]
10078c7d8:     	mov	w1, #0x25               ; =37
10078c7dc:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078c7e0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c7e4:     	ldr	x2, [x8, #0xd70]
10078c7e8:     	add	x1, sp, #0x90
10078c7ec:     	mov	x0, x20
10078c7f0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10078c7f4:     	ldr	x8, [sp, #0x90]
10078c7f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078c7fc:     	ldr	x9, [x9, #0x388]
10078c800:     	cmp	x8, x9
10078c804:     	b.eq	0x10078c824 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb38>
10078c808:     	cbz	x8, 0x10078c824 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb38>
10078c80c:     	add	x8, sp, #0x90
10078c810:     	add	x1, sp, #0x90
10078c814:     	orr	x2, x8, #0x8
10078c818:     	add	x3, x8, #0x10
10078c81c:     	mov	x0, x20
10078c820:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10078c824:     	ldr	x1, [sp, #0x98]
10078c828:     	ldr	x0, [x20, #0x140]
10078c82c:     	bl	0x10078cbd0 <_CHAIN_EXCEPTION>
10078c830:     	b	0x10078c84c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb60>
10078c834:     	ldr	q0, [x20, #0x60]
10078c838:     	str	q0, [sp, #0x90]
10078c83c:     	ldr	x8, [x20, #0x70]
10078c840:     	str	x8, [sp, #0xa0]
10078c844:     	stp	xzr, xzr, [x20, #0x68]
10078c848:     	str	xzr, [x20, #0x60]
10078c84c:     	ldr	q0, [sp, #0x90]
10078c850:     	stur	q0, [x29, #-0x80]
10078c854:     	ldr	x8, [sp, #0xa0]
10078c858:     	stur	x8, [x29, #-0x70]
10078c85c:     	stp	xzr, xzr, [sp, #0x98]
10078c860:     	str	xzr, [sp, #0x90]
10078c864:     	ldr	x8, [x20, #0x140]
10078c868:     	str	x8, [sp, #0x48]
10078c86c:     	cbz	x8, 0x10078c880 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xb94>
10078c870:     	ldr	x9, [sp, #0x48]
10078c874:     	ldr	x8, [x9]
10078c878:     	add	x8, x8, #0x1
10078c87c:     	str	x8, [x9]
10078c880:     	ldur	x26, [x29, #-0x70]
10078c884:     	mov	x0, x22
10078c888:     	mov	w1, #0x27               ; =39
10078c88c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078c890:     	mov	x25, x0
10078c894:     	cbz	x26, 0x10078c8a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xbbc>
10078c898:     	str	x26, [x25, #0x10]
10078c89c:     	ldr	x8, [x26]
10078c8a0:     	add	x8, x8, #0x1
10078c8a4:     	str	x8, [x26]
10078c8a8:     	ldur	x0, [x29, #-0x70]
10078c8ac:     	cbz	x0, 0x10078c8cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xbe0>
10078c8b0:     	ldr	x8, [x0]
10078c8b4:     	subs	x8, x8, #0x1
10078c8b8:     	str	x8, [x0]
10078c8bc:     	b.ne	0x10078c8cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xbe0>
10078c8c0:     	ldr	x8, [x0, #0x8]
10078c8c4:     	ldr	x8, [x8, #0x30]
10078c8c8:     	blr	x8
10078c8cc:     	stur	x25, [x29, #-0x70]
10078c8d0:     	sub	x1, x29, #0x80
10078c8d4:     	mov	x0, x20
10078c8d8:     	bl	0x10078ba78 <_PUBLISH_CURRENT_EXCEPTION>
10078c8dc:     	ldr	x8, [x20, #0x140]
10078c8e0:     	ldr	x1, [x8, #0x8]
10078c8e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078c8e8:     	ldr	x8, [x8, #0x170]
10078c8ec:     	ldr	x2, [x8]
10078c8f0:     	mov	x0, x20
10078c8f4:     	bl	0x10078bbb8 <_EXCEPTION_MATCH_BOOL>
10078c8f8:     	cbz	w0, 0x10078ca54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd68>
10078c8fc:     	ldr	x25, [x20, #0x140]
10078c900:     	ldr	x8, [x25]
10078c904:     	add	x8, x8, #0x1
10078c908:     	str	x8, [x25]
10078c90c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c910:     	ldr	x2, [x8, #0xbf0]
10078c914:     	mov	x0, x20
10078c918:     	mov	x1, x19
10078c91c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078c920:     	cbz	x0, 0x10078cafc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe10>
10078c924:     	mov	x26, x0
10078c928:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078c92c:     	add	x8, x8, #0xd80
10078c930:     	ldp	x9, x8, [x8]
10078c934:     	stp	x8, x9, [sp, #0x30]
10078c938:     	mov	x0, x25
10078c93c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10078c940:     	cbz	x0, 0x10078ca88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd9c>
10078c944:     	mov	x28, x0
10078c948:     	mov	w0, #0x1                ; =1
10078c94c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078c950:     	str	x0, [sp, #0x40]
10078c954:     	ldr	x1, [sp, #0x30]
10078c958:     	mov	x2, x28
10078c95c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078c960:     	ldr	x8, [x28]
10078c964:     	subs	x8, x8, #0x1
10078c968:     	str	x8, [x28]
10078c96c:     	b.ne	0x10078c980 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xc94>
10078c970:     	ldr	x8, [x28, #0x8]
10078c974:     	ldr	x8, [x8, #0x30]
10078c978:     	mov	x0, x28
10078c97c:     	blr	x8
10078c980:     	mov	w8, #0x29               ; =41
10078c984:     	str	w8, [x22, #0x28]
10078c988:     	ldp	x9, x8, [sp, #0x38]
10078c98c:     	stp	x9, x8, [x29, #-0xa0]
10078c990:     	sub	x2, x29, #0xa0
10078c994:     	mov	x0, x20
10078c998:     	mov	x1, x26
10078c99c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078c9a0:     	mov	x28, x0
10078c9a4:     	ldr	x8, [x26]
10078c9a8:     	subs	x8, x8, #0x1
10078c9ac:     	str	x8, [x26]
10078c9b0:     	b.eq	0x10078cac4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xdd8>
10078c9b4:     	ldr	x9, [sp, #0x40]
10078c9b8:     	ldr	x8, [x9]
10078c9bc:     	subs	x8, x8, #0x1
10078c9c0:     	str	x8, [x9]
10078c9c4:     	b.eq	0x10078cae8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xdfc>
10078c9c8:     	cbz	x28, 0x10078cafc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe10>
10078c9cc:     	ldr	x8, [x28]
10078c9d0:     	subs	x8, x8, #0x1
10078c9d4:     	str	x8, [x28]
10078c9d8:     	b.ne	0x10078c9ec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd00>
10078c9dc:     	ldr	x8, [x28, #0x8]
10078c9e0:     	ldr	x8, [x8, #0x30]
10078c9e4:     	mov	x0, x28
10078c9e8:     	blr	x8
10078c9ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078c9f0:     	ldr	x8, [x8, #0x388]
10078c9f4:     	ldr	x9, [x8]
10078c9f8:     	add	x9, x9, #0x1
10078c9fc:     	str	x9, [x8]
10078ca00:     	ldr	x8, [x25]
10078ca04:     	subs	x8, x8, #0x1
10078ca08:     	str	x8, [x25]
10078ca0c:     	b.ne	0x10078ca20 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd34>
10078ca10:     	ldr	x8, [x25, #0x8]
10078ca14:     	ldr	x8, [x8, #0x30]
10078ca18:     	mov	x0, x25
10078ca1c:     	blr	x8
10078ca20:     	ldr	x0, [x20, #0x140]
10078ca24:     	ldr	x8, [sp, #0x48]
10078ca28:     	str	x8, [x20, #0x140]
10078ca2c:     	cbz	x0, 0x10078ca4c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd60>
10078ca30:     	ldr	x8, [x0]
10078ca34:     	subs	x8, x8, #0x1
10078ca38:     	str	x8, [x0]
10078ca3c:     	b.ne	0x10078ca4c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd60>
10078ca40:     	ldr	x8, [x0, #0x8]
10078ca44:     	ldr	x8, [x8, #0x30]
10078ca48:     	blr	x8
10078ca4c:     	mov	x21, x24
10078ca50:     	b	0x10078bf10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x224>
10078ca54:     	add	x1, sp, #0x90
10078ca58:     	mov	x0, x20
10078ca5c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078ca60:     	tbz	w0, #0x0, 0x10078cbc0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xed4>
10078ca64:     	mov	w26, #0x0               ; =0
10078ca68:     	ldr	x8, [sp, #0xa0]
10078ca6c:     	cbz	x8, 0x10078cb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe74>
10078ca70:     	ldr	x9, [x8, #0x18]
10078ca74:     	cmp	x9, x22
10078ca78:     	b.ne	0x10078cb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe74>
10078ca7c:     	ldr	w8, [x8, #0x24]
10078ca80:     	str	w8, [x22, #0x28]
10078ca84:     	b	0x10078cb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe74>
10078ca88:     	ldr	q0, [x20, #0x60]
10078ca8c:     	str	q0, [sp, #0x90]
10078ca90:     	ldr	x8, [x20, #0x70]
10078ca94:     	str	x8, [sp, #0xa0]
10078ca98:     	stp	xzr, xzr, [x20, #0x68]
10078ca9c:     	str	xzr, [x20, #0x60]
10078caa0:     	ldr	x8, [x26]
10078caa4:     	subs	x8, x8, #0x1
10078caa8:     	str	x8, [x26]
10078caac:     	b.ne	0x10078cb14 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe28>
10078cab0:     	ldr	x8, [x26, #0x8]
10078cab4:     	ldr	x8, [x8, #0x30]
10078cab8:     	mov	x0, x26
10078cabc:     	blr	x8
10078cac0:     	b	0x10078cb14 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe28>
10078cac4:     	ldr	x8, [x26, #0x8]
10078cac8:     	ldr	x8, [x8, #0x30]
10078cacc:     	mov	x0, x26
10078cad0:     	blr	x8
10078cad4:     	ldr	x9, [sp, #0x40]
10078cad8:     	ldr	x8, [x9]
10078cadc:     	subs	x8, x8, #0x1
10078cae0:     	str	x8, [x9]
10078cae4:     	b.ne	0x10078c9c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xcdc>
10078cae8:     	ldr	x0, [sp, #0x40]
10078caec:     	ldr	x8, [x0, #0x8]
10078caf0:     	ldr	x8, [x8, #0x30]
10078caf4:     	blr	x8
10078caf8:     	cbnz	x28, 0x10078c9cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xce0>
10078cafc:     	ldr	q0, [x20, #0x60]
10078cb00:     	str	q0, [sp, #0x90]
10078cb04:     	ldr	x8, [x20, #0x70]
10078cb08:     	str	x8, [sp, #0xa0]
10078cb0c:     	stp	xzr, xzr, [x20, #0x68]
10078cb10:     	str	xzr, [x20, #0x60]
10078cb14:     	ldr	q0, [sp, #0x90]
10078cb18:     	stur	q0, [x29, #-0xa0]
10078cb1c:     	ldr	x8, [sp, #0xa0]
10078cb20:     	stur	x8, [x29, #-0x90]
10078cb24:     	stp	xzr, xzr, [sp, #0x98]
10078cb28:     	str	xzr, [sp, #0x90]
10078cb2c:     	ldr	x8, [x25]
10078cb30:     	subs	x8, x8, #0x1
10078cb34:     	str	x8, [x25]
10078cb38:     	b.ne	0x10078cb4c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe60>
10078cb3c:     	ldr	x8, [x25, #0x8]
10078cb40:     	ldr	x8, [x8, #0x30]
10078cb44:     	mov	x0, x25
10078cb48:     	blr	x8
10078cb4c:     	ldur	q0, [x29, #-0xa0]
10078cb50:     	str	q0, [sp, #0x90]
10078cb54:     	ldur	x8, [x29, #-0x90]
10078cb58:     	str	x8, [sp, #0xa0]
10078cb5c:     	mov	w26, #0x29              ; =41
10078cb60:     	ldr	q0, [sp, #0x90]
10078cb64:     	str	q0, [sp, #0x70]
10078cb68:     	ldr	x8, [sp, #0xa0]
10078cb6c:     	str	x8, [sp, #0x80]
10078cb70:     	stp	xzr, xzr, [sp, #0x98]
10078cb74:     	str	xzr, [sp, #0x90]
10078cb78:     	ldr	x0, [x20, #0x140]
10078cb7c:     	ldr	x8, [sp, #0x48]
10078cb80:     	str	x8, [x20, #0x140]
10078cb84:     	cbz	x0, 0x10078cba4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xeb8>
10078cb88:     	ldr	x8, [x0]
10078cb8c:     	subs	x8, x8, #0x1
10078cb90:     	str	x8, [x0]
10078cb94:     	b.ne	0x10078cba4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xeb8>
10078cb98:     	ldr	x8, [x0, #0x8]
10078cb9c:     	ldr	x8, [x8, #0x30]
10078cba0:     	blr	x8
10078cba4:     	ldr	q0, [sp, #0x70]
10078cba8:     	str	q0, [sp, #0x90]
10078cbac:     	ldr	x25, [sp, #0x80]
10078cbb0:     	str	x25, [sp, #0xa0]
10078cbb4:     	mov	x1, x26
10078cbb8:     	b	0x10078c22c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0x540>
10078cbbc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10078cbc0:     	mov	w26, #0x26              ; =38
10078cbc4:     	ldr	x8, [sp, #0xa0]
10078cbc8:     	cbnz	x8, 0x10078ca70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xd84>
10078cbcc:     	b	0x10078cb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__3_authenticated+0xe74>

000000010078cca0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET>:
10078cca0:     	sub	sp, sp, #0x70
10078cca4:     	stp	x26, x25, [sp, #0x20]
10078cca8:     	stp	x24, x23, [sp, #0x30]
10078ccac:     	stp	x22, x21, [sp, #0x40]
10078ccb0:     	stp	x20, x19, [sp, #0x50]
10078ccb4:     	stp	x29, x30, [sp, #0x60]
10078ccb8:     	add	x29, sp, #0x60
10078ccbc:     	mov	x20, x0
10078ccc0:     	ldr	x19, [x2]
10078ccc4:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10078ccc8:     	ldr	x21, [x25, #0xb58]
10078cccc:     	cbz	x21, 0x10078cd0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x6c>
10078ccd0:     	ldr	x8, [x21]
10078ccd4:     	cmp	x8, #0x2
10078ccd8:     	b.lt	0x10078cce8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x48>
10078ccdc:     	sub	x8, x8, #0x1
10078cce0:     	str	x8, [x21]
10078cce4:     	b	0x10078cd0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x6c>
10078cce8:     	ldr	x9, [x21, #0x10]
10078ccec:     	cbz	x9, 0x10078cd34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x94>
10078ccf0:     	subs	x8, x8, #0x1
10078ccf4:     	str	x8, [x21]
10078ccf8:     	b.ne	0x10078cd0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x6c>
10078ccfc:     	ldr	x8, [x21, #0x8]
10078cd00:     	ldr	x8, [x8, #0x30]
10078cd04:     	mov	x0, x21
10078cd08:     	blr	x8
10078cd0c:     	adrp	x22, 0x102601000 <__MergedGlobals.99+0x290>
10078cd10:     	add	x22, x22, #0xb00
10078cd14:     	ldr	x1, [x22]
10078cd18:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078cd1c:     	ldr	x2, [x8, #0xa50]
10078cd20:     	mov	x0, x20
10078cd24:     	mov	w3, #0x8                ; =8
10078cd28:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10078cd2c:     	mov	x21, x0
10078cd30:     	str	x0, [x22, #0x58]
10078cd34:     	ldr	x9, [x20, #0x38]
10078cd38:     	add	x10, x21, #0x58
10078cd3c:     	ldr	x8, [x9, #0x8]
10078cd40:     	str	x8, [x21, #0x88]
10078cd44:     	str	x10, [x9, #0x8]
10078cd48:     	cbz	x8, 0x10078cd94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0xf4>
10078cd4c:     	ldrb	w9, [x8, #0x45]
10078cd50:     	cmp	w9, #0x1
10078cd54:     	b.eq	0x10078cd74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0xd4>
10078cd58:     	ldr	x9, [x8, #0x38]
10078cd5c:     	ldr	x10, [x8, #0x20]
10078cd60:     	ldrsw	x11, [x10, #0xa8]
10078cd64:     	add	x10, x10, x11, lsl #1
10078cd68:     	add	x10, x10, #0xb8
10078cd6c:     	cmp	x9, x10
10078cd70:     	b.lo	0x10078cd94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0xf4>
10078cd74:     	ldr	x9, [x21, #0x80]
10078cd78:     	cbz	x9, 0x10078cd94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0xf4>
10078cd7c:     	ldr	x8, [x8, #0x28]
10078cd80:     	str	x8, [x9, #0x10]
10078cd84:     	cbz	x8, 0x10078cd94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0xf4>
10078cd88:     	ldr	x9, [x8]
10078cd8c:     	add	x9, x9, #0x1
10078cd90:     	str	x9, [x8]
10078cd94:     	str	wzr, [x21, #0x40]
10078cd98:     	ldr	x8, [x21]
10078cd9c:     	add	x8, x8, #0x1
10078cda0:     	str	x8, [x21]
10078cda4:     	mov	w23, #0x2e              ; =46
10078cda8:     	str	w23, [x21, #0x28]
10078cdac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078cdb0:     	ldr	x2, [x8, #0xc00]
10078cdb4:     	mov	x0, x20
10078cdb8:     	mov	x1, x19
10078cdbc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10078cdc0:     	cbz	x0, 0x10078cebc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x21c>
10078cdc4:     	ldr	x8, [x0]
10078cdc8:     	subs	x8, x8, #0x1
10078cdcc:     	str	x8, [x0]
10078cdd0:     	b.eq	0x10078cde8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x148>
10078cdd4:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078cdd8:     	ldr	x22, [x22, #0x388]
10078cddc:     	cmp	x0, x22
10078cde0:     	b.ne	0x10078ce0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x16c>
10078cde4:     	b	0x10078ce54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x1b4>
10078cde8:     	ldr	x8, [x0, #0x8]
10078cdec:     	ldr	x8, [x8, #0x30]
10078cdf0:     	mov	x22, x0
10078cdf4:     	blr	x8
10078cdf8:     	mov	x0, x22
10078cdfc:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ce00:     	ldr	x22, [x22, #0x388]
10078ce04:     	cmp	x0, x22
10078ce08:     	b.eq	0x10078ce54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x1b4>
10078ce0c:     	mov	w23, #0x2f              ; =47
10078ce10:     	str	w23, [x21, #0x28]
10078ce14:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ce18:     	add	x8, x8, #0xbf0
10078ce1c:     	ldr	x2, [x8]
10078ce20:     	ldr	x8, [x8, #0x1a0]
10078ce24:     	ldr	x3, [x8, #0x18]
10078ce28:     	mov	x0, x20
10078ce2c:     	mov	x1, x19
10078ce30:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078ce34:     	cbz	x0, 0x10078cebc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x21c>
10078ce38:     	ldr	x8, [x0]
10078ce3c:     	subs	x8, x8, #0x1
10078ce40:     	str	x8, [x0]
10078ce44:     	b.ne	0x10078ce54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x1b4>
10078ce48:     	ldr	x8, [x0, #0x8]
10078ce4c:     	ldr	x8, [x8, #0x30]
10078ce50:     	blr	x8
10078ce54:     	ldr	x8, [x20, #0x38]
10078ce58:     	ldr	x9, [x8, #0x8]
10078ce5c:     	ldp	x20, x9, [x9, #0x28]
10078ce60:     	str	x9, [x8, #0x8]
10078ce64:     	mov	w8, #-0x1               ; =-1
10078ce68:     	str	w8, [x20, #0x40]
10078ce6c:     	ldr	x0, [x20, #0x10]
10078ce70:     	cbz	x0, 0x10078ce88 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x1e8>
10078ce74:     	str	xzr, [x20, #0x10]
10078ce78:     	ldr	x8, [x0]
10078ce7c:     	subs	x8, x8, #0x1
10078ce80:     	str	x8, [x0]
10078ce84:     	b.eq	0x10078d0cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x42c>
10078ce88:     	ldr	x8, [x20]
10078ce8c:     	subs	x8, x8, #0x1
10078ce90:     	str	x8, [x20]
10078ce94:     	b.ne	0x10078cea8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x208>
10078ce98:     	ldr	x8, [x20, #0x8]
10078ce9c:     	ldr	x8, [x8, #0x30]
10078cea0:     	mov	x0, x20
10078cea4:     	blr	x8
10078cea8:     	str	xzr, [x20, #0x88]
10078ceac:     	ldr	x8, [x22]
10078ceb0:     	add	x8, x8, #0x1
10078ceb4:     	str	x8, [x22]
10078ceb8:     	b	0x10078d08c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3ec>
10078cebc:     	ldr	q0, [x20, #0x60]
10078cec0:     	str	q0, [sp, #0x10]
10078cec4:     	ldr	x24, [x20, #0x70]
10078cec8:     	stp	xzr, xzr, [x20, #0x68]
10078cecc:     	str	xzr, [x20, #0x60]
10078ced0:     	cbz	x24, 0x10078cf10 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x270>
10078ced4:     	ldr	x8, [x24, #0x18]
10078ced8:     	cmp	x8, x21
10078cedc:     	b.eq	0x10078cf24 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x284>
10078cee0:     	mov	x0, x21
10078cee4:     	mov	x1, x23
10078cee8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078ceec:     	mov	x22, x0
10078cef0:     	str	x24, [x0, #0x10]
10078cef4:     	ldr	x8, [x24]
10078cef8:     	cbnz	x8, 0x10078cf28 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x288>
10078cefc:     	ldr	x8, [x24, #0x8]
10078cf00:     	ldr	x8, [x8, #0x30]
10078cf04:     	mov	x0, x24
10078cf08:     	blr	x8
10078cf0c:     	b	0x10078cf28 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x288>
10078cf10:     	mov	x0, x21
10078cf14:     	mov	x1, x23
10078cf18:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078cf1c:     	mov	x22, x0
10078cf20:     	b	0x10078cf28 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x288>
10078cf24:     	mov	x22, x24
10078cf28:     	str	x19, [sp]
10078cf2c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10078cf30:     	add	x1, x1, #0xb26
10078cf34:     	mov	x0, x21
10078cf38:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078cf3c:     	ldr	x0, [x25, #0xb58]
10078cf40:     	cmp	x21, x0
10078cf44:     	b.ne	0x10078cf68 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x2c8>
10078cf48:     	ldr	x8, [x0]
10078cf4c:     	subs	x8, x8, #0x1
10078cf50:     	str	x8, [x0]
10078cf54:     	b.ne	0x10078cf64 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x2c4>
10078cf58:     	ldr	x8, [x0, #0x8]
10078cf5c:     	ldr	x8, [x8, #0x30]
10078cf60:     	blr	x8
10078cf64:     	str	xzr, [x25, #0xb58]
10078cf68:     	ldr	x8, [x20, #0x38]
10078cf6c:     	ldr	x9, [x8, #0x8]
10078cf70:     	ldp	x21, x9, [x9, #0x28]
10078cf74:     	str	x9, [x8, #0x8]
10078cf78:     	mov	w8, #-0x1               ; =-1
10078cf7c:     	str	w8, [x21, #0x40]
10078cf80:     	ldr	x0, [x21, #0x10]
10078cf84:     	cbz	x0, 0x10078cf9c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x2fc>
10078cf88:     	str	xzr, [x21, #0x10]
10078cf8c:     	ldr	x8, [x0]
10078cf90:     	subs	x8, x8, #0x1
10078cf94:     	str	x8, [x0]
10078cf98:     	b.eq	0x10078cfdc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x33c>
10078cf9c:     	ldr	x8, [x21]
10078cfa0:     	subs	x8, x8, #0x1
10078cfa4:     	str	x8, [x21]
10078cfa8:     	b.eq	0x10078cff8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x358>
10078cfac:     	str	xzr, [x21, #0x88]
10078cfb0:     	ldr	x8, [x19]
10078cfb4:     	subs	x8, x8, #0x1
10078cfb8:     	str	x8, [x19]
10078cfbc:     	b.eq	0x10078d01c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x37c>
10078cfc0:     	ldp	x0, x21, [x20, #0x60]
10078cfc4:     	ldr	x19, [x20, #0x70]
10078cfc8:     	ldr	q0, [sp, #0x10]
10078cfcc:     	str	q0, [x20, #0x60]
10078cfd0:     	str	x22, [x20, #0x70]
10078cfd4:     	cbnz	x0, 0x10078d044 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3a4>
10078cfd8:     	b	0x10078d060 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3c0>
10078cfdc:     	ldr	x8, [x0, #0x8]
10078cfe0:     	ldr	x8, [x8, #0x30]
10078cfe4:     	blr	x8
10078cfe8:     	ldr	x8, [x21]
10078cfec:     	subs	x8, x8, #0x1
10078cff0:     	str	x8, [x21]
10078cff4:     	b.ne	0x10078cfac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x30c>
10078cff8:     	ldr	x8, [x21, #0x8]
10078cffc:     	ldr	x8, [x8, #0x30]
10078d000:     	mov	x0, x21
10078d004:     	blr	x8
10078d008:     	str	xzr, [x21, #0x88]
10078d00c:     	ldr	x8, [x19]
10078d010:     	subs	x8, x8, #0x1
10078d014:     	str	x8, [x19]
10078d018:     	b.ne	0x10078cfc0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x320>
10078d01c:     	ldr	x8, [x19, #0x8]
10078d020:     	ldr	x8, [x8, #0x30]
10078d024:     	mov	x0, x19
10078d028:     	blr	x8
10078d02c:     	ldp	x0, x21, [x20, #0x60]
10078d030:     	ldr	x19, [x20, #0x70]
10078d034:     	ldr	q0, [sp, #0x10]
10078d038:     	str	q0, [x20, #0x60]
10078d03c:     	str	x22, [x20, #0x70]
10078d040:     	cbz	x0, 0x10078d060 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3c0>
10078d044:     	ldr	x8, [x0]
10078d048:     	subs	x8, x8, #0x1
10078d04c:     	str	x8, [x0]
10078d050:     	b.ne	0x10078d060 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3c0>
10078d054:     	ldr	x8, [x0, #0x8]
10078d058:     	ldr	x8, [x8, #0x30]
10078d05c:     	blr	x8
10078d060:     	cbz	x21, 0x10078d084 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3e4>
10078d064:     	ldr	x8, [x21]
10078d068:     	subs	x8, x8, #0x1
10078d06c:     	str	x8, [x21]
10078d070:     	b.ne	0x10078d084 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x3e4>
10078d074:     	ldr	x8, [x21, #0x8]
10078d078:     	ldr	x8, [x8, #0x30]
10078d07c:     	mov	x0, x21
10078d080:     	blr	x8
10078d084:     	mov	x22, #0x0               ; =0
10078d088:     	cbz	x19, 0x10078d0ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x40c>
10078d08c:     	ldr	x8, [x19]
10078d090:     	subs	x8, x8, #0x1
10078d094:     	str	x8, [x19]
10078d098:     	b.ne	0x10078d0ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x40c>
10078d09c:     	ldr	x8, [x19, #0x8]
10078d0a0:     	ldr	x8, [x8, #0x30]
10078d0a4:     	mov	x0, x19
10078d0a8:     	blr	x8
10078d0ac:     	mov	x0, x22
10078d0b0:     	ldp	x29, x30, [sp, #0x60]
10078d0b4:     	ldp	x20, x19, [sp, #0x50]
10078d0b8:     	ldp	x22, x21, [sp, #0x40]
10078d0bc:     	ldp	x24, x23, [sp, #0x30]
10078d0c0:     	ldp	x26, x25, [sp, #0x20]
10078d0c4:     	add	sp, sp, #0x70
10078d0c8:     	ret
10078d0cc:     	ldr	x8, [x0, #0x8]
10078d0d0:     	ldr	x8, [x8, #0x30]
10078d0d4:     	blr	x8
10078d0d8:     	ldr	x8, [x20]
10078d0dc:     	subs	x8, x8, #0x1
10078d0e0:     	str	x8, [x20]
10078d0e4:     	b.ne	0x10078cea8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x208>
10078d0e8:     	b	0x10078ce98 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__4_do_GET+0x1f8>

000000010078d0ec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST>:
10078d0ec:     	stp	x28, x27, [sp, #-0x60]!
10078d0f0:     	stp	x26, x25, [sp, #0x10]
10078d0f4:     	stp	x24, x23, [sp, #0x20]
10078d0f8:     	stp	x22, x21, [sp, #0x30]
10078d0fc:     	stp	x20, x19, [sp, #0x40]
10078d100:     	stp	x29, x30, [sp, #0x50]
10078d104:     	add	x29, sp, #0x50
10078d108:     	sub	sp, sp, #0x1d0
10078d10c:     	mov	x25, x1
10078d110:     	mov	x20, x0
10078d114:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078d118:     	ldr	x8, [x8, #0x10]
10078d11c:     	ldr	x8, [x8]
10078d120:     	stur	x8, [x29, #-0x60]
10078d124:     	ldr	x19, [x2]
10078d128:     	stp	xzr, xzr, [x29, #-0xe0]
10078d12c:     	stur	xzr, [x29, #-0xd0]
10078d130:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078d134:     	ldr	x24, [x26, #0xb60]
10078d138:     	cbz	x24, 0x10078d178 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8c>
10078d13c:     	ldr	x8, [x24]
10078d140:     	cmp	x8, #0x2
10078d144:     	b.lt	0x10078d154 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x68>
10078d148:     	sub	x8, x8, #0x1
10078d14c:     	str	x8, [x24]
10078d150:     	b	0x10078d178 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8c>
10078d154:     	ldr	x9, [x24, #0x10]
10078d158:     	cbz	x9, 0x10078d1a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xb4>
10078d15c:     	subs	x8, x8, #0x1
10078d160:     	str	x8, [x24]
10078d164:     	b.ne	0x10078d178 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8c>
10078d168:     	ldr	x8, [x24, #0x8]
10078d16c:     	ldr	x8, [x8, #0x30]
10078d170:     	mov	x0, x24
10078d174:     	blr	x8
10078d178:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10078d17c:     	add	x21, x21, #0xb08
10078d180:     	ldr	x1, [x21]
10078d184:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078d188:     	ldr	x2, [x8, #0xa50]
10078d18c:     	mov	x0, x20
10078d190:     	mov	w3, #0x58               ; =88
10078d194:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10078d198:     	mov	x24, x0
10078d19c:     	str	x0, [x21, #0x58]
10078d1a0:     	ldr	x9, [x20, #0x38]
10078d1a4:     	add	x10, x24, #0x58
10078d1a8:     	ldr	x8, [x9, #0x8]
10078d1ac:     	str	x8, [x24, #0x88]
10078d1b0:     	str	x10, [x9, #0x8]
10078d1b4:     	cbz	x8, 0x10078d200 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x114>
10078d1b8:     	ldrb	w9, [x8, #0x45]
10078d1bc:     	cmp	w9, #0x1
10078d1c0:     	b.eq	0x10078d1e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf4>
10078d1c4:     	ldr	x9, [x8, #0x38]
10078d1c8:     	ldr	x10, [x8, #0x20]
10078d1cc:     	ldrsw	x11, [x10, #0xa8]
10078d1d0:     	add	x10, x10, x11, lsl #1
10078d1d4:     	add	x10, x10, #0xb8
10078d1d8:     	cmp	x9, x10
10078d1dc:     	b.lo	0x10078d200 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x114>
10078d1e0:     	ldr	x9, [x24, #0x80]
10078d1e4:     	cbz	x9, 0x10078d200 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x114>
10078d1e8:     	ldr	x8, [x8, #0x28]
10078d1ec:     	str	x8, [x9, #0x10]
10078d1f0:     	cbz	x8, 0x10078d200 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x114>
10078d1f4:     	ldr	x9, [x8]
10078d1f8:     	add	x9, x9, #0x1
10078d1fc:     	str	x9, [x8]
10078d200:     	str	wzr, [x24, #0x40]
10078d204:     	ldr	x8, [x24]
10078d208:     	add	x8, x8, #0x1
10078d20c:     	str	x8, [x24]
10078d210:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078d214:     	ldr	x2, [x8, #0xd98]
10078d218:     	mov	x0, x20
10078d21c:     	mov	x1, x19
10078d220:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078d224:     	str	x25, [sp, #0xa0]
10078d228:     	cbz	x0, 0x10078d4a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x3bc>
10078d22c:     	mov	x21, x0
10078d230:     	mov	w8, #0x34               ; =52
10078d234:     	str	w8, [x24, #0x28]
10078d238:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078d23c:     	add	x8, x8, #0xda0
10078d240:     	ldp	x2, x8, [x8]
10078d244:     	ldr	x3, [x8, #0x18]
10078d248:     	mov	x0, x20
10078d24c:     	mov	x1, x21
10078d250:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078d254:     	ldr	x8, [x21]
10078d258:     	subs	x8, x8, #0x1
10078d25c:     	str	x8, [x21]
10078d260:     	b.eq	0x10078d48c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x3a0>
10078d264:     	cbz	x0, 0x10078d4a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x3bc>
10078d268:     	ldr	x8, [x0]
10078d26c:     	subs	x8, x8, #0x1
10078d270:     	str	x8, [x0]
10078d274:     	b.ne	0x10078d284 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x198>
10078d278:     	ldr	x8, [x0, #0x8]
10078d27c:     	ldr	x8, [x8, #0x30]
10078d280:     	blr	x8
10078d284:     	mov	w8, #0x35               ; =53
10078d288:     	str	w8, [x24, #0x28]
10078d28c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078d290:     	ldr	x2, [x8, #0xc00]
10078d294:     	mov	x0, x20
10078d298:     	mov	x1, x19
10078d29c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10078d2a0:     	mov	x27, x0
10078d2a4:     	cbz	x0, 0x10078d868 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x77c>
10078d2a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078d2ac:     	ldr	x9, [x9, #0x388]
10078d2b0:     	ldr	x8, [x9]
10078d2b4:     	add	x8, x8, #0x1
10078d2b8:     	str	x8, [x9]
10078d2bc:     	cmp	x27, x9
10078d2c0:     	b.eq	0x10078d8a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x7b4>
10078d2c4:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
10078d2c8:     	ldr	x2, [x23, #0xd30]
10078d2cc:     	mov	x0, x20
10078d2d0:     	mov	x1, x19
10078d2d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078d2d8:     	mov	x22, x0
10078d2dc:     	cbz	x0, 0x10078da58 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x96c>
10078d2e0:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078d2e4:     	add	x26, x26, #0xf78
10078d2e8:     	ldr	x2, [x26, #0x160]
10078d2ec:     	mov	x0, x20
10078d2f0:     	mov	x1, x22
10078d2f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078d2f8:     	mov	x21, x0
10078d2fc:     	ldr	x8, [x22]
10078d300:     	subs	x8, x8, #0x1
10078d304:     	str	x8, [x22]
10078d308:     	b.ne	0x10078d31c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x230>
10078d30c:     	ldr	x8, [x22, #0x8]
10078d310:     	ldr	x8, [x8, #0x30]
10078d314:     	mov	x0, x22
10078d318:     	blr	x8
10078d31c:     	cbz	x21, 0x10078da90 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9a4>
10078d320:     	mov	w8, #0x3a               ; =58
10078d324:     	str	w8, [x24, #0x28]
10078d328:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078d32c:     	ldr	x2, [x8, #0xdb0]
10078d330:     	mov	x0, x20
10078d334:     	mov	x1, x21
10078d338:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10078d33c:     	mov	x22, x0
10078d340:     	ldr	x8, [x21]
10078d344:     	subs	x8, x8, #0x1
10078d348:     	str	x8, [x21]
10078d34c:     	b.ne	0x10078d360 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x274>
10078d350:     	ldr	x8, [x21, #0x8]
10078d354:     	ldr	x8, [x8, #0x30]
10078d358:     	mov	x0, x21
10078d35c:     	blr	x8
10078d360:     	cbz	x22, 0x10078daa0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9b4>
10078d364:     	mov	x0, x22
10078d368:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
10078d36c:     	mov	x28, x0
10078d370:     	ldr	x8, [x22]
10078d374:     	subs	x8, x8, #0x1
10078d378:     	str	x8, [x22]
10078d37c:     	b.ne	0x10078d390 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2a4>
10078d380:     	ldr	x8, [x22, #0x8]
10078d384:     	ldr	x8, [x8, #0x30]
10078d388:     	mov	x0, x22
10078d38c:     	blr	x8
10078d390:     	cbz	x28, 0x10078da94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9a8>
10078d394:     	ldr	x8, [x28]
10078d398:     	add	x8, x8, #0x1
10078d39c:     	str	x8, [x28]
10078d3a0:     	ldr	x0, [x26, #0x10]
10078d3a4:     	mov	x1, x28
10078d3a8:     	bl	0x102436814 <_RICH_COMPARE_LT_OBJECT_LONG_OBJECT>
10078d3ac:     	mov	x21, x0
10078d3b0:     	cbz	x0, 0x10078d3e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2f8>
10078d3b4:     	mov	x0, x21
10078d3b8:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078d3bc:     	cbz	w0, 0x10078e014 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf28>
10078d3c0:     	cmn	w0, #0x1
10078d3c4:     	b.eq	0x10078d3e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2f8>
10078d3c8:     	bl	0x10078fb44 <_module_var_accessor_backend$services$canvas_mcp_http$MAX_BYTES>
10078d3cc:     	cbz	x0, 0x10078e7e4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16f8>
10078d3d0:     	mov	x1, x0
10078d3d4:     	mov	x0, x28
10078d3d8:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
10078d3dc:     	mov	x22, x0
10078d3e0:     	cbnz	x0, 0x10078e024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf38>
10078d3e4:     	ldr	q0, [x20, #0x60]
10078d3e8:     	stur	q0, [x29, #-0xe0]
10078d3ec:     	ldr	x8, [x20, #0x70]
10078d3f0:     	stur	x8, [x29, #-0xd0]
10078d3f4:     	stp	xzr, xzr, [x20, #0x68]
10078d3f8:     	str	xzr, [x20, #0x60]
10078d3fc:     	ldur	q0, [x29, #-0xe0]
10078d400:     	stur	q0, [x29, #-0x80]
10078d404:     	ldur	x8, [x29, #-0xd0]
10078d408:     	stur	x8, [x29, #-0x70]
10078d40c:     	stp	xzr, xzr, [x29, #-0xd8]
10078d410:     	stur	xzr, [x29, #-0xe0]
10078d414:     	ldr	x8, [x28]
10078d418:     	subs	x8, x8, #0x1
10078d41c:     	str	x8, [x28]
10078d420:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078d424:     	b.ne	0x10078d438 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x34c>
10078d428:     	ldr	x8, [x28, #0x8]
10078d42c:     	ldr	x8, [x8, #0x30]
10078d430:     	mov	x0, x28
10078d434:     	blr	x8
10078d438:     	cbz	x21, 0x10078d45c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x370>
10078d43c:     	ldr	x8, [x21]
10078d440:     	subs	x8, x8, #0x1
10078d444:     	str	x8, [x21]
10078d448:     	b.ne	0x10078d45c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x370>
10078d44c:     	ldr	x8, [x21, #0x8]
10078d450:     	ldr	x8, [x8, #0x30]
10078d454:     	mov	x0, x21
10078d458:     	blr	x8
10078d45c:     	mov	x23, #0x0               ; =0
10078d460:     	mov	x22, #0x0               ; =0
10078d464:     	stp	xzr, xzr, [sp, #0xa8]
10078d468:     	str	xzr, [sp, #0xb8]
10078d46c:     	ldur	q0, [x29, #-0x80]
10078d470:     	stur	q0, [x29, #-0xe0]
10078d474:     	ldur	x8, [x29, #-0x70]
10078d478:     	stur	x8, [x29, #-0xd0]
10078d47c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078d480:     	ldr	x25, [x25, #0x388]
10078d484:     	mov	w1, #0x3b               ; =59
10078d488:     	b	0x10078dad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9ec>
10078d48c:     	ldr	x8, [x21, #0x8]
10078d490:     	ldr	x8, [x8, #0x30]
10078d494:     	mov	x22, x0
10078d498:     	mov	x0, x21
10078d49c:     	blr	x8
10078d4a0:     	mov	x0, x22
10078d4a4:     	cbnz	x22, 0x10078d268 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x17c>
10078d4a8:     	mov	x23, #0x0               ; =0
10078d4ac:     	mov	x22, #0x0               ; =0
10078d4b0:     	stp	xzr, xzr, [sp, #0xa8]
10078d4b4:     	str	xzr, [sp, #0xb8]
10078d4b8:     	mov	x28, #0x0               ; =0
10078d4bc:     	mov	x25, #0x0               ; =0
10078d4c0:     	mov	x27, #0x0               ; =0
10078d4c4:     	ldr	q0, [x20, #0x60]
10078d4c8:     	stur	q0, [x29, #-0xe0]
10078d4cc:     	ldr	x21, [x20, #0x70]
10078d4d0:     	stur	x21, [x29, #-0xd0]
10078d4d4:     	stp	xzr, xzr, [x20, #0x68]
10078d4d8:     	str	xzr, [x20, #0x60]
10078d4dc:     	mov	w1, #0x34               ; =52
10078d4e0:     	cbz	x21, 0x10078d514 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x428>
10078d4e4:     	ldr	x8, [x21, #0x18]
10078d4e8:     	cmp	x8, x24
10078d4ec:     	b.eq	0x10078d550 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x464>
10078d4f0:     	mov	x0, x24
10078d4f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078d4f8:     	str	x21, [x0, #0x10]
10078d4fc:     	ldr	x8, [x21]
10078d500:     	add	x8, x8, #0x1
10078d504:     	str	x8, [x21]
10078d508:     	ldur	x8, [x29, #-0xd0]
10078d50c:     	cbnz	x8, 0x10078d524 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x438>
10078d510:     	b	0x10078d54c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x460>
10078d514:     	mov	x0, x24
10078d518:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078d51c:     	ldur	x8, [x29, #-0xd0]
10078d520:     	cbz	x8, 0x10078d54c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x460>
10078d524:     	ldr	x9, [x8]
10078d528:     	subs	x9, x9, #0x1
10078d52c:     	str	x9, [x8]
10078d530:     	b.ne	0x10078d54c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x460>
10078d534:     	ldr	x9, [x8, #0x8]
10078d538:     	ldr	x9, [x9, #0x30]
10078d53c:     	mov	x21, x0
10078d540:     	mov	x0, x8
10078d544:     	blr	x9
10078d548:     	mov	x0, x21
10078d54c:     	stur	x0, [x29, #-0xd0]
10078d550:     	ldr	x8, [sp, #0xa0]
10078d554:     	ldr	x8, [x8, #0xd8]
10078d558:     	stp	xzr, x8, [sp, #0x48]
10078d55c:     	stp	x22, x23, [sp, #0x38]
10078d560:     	ldp	x8, x9, [sp, #0xa8]
10078d564:     	stp	x8, x9, [sp, #0x28]
10078d568:     	ldr	x8, [sp, #0xb8]
10078d56c:     	stp	x28, x8, [sp, #0x18]
10078d570:     	stp	x27, x25, [sp, #0x8]
10078d574:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10078d578:     	add	x1, x1, #0x2df
10078d57c:     	str	x19, [sp]
10078d580:     	mov	x0, x24
10078d584:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078d588:     	ldr	x0, [x26, #0xb60]
10078d58c:     	cmp	x24, x0
10078d590:     	b.ne	0x10078d5b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x4c8>
10078d594:     	ldr	x8, [x0]
10078d598:     	subs	x8, x8, #0x1
10078d59c:     	str	x8, [x0]
10078d5a0:     	b.ne	0x10078d5b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x4c4>
10078d5a4:     	ldr	x8, [x0, #0x8]
10078d5a8:     	ldr	x8, [x8, #0x30]
10078d5ac:     	blr	x8
10078d5b0:     	str	xzr, [x26, #0xb60]
10078d5b4:     	ldr	x8, [x20, #0x38]
10078d5b8:     	ldr	x9, [x8, #0x8]
10078d5bc:     	ldp	x21, x9, [x9, #0x28]
10078d5c0:     	str	x9, [x8, #0x8]
10078d5c4:     	mov	w8, #-0x1               ; =-1
10078d5c8:     	str	w8, [x21, #0x40]
10078d5cc:     	ldr	x0, [x21, #0x10]
10078d5d0:     	cbz	x0, 0x10078d5e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x4fc>
10078d5d4:     	str	xzr, [x21, #0x10]
10078d5d8:     	ldr	x8, [x0]
10078d5dc:     	subs	x8, x8, #0x1
10078d5e0:     	str	x8, [x0]
10078d5e4:     	b.eq	0x10078d840 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x754>
10078d5e8:     	ldr	x8, [x21]
10078d5ec:     	subs	x8, x8, #0x1
10078d5f0:     	str	x8, [x21]
10078d5f4:     	ldr	x24, [sp, #0xb8]
10078d5f8:     	ldr	x26, [sp, #0xa8]
10078d5fc:     	b.ne	0x10078d610 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x524>
10078d600:     	ldr	x8, [x21, #0x8]
10078d604:     	ldr	x8, [x8, #0x30]
10078d608:     	mov	x0, x21
10078d60c:     	blr	x8
10078d610:     	str	xzr, [x21, #0x88]
10078d614:     	ldur	q0, [x29, #-0xe0]
10078d618:     	str	q0, [sp, #0xc0]
10078d61c:     	ldur	x8, [x29, #-0xd0]
10078d620:     	str	x8, [sp, #0xd0]
10078d624:     	stp	xzr, xzr, [x29, #-0xe0]
10078d628:     	stur	xzr, [x29, #-0xd0]
10078d62c:     	cbz	x27, 0x10078d650 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x564>
10078d630:     	ldr	x8, [x27]
10078d634:     	subs	x8, x8, #0x1
10078d638:     	str	x8, [x27]
10078d63c:     	b.ne	0x10078d650 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x564>
10078d640:     	ldr	x8, [x27, #0x8]
10078d644:     	ldr	x8, [x8, #0x30]
10078d648:     	mov	x0, x27
10078d64c:     	blr	x8
10078d650:     	cbz	x25, 0x10078d674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x588>
10078d654:     	ldr	x8, [x25]
10078d658:     	subs	x8, x8, #0x1
10078d65c:     	str	x8, [x25]
10078d660:     	b.ne	0x10078d674 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x588>
10078d664:     	ldr	x8, [x25, #0x8]
10078d668:     	ldr	x8, [x8, #0x30]
10078d66c:     	mov	x0, x25
10078d670:     	blr	x8
10078d674:     	cbz	x28, 0x10078d698 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5ac>
10078d678:     	ldr	x8, [x28]
10078d67c:     	subs	x8, x8, #0x1
10078d680:     	str	x8, [x28]
10078d684:     	b.ne	0x10078d698 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5ac>
10078d688:     	ldr	x8, [x28, #0x8]
10078d68c:     	ldr	x8, [x8, #0x30]
10078d690:     	mov	x0, x28
10078d694:     	blr	x8
10078d698:     	cbz	x24, 0x10078d6bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5d0>
10078d69c:     	ldr	x8, [x24]
10078d6a0:     	subs	x8, x8, #0x1
10078d6a4:     	str	x8, [x24]
10078d6a8:     	b.ne	0x10078d6bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5d0>
10078d6ac:     	ldr	x8, [x24, #0x8]
10078d6b0:     	ldr	x8, [x8, #0x30]
10078d6b4:     	mov	x0, x24
10078d6b8:     	blr	x8
10078d6bc:     	cbz	x26, 0x10078d6e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5f4>
10078d6c0:     	ldr	x8, [x26]
10078d6c4:     	subs	x8, x8, #0x1
10078d6c8:     	str	x8, [x26]
10078d6cc:     	b.ne	0x10078d6e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x5f4>
10078d6d0:     	ldr	x8, [x26, #0x8]
10078d6d4:     	ldr	x8, [x8, #0x30]
10078d6d8:     	mov	x0, x26
10078d6dc:     	blr	x8
10078d6e0:     	ldr	x0, [sp, #0xb0]
10078d6e4:     	cbz	x0, 0x10078d704 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x618>
10078d6e8:     	ldr	x8, [x0]
10078d6ec:     	subs	x8, x8, #0x1
10078d6f0:     	str	x8, [x0]
10078d6f4:     	b.ne	0x10078d704 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x618>
10078d6f8:     	ldr	x8, [x0, #0x8]
10078d6fc:     	ldr	x8, [x8, #0x30]
10078d700:     	blr	x8
10078d704:     	cbz	x22, 0x10078d728 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x63c>
10078d708:     	ldr	x8, [x22]
10078d70c:     	subs	x8, x8, #0x1
10078d710:     	str	x8, [x22]
10078d714:     	b.ne	0x10078d728 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x63c>
10078d718:     	ldr	x8, [x22, #0x8]
10078d71c:     	ldr	x8, [x8, #0x30]
10078d720:     	mov	x0, x22
10078d724:     	blr	x8
10078d728:     	cbz	x23, 0x10078d74c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x660>
10078d72c:     	ldr	x8, [x23]
10078d730:     	subs	x8, x8, #0x1
10078d734:     	str	x8, [x23]
10078d738:     	b.ne	0x10078d74c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x660>
10078d73c:     	ldr	x8, [x23, #0x8]
10078d740:     	ldr	x8, [x8, #0x30]
10078d744:     	mov	x0, x23
10078d748:     	blr	x8
10078d74c:     	ldr	q0, [sp, #0xc0]
10078d750:     	stur	q0, [x29, #-0xe0]
10078d754:     	ldr	x8, [sp, #0xd0]
10078d758:     	stur	x8, [x29, #-0xd0]
10078d75c:     	ldr	x8, [x19]
10078d760:     	subs	x8, x8, #0x1
10078d764:     	str	x8, [x19]
10078d768:     	b.ne	0x10078d77c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x690>
10078d76c:     	ldr	x8, [x19, #0x8]
10078d770:     	ldr	x8, [x8, #0x30]
10078d774:     	mov	x0, x19
10078d778:     	blr	x8
10078d77c:     	ldur	x8, [x29, #-0xd0]
10078d780:     	ldp	x0, x21, [x20, #0x60]
10078d784:     	ldr	x19, [x20, #0x70]
10078d788:     	ldur	q0, [x29, #-0xe0]
10078d78c:     	str	q0, [x20, #0x60]
10078d790:     	str	x8, [x20, #0x70]
10078d794:     	cbz	x0, 0x10078d7b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x6c8>
10078d798:     	ldr	x8, [x0]
10078d79c:     	subs	x8, x8, #0x1
10078d7a0:     	str	x8, [x0]
10078d7a4:     	b.ne	0x10078d7b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x6c8>
10078d7a8:     	ldr	x8, [x0, #0x8]
10078d7ac:     	ldr	x8, [x8, #0x30]
10078d7b0:     	blr	x8
10078d7b4:     	cbz	x21, 0x10078d7d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x6ec>
10078d7b8:     	ldr	x8, [x21]
10078d7bc:     	subs	x8, x8, #0x1
10078d7c0:     	str	x8, [x21]
10078d7c4:     	b.ne	0x10078d7d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x6ec>
10078d7c8:     	ldr	x8, [x21, #0x8]
10078d7cc:     	ldr	x8, [x8, #0x30]
10078d7d0:     	mov	x0, x21
10078d7d4:     	blr	x8
10078d7d8:     	mov	x0, #0x0                ; =0
10078d7dc:     	cbz	x19, 0x10078d808 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x71c>
10078d7e0:     	ldr	x8, [x19]
10078d7e4:     	subs	x8, x8, #0x1
10078d7e8:     	str	x8, [x19]
10078d7ec:     	b.ne	0x10078d808 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x71c>
10078d7f0:     	ldr	x8, [x19, #0x8]
10078d7f4:     	ldr	x8, [x8, #0x30]
10078d7f8:     	mov	x20, x0
10078d7fc:     	mov	x0, x19
10078d800:     	blr	x8
10078d804:     	mov	x0, x20
10078d808:     	ldur	x8, [x29, #-0x60]
10078d80c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078d810:     	ldr	x9, [x9, #0x10]
10078d814:     	ldr	x9, [x9]
10078d818:     	cmp	x9, x8
10078d81c:     	b.ne	0x10078e854 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1768>
10078d820:     	add	sp, sp, #0x1d0
10078d824:     	ldp	x29, x30, [sp, #0x50]
10078d828:     	ldp	x20, x19, [sp, #0x40]
10078d82c:     	ldp	x22, x21, [sp, #0x30]
10078d830:     	ldp	x24, x23, [sp, #0x20]
10078d834:     	ldp	x26, x25, [sp, #0x10]
10078d838:     	ldp	x28, x27, [sp], #0x60
10078d83c:     	ret
10078d840:     	ldr	x8, [x0, #0x8]
10078d844:     	ldr	x8, [x8, #0x30]
10078d848:     	blr	x8
10078d84c:     	ldr	x8, [x21]
10078d850:     	subs	x8, x8, #0x1
10078d854:     	str	x8, [x21]
10078d858:     	ldr	x24, [sp, #0xb8]
10078d85c:     	ldr	x26, [sp, #0xa8]
10078d860:     	b.ne	0x10078d610 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x524>
10078d864:     	b	0x10078d600 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x514>
10078d868:     	mov	x23, #0x0               ; =0
10078d86c:     	mov	x22, #0x0               ; =0
10078d870:     	stp	xzr, xzr, [sp, #0xa8]
10078d874:     	str	xzr, [sp, #0xb8]
10078d878:     	mov	x28, #0x0               ; =0
10078d87c:     	mov	x25, #0x0               ; =0
10078d880:     	ldr	q0, [x20, #0x60]
10078d884:     	stur	q0, [x29, #-0xe0]
10078d888:     	ldr	x21, [x20, #0x70]
10078d88c:     	stur	x21, [x29, #-0xd0]
10078d890:     	stp	xzr, xzr, [x20, #0x68]
10078d894:     	str	xzr, [x20, #0x60]
10078d898:     	mov	w1, #0x35               ; =53
10078d89c:     	b	0x10078d4e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x3f4>
10078d8a0:     	mov	x24, #0x0               ; =0
10078d8a4:     	mov	x26, #0x0               ; =0
10078d8a8:     	mov	x21, #0x0               ; =0
10078d8ac:     	mov	x28, #0x0               ; =0
10078d8b0:     	mov	x25, #0x0               ; =0
10078d8b4:     	ldr	x8, [x20, #0x38]
10078d8b8:     	ldr	x9, [x8, #0x8]
10078d8bc:     	ldp	x20, x9, [x9, #0x28]
10078d8c0:     	str	x9, [x8, #0x8]
10078d8c4:     	mov	w8, #-0x1               ; =-1
10078d8c8:     	str	w8, [x20, #0x40]
10078d8cc:     	ldr	x0, [x20, #0x10]
10078d8d0:     	cbz	x0, 0x10078d8f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x808>
10078d8d4:     	str	xzr, [x20, #0x10]
10078d8d8:     	ldr	x8, [x0]
10078d8dc:     	subs	x8, x8, #0x1
10078d8e0:     	str	x8, [x0]
10078d8e4:     	b.ne	0x10078d8f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x808>
10078d8e8:     	ldr	x8, [x0, #0x8]
10078d8ec:     	ldr	x8, [x8, #0x30]
10078d8f0:     	blr	x8
10078d8f4:     	ldr	x8, [x20]
10078d8f8:     	subs	x8, x8, #0x1
10078d8fc:     	str	x8, [x20]
10078d900:     	b.ne	0x10078d914 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x828>
10078d904:     	ldr	x8, [x20, #0x8]
10078d908:     	ldr	x8, [x8, #0x30]
10078d90c:     	mov	x0, x20
10078d910:     	blr	x8
10078d914:     	mov	x23, #0x0               ; =0
10078d918:     	mov	x22, #0x0               ; =0
10078d91c:     	str	xzr, [x20, #0x88]
10078d920:     	ldr	x8, [x27]
10078d924:     	subs	x8, x8, #0x1
10078d928:     	str	x8, [x27]
10078d92c:     	b.ne	0x10078d940 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x854>
10078d930:     	ldr	x8, [x27, #0x8]
10078d934:     	ldr	x8, [x8, #0x30]
10078d938:     	mov	x0, x27
10078d93c:     	blr	x8
10078d940:     	cbz	x25, 0x10078d964 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x878>
10078d944:     	ldr	x8, [x25]
10078d948:     	subs	x8, x8, #0x1
10078d94c:     	str	x8, [x25]
10078d950:     	b.ne	0x10078d964 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x878>
10078d954:     	ldr	x8, [x25, #0x8]
10078d958:     	ldr	x8, [x8, #0x30]
10078d95c:     	mov	x0, x25
10078d960:     	blr	x8
10078d964:     	cbz	x28, 0x10078d988 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x89c>
10078d968:     	ldr	x8, [x28]
10078d96c:     	subs	x8, x8, #0x1
10078d970:     	str	x8, [x28]
10078d974:     	b.ne	0x10078d988 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x89c>
10078d978:     	ldr	x8, [x28, #0x8]
10078d97c:     	ldr	x8, [x8, #0x30]
10078d980:     	mov	x0, x28
10078d984:     	blr	x8
10078d988:     	cbz	x21, 0x10078d9ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8c0>
10078d98c:     	ldr	x8, [x21]
10078d990:     	subs	x8, x8, #0x1
10078d994:     	str	x8, [x21]
10078d998:     	b.ne	0x10078d9ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8c0>
10078d99c:     	ldr	x8, [x21, #0x8]
10078d9a0:     	ldr	x8, [x8, #0x30]
10078d9a4:     	mov	x0, x21
10078d9a8:     	blr	x8
10078d9ac:     	cbz	x26, 0x10078d9d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8e4>
10078d9b0:     	ldr	x8, [x26]
10078d9b4:     	subs	x8, x8, #0x1
10078d9b8:     	str	x8, [x26]
10078d9bc:     	b.ne	0x10078d9d0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x8e4>
10078d9c0:     	ldr	x8, [x26, #0x8]
10078d9c4:     	ldr	x8, [x8, #0x30]
10078d9c8:     	mov	x0, x26
10078d9cc:     	blr	x8
10078d9d0:     	cbz	x24, 0x10078d9f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x908>
10078d9d4:     	ldr	x8, [x24]
10078d9d8:     	subs	x8, x8, #0x1
10078d9dc:     	str	x8, [x24]
10078d9e0:     	b.ne	0x10078d9f4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x908>
10078d9e4:     	ldr	x8, [x24, #0x8]
10078d9e8:     	ldr	x8, [x8, #0x30]
10078d9ec:     	mov	x0, x24
10078d9f0:     	blr	x8
10078d9f4:     	cbz	x22, 0x10078da18 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x92c>
10078d9f8:     	ldr	x8, [x22]
10078d9fc:     	subs	x8, x8, #0x1
10078da00:     	str	x8, [x22]
10078da04:     	b.ne	0x10078da18 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x92c>
10078da08:     	ldr	x8, [x22, #0x8]
10078da0c:     	ldr	x8, [x8, #0x30]
10078da10:     	mov	x0, x22
10078da14:     	blr	x8
10078da18:     	cbz	x23, 0x10078da3c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x950>
10078da1c:     	ldr	x8, [x23]
10078da20:     	subs	x8, x8, #0x1
10078da24:     	str	x8, [x23]
10078da28:     	b.ne	0x10078da3c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x950>
10078da2c:     	ldr	x8, [x23, #0x8]
10078da30:     	ldr	x8, [x8, #0x30]
10078da34:     	mov	x0, x23
10078da38:     	blr	x8
10078da3c:     	ldr	x8, [x19]
10078da40:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078da44:     	ldr	x0, [x0, #0x388]
10078da48:     	subs	x8, x8, #0x1
10078da4c:     	str	x8, [x19]
10078da50:     	b.ne	0x10078d808 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x71c>
10078da54:     	b	0x10078d7f0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x704>
10078da58:     	mov	x28, #0x0               ; =0
10078da5c:     	mov	x23, #0x0               ; =0
10078da60:     	stp	xzr, xzr, [sp, #0xa8]
10078da64:     	str	xzr, [sp, #0xb8]
10078da68:     	ldr	q0, [x20, #0x60]
10078da6c:     	stur	q0, [x29, #-0xe0]
10078da70:     	ldr	x8, [x20, #0x70]
10078da74:     	stur	x8, [x29, #-0xd0]
10078da78:     	stp	xzr, xzr, [x20, #0x68]
10078da7c:     	str	xzr, [x20, #0x60]
10078da80:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078da84:     	ldr	x25, [x25, #0x388]
10078da88:     	mov	w1, #0x3a               ; =58
10078da8c:     	b	0x10078dad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9ec>
10078da90:     	mov	x28, #0x0               ; =0
10078da94:     	mov	x23, #0x0               ; =0
10078da98:     	mov	x22, #0x0               ; =0
10078da9c:     	b	0x10078daa8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9bc>
10078daa0:     	mov	x28, #0x0               ; =0
10078daa4:     	mov	x23, #0x0               ; =0
10078daa8:     	stp	xzr, xzr, [sp, #0xa8]
10078daac:     	str	xzr, [sp, #0xb8]
10078dab0:     	ldr	q0, [x20, #0x60]
10078dab4:     	stur	q0, [x29, #-0xe0]
10078dab8:     	ldr	x8, [x20, #0x70]
10078dabc:     	stur	x8, [x29, #-0xd0]
10078dac0:     	stp	xzr, xzr, [x20, #0x68]
10078dac4:     	str	xzr, [x20, #0x60]
10078dac8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078dacc:     	ldr	x25, [x25, #0x388]
10078dad0:     	mov	w1, #0x3a               ; =58
10078dad4:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078dad8:     	ldur	q0, [x29, #-0xe0]
10078dadc:     	str	q0, [sp, #0x100]
10078dae0:     	ldur	x8, [x29, #-0xd0]
10078dae4:     	str	x8, [sp, #0x110]
10078dae8:     	stp	xzr, xzr, [x29, #-0xd8]
10078daec:     	stur	xzr, [x29, #-0xe0]
10078daf0:     	ldr	x9, [x20, #0x140]
10078daf4:     	cbz	x9, 0x10078db04 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa18>
10078daf8:     	ldr	x8, [x9]
10078dafc:     	add	x8, x8, #0x1
10078db00:     	str	x8, [x9]
10078db04:     	str	x9, [sp, #0x98]
10078db08:     	ldr	x21, [sp, #0x110]
10078db0c:     	cbz	x21, 0x10078db38 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa4c>
10078db10:     	cbz	w1, 0x10078db74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa88>
10078db14:     	mov	x0, x24
10078db18:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078db1c:     	str	x21, [x0, #0x10]
10078db20:     	ldr	x8, [x21]
10078db24:     	add	x8, x8, #0x1
10078db28:     	str	x8, [x21]
10078db2c:     	ldr	x8, [sp, #0x110]
10078db30:     	cbnz	x8, 0x10078db48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa5c>
10078db34:     	b	0x10078db70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa84>
10078db38:     	mov	x0, x24
10078db3c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078db40:     	ldr	x8, [sp, #0x110]
10078db44:     	cbz	x8, 0x10078db70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa84>
10078db48:     	ldr	x9, [x8]
10078db4c:     	subs	x9, x9, #0x1
10078db50:     	str	x9, [x8]
10078db54:     	b.ne	0x10078db70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xa84>
10078db58:     	ldr	x9, [x8, #0x8]
10078db5c:     	ldr	x9, [x9, #0x30]
10078db60:     	mov	x21, x0
10078db64:     	mov	x0, x8
10078db68:     	blr	x9
10078db6c:     	mov	x0, x21
10078db70:     	str	x0, [sp, #0x110]
10078db74:     	add	x1, sp, #0x100
10078db78:     	mov	x0, x20
10078db7c:     	bl	0x10078ba78 <_PUBLISH_CURRENT_EXCEPTION>
10078db80:     	ldr	x8, [x20, #0x140]
10078db84:     	ldr	x1, [x8, #0x8]
10078db88:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078db8c:     	ldr	x2, [x8, #0xf38]
10078db90:     	mov	x0, x20
10078db94:     	bl	0x10078bbb8 <_EXCEPTION_MATCH_BOOL>
10078db98:     	cbz	w0, 0x10078dbc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xad8>
10078db9c:     	cmn	w0, #0x1
10078dba0:     	b.ne	0x10078dcc8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xbdc>
10078dba4:     	ldr	q0, [x20, #0x60]
10078dba8:     	stur	q0, [x29, #-0xe0]
10078dbac:     	ldr	x8, [x20, #0x70]
10078dbb0:     	stur	x8, [x29, #-0xd0]
10078dbb4:     	stp	xzr, xzr, [x20, #0x68]
10078dbb8:     	str	xzr, [x20, #0x60]
10078dbbc:     	mov	w1, #0x61               ; =97
10078dbc0:     	b	0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078dbc4:     	ldr	x8, [x20, #0x140]
10078dbc8:     	ldr	x1, [x8, #0x8]
10078dbcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078dbd0:     	ldr	x8, [x8, #0x170]
10078dbd4:     	ldr	x2, [x8]
10078dbd8:     	mov	x0, x20
10078dbdc:     	bl	0x10078bbb8 <_EXCEPTION_MATCH_BOOL>
10078dbe0:     	cbz	w0, 0x10078de40 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xd54>
10078dbe4:     	ldr	x21, [x20, #0x140]
10078dbe8:     	ldr	x8, [x21]
10078dbec:     	add	x8, x8, #0x1
10078dbf0:     	str	x8, [x21]
10078dbf4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078dbf8:     	ldr	x2, [x8, #0xbf0]
10078dbfc:     	mov	x0, x20
10078dc00:     	mov	x1, x19
10078dc04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078dc08:     	str	x0, [sp, #0x78]
10078dc0c:     	str	x21, [sp, #0x90]
10078dc10:     	cbz	x0, 0x10078de90 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xda4>
10078dc14:     	stp	x28, x27, [sp, #0x80]
10078dc18:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078dc1c:     	add	x8, x8, #0xd80
10078dc20:     	ldp	x9, x28, [x8]
10078dc24:     	str	x9, [sp, #0x70]
10078dc28:     	mov	x0, x21
10078dc2c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10078dc30:     	cbz	x0, 0x10078df34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xe48>
10078dc34:     	mov	x27, x0
10078dc38:     	mov	w0, #0x1                ; =1
10078dc3c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078dc40:     	mov	x26, x0
10078dc44:     	mov	x1, x28
10078dc48:     	mov	x2, x27
10078dc4c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078dc50:     	ldr	x8, [x27]
10078dc54:     	subs	x8, x8, #0x1
10078dc58:     	str	x8, [x27]
10078dc5c:     	ldr	x21, [sp, #0x78]
10078dc60:     	b.ne	0x10078dc74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xb88>
10078dc64:     	ldr	x8, [x27, #0x8]
10078dc68:     	ldr	x8, [x8, #0x30]
10078dc6c:     	mov	x0, x27
10078dc70:     	blr	x8
10078dc74:     	mov	w8, #0x64               ; =100
10078dc78:     	str	w8, [x24, #0x28]
10078dc7c:     	ldr	x8, [sp, #0x70]
10078dc80:     	stp	x8, x26, [x29, #-0xc0]
10078dc84:     	sub	x2, x29, #0xc0
10078dc88:     	mov	x0, x20
10078dc8c:     	mov	x1, x21
10078dc90:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078dc94:     	mov	x27, x0
10078dc98:     	ldr	x8, [x21]
10078dc9c:     	subs	x8, x8, #0x1
10078dca0:     	str	x8, [x21]
10078dca4:     	b.eq	0x10078e114 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1028>
10078dca8:     	ldr	x8, [x26]
10078dcac:     	subs	x8, x8, #0x1
10078dcb0:     	str	x8, [x26]
10078dcb4:     	ldr	x28, [sp, #0x80]
10078dcb8:     	b.eq	0x10078e138 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x104c>
10078dcbc:     	ldr	x21, [sp, #0x90]
10078dcc0:     	cbnz	x27, 0x10078e150 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1064>
10078dcc4:     	b	0x10078e1f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x110c>
10078dcc8:     	ldr	x21, [x20, #0x140]
10078dccc:     	ldr	x8, [x21]
10078dcd0:     	add	x8, x8, #0x1
10078dcd4:     	str	x8, [x21]
10078dcd8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078dcdc:     	ldr	x2, [x8, #0xbf0]
10078dce0:     	mov	x0, x20
10078dce4:     	mov	x1, x19
10078dce8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078dcec:     	cbz	x0, 0x10078de74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xd88>
10078dcf0:     	stp	x28, x27, [sp, #0x80]
10078dcf4:     	str	x21, [sp, #0x90]
10078dcf8:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10078dcfc:     	add	x21, x21, #0xd88
10078dd00:     	ldr	x8, [x21, #0x1b8]
10078dd04:     	stp	x8, x0, [sp, #0x60]
10078dd08:     	ldr	x26, [x21, #0x198]
10078dd0c:     	ldr	x27, [x21, #0x80]
10078dd10:     	mov	w0, #0x3                ; =3
10078dd14:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078dd18:     	str	x25, [sp, #0x78]
10078dd1c:     	mov	x25, x0
10078dd20:     	mov	x1, x26
10078dd24:     	mov	x2, x27
10078dd28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078dd2c:     	ldr	x1, [x21, #0xa0]
10078dd30:     	str	x25, [sp, #0x70]
10078dd34:     	mov	x0, x25
10078dd38:     	ldr	x25, [sp, #0x78]
10078dd3c:     	mov	x2, x25
10078dd40:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078dd44:     	ldr	x8, [x21]
10078dd48:     	str	x8, [sp, #0x58]
10078dd4c:     	ldp	x26, x28, [x21, #0x1c8]
10078dd50:     	mov	w0, #0x2                ; =2
10078dd54:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078dd58:     	mov	x27, x0
10078dd5c:     	mov	x1, x26
10078dd60:     	mov	x2, x28
10078dd64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078dd68:     	ldr	x26, [x21, #0x188]
10078dd6c:     	ldr	x21, [sp, #0x90]
10078dd70:     	mov	x0, x21
10078dd74:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10078dd78:     	cbz	x0, 0x10078deac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xdc0>
10078dd7c:     	mov	x28, x0
10078dd80:     	mov	x0, x27
10078dd84:     	mov	x1, x26
10078dd88:     	mov	x2, x28
10078dd8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078dd90:     	ldr	x8, [x28]
10078dd94:     	subs	x8, x8, #0x1
10078dd98:     	str	x8, [x28]
10078dd9c:     	b.ne	0x10078ddb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xcc4>
10078dda0:     	ldr	x8, [x28, #0x8]
10078dda4:     	ldr	x8, [x8, #0x30]
10078dda8:     	mov	x0, x28
10078ddac:     	blr	x8
10078ddb0:     	ldr	x25, [sp, #0x70]
10078ddb4:     	mov	x0, x25
10078ddb8:     	ldr	x1, [sp, #0x58]
10078ddbc:     	mov	x2, x27
10078ddc0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078ddc4:     	ldr	x8, [x27]
10078ddc8:     	subs	x8, x8, #0x1
10078ddcc:     	str	x8, [x27]
10078ddd0:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078ddd4:     	b.ne	0x10078dde8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xcfc>
10078ddd8:     	ldr	x8, [x27, #0x8]
10078dddc:     	ldr	x8, [x8, #0x30]
10078dde0:     	mov	x0, x27
10078dde4:     	blr	x8
10078dde8:     	mov	w8, #0x62               ; =98
10078ddec:     	str	w8, [x24, #0x28]
10078ddf0:     	ldp	x8, x28, [sp, #0x60]
10078ddf4:     	stp	x8, x25, [x29, #-0xc0]
10078ddf8:     	sub	x2, x29, #0xc0
10078ddfc:     	mov	x0, x20
10078de00:     	mov	x1, x28
10078de04:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078de08:     	mov	x27, x0
10078de0c:     	mov	x0, x28
10078de10:     	ldr	x8, [x28]
10078de14:     	subs	x8, x8, #0x1
10078de18:     	str	x8, [x28]
10078de1c:     	ldr	x28, [sp, #0x80]
10078de20:     	b.eq	0x10078df74 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xe88>
10078de24:     	ldr	x8, [x25]
10078de28:     	subs	x8, x8, #0x1
10078de2c:     	str	x8, [x25]
10078de30:     	b.eq	0x10078df90 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xea4>
10078de34:     	ldr	x25, [sp, #0x78]
10078de38:     	cbnz	x27, 0x10078e150 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1064>
10078de3c:     	b	0x10078dfa8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xebc>
10078de40:     	sub	x1, x29, #0xe0
10078de44:     	mov	x0, x20
10078de48:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078de4c:     	tbz	w0, #0x0, 0x10078e634 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1548>
10078de50:     	mov	w1, #0x0                ; =0
10078de54:     	ldur	x8, [x29, #-0xd0]
10078de58:     	cbz	x8, 0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078de5c:     	ldr	x9, [x8, #0x18]
10078de60:     	cmp	x9, x24
10078de64:     	b.ne	0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078de68:     	ldr	w8, [x8, #0x24]
10078de6c:     	str	w8, [x24, #0x28]
10078de70:     	b	0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078de74:     	ldr	q0, [x20, #0x60]
10078de78:     	stur	q0, [x29, #-0xe0]
10078de7c:     	ldr	x8, [x20, #0x70]
10078de80:     	stur	x8, [x29, #-0xd0]
10078de84:     	stp	xzr, xzr, [x20, #0x68]
10078de88:     	str	xzr, [x20, #0x60]
10078de8c:     	b	0x10078dfc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xed8>
10078de90:     	ldr	q0, [x20, #0x60]
10078de94:     	stur	q0, [x29, #-0xe0]
10078de98:     	ldr	x8, [x20, #0x70]
10078de9c:     	stur	x8, [x29, #-0xd0]
10078dea0:     	stp	xzr, xzr, [x20, #0x68]
10078dea4:     	str	xzr, [x20, #0x60]
10078dea8:     	b	0x10078e218 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x112c>
10078deac:     	ldr	q0, [x20, #0x60]
10078deb0:     	stur	q0, [x29, #-0xe0]
10078deb4:     	ldr	x8, [x20, #0x70]
10078deb8:     	stur	x8, [x29, #-0xd0]
10078debc:     	stp	xzr, xzr, [x20, #0x68]
10078dec0:     	str	xzr, [x20, #0x60]
10078dec4:     	ldr	x8, [x27]
10078dec8:     	subs	x8, x8, #0x1
10078decc:     	str	x8, [x27]
10078ded0:     	b.ne	0x10078dee4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xdf8>
10078ded4:     	ldr	x8, [x27, #0x8]
10078ded8:     	ldr	x8, [x8, #0x30]
10078dedc:     	mov	x0, x27
10078dee0:     	blr	x8
10078dee4:     	ldr	x0, [sp, #0x68]
10078dee8:     	ldr	x8, [x0]
10078deec:     	subs	x8, x8, #0x1
10078def0:     	str	x8, [x0]
10078def4:     	ldr	x28, [sp, #0x80]
10078def8:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078defc:     	b.ne	0x10078df0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xe20>
10078df00:     	ldr	x8, [x0, #0x8]
10078df04:     	ldr	x8, [x8, #0x30]
10078df08:     	blr	x8
10078df0c:     	ldr	x0, [sp, #0x70]
10078df10:     	ldr	x8, [x0]
10078df14:     	subs	x8, x8, #0x1
10078df18:     	str	x8, [x0]
10078df1c:     	ldr	x27, [sp, #0x88]
10078df20:     	b.ne	0x10078dfc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xed8>
10078df24:     	ldr	x8, [x0, #0x8]
10078df28:     	ldr	x8, [x8, #0x30]
10078df2c:     	blr	x8
10078df30:     	b	0x10078dfc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xed8>
10078df34:     	ldr	q0, [x20, #0x60]
10078df38:     	stur	q0, [x29, #-0xe0]
10078df3c:     	ldr	x8, [x20, #0x70]
10078df40:     	stur	x8, [x29, #-0xd0]
10078df44:     	stp	xzr, xzr, [x20, #0x68]
10078df48:     	str	xzr, [x20, #0x60]
10078df4c:     	ldp	x0, x28, [sp, #0x78]
10078df50:     	ldr	x8, [x0]
10078df54:     	subs	x8, x8, #0x1
10078df58:     	str	x8, [x0]
10078df5c:     	ldr	x27, [sp, #0x88]
10078df60:     	b.ne	0x10078e218 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x112c>
10078df64:     	ldr	x8, [x0, #0x8]
10078df68:     	ldr	x8, [x8, #0x30]
10078df6c:     	blr	x8
10078df70:     	b	0x10078e218 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x112c>
10078df74:     	ldr	x8, [x0, #0x8]
10078df78:     	ldr	x8, [x8, #0x30]
10078df7c:     	blr	x8
10078df80:     	ldr	x8, [x25]
10078df84:     	subs	x8, x8, #0x1
10078df88:     	str	x8, [x25]
10078df8c:     	b.ne	0x10078de34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xd48>
10078df90:     	ldr	x8, [x25, #0x8]
10078df94:     	ldr	x8, [x8, #0x30]
10078df98:     	mov	x0, x25
10078df9c:     	blr	x8
10078dfa0:     	ldr	x25, [sp, #0x78]
10078dfa4:     	cbnz	x27, 0x10078e150 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1064>
10078dfa8:     	ldr	q0, [x20, #0x60]
10078dfac:     	stur	q0, [x29, #-0xe0]
10078dfb0:     	ldr	x8, [x20, #0x70]
10078dfb4:     	stur	x8, [x29, #-0xd0]
10078dfb8:     	stp	xzr, xzr, [x20, #0x68]
10078dfbc:     	str	xzr, [x20, #0x60]
10078dfc0:     	ldr	x27, [sp, #0x88]
10078dfc4:     	ldur	q0, [x29, #-0xe0]
10078dfc8:     	stur	q0, [x29, #-0xc0]
10078dfcc:     	ldur	x8, [x29, #-0xd0]
10078dfd0:     	stur	x8, [x29, #-0xb0]
10078dfd4:     	stp	xzr, xzr, [x29, #-0xd8]
10078dfd8:     	stur	xzr, [x29, #-0xe0]
10078dfdc:     	ldr	x8, [x21]
10078dfe0:     	subs	x8, x8, #0x1
10078dfe4:     	str	x8, [x21]
10078dfe8:     	b.ne	0x10078dffc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf10>
10078dfec:     	ldr	x8, [x21, #0x8]
10078dff0:     	ldr	x8, [x8, #0x30]
10078dff4:     	mov	x0, x21
10078dff8:     	blr	x8
10078dffc:     	ldur	q0, [x29, #-0xc0]
10078e000:     	stur	q0, [x29, #-0xe0]
10078e004:     	ldur	x8, [x29, #-0xb0]
10078e008:     	stur	x8, [x29, #-0xd0]
10078e00c:     	mov	w1, #0x62               ; =98
10078e010:     	b	0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078e014:     	ldr	x8, [x21]
10078e018:     	add	x8, x8, #0x1
10078e01c:     	str	x8, [x21]
10078e020:     	mov	x22, x21
10078e024:     	ldr	x8, [x28]
10078e028:     	subs	x8, x8, #0x1
10078e02c:     	str	x8, [x28]
10078e030:     	b.ne	0x10078e044 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf58>
10078e034:     	ldr	x8, [x28, #0x8]
10078e038:     	ldr	x8, [x8, #0x30]
10078e03c:     	mov	x0, x28
10078e040:     	blr	x8
10078e044:     	ldr	x8, [x21]
10078e048:     	subs	x8, x8, #0x1
10078e04c:     	str	x8, [x21]
10078e050:     	b.ne	0x10078e064 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xf78>
10078e054:     	ldr	x8, [x21, #0x8]
10078e058:     	ldr	x8, [x8, #0x30]
10078e05c:     	mov	x0, x21
10078e060:     	blr	x8
10078e064:     	mov	x0, x22
10078e068:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078e06c:     	mov	x21, x0
10078e070:     	ldr	x8, [x22]
10078e074:     	subs	x8, x8, #0x1
10078e078:     	str	x8, [x22]
10078e07c:     	b.ne	0x10078e090 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xfa4>
10078e080:     	ldr	x8, [x22, #0x8]
10078e084:     	ldr	x8, [x8, #0x30]
10078e088:     	mov	x0, x22
10078e08c:     	blr	x8
10078e090:     	cmn	w21, #0x1
10078e094:     	b.eq	0x10078e52c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1440>
10078e098:     	cbnz	w21, 0x10078e2c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x11d8>
10078e09c:     	mov	w8, #0x3c               ; =60
10078e0a0:     	str	w8, [x24, #0x28]
10078e0a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e0a8:     	add	x8, x8, #0xbf0
10078e0ac:     	ldr	x2, [x8]
10078e0b0:     	ldr	x8, [x8, #0x1d8]
10078e0b4:     	ldr	x3, [x8, #0x18]
10078e0b8:     	mov	x0, x20
10078e0bc:     	mov	x1, x19
10078e0c0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078e0c4:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078e0c8:     	cbz	x0, 0x10078e564 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1478>
10078e0cc:     	ldr	x8, [x0]
10078e0d0:     	subs	x8, x8, #0x1
10078e0d4:     	str	x8, [x0]
10078e0d8:     	b.ne	0x10078e0e8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xffc>
10078e0dc:     	ldr	x8, [x0, #0x8]
10078e0e0:     	ldr	x8, [x8, #0x30]
10078e0e4:     	blr	x8
10078e0e8:     	mov	x24, #0x0               ; =0
10078e0ec:     	mov	x26, #0x0               ; =0
10078e0f0:     	mov	x21, #0x0               ; =0
10078e0f4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e0f8:     	ldr	x25, [x25, #0x388]
10078e0fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e100:     	ldr	x9, [x9, #0x388]
10078e104:     	ldr	x8, [x9]
10078e108:     	add	x8, x8, #0x1
10078e10c:     	str	x8, [x9]
10078e110:     	b	0x10078d8b4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x7c8>
10078e114:     	ldr	x8, [x21, #0x8]
10078e118:     	ldr	x8, [x8, #0x30]
10078e11c:     	mov	x0, x21
10078e120:     	blr	x8
10078e124:     	ldr	x8, [x26]
10078e128:     	subs	x8, x8, #0x1
10078e12c:     	str	x8, [x26]
10078e130:     	ldr	x28, [sp, #0x80]
10078e134:     	b.ne	0x10078dcbc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xbd0>
10078e138:     	ldr	x8, [x26, #0x8]
10078e13c:     	ldr	x8, [x8, #0x30]
10078e140:     	mov	x0, x26
10078e144:     	blr	x8
10078e148:     	ldr	x21, [sp, #0x90]
10078e14c:     	cbz	x27, 0x10078e1f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x110c>
10078e150:     	ldr	x8, [x27]
10078e154:     	subs	x8, x8, #0x1
10078e158:     	str	x8, [x27]
10078e15c:     	b.ne	0x10078e170 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1084>
10078e160:     	ldr	x8, [x27, #0x8]
10078e164:     	ldr	x8, [x8, #0x30]
10078e168:     	mov	x0, x27
10078e16c:     	blr	x8
10078e170:     	ldr	x8, [x21]
10078e174:     	subs	x8, x8, #0x1
10078e178:     	str	x8, [x21]
10078e17c:     	mov	x0, x21
10078e180:     	ldp	x24, x21, [sp, #0xb0]
10078e184:     	ldr	x26, [sp, #0xa8]
10078e188:     	b.ne	0x10078e198 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x10ac>
10078e18c:     	ldr	x8, [x0, #0x8]
10078e190:     	ldr	x8, [x8, #0x30]
10078e194:     	blr	x8
10078e198:     	ldr	x0, [x20, #0x140]
10078e19c:     	ldr	x8, [sp, #0x98]
10078e1a0:     	str	x8, [x20, #0x140]
10078e1a4:     	ldr	x27, [sp, #0x88]
10078e1a8:     	cbz	x0, 0x10078e1c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x10dc>
10078e1ac:     	ldr	x8, [x0]
10078e1b0:     	subs	x8, x8, #0x1
10078e1b4:     	str	x8, [x0]
10078e1b8:     	b.ne	0x10078e1c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x10dc>
10078e1bc:     	ldr	x8, [x0, #0x8]
10078e1c0:     	ldr	x8, [x8, #0x30]
10078e1c4:     	blr	x8
10078e1c8:     	ldr	x0, [x20, #0x38]
10078e1cc:     	bl	0x100788be4 <_popFrameStack>
10078e1d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e1d4:     	ldr	x9, [x9, #0x388]
10078e1d8:     	ldr	x8, [x9]
10078e1dc:     	add	x8, x8, #0x1
10078e1e0:     	str	x8, [x9]
10078e1e4:     	ldr	x8, [x27]
10078e1e8:     	subs	x8, x8, #0x1
10078e1ec:     	str	x8, [x27]
10078e1f0:     	b.ne	0x10078d940 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x854>
10078e1f4:     	b	0x10078d930 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x844>
10078e1f8:     	ldr	q0, [x20, #0x60]
10078e1fc:     	stur	q0, [x29, #-0xe0]
10078e200:     	ldr	x8, [x20, #0x70]
10078e204:     	stur	x8, [x29, #-0xd0]
10078e208:     	stp	xzr, xzr, [x20, #0x68]
10078e20c:     	str	xzr, [x20, #0x60]
10078e210:     	ldr	x27, [sp, #0x88]
10078e214:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078e218:     	ldur	q0, [x29, #-0xe0]
10078e21c:     	stur	q0, [x29, #-0xc0]
10078e220:     	ldur	x8, [x29, #-0xd0]
10078e224:     	stur	x8, [x29, #-0xb0]
10078e228:     	stp	xzr, xzr, [x29, #-0xd8]
10078e22c:     	stur	xzr, [x29, #-0xe0]
10078e230:     	ldr	x0, [sp, #0x90]
10078e234:     	ldr	x8, [x0]
10078e238:     	subs	x8, x8, #0x1
10078e23c:     	str	x8, [x0]
10078e240:     	b.ne	0x10078e250 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1164>
10078e244:     	ldr	x8, [x0, #0x8]
10078e248:     	ldr	x8, [x8, #0x30]
10078e24c:     	blr	x8
10078e250:     	ldur	q0, [x29, #-0xc0]
10078e254:     	stur	q0, [x29, #-0xe0]
10078e258:     	ldur	x8, [x29, #-0xb0]
10078e25c:     	stur	x8, [x29, #-0xd0]
10078e260:     	mov	w1, #0x64               ; =100
10078e264:     	ldur	q0, [x29, #-0xe0]
10078e268:     	str	q0, [sp, #0xe0]
10078e26c:     	ldur	x8, [x29, #-0xd0]
10078e270:     	str	x8, [sp, #0xf0]
10078e274:     	stp	xzr, xzr, [x29, #-0xd8]
10078e278:     	stur	xzr, [x29, #-0xe0]
10078e27c:     	ldr	x0, [x20, #0x140]
10078e280:     	ldr	x8, [sp, #0x98]
10078e284:     	str	x8, [x20, #0x140]
10078e288:     	cbz	x0, 0x10078e2b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x11c4>
10078e28c:     	ldr	x8, [x0]
10078e290:     	subs	x8, x8, #0x1
10078e294:     	str	x8, [x0]
10078e298:     	b.ne	0x10078e2b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x11c4>
10078e29c:     	ldr	x8, [x0, #0x8]
10078e2a0:     	ldr	x8, [x8, #0x30]
10078e2a4:     	mov	x21, x1
10078e2a8:     	blr	x8
10078e2ac:     	mov	x1, x21
10078e2b0:     	ldr	q0, [sp, #0xe0]
10078e2b4:     	stur	q0, [x29, #-0xe0]
10078e2b8:     	ldr	x21, [sp, #0xf0]
10078e2bc:     	stur	x21, [x29, #-0xd0]
10078e2c0:     	b	0x10078d4e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x3f4>
10078e2c4:     	ldr	x2, [x23, #0xd30]
10078e2c8:     	mov	x0, x20
10078e2cc:     	mov	x1, x19
10078e2d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e2d4:     	cbz	x0, 0x10078e52c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1440>
10078e2d8:     	mov	x21, x0
10078e2dc:     	ldr	x2, [x26, #0x160]
10078e2e0:     	mov	x0, x20
10078e2e4:     	mov	x1, x21
10078e2e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e2ec:     	mov	x22, x0
10078e2f0:     	ldr	x8, [x21]
10078e2f4:     	subs	x8, x8, #0x1
10078e2f8:     	str	x8, [x21]
10078e2fc:     	b.ne	0x10078e310 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1224>
10078e300:     	ldr	x8, [x21, #0x8]
10078e304:     	ldr	x8, [x8, #0x30]
10078e308:     	mov	x0, x21
10078e30c:     	blr	x8
10078e310:     	cbz	x22, 0x10078e59c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x14b0>
10078e314:     	mov	w8, #0x3b               ; =59
10078e318:     	str	w8, [x24, #0x28]
10078e31c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e320:     	ldr	x2, [x8, #0xdc0]
10078e324:     	mov	x0, x20
10078e328:     	mov	x1, x22
10078e32c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078e330:     	mov	x21, x0
10078e334:     	ldr	x8, [x22]
10078e338:     	subs	x8, x8, #0x1
10078e33c:     	str	x8, [x22]
10078e340:     	b.ne	0x10078e354 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1268>
10078e344:     	ldr	x8, [x22, #0x8]
10078e348:     	ldr	x8, [x8, #0x30]
10078e34c:     	mov	x0, x22
10078e350:     	blr	x8
10078e354:     	cbz	x21, 0x10078e52c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1440>
10078e358:     	mov	x0, x21
10078e35c:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078e360:     	cmn	w0, #0x1
10078e364:     	b.eq	0x10078e5a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x14b8>
10078e368:     	ldr	x8, [x21]
10078e36c:     	subs	x8, x8, #0x1
10078e370:     	str	x8, [x21]
10078e374:     	b.ne	0x10078e390 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x12a4>
10078e378:     	ldr	x8, [x21, #0x8]
10078e37c:     	ldr	x8, [x8, #0x30]
10078e380:     	mov	x22, x0
10078e384:     	mov	x0, x21
10078e388:     	blr	x8
10078e38c:     	mov	x0, x22
10078e390:     	cbnz	w0, 0x10078e09c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xfb0>
10078e394:     	ldr	x2, [x23, #0xd30]
10078e398:     	mov	x0, x20
10078e39c:     	mov	x1, x19
10078e3a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e3a4:     	mov	x22, x0
10078e3a8:     	cbz	x0, 0x10078e600 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1514>
10078e3ac:     	ldr	x2, [x26, #0x160]
10078e3b0:     	mov	x0, x20
10078e3b4:     	mov	x1, x22
10078e3b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e3bc:     	mov	x21, x0
10078e3c0:     	ldr	x8, [x22]
10078e3c4:     	subs	x8, x8, #0x1
10078e3c8:     	str	x8, [x22]
10078e3cc:     	b.ne	0x10078e3e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x12f4>
10078e3d0:     	ldr	x8, [x22, #0x8]
10078e3d4:     	ldr	x8, [x8, #0x30]
10078e3d8:     	mov	x0, x22
10078e3dc:     	blr	x8
10078e3e0:     	cbz	x21, 0x10078e520 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1434>
10078e3e4:     	mov	w8, #0x3e               ; =62
10078e3e8:     	str	w8, [x24, #0x28]
10078e3ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e3f0:     	ldr	x2, [x8, #0xdd0]
10078e3f4:     	mov	x0, x20
10078e3f8:     	mov	x1, x21
10078e3fc:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10078e400:     	mov	x22, x0
10078e404:     	ldr	x8, [x21]
10078e408:     	subs	x8, x8, #0x1
10078e40c:     	str	x8, [x21]
10078e410:     	b.ne	0x10078e424 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1338>
10078e414:     	ldr	x8, [x21, #0x8]
10078e418:     	ldr	x8, [x8, #0x30]
10078e41c:     	mov	x0, x21
10078e420:     	blr	x8
10078e424:     	cbz	x22, 0x10078e600 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1514>
10078e428:     	ldr	x2, [x26, #0x348]
10078e42c:     	mov	x0, x20
10078e430:     	mov	x1, x22
10078e434:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e438:     	mov	x21, x0
10078e43c:     	ldr	x8, [x22]
10078e440:     	subs	x8, x8, #0x1
10078e444:     	str	x8, [x22]
10078e448:     	b.ne	0x10078e45c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1370>
10078e44c:     	ldr	x8, [x22, #0x8]
10078e450:     	ldr	x8, [x8, #0x30]
10078e454:     	mov	x0, x22
10078e458:     	blr	x8
10078e45c:     	cbz	x21, 0x10078e520 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1434>
10078e460:     	mov	w8, #0x3e               ; =62
10078e464:     	str	w8, [x24, #0x28]
10078e468:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e46c:     	ldr	x2, [x8, #0xdd8]
10078e470:     	mov	x0, x20
10078e474:     	mov	x1, x21
10078e478:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078e47c:     	mov	x22, x0
10078e480:     	ldr	x8, [x21]
10078e484:     	subs	x8, x8, #0x1
10078e488:     	str	x8, [x21]
10078e48c:     	b.ne	0x10078e4a0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x13b4>
10078e490:     	ldr	x8, [x21, #0x8]
10078e494:     	ldr	x8, [x8, #0x30]
10078e498:     	mov	x0, x21
10078e49c:     	blr	x8
10078e4a0:     	cbz	x22, 0x10078e600 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1514>
10078e4a4:     	ldr	x2, [x26, #0x10]
10078e4a8:     	mov	x0, x20
10078e4ac:     	mov	x1, x22
10078e4b0:     	bl	0x10078a4ec <_LOOKUP_SUBSCRIPT_CONST>
10078e4b4:     	mov	x21, x0
10078e4b8:     	ldr	x8, [x22]
10078e4bc:     	subs	x8, x8, #0x1
10078e4c0:     	str	x8, [x22]
10078e4c4:     	b.ne	0x10078e4d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x13ec>
10078e4c8:     	ldr	x8, [x22, #0x8]
10078e4cc:     	ldr	x8, [x8, #0x30]
10078e4d0:     	mov	x0, x22
10078e4d4:     	blr	x8
10078e4d8:     	cbz	x21, 0x10078e520 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1434>
10078e4dc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e4e0:     	ldr	x1, [x8, #0xde0]
10078e4e4:     	mov	x0, x21
10078e4e8:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10078e4ec:     	mov	x22, x0
10078e4f0:     	ldr	x8, [x21]
10078e4f4:     	subs	x8, x8, #0x1
10078e4f8:     	str	x8, [x21]
10078e4fc:     	b.ne	0x10078e510 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1424>
10078e500:     	ldr	x8, [x21, #0x8]
10078e504:     	ldr	x8, [x8, #0x30]
10078e508:     	mov	x0, x21
10078e50c:     	blr	x8
10078e510:     	cmp	w22, #0x1
10078e514:     	b.eq	0x10078e644 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1558>
10078e518:     	cmn	w22, #0x1
10078e51c:     	b.ne	0x10078e6a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x15bc>
10078e520:     	mov	x23, #0x0               ; =0
10078e524:     	mov	x22, #0x0               ; =0
10078e528:     	b	0x10078e604 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1518>
10078e52c:     	mov	x23, #0x0               ; =0
10078e530:     	mov	x22, #0x0               ; =0
10078e534:     	stp	xzr, xzr, [sp, #0xa8]
10078e538:     	str	xzr, [sp, #0xb8]
10078e53c:     	ldr	q0, [x20, #0x60]
10078e540:     	stur	q0, [x29, #-0xe0]
10078e544:     	ldr	x8, [x20, #0x70]
10078e548:     	stur	x8, [x29, #-0xd0]
10078e54c:     	stp	xzr, xzr, [x20, #0x68]
10078e550:     	str	xzr, [x20, #0x60]
10078e554:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e558:     	ldr	x25, [x25, #0x388]
10078e55c:     	mov	w1, #0x3b               ; =59
10078e560:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e564:     	mov	x23, #0x0               ; =0
10078e568:     	mov	x22, #0x0               ; =0
10078e56c:     	stp	xzr, xzr, [sp, #0xa8]
10078e570:     	str	xzr, [sp, #0xb8]
10078e574:     	ldr	q0, [x20, #0x60]
10078e578:     	stur	q0, [x29, #-0xe0]
10078e57c:     	ldr	x8, [x20, #0x70]
10078e580:     	stur	x8, [x29, #-0xd0]
10078e584:     	stp	xzr, xzr, [x20, #0x68]
10078e588:     	str	xzr, [x20, #0x60]
10078e58c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e590:     	ldr	x25, [x25, #0x388]
10078e594:     	mov	w1, #0x3c               ; =60
10078e598:     	b	0x10078dad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9ec>
10078e59c:     	mov	x23, #0x0               ; =0
10078e5a0:     	b	0x10078e534 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1448>
10078e5a4:     	ldr	q0, [x20, #0x60]
10078e5a8:     	stur	q0, [x29, #-0xe0]
10078e5ac:     	ldr	x8, [x20, #0x70]
10078e5b0:     	stur	x8, [x29, #-0xd0]
10078e5b4:     	stp	xzr, xzr, [x20, #0x68]
10078e5b8:     	str	xzr, [x20, #0x60]
10078e5bc:     	ldr	x8, [x21]
10078e5c0:     	subs	x8, x8, #0x1
10078e5c4:     	str	x8, [x21]
10078e5c8:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078e5cc:     	b.ne	0x10078e5e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x14f4>
10078e5d0:     	ldr	x8, [x21, #0x8]
10078e5d4:     	ldr	x8, [x8, #0x30]
10078e5d8:     	mov	x0, x21
10078e5dc:     	blr	x8
10078e5e0:     	mov	x23, #0x0               ; =0
10078e5e4:     	mov	x22, #0x0               ; =0
10078e5e8:     	stp	xzr, xzr, [sp, #0xa8]
10078e5ec:     	str	xzr, [sp, #0xb8]
10078e5f0:     	mov	w1, #0x3b               ; =59
10078e5f4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e5f8:     	ldr	x25, [x25, #0x388]
10078e5fc:     	b	0x10078dad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9ec>
10078e600:     	mov	x23, #0x0               ; =0
10078e604:     	stp	xzr, xzr, [sp, #0xa8]
10078e608:     	str	xzr, [sp, #0xb8]
10078e60c:     	ldr	q0, [x20, #0x60]
10078e610:     	stur	q0, [x29, #-0xe0]
10078e614:     	ldr	x8, [x20, #0x70]
10078e618:     	stur	x8, [x29, #-0xd0]
10078e61c:     	stp	xzr, xzr, [x20, #0x68]
10078e620:     	str	xzr, [x20, #0x60]
10078e624:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e628:     	ldr	x25, [x25, #0x388]
10078e62c:     	mov	w1, #0x3e               ; =62
10078e630:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e634:     	mov	w1, #0x39               ; =57
10078e638:     	ldur	x8, [x29, #-0xd0]
10078e63c:     	cbnz	x8, 0x10078de5c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xd70>
10078e640:     	b	0x10078e264 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1178>
10078e644:     	mov	w8, #0x3f               ; =63
10078e648:     	str	w8, [x24, #0x28]
10078e64c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e650:     	add	x8, x8, #0xbf0
10078e654:     	ldr	x2, [x8]
10078e658:     	ldr	x8, [x8, #0x1f8]
10078e65c:     	ldr	x3, [x8, #0x18]
10078e660:     	mov	x0, x20
10078e664:     	mov	x1, x19
10078e668:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078e66c:     	cbnz	x0, 0x10078e0cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0xfe0>
10078e670:     	mov	x23, #0x0               ; =0
10078e674:     	mov	x22, #0x0               ; =0
10078e678:     	stp	xzr, xzr, [sp, #0xa8]
10078e67c:     	str	xzr, [sp, #0xb8]
10078e680:     	ldr	q0, [x20, #0x60]
10078e684:     	stur	q0, [x29, #-0xe0]
10078e688:     	ldr	x8, [x20, #0x70]
10078e68c:     	stur	x8, [x29, #-0xd0]
10078e690:     	stp	xzr, xzr, [x20, #0x68]
10078e694:     	str	xzr, [x20, #0x60]
10078e698:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e69c:     	ldr	x25, [x25, #0x388]
10078e6a0:     	mov	w1, #0x3f               ; =63
10078e6a4:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e6a8:     	bl	0x10078b954 <_module_var_accessor_backend$services$canvas_mcp_http$json>
10078e6ac:     	cbz	x0, 0x10078eb48 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a5c>
10078e6b0:     	mov	x1, x0
10078e6b4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e6b8:     	ldr	x2, [x8, #0xdf0]
10078e6bc:     	mov	x0, x20
10078e6c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e6c4:     	cbz	x0, 0x10078e890 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x17a4>
10078e6c8:     	mov	x21, x0
10078e6cc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e6d0:     	ldr	x2, [x8, #0xdf8]
10078e6d4:     	mov	x0, x20
10078e6d8:     	mov	x1, x19
10078e6dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e6e0:     	cbz	x0, 0x10078e7fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1710>
10078e6e4:     	mov	x23, x0
10078e6e8:     	mov	w8, #0x41               ; =65
10078e6ec:     	str	w8, [x24, #0x28]
10078e6f0:     	ldr	x2, [x26, #0x190]
10078e6f4:     	mov	x0, x20
10078e6f8:     	mov	x1, x23
10078e6fc:     	mov	x3, x28
10078e700:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078e704:     	mov	x22, x0
10078e708:     	ldr	x8, [x23]
10078e70c:     	subs	x8, x8, #0x1
10078e710:     	str	x8, [x23]
10078e714:     	b.ne	0x10078e728 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x163c>
10078e718:     	ldr	x8, [x23, #0x8]
10078e71c:     	ldr	x8, [x8, #0x30]
10078e720:     	mov	x0, x23
10078e724:     	blr	x8
10078e728:     	cbz	x22, 0x10078e7fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1710>
10078e72c:     	mov	w8, #0x41               ; =65
10078e730:     	str	w8, [x24, #0x28]
10078e734:     	mov	x0, x20
10078e738:     	mov	x1, x21
10078e73c:     	mov	x2, x22
10078e740:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10078e744:     	str	x0, [sp, #0xb8]
10078e748:     	ldr	x8, [x21]
10078e74c:     	subs	x8, x8, #0x1
10078e750:     	str	x8, [x21]
10078e754:     	b.eq	0x10078e858 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x176c>
10078e758:     	ldr	x8, [x22]
10078e75c:     	subs	x8, x8, #0x1
10078e760:     	str	x8, [x22]
10078e764:     	b.eq	0x10078e878 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x178c>
10078e768:     	ldr	x8, [sp, #0xb8]
10078e76c:     	cbz	x8, 0x10078e890 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x17a4>
10078e770:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e774:     	ldr	x1, [x1, #0x98]
10078e778:     	ldr	x0, [sp, #0xb8]
10078e77c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10078e780:     	cmn	w0, #0x1
10078e784:     	b.eq	0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078e788:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e78c:     	ldr	x8, [x8, #0x3a0]
10078e790:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e794:     	ldr	x23, [x23, #0x380]
10078e798:     	cmp	w0, #0x0
10078e79c:     	csel	x0, x23, x8, eq
10078e7a0:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078e7a4:     	cbz	w0, 0x10078eaf0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a04>
10078e7a8:     	cmn	w0, #0x1
10078e7ac:     	b.ne	0x10078e8c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x17dc>
10078e7b0:     	mov	x23, #0x0               ; =0
10078e7b4:     	mov	x22, #0x0               ; =0
10078e7b8:     	stp	xzr, xzr, [sp, #0xa8]
10078e7bc:     	ldr	q0, [x20, #0x60]
10078e7c0:     	stur	q0, [x29, #-0xe0]
10078e7c4:     	ldr	x8, [x20, #0x70]
10078e7c8:     	stur	x8, [x29, #-0xd0]
10078e7cc:     	stp	xzr, xzr, [x20, #0x68]
10078e7d0:     	str	xzr, [x20, #0x60]
10078e7d4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e7d8:     	ldr	x25, [x25, #0x388]
10078e7dc:     	mov	w1, #0x42               ; =66
10078e7e0:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e7e4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e7e8:     	ldr	x2, [x8, #0xdb8]
10078e7ec:     	sub	x1, x29, #0xe0
10078e7f0:     	mov	x0, x20
10078e7f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078e7f8:     	b	0x10078d3fc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x310>
10078e7fc:     	ldr	q0, [x20, #0x60]
10078e800:     	stur	q0, [x29, #-0xe0]
10078e804:     	ldr	x8, [x20, #0x70]
10078e808:     	stur	x8, [x29, #-0xd0]
10078e80c:     	stp	xzr, xzr, [x20, #0x68]
10078e810:     	str	xzr, [x20, #0x60]
10078e814:     	ldr	x8, [x21]
10078e818:     	subs	x8, x8, #0x1
10078e81c:     	str	x8, [x21]
10078e820:     	b.ne	0x10078e834 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1748>
10078e824:     	ldr	x8, [x21, #0x8]
10078e828:     	ldr	x8, [x8, #0x30]
10078e82c:     	mov	x0, x21
10078e830:     	blr	x8
10078e834:     	mov	x23, #0x0               ; =0
10078e838:     	mov	x22, #0x0               ; =0
10078e83c:     	stp	xzr, xzr, [sp, #0xa8]
10078e840:     	str	xzr, [sp, #0xb8]
10078e844:     	mov	w1, #0x41               ; =65
10078e848:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e84c:     	ldr	x25, [x25, #0x388]
10078e850:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e854:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10078e858:     	ldr	x8, [x21, #0x8]
10078e85c:     	ldr	x8, [x8, #0x30]
10078e860:     	mov	x0, x21
10078e864:     	blr	x8
10078e868:     	ldr	x8, [x22]
10078e86c:     	subs	x8, x8, #0x1
10078e870:     	str	x8, [x22]
10078e874:     	b.ne	0x10078e768 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x167c>
10078e878:     	ldr	x8, [x22, #0x8]
10078e87c:     	ldr	x8, [x8, #0x30]
10078e880:     	mov	x0, x22
10078e884:     	blr	x8
10078e888:     	ldr	x8, [sp, #0xb8]
10078e88c:     	cbnz	x8, 0x10078e770 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1684>
10078e890:     	mov	x23, #0x0               ; =0
10078e894:     	mov	x22, #0x0               ; =0
10078e898:     	stp	xzr, xzr, [sp, #0xa8]
10078e89c:     	str	xzr, [sp, #0xb8]
10078e8a0:     	ldr	q0, [x20, #0x60]
10078e8a4:     	stur	q0, [x29, #-0xe0]
10078e8a8:     	ldr	x8, [x20, #0x70]
10078e8ac:     	stur	x8, [x29, #-0xd0]
10078e8b0:     	stp	xzr, xzr, [x20, #0x68]
10078e8b4:     	str	xzr, [x20, #0x60]
10078e8b8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e8bc:     	ldr	x25, [x25, #0x388]
10078e8c0:     	mov	w1, #0x41               ; =65
10078e8c4:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078e8c8:     	ldr	x2, [x26, #0x160]
10078e8cc:     	mov	x0, x20
10078e8d0:     	ldr	x1, [sp, #0xb8]
10078e8d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e8d8:     	mov	x22, x0
10078e8dc:     	cbz	x0, 0x10078eb40 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a54>
10078e8e0:     	mov	w8, #0x42               ; =66
10078e8e4:     	str	w8, [x24, #0x28]
10078e8e8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e8ec:     	ldr	x2, [x8, #0xe00]
10078e8f0:     	mov	x0, x20
10078e8f4:     	mov	x1, x22
10078e8f8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078e8fc:     	mov	x21, x0
10078e900:     	ldr	x8, [x22]
10078e904:     	subs	x8, x8, #0x1
10078e908:     	str	x8, [x22]
10078e90c:     	b.ne	0x10078e920 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1834>
10078e910:     	ldr	x8, [x22, #0x8]
10078e914:     	ldr	x8, [x8, #0x30]
10078e918:     	mov	x0, x22
10078e91c:     	blr	x8
10078e920:     	cbz	x21, 0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078e924:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e928:     	ldr	x1, [x8, #0xe08]
10078e92c:     	mov	x0, x21
10078e930:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10078e934:     	mov	x22, x0
10078e938:     	ldr	x8, [x21]
10078e93c:     	subs	x8, x8, #0x1
10078e940:     	str	x8, [x21]
10078e944:     	b.ne	0x10078e958 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x186c>
10078e948:     	ldr	x8, [x21, #0x8]
10078e94c:     	ldr	x8, [x8, #0x30]
10078e950:     	mov	x0, x21
10078e954:     	blr	x8
10078e958:     	cmp	w22, #0x1
10078e95c:     	b.eq	0x10078eaf0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a04>
10078e960:     	cmn	w22, #0x1
10078e964:     	b.eq	0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078e968:     	ldr	x2, [x26, #0x160]
10078e96c:     	mov	x0, x20
10078e970:     	ldr	x1, [sp, #0xb8]
10078e974:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078e978:     	mov	x22, x0
10078e97c:     	cbz	x0, 0x10078eb40 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a54>
10078e980:     	mov	w8, #0x42               ; =66
10078e984:     	str	w8, [x24, #0x28]
10078e988:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078e98c:     	ldr	x2, [x8, #0xe10]
10078e990:     	mov	x0, x20
10078e994:     	mov	x1, x22
10078e998:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078e99c:     	mov	x21, x0
10078e9a0:     	ldr	x8, [x22]
10078e9a4:     	subs	x8, x8, #0x1
10078e9a8:     	str	x8, [x22]
10078e9ac:     	b.ne	0x10078e9c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x18d4>
10078e9b0:     	ldr	x8, [x22, #0x8]
10078e9b4:     	ldr	x8, [x8, #0x30]
10078e9b8:     	mov	x0, x22
10078e9bc:     	blr	x8
10078e9c0:     	cbz	x21, 0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078e9c4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078e9c8:     	ldr	x1, [x1, #0x2c0]
10078e9cc:     	mov	x0, x21
10078e9d0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10078e9d4:     	mov	x22, x0
10078e9d8:     	ldr	x8, [x21]
10078e9dc:     	subs	x8, x8, #0x1
10078e9e0:     	str	x8, [x21]
10078e9e4:     	b.ne	0x10078e9f8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x190c>
10078e9e8:     	ldr	x8, [x21, #0x8]
10078e9ec:     	ldr	x8, [x8, #0x30]
10078e9f0:     	mov	x0, x21
10078e9f4:     	blr	x8
10078e9f8:     	cmn	w22, #0x1
10078e9fc:     	b.eq	0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078ea00:     	cmp	w22, #0x0
10078ea04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ea08:     	ldr	x8, [x8, #0x3a0]
10078ea0c:     	csel	x0, x23, x8, eq
10078ea10:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078ea14:     	cbz	w0, 0x10078eaf0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a04>
10078ea18:     	cmn	w0, #0x1
10078ea1c:     	b.eq	0x10078e7b0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16c4>
10078ea20:     	ldr	x2, [x26, #0x160]
10078ea24:     	mov	x0, x20
10078ea28:     	ldr	x1, [sp, #0xb8]
10078ea2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078ea30:     	cbz	x0, 0x10078eb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a74>
10078ea34:     	mov	x21, x0
10078ea38:     	mov	w8, #0x44               ; =68
10078ea3c:     	str	w8, [x24, #0x28]
10078ea40:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ea44:     	ldr	x2, [x8, #0xe20]
10078ea48:     	mov	x0, x20
10078ea4c:     	mov	x1, x21
10078ea50:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078ea54:     	mov	x25, x0
10078ea58:     	ldr	x8, [x21]
10078ea5c:     	subs	x8, x8, #0x1
10078ea60:     	str	x8, [x21]
10078ea64:     	b.ne	0x10078ea78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x198c>
10078ea68:     	ldr	x8, [x21, #0x8]
10078ea6c:     	ldr	x8, [x8, #0x30]
10078ea70:     	mov	x0, x21
10078ea74:     	blr	x8
10078ea78:     	cbz	x25, 0x10078eb60 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1a74>
10078ea7c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ea80:     	ldr	x9, [x9, #0x388]
10078ea84:     	ldr	x8, [x9]
10078ea88:     	subs	x8, x8, #0x1
10078ea8c:     	str	x8, [x9]
10078ea90:     	b.ne	0x10078eaa8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x19bc>
10078ea94:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ea98:     	ldr	x0, [x0, #0x388]
10078ea9c:     	ldr	x8, [x0, #0x8]
10078eaa0:     	ldr	x8, [x8, #0x30]
10078eaa4:     	blr	x8
10078eaa8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078eaac:     	ldr	x1, [x8, #0xe28]
10078eab0:     	ldr	x0, [sp, #0xb8]
10078eab4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10078eab8:     	cbz	w0, 0x10078eb94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1aa8>
10078eabc:     	cmn	w0, #0x1
10078eac0:     	b.ne	0x10078ebf4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1b08>
10078eac4:     	mov	x23, #0x0               ; =0
10078eac8:     	mov	x22, #0x0               ; =0
10078eacc:     	stp	xzr, xzr, [sp, #0xa8]
10078ead0:     	ldr	q0, [x20, #0x60]
10078ead4:     	stur	q0, [x29, #-0xe0]
10078ead8:     	ldr	x8, [x20, #0x70]
10078eadc:     	stur	x8, [x29, #-0xd0]
10078eae0:     	stp	xzr, xzr, [x20, #0x68]
10078eae4:     	str	xzr, [x20, #0x60]
10078eae8:     	mov	w1, #0x45               ; =69
10078eaec:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078eaf0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078eaf4:     	ldr	x2, [x8, #0xe18]
10078eaf8:     	mov	w8, #0x43               ; =67
10078eafc:     	str	w8, [x24, #0x28]
10078eb00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078eb04:     	ldr	x8, [x8, #0x1e8]
10078eb08:     	ldr	x1, [x8]
10078eb0c:     	mov	x0, x20
10078eb10:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10078eb14:     	stur	x0, [x29, #-0xe0]
10078eb18:     	sub	x1, x29, #0xe0
10078eb1c:     	mov	x0, x20
10078eb20:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10078eb24:     	mov	w1, #0x43               ; =67
10078eb28:     	mov	x23, #0x0               ; =0
10078eb2c:     	mov	x22, #0x0               ; =0
10078eb30:     	stp	xzr, xzr, [sp, #0xa8]
10078eb34:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078eb38:     	ldr	x25, [x25, #0x388]
10078eb3c:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078eb40:     	mov	x23, #0x0               ; =0
10078eb44:     	b	0x10078e7b8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x16cc>
10078eb48:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078eb4c:     	ldr	x2, [x8, #0xc88]
10078eb50:     	sub	x1, x29, #0xe0
10078eb54:     	mov	x0, x20
10078eb58:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078eb5c:     	b	0x10078e834 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1748>
10078eb60:     	mov	x23, #0x0               ; =0
10078eb64:     	mov	x22, #0x0               ; =0
10078eb68:     	stp	xzr, xzr, [sp, #0xa8]
10078eb6c:     	ldr	q0, [x20, #0x60]
10078eb70:     	stur	q0, [x29, #-0xe0]
10078eb74:     	ldr	x8, [x20, #0x70]
10078eb78:     	stur	x8, [x29, #-0xd0]
10078eb7c:     	stp	xzr, xzr, [x20, #0x68]
10078eb80:     	str	xzr, [x20, #0x60]
10078eb84:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078eb88:     	ldr	x25, [x25, #0x388]
10078eb8c:     	mov	w1, #0x44               ; =68
10078eb90:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078eb94:     	mov	w8, #0x46               ; =70
10078eb98:     	str	w8, [x24, #0x28]
10078eb9c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078eba0:     	add	x8, x8, #0xbf0
10078eba4:     	ldr	x2, [x8]
10078eba8:     	ldr	x8, [x8, #0x240]
10078ebac:     	ldr	x3, [x8, #0x18]
10078ebb0:     	mov	x0, x20
10078ebb4:     	mov	x1, x19
10078ebb8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078ebbc:     	cbz	x0, 0x10078ec6c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1b80>
10078ebc0:     	ldr	x8, [x0]
10078ebc4:     	subs	x8, x8, #0x1
10078ebc8:     	str	x8, [x0]
10078ebcc:     	b.ne	0x10078ebdc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1af0>
10078ebd0:     	ldr	x8, [x0, #0x8]
10078ebd4:     	ldr	x8, [x8, #0x30]
10078ebd8:     	blr	x8
10078ebdc:     	mov	x24, #0x0               ; =0
10078ebe0:     	mov	x26, #0x0               ; =0
10078ebe4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ebe8:     	ldr	x9, [x9, #0x388]
10078ebec:     	ldr	x21, [sp, #0xb8]
10078ebf0:     	b	0x10078e104 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1018>
10078ebf4:     	mov	x0, x25
10078ebf8:     	bl	0x10240cddc <_BUILTIN_TYPE1>
10078ebfc:     	mov	x21, x0
10078ec00:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ec04:     	ldr	x0, [x8, #0xe38]
10078ec08:     	mov	x1, x21
10078ec0c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10078ec10:     	mov	x22, x0
10078ec14:     	ldr	x8, [x21]
10078ec18:     	subs	x8, x8, #0x1
10078ec1c:     	str	x8, [x21]
10078ec20:     	b.ne	0x10078ec34 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1b48>
10078ec24:     	ldr	x8, [x21, #0x8]
10078ec28:     	ldr	x8, [x8, #0x30]
10078ec2c:     	mov	x0, x21
10078ec30:     	blr	x8
10078ec34:     	cbz	w22, 0x10078ec98 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1bac>
10078ec38:     	cmn	w22, #0x1
10078ec3c:     	b.ne	0x10078ece0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1bf4>
10078ec40:     	mov	x23, #0x0               ; =0
10078ec44:     	mov	x22, #0x0               ; =0
10078ec48:     	stp	xzr, xzr, [sp, #0xa8]
10078ec4c:     	ldr	q0, [x20, #0x60]
10078ec50:     	stur	q0, [x29, #-0xe0]
10078ec54:     	ldr	x8, [x20, #0x70]
10078ec58:     	stur	x8, [x29, #-0xd0]
10078ec5c:     	stp	xzr, xzr, [x20, #0x68]
10078ec60:     	str	xzr, [x20, #0x60]
10078ec64:     	mov	w1, #0x48               ; =72
10078ec68:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078ec6c:     	mov	x23, #0x0               ; =0
10078ec70:     	mov	x22, #0x0               ; =0
10078ec74:     	stp	xzr, xzr, [sp, #0xa8]
10078ec78:     	ldr	q0, [x20, #0x60]
10078ec7c:     	stur	q0, [x29, #-0xe0]
10078ec80:     	ldr	x8, [x20, #0x70]
10078ec84:     	stur	x8, [x29, #-0xd0]
10078ec88:     	stp	xzr, xzr, [x20, #0x68]
10078ec8c:     	str	xzr, [x20, #0x60]
10078ec90:     	mov	w1, #0x46               ; =70
10078ec94:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078ec98:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ec9c:     	ldr	x2, [x8, #0xe40]
10078eca0:     	mov	w8, #0x49               ; =73
10078eca4:     	str	w8, [x24, #0x28]
10078eca8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ecac:     	ldr	x8, [x8, #0x1e8]
10078ecb0:     	ldr	x1, [x8]
10078ecb4:     	mov	x0, x20
10078ecb8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10078ecbc:     	stur	x0, [x29, #-0xe0]
10078ecc0:     	sub	x1, x29, #0xe0
10078ecc4:     	mov	x0, x20
10078ecc8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10078eccc:     	mov	w1, #0x49               ; =73
10078ecd0:     	mov	x23, #0x0               ; =0
10078ecd4:     	mov	x22, #0x0               ; =0
10078ecd8:     	stp	xzr, xzr, [sp, #0xa8]
10078ecdc:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078ece0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ece4:     	ldr	x2, [x8, #0xe48]
10078ece8:     	mov	x0, x20
10078ecec:     	ldr	x1, [sp, #0xb8]
10078ecf0:     	bl	0x10078fc68 <_LOOKUP_SUBSCRIPT>
10078ecf4:     	str	x0, [sp, #0xa8]
10078ecf8:     	cbz	x0, 0x10078edd8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1cec>
10078ecfc:     	ldr	x2, [x26, #0x160]
10078ed00:     	mov	x0, x20
10078ed04:     	ldr	x1, [sp, #0xb8]
10078ed08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078ed0c:     	mov	x22, x0
10078ed10:     	cbz	x0, 0x10078ee04 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d18>
10078ed14:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ed18:     	ldr	x8, [x8, #0xe50]
10078ed1c:     	str	x8, [sp, #0xb0]
10078ed20:     	mov	x0, x20
10078ed24:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10078ed28:     	mov	x21, x0
10078ed2c:     	mov	w8, #0x4b               ; =75
10078ed30:     	str	w8, [x24, #0x28]
10078ed34:     	ldr	x8, [sp, #0xb0]
10078ed38:     	stp	x8, x0, [x29, #-0x80]
10078ed3c:     	sub	x2, x29, #0x80
10078ed40:     	mov	x0, x20
10078ed44:     	mov	x1, x22
10078ed48:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078ed4c:     	str	x0, [sp, #0xb0]
10078ed50:     	ldr	x8, [x22]
10078ed54:     	subs	x8, x8, #0x1
10078ed58:     	str	x8, [x22]
10078ed5c:     	b.eq	0x10078ee0c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d20>
10078ed60:     	ldr	x8, [x21]
10078ed64:     	subs	x8, x8, #0x1
10078ed68:     	str	x8, [x21]
10078ed6c:     	b.eq	0x10078ee2c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d40>
10078ed70:     	ldr	x8, [sp, #0xb0]
10078ed74:     	cbz	x8, 0x10078ee44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d58>
10078ed78:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ed7c:     	ldr	x1, [x1, #0x98]
10078ed80:     	ldr	x0, [sp, #0xb0]
10078ed84:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10078ed88:     	cmn	w0, #0x1
10078ed8c:     	b.eq	0x10078edb0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1cc4>
10078ed90:     	cmp	w0, #0x0
10078ed94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ed98:     	ldr	x8, [x8, #0x3a0]
10078ed9c:     	csel	x0, x23, x8, eq
10078eda0:     	bl	0x10078a42c <_CHECK_IF_TRUE>
10078eda4:     	cbz	w0, 0x10078ee70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d84>
10078eda8:     	cmn	w0, #0x1
10078edac:     	b.ne	0x10078eeb4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1dc8>
10078edb0:     	mov	x23, #0x0               ; =0
10078edb4:     	mov	x22, #0x0               ; =0
10078edb8:     	ldr	q0, [x20, #0x60]
10078edbc:     	stur	q0, [x29, #-0xe0]
10078edc0:     	ldr	x8, [x20, #0x70]
10078edc4:     	stur	x8, [x29, #-0xd0]
10078edc8:     	stp	xzr, xzr, [x20, #0x68]
10078edcc:     	str	xzr, [x20, #0x60]
10078edd0:     	mov	w1, #0x4c               ; =76
10078edd4:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078edd8:     	mov	x23, #0x0               ; =0
10078eddc:     	mov	x22, #0x0               ; =0
10078ede0:     	stp	xzr, xzr, [sp, #0xa8]
10078ede4:     	ldr	q0, [x20, #0x60]
10078ede8:     	stur	q0, [x29, #-0xe0]
10078edec:     	ldr	x8, [x20, #0x70]
10078edf0:     	stur	x8, [x29, #-0xd0]
10078edf4:     	stp	xzr, xzr, [x20, #0x68]
10078edf8:     	str	xzr, [x20, #0x60]
10078edfc:     	mov	w1, #0x4a               ; =74
10078ee00:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078ee04:     	mov	x23, #0x0               ; =0
10078ee08:     	b	0x10078ee4c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1d60>
10078ee0c:     	ldr	x8, [x22, #0x8]
10078ee10:     	ldr	x8, [x8, #0x30]
10078ee14:     	mov	x0, x22
10078ee18:     	blr	x8
10078ee1c:     	ldr	x8, [x21]
10078ee20:     	subs	x8, x8, #0x1
10078ee24:     	str	x8, [x21]
10078ee28:     	b.ne	0x10078ed70 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1c84>
10078ee2c:     	ldr	x8, [x21, #0x8]
10078ee30:     	ldr	x8, [x8, #0x30]
10078ee34:     	mov	x0, x21
10078ee38:     	blr	x8
10078ee3c:     	ldr	x8, [sp, #0xb0]
10078ee40:     	cbnz	x8, 0x10078ed78 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1c8c>
10078ee44:     	mov	x23, #0x0               ; =0
10078ee48:     	mov	x22, #0x0               ; =0
10078ee4c:     	str	xzr, [sp, #0xb0]
10078ee50:     	ldr	q0, [x20, #0x60]
10078ee54:     	stur	q0, [x29, #-0xe0]
10078ee58:     	ldr	x8, [x20, #0x70]
10078ee5c:     	stur	x8, [x29, #-0xd0]
10078ee60:     	stp	xzr, xzr, [x20, #0x68]
10078ee64:     	str	xzr, [x20, #0x60]
10078ee68:     	mov	w1, #0x4b               ; =75
10078ee6c:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078ee70:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ee74:     	ldr	x2, [x8, #0xe58]
10078ee78:     	mov	w8, #0x4d               ; =77
10078ee7c:     	str	w8, [x24, #0x28]
10078ee80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078ee84:     	ldr	x8, [x8, #0x1e8]
10078ee88:     	ldr	x1, [x8]
10078ee8c:     	mov	x0, x20
10078ee90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10078ee94:     	stur	x0, [x29, #-0xe0]
10078ee98:     	sub	x1, x29, #0xe0
10078ee9c:     	mov	x0, x20
10078eea0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10078eea4:     	mov	w1, #0x4d               ; =77
10078eea8:     	mov	x23, #0x0               ; =0
10078eeac:     	mov	x22, #0x0               ; =0
10078eeb0:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078eeb4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078eeb8:     	ldr	x1, [x8, #0xe60]
10078eebc:     	ldr	x0, [sp, #0xa8]
10078eec0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10078eec4:     	cmp	w0, #0x1
10078eec8:     	b.eq	0x10078eefc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1e10>
10078eecc:     	cmn	w0, #0x1
10078eed0:     	b.ne	0x10078efc4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1ed8>
10078eed4:     	mov	x23, #0x0               ; =0
10078eed8:     	mov	x22, #0x0               ; =0
10078eedc:     	ldr	q0, [x20, #0x60]
10078eee0:     	stur	q0, [x29, #-0xe0]
10078eee4:     	ldr	x8, [x20, #0x70]
10078eee8:     	stur	x8, [x29, #-0xd0]
10078eeec:     	stp	xzr, xzr, [x20, #0x68]
10078eef0:     	str	xzr, [x20, #0x60]
10078eef4:     	mov	w1, #0x4e               ; =78
10078eef8:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078eefc:     	ldr	x2, [x26, #0x160]
10078ef00:     	mov	x0, x20
10078ef04:     	ldr	x1, [sp, #0xb0]
10078ef08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078ef0c:     	cbz	x0, 0x10078f00c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f20>
10078ef10:     	mov	x21, x0
10078ef14:     	mov	w8, #0x4f               ; =79
10078ef18:     	str	w8, [x24, #0x28]
10078ef1c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ef20:     	ldr	x2, [x8, #0xe68]
10078ef24:     	mov	x0, x20
10078ef28:     	mov	x1, x21
10078ef2c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078ef30:     	mov	x22, x0
10078ef34:     	ldr	x8, [x21]
10078ef38:     	subs	x8, x8, #0x1
10078ef3c:     	str	x8, [x21]
10078ef40:     	b.ne	0x10078ef54 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1e68>
10078ef44:     	ldr	x8, [x21, #0x8]
10078ef48:     	ldr	x8, [x8, #0x30]
10078ef4c:     	mov	x0, x21
10078ef50:     	blr	x8
10078ef54:     	cbz	x22, 0x10078f074 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f88>
10078ef58:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078ef5c:     	ldr	x21, [x8, #0xe70]
10078ef60:     	bl	0x10078fed0 <_module_var_accessor_backend$services$canvas_mcp_http$PROTOCOL_VERSIONS>
10078ef64:     	cbz	x0, 0x10078fafc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2a10>
10078ef68:     	mov	x1, x22
10078ef6c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10078ef70:     	cmp	w0, #0x1
10078ef74:     	b.eq	0x10078f098 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1fac>
10078ef78:     	cmn	w0, #0x1
10078ef7c:     	b.eq	0x10078efa0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1eb4>
10078ef80:     	bl	0x10078fed0 <_module_var_accessor_backend$services$canvas_mcp_http$PROTOCOL_VERSIONS>
10078ef84:     	cbz	x0, 0x10078fafc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2a10>
10078ef88:     	mov	x1, x0
10078ef8c:     	ldr	x2, [x26, #0x10]
10078ef90:     	mov	x0, x20
10078ef94:     	bl	0x10078a4ec <_LOOKUP_SUBSCRIPT_CONST>
10078ef98:     	mov	x26, x0
10078ef9c:     	cbnz	x0, 0x10078f0a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1fbc>
10078efa0:     	mov	x23, #0x0               ; =0
10078efa4:     	ldr	q0, [x20, #0x60]
10078efa8:     	stur	q0, [x29, #-0xe0]
10078efac:     	ldr	x8, [x20, #0x70]
10078efb0:     	stur	x8, [x29, #-0xd0]
10078efb4:     	stp	xzr, xzr, [x20, #0x68]
10078efb8:     	str	xzr, [x20, #0x60]
10078efbc:     	mov	w1, #0x50               ; =80
10078efc0:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078efc4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078efc8:     	ldr	x1, [x8, #0xeb0]
10078efcc:     	ldr	x0, [sp, #0xa8]
10078efd0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10078efd4:     	cmp	w0, #0x1
10078efd8:     	b.eq	0x10078f018 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f2c>
10078efdc:     	cmn	w0, #0x1
10078efe0:     	b.ne	0x10078f02c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f40>
10078efe4:     	mov	x23, #0x0               ; =0
10078efe8:     	mov	x22, #0x0               ; =0
10078efec:     	ldr	q0, [x20, #0x60]
10078eff0:     	stur	q0, [x29, #-0xe0]
10078eff4:     	ldr	x8, [x20, #0x70]
10078eff8:     	stur	x8, [x29, #-0xd0]
10078effc:     	stp	xzr, xzr, [x20, #0x68]
10078f000:     	str	xzr, [x20, #0x60]
10078f004:     	mov	w1, #0x54               ; =84
10078f008:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f00c:     	mov	x23, #0x0               ; =0
10078f010:     	mov	x22, #0x0               ; =0
10078f014:     	b	0x10078f078 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f8c>
10078f018:     	mov	x0, x20
10078f01c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10078f020:     	mov	x23, x0
10078f024:     	mov	x22, #0x0               ; =0
10078f028:     	b	0x10078f184 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2098>
10078f02c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f030:     	ldr	x1, [x8, #0xeb8]
10078f034:     	ldr	x0, [sp, #0xa8]
10078f038:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10078f03c:     	cmp	w0, #0x1
10078f040:     	b.eq	0x10078f260 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2174>
10078f044:     	cmn	w0, #0x1
10078f048:     	b.ne	0x10078f2d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x21ec>
10078f04c:     	mov	x23, #0x0               ; =0
10078f050:     	mov	x22, #0x0               ; =0
10078f054:     	ldr	q0, [x20, #0x60]
10078f058:     	stur	q0, [x29, #-0xe0]
10078f05c:     	ldr	x8, [x20, #0x70]
10078f060:     	stur	x8, [x29, #-0xd0]
10078f064:     	stp	xzr, xzr, [x20, #0x68]
10078f068:     	str	xzr, [x20, #0x60]
10078f06c:     	mov	w1, #0x56               ; =86
10078f070:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f074:     	mov	x23, #0x0               ; =0
10078f078:     	ldr	q0, [x20, #0x60]
10078f07c:     	stur	q0, [x29, #-0xe0]
10078f080:     	ldr	x8, [x20, #0x70]
10078f084:     	stur	x8, [x29, #-0xd0]
10078f088:     	stp	xzr, xzr, [x20, #0x68]
10078f08c:     	str	xzr, [x20, #0x60]
10078f090:     	mov	w1, #0x4f               ; =79
10078f094:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f098:     	ldr	x8, [x22]
10078f09c:     	add	x8, x8, #0x1
10078f0a0:     	str	x8, [x22]
10078f0a4:     	mov	x26, x22
10078f0a8:     	mov	w0, #0x4                ; =4
10078f0ac:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078f0b0:     	mov	x23, x0
10078f0b4:     	mov	x1, x21
10078f0b8:     	mov	x2, x26
10078f0bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f0c0:     	ldr	x8, [x26]
10078f0c4:     	subs	x8, x8, #0x1
10078f0c8:     	str	x8, [x26]
10078f0cc:     	b.ne	0x10078f0e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1ff4>
10078f0d0:     	ldr	x8, [x26, #0x8]
10078f0d4:     	ldr	x8, [x8, #0x30]
10078f0d8:     	mov	x0, x26
10078f0dc:     	blr	x8
10078f0e0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f0e4:     	add	x8, x8, #0xe80
10078f0e8:     	ldp	x26, x1, [x8]
10078f0ec:     	mov	x0, x20
10078f0f0:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
10078f0f4:     	mov	x21, x0
10078f0f8:     	mov	x0, x23
10078f0fc:     	mov	x1, x26
10078f100:     	mov	x2, x21
10078f104:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f108:     	ldr	x8, [x21]
10078f10c:     	subs	x8, x8, #0x1
10078f110:     	str	x8, [x21]
10078f114:     	b.ne	0x10078f128 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x203c>
10078f118:     	ldr	x8, [x21, #0x8]
10078f11c:     	ldr	x8, [x8, #0x30]
10078f120:     	mov	x0, x21
10078f124:     	blr	x8
10078f128:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f12c:     	add	x8, x8, #0xe90
10078f130:     	ldp	x26, x1, [x8]
10078f134:     	mov	x0, x20
10078f138:     	bl	0x10240e0dc <_DICT_COPY>
10078f13c:     	mov	x21, x0
10078f140:     	mov	x0, x23
10078f144:     	mov	x1, x26
10078f148:     	mov	x2, x21
10078f14c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f150:     	ldr	x8, [x21]
10078f154:     	subs	x8, x8, #0x1
10078f158:     	str	x8, [x21]
10078f15c:     	b.ne	0x10078f170 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2084>
10078f160:     	ldr	x8, [x21, #0x8]
10078f164:     	ldr	x8, [x8, #0x30]
10078f168:     	mov	x0, x21
10078f16c:     	blr	x8
10078f170:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f174:     	add	x8, x8, #0xea0
10078f178:     	ldp	x1, x2, [x8]
10078f17c:     	mov	x0, x23
10078f180:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f184:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078f188:     	add	x26, x26, #0xbf0
10078f18c:     	ldr	x9, [x26, #0x328]
10078f190:     	ldr	x8, [x26, #0x330]
10078f194:     	stp	x8, x9, [sp, #0x90]
10078f198:     	ldr	x8, [x26, #0x218]
10078f19c:     	str	x8, [sp, #0x88]
10078f1a0:     	mov	w0, #0x3                ; =3
10078f1a4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078f1a8:     	mov	x21, x0
10078f1ac:     	ldp	x2, x1, [sp, #0x88]
10078f1b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f1b4:     	ldr	x1, [x26, #0x238]
10078f1b8:     	mov	x0, x21
10078f1bc:     	mov	x2, x25
10078f1c0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f1c4:     	ldr	x1, [x26, #0x340]
10078f1c8:     	mov	x0, x21
10078f1cc:     	mov	x2, x23
10078f1d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f1d4:     	mov	w8, #0x60               ; =96
10078f1d8:     	str	w8, [x24, #0x28]
10078f1dc:     	ldr	x8, [sp, #0x98]
10078f1e0:     	stp	x8, x21, [x29, #-0xa0]
10078f1e4:     	ldr	x2, [x26]
10078f1e8:     	sub	x3, x29, #0xa0
10078f1ec:     	mov	x0, x20
10078f1f0:     	mov	x1, x19
10078f1f4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078f1f8:     	mov	x26, x0
10078f1fc:     	ldr	x8, [x21]
10078f200:     	subs	x8, x8, #0x1
10078f204:     	str	x8, [x21]
10078f208:     	b.ne	0x10078f21c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2130>
10078f20c:     	ldr	x8, [x21, #0x8]
10078f210:     	ldr	x8, [x8, #0x30]
10078f214:     	mov	x0, x21
10078f218:     	blr	x8
10078f21c:     	cbz	x26, 0x10078f240 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2154>
10078f220:     	mov	x0, x26
10078f224:     	ldr	x8, [x26]
10078f228:     	subs	x8, x8, #0x1
10078f22c:     	str	x8, [x26]
10078f230:     	ldp	x24, x21, [sp, #0xb0]
10078f234:     	ldr	x26, [sp, #0xa8]
10078f238:     	b.ne	0x10078e1c8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x10dc>
10078f23c:     	b	0x10078e1bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x10d0>
10078f240:     	ldr	q0, [x20, #0x60]
10078f244:     	stur	q0, [x29, #-0xe0]
10078f248:     	ldr	x8, [x20, #0x70]
10078f24c:     	stur	x8, [x29, #-0xd0]
10078f250:     	stp	xzr, xzr, [x20, #0x68]
10078f254:     	str	xzr, [x20, #0x60]
10078f258:     	mov	w1, #0x60               ; =96
10078f25c:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f260:     	ldr	x8, [sp, #0xa0]
10078f264:     	ldr	x8, [x8, #0xd8]
10078f268:     	ldr	x1, [x8, #0x10]
10078f26c:     	cbz	x1, 0x10078f320 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2234>
10078f270:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f274:     	ldr	x21, [x8, #0xec0]
10078f278:     	mov	w8, #0x57               ; =87
10078f27c:     	str	w8, [x24, #0x28]
10078f280:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f284:     	ldr	x2, [x8, #0xec8]
10078f288:     	mov	x0, x20
10078f28c:     	mov	x3, x27
10078f290:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10078f294:     	mov	x22, x0
10078f298:     	cbz	x0, 0x10078f5e0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x24f4>
10078f29c:     	mov	w0, #0x1                ; =1
10078f2a0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078f2a4:     	mov	x23, x0
10078f2a8:     	mov	x1, x21
10078f2ac:     	mov	x2, x22
10078f2b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f2b4:     	ldr	x8, [x22]
10078f2b8:     	subs	x8, x8, #0x1
10078f2bc:     	str	x8, [x22]
10078f2c0:     	b.ne	0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f2c4:     	ldr	x8, [x22, #0x8]
10078f2c8:     	ldr	x8, [x8, #0x30]
10078f2cc:     	mov	x0, x22
10078f2d0:     	blr	x8
10078f2d4:     	b	0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f2d8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f2dc:     	ldr	x1, [x8, #0xed0]
10078f2e0:     	ldr	x0, [sp, #0xa8]
10078f2e4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10078f2e8:     	cmp	w0, #0x1
10078f2ec:     	b.eq	0x10078f380 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2294>
10078f2f0:     	cmn	w0, #0x1
10078f2f4:     	b.ne	0x10078f4dc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x23f0>
10078f2f8:     	mov	x23, #0x0               ; =0
10078f2fc:     	mov	x22, #0x0               ; =0
10078f300:     	ldr	q0, [x20, #0x60]
10078f304:     	stur	q0, [x29, #-0xe0]
10078f308:     	ldr	x8, [x20, #0x70]
10078f30c:     	stur	x8, [x29, #-0xd0]
10078f310:     	stp	xzr, xzr, [x20, #0x68]
10078f314:     	str	xzr, [x20, #0x60]
10078f318:     	mov	w1, #0x58               ; =88
10078f31c:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f320:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f324:     	ldr	x2, [x8, #0xd70]
10078f328:     	sub	x1, x29, #0xe0
10078f32c:     	mov	x0, x20
10078f330:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10078f334:     	ldur	x8, [x29, #-0xe0]
10078f338:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078f33c:     	ldr	x9, [x9, #0x388]
10078f340:     	cmp	x8, x9
10078f344:     	b.eq	0x10078f364 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2278>
10078f348:     	cbz	x8, 0x10078f364 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2278>
10078f34c:     	sub	x8, x29, #0xe0
10078f350:     	sub	x1, x29, #0xe0
10078f354:     	orr	x2, x8, #0x8
10078f358:     	add	x3, x8, #0x10
10078f35c:     	mov	x0, x20
10078f360:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10078f364:     	ldur	x1, [x29, #-0xd8]
10078f368:     	ldr	x0, [x20, #0x140]
10078f36c:     	bl	0x10078cbd0 <_CHAIN_EXCEPTION>
10078f370:     	mov	x23, #0x0               ; =0
10078f374:     	mov	x22, #0x0               ; =0
10078f378:     	mov	w1, #0x57               ; =87
10078f37c:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f380:     	ldr	x8, [sp, #0xa0]
10078f384:     	ldr	x8, [x8, #0xd8]
10078f388:     	ldr	x1, [x8, #0x10]
10078f38c:     	cbz	x1, 0x10078f604 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2518>
10078f390:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f394:     	ldr	x2, [x8, #0xed8]
10078f398:     	mov	x0, x20
10078f39c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078f3a0:     	cbz	x0, 0x10078f7a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26b8>
10078f3a4:     	mov	x21, x0
10078f3a8:     	ldr	x2, [x26, #0x160]
10078f3ac:     	mov	x0, x20
10078f3b0:     	ldr	x1, [sp, #0xb0]
10078f3b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078f3b8:     	cbz	x0, 0x10078f67c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2590>
10078f3bc:     	mov	x23, x0
10078f3c0:     	mov	w8, #0x5a               ; =90
10078f3c4:     	str	w8, [x24, #0x28]
10078f3c8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f3cc:     	ldr	x2, [x8, #0xee0]
10078f3d0:     	mov	x0, x20
10078f3d4:     	mov	x1, x23
10078f3d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10078f3dc:     	str	x0, [sp, #0x98]
10078f3e0:     	ldr	x8, [x23]
10078f3e4:     	subs	x8, x8, #0x1
10078f3e8:     	str	x8, [x23]
10078f3ec:     	b.ne	0x10078f400 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2314>
10078f3f0:     	ldr	x8, [x23, #0x8]
10078f3f4:     	ldr	x8, [x8, #0x30]
10078f3f8:     	mov	x0, x23
10078f3fc:     	blr	x8
10078f400:     	ldr	x8, [sp, #0x98]
10078f404:     	cbz	x8, 0x10078f67c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2590>
10078f408:     	ldr	x2, [x26, #0x160]
10078f40c:     	mov	x0, x20
10078f410:     	ldr	x1, [sp, #0xb0]
10078f414:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078f418:     	cbz	x0, 0x10078f6ec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2600>
10078f41c:     	mov	x22, x0
10078f420:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f424:     	ldr	x26, [x8, #0xee8]
10078f428:     	mov	x0, x20
10078f42c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10078f430:     	mov	x23, x0
10078f434:     	mov	w8, #0x5a               ; =90
10078f438:     	str	w8, [x24, #0x28]
10078f43c:     	stp	x26, x0, [x29, #-0x80]
10078f440:     	sub	x2, x29, #0x80
10078f444:     	mov	x0, x20
10078f448:     	mov	x1, x22
10078f44c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078f450:     	mov	x26, x0
10078f454:     	ldr	x8, [x22]
10078f458:     	subs	x8, x8, #0x1
10078f45c:     	str	x8, [x22]
10078f460:     	b.eq	0x10078f6b8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x25cc>
10078f464:     	ldr	x8, [x23]
10078f468:     	subs	x8, x8, #0x1
10078f46c:     	str	x8, [x23]
10078f470:     	b.eq	0x10078f6d8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x25ec>
10078f474:     	cbz	x26, 0x10078f6ec <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2600>
10078f478:     	mov	w8, #0x5a               ; =90
10078f47c:     	str	w8, [x24, #0x28]
10078f480:     	ldr	x8, [sp, #0x98]
10078f484:     	stp	x27, x8, [x29, #-0x80]
10078f488:     	stur	x26, [x29, #-0x70]
10078f48c:     	sub	x2, x29, #0x80
10078f490:     	mov	x0, x20
10078f494:     	mov	x1, x21
10078f498:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10078f49c:     	mov	x23, x0
10078f4a0:     	ldr	x8, [x21]
10078f4a4:     	subs	x8, x8, #0x1
10078f4a8:     	str	x8, [x21]
10078f4ac:     	b.eq	0x10078f74c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2660>
10078f4b0:     	ldr	x9, [sp, #0x98]
10078f4b4:     	ldr	x8, [x9]
10078f4b8:     	subs	x8, x8, #0x1
10078f4bc:     	str	x8, [x9]
10078f4c0:     	b.eq	0x10078f770 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2684>
10078f4c4:     	ldr	x8, [x26]
10078f4c8:     	subs	x8, x8, #0x1
10078f4cc:     	str	x8, [x26]
10078f4d0:     	b.eq	0x10078f790 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26a4>
10078f4d4:     	cbnz	x23, 0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f4d8:     	b	0x10078f7a4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26b8>
10078f4dc:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078f4e0:     	add	x26, x26, #0xd88
10078f4e4:     	ldp	x8, x22, [x26, #0x190]
10078f4e8:     	str	x8, [sp, #0x98]
10078f4ec:     	ldr	x23, [x26, #0x80]
10078f4f0:     	mov	w0, #0x3                ; =3
10078f4f4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078f4f8:     	mov	x21, x0
10078f4fc:     	mov	x1, x22
10078f500:     	mov	x2, x23
10078f504:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f508:     	ldr	x1, [x26, #0xa0]
10078f50c:     	mov	x0, x21
10078f510:     	mov	x2, x25
10078f514:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f518:     	ldr	x23, [x26]
10078f51c:     	ldr	x1, [x26, #0x1a0]
10078f520:     	mov	x0, x20
10078f524:     	bl	0x10240e0dc <_DICT_COPY>
10078f528:     	mov	x22, x0
10078f52c:     	mov	x0, x21
10078f530:     	mov	x1, x23
10078f534:     	mov	x2, x22
10078f538:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f53c:     	ldr	x8, [x22]
10078f540:     	subs	x8, x8, #0x1
10078f544:     	str	x8, [x22]
10078f548:     	b.ne	0x10078f55c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2470>
10078f54c:     	ldr	x8, [x22, #0x8]
10078f550:     	ldr	x8, [x8, #0x30]
10078f554:     	mov	x0, x22
10078f558:     	blr	x8
10078f55c:     	mov	w8, #0x5e               ; =94
10078f560:     	str	w8, [x24, #0x28]
10078f564:     	ldr	x8, [sp, #0x98]
10078f568:     	stp	x8, x21, [x29, #-0x80]
10078f56c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f570:     	ldr	x2, [x8, #0xbf0]
10078f574:     	sub	x3, x29, #0x80
10078f578:     	mov	x0, x20
10078f57c:     	mov	x1, x19
10078f580:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10078f584:     	mov	x22, x0
10078f588:     	ldr	x8, [x21]
10078f58c:     	subs	x8, x8, #0x1
10078f590:     	str	x8, [x21]
10078f594:     	b.ne	0x10078f5a8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x24bc>
10078f598:     	ldr	x8, [x21, #0x8]
10078f59c:     	ldr	x8, [x8, #0x30]
10078f5a0:     	mov	x0, x21
10078f5a4:     	blr	x8
10078f5a8:     	cbz	x22, 0x10078f658 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x256c>
10078f5ac:     	ldr	x8, [x22]
10078f5b0:     	subs	x8, x8, #0x1
10078f5b4:     	str	x8, [x22]
10078f5b8:     	b.ne	0x10078f5cc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x24e0>
10078f5bc:     	ldr	x8, [x22, #0x8]
10078f5c0:     	ldr	x8, [x8, #0x30]
10078f5c4:     	mov	x0, x22
10078f5c8:     	blr	x8
10078f5cc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078f5d0:     	ldr	x9, [x9, #0x388]
10078f5d4:     	ldp	x24, x21, [sp, #0xb0]
10078f5d8:     	ldr	x26, [sp, #0xa8]
10078f5dc:     	b	0x10078e104 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1018>
10078f5e0:     	mov	x23, #0x0               ; =0
10078f5e4:     	ldr	q0, [x20, #0x60]
10078f5e8:     	stur	q0, [x29, #-0xe0]
10078f5ec:     	ldr	x8, [x20, #0x70]
10078f5f0:     	stur	x8, [x29, #-0xd0]
10078f5f4:     	stp	xzr, xzr, [x20, #0x68]
10078f5f8:     	str	xzr, [x20, #0x60]
10078f5fc:     	mov	w1, #0x57               ; =87
10078f600:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f604:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f608:     	ldr	x2, [x8, #0xd70]
10078f60c:     	sub	x1, x29, #0xe0
10078f610:     	mov	x0, x20
10078f614:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10078f618:     	ldur	x8, [x29, #-0xe0]
10078f61c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078f620:     	ldr	x9, [x9, #0x388]
10078f624:     	cmp	x8, x9
10078f628:     	b.eq	0x10078f648 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x255c>
10078f62c:     	cbz	x8, 0x10078f648 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x255c>
10078f630:     	sub	x8, x29, #0xe0
10078f634:     	sub	x1, x29, #0xe0
10078f638:     	orr	x2, x8, #0x8
10078f63c:     	add	x3, x8, #0x10
10078f640:     	mov	x0, x20
10078f644:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10078f648:     	ldur	x1, [x29, #-0xd8]
10078f64c:     	ldr	x0, [x20, #0x140]
10078f650:     	bl	0x10078cbd0 <_CHAIN_EXCEPTION>
10078f654:     	b	0x10078f7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26d0>
10078f658:     	mov	x23, #0x0               ; =0
10078f65c:     	ldr	q0, [x20, #0x60]
10078f660:     	stur	q0, [x29, #-0xe0]
10078f664:     	ldr	x8, [x20, #0x70]
10078f668:     	stur	x8, [x29, #-0xd0]
10078f66c:     	stp	xzr, xzr, [x20, #0x68]
10078f670:     	str	xzr, [x20, #0x60]
10078f674:     	mov	w1, #0x5e               ; =94
10078f678:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078f67c:     	ldr	q0, [x20, #0x60]
10078f680:     	stur	q0, [x29, #-0xe0]
10078f684:     	ldr	x8, [x20, #0x70]
10078f688:     	stur	x8, [x29, #-0xd0]
10078f68c:     	stp	xzr, xzr, [x20, #0x68]
10078f690:     	str	xzr, [x20, #0x60]
10078f694:     	ldr	x8, [x21]
10078f698:     	subs	x8, x8, #0x1
10078f69c:     	str	x8, [x21]
10078f6a0:     	b.ne	0x10078f7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26d0>
10078f6a4:     	ldr	x8, [x21, #0x8]
10078f6a8:     	ldr	x8, [x8, #0x30]
10078f6ac:     	mov	x0, x21
10078f6b0:     	blr	x8
10078f6b4:     	b	0x10078f7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26d0>
10078f6b8:     	ldr	x8, [x22, #0x8]
10078f6bc:     	ldr	x8, [x8, #0x30]
10078f6c0:     	mov	x0, x22
10078f6c4:     	blr	x8
10078f6c8:     	ldr	x8, [x23]
10078f6cc:     	subs	x8, x8, #0x1
10078f6d0:     	str	x8, [x23]
10078f6d4:     	b.ne	0x10078f474 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2388>
10078f6d8:     	ldr	x8, [x23, #0x8]
10078f6dc:     	ldr	x8, [x8, #0x30]
10078f6e0:     	mov	x0, x23
10078f6e4:     	blr	x8
10078f6e8:     	cbnz	x26, 0x10078f478 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x238c>
10078f6ec:     	ldr	q0, [x20, #0x60]
10078f6f0:     	stur	q0, [x29, #-0xe0]
10078f6f4:     	ldr	x8, [x20, #0x70]
10078f6f8:     	stur	x8, [x29, #-0xd0]
10078f6fc:     	stp	xzr, xzr, [x20, #0x68]
10078f700:     	str	xzr, [x20, #0x60]
10078f704:     	ldr	x8, [x21]
10078f708:     	subs	x8, x8, #0x1
10078f70c:     	str	x8, [x21]
10078f710:     	b.ne	0x10078f724 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2638>
10078f714:     	ldr	x8, [x21, #0x8]
10078f718:     	ldr	x8, [x8, #0x30]
10078f71c:     	mov	x0, x21
10078f720:     	blr	x8
10078f724:     	ldr	x9, [sp, #0x98]
10078f728:     	ldr	x8, [x9]
10078f72c:     	subs	x8, x8, #0x1
10078f730:     	str	x8, [x9]
10078f734:     	b.ne	0x10078f7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26d0>
10078f738:     	ldr	x0, [sp, #0x98]
10078f73c:     	ldr	x8, [x0, #0x8]
10078f740:     	ldr	x8, [x8, #0x30]
10078f744:     	blr	x8
10078f748:     	b	0x10078f7bc <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x26d0>
10078f74c:     	ldr	x8, [x21, #0x8]
10078f750:     	ldr	x8, [x8, #0x30]
10078f754:     	mov	x0, x21
10078f758:     	blr	x8
10078f75c:     	ldr	x9, [sp, #0x98]
10078f760:     	ldr	x8, [x9]
10078f764:     	subs	x8, x8, #0x1
10078f768:     	str	x8, [x9]
10078f76c:     	b.ne	0x10078f4c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x23d8>
10078f770:     	ldr	x0, [sp, #0x98]
10078f774:     	ldr	x8, [x0, #0x8]
10078f778:     	ldr	x8, [x8, #0x30]
10078f77c:     	blr	x8
10078f780:     	ldr	x8, [x26]
10078f784:     	subs	x8, x8, #0x1
10078f788:     	str	x8, [x26]
10078f78c:     	b.ne	0x10078f4d4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x23e8>
10078f790:     	ldr	x8, [x26, #0x8]
10078f794:     	ldr	x8, [x8, #0x30]
10078f798:     	mov	x0, x26
10078f79c:     	blr	x8
10078f7a0:     	cbnz	x23, 0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f7a4:     	ldr	q0, [x20, #0x60]
10078f7a8:     	stur	q0, [x29, #-0xe0]
10078f7ac:     	ldr	x8, [x20, #0x70]
10078f7b0:     	stur	x8, [x29, #-0xd0]
10078f7b4:     	stp	xzr, xzr, [x20, #0x68]
10078f7b8:     	str	xzr, [x20, #0x60]
10078f7bc:     	ldur	q0, [x29, #-0xe0]
10078f7c0:     	stur	q0, [x29, #-0x80]
10078f7c4:     	ldur	x8, [x29, #-0xd0]
10078f7c8:     	stur	x8, [x29, #-0x70]
10078f7cc:     	stp	xzr, xzr, [x29, #-0xd8]
10078f7d0:     	stur	xzr, [x29, #-0xe0]
10078f7d4:     	ldr	x8, [x20, #0x140]
10078f7d8:     	str	x8, [sp, #0x98]
10078f7dc:     	cbz	x8, 0x10078f7f0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2704>
10078f7e0:     	ldr	x9, [sp, #0x98]
10078f7e4:     	ldr	x8, [x9]
10078f7e8:     	add	x8, x8, #0x1
10078f7ec:     	str	x8, [x9]
10078f7f0:     	ldur	x22, [x29, #-0x70]
10078f7f4:     	mov	x0, x24
10078f7f8:     	mov	w1, #0x5a               ; =90
10078f7fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078f800:     	mov	x21, x0
10078f804:     	cbz	x22, 0x10078f818 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x272c>
10078f808:     	str	x22, [x21, #0x10]
10078f80c:     	ldr	x8, [x22]
10078f810:     	add	x8, x8, #0x1
10078f814:     	str	x8, [x22]
10078f818:     	ldur	x0, [x29, #-0x70]
10078f81c:     	cbz	x0, 0x10078f83c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2750>
10078f820:     	ldr	x8, [x0]
10078f824:     	subs	x8, x8, #0x1
10078f828:     	str	x8, [x0]
10078f82c:     	b.ne	0x10078f83c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2750>
10078f830:     	ldr	x8, [x0, #0x8]
10078f834:     	ldr	x8, [x8, #0x30]
10078f838:     	blr	x8
10078f83c:     	stur	x21, [x29, #-0x70]
10078f840:     	sub	x1, x29, #0x80
10078f844:     	mov	x0, x20
10078f848:     	bl	0x10078ba78 <_PUBLISH_CURRENT_EXCEPTION>
10078f84c:     	ldr	x8, [x20, #0x140]
10078f850:     	ldr	x1, [x8, #0x8]
10078f854:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078f858:     	ldr	x2, [x8, #0xef0]
10078f85c:     	mov	x0, x20
10078f860:     	bl	0x10078bbb8 <_EXCEPTION_MATCH_BOOL>
10078f864:     	cbz	w0, 0x10078f890 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x27a4>
10078f868:     	cmn	w0, #0x1
10078f86c:     	b.ne	0x10078f8c4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x27d8>
10078f870:     	ldr	q0, [x20, #0x60]
10078f874:     	stur	q0, [x29, #-0xe0]
10078f878:     	ldr	x8, [x20, #0x70]
10078f87c:     	stur	x8, [x29, #-0xd0]
10078f880:     	stp	xzr, xzr, [x20, #0x68]
10078f884:     	str	xzr, [x20, #0x60]
10078f888:     	mov	w21, #0x5b              ; =91
10078f88c:     	b	0x10078fa94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29a8>
10078f890:     	sub	x1, x29, #0xe0
10078f894:     	mov	x0, x20
10078f898:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078f89c:     	tbz	w0, #0x0, 0x10078fb1c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2a30>
10078f8a0:     	mov	w21, #0x0               ; =0
10078f8a4:     	ldur	x8, [x29, #-0xd0]
10078f8a8:     	cbz	x8, 0x10078fa94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29a8>
10078f8ac:     	ldr	x9, [x8, #0x18]
10078f8b0:     	cmp	x9, x24
10078f8b4:     	b.ne	0x10078fa94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29a8>
10078f8b8:     	ldr	w8, [x8, #0x24]
10078f8bc:     	str	w8, [x24, #0x28]
10078f8c0:     	b	0x10078fa94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29a8>
10078f8c4:     	ldr	x9, [x20, #0x140]
10078f8c8:     	ldr	x8, [x9]
10078f8cc:     	add	x8, x8, #0x1
10078f8d0:     	str	x9, [sp, #0x90]
10078f8d4:     	str	x8, [x9]
10078f8d8:     	bl	0x10078fff4 <_module_var_accessor_backend$services$canvas_mcp_http$tool_result>
10078f8dc:     	str	x0, [sp, #0x88]
10078f8e0:     	cbz	x0, 0x10078fb2c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2a40>
10078f8e4:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
10078f8e8:     	add	x23, x23, #0xf00
10078f8ec:     	ldp	x26, x21, [x23]
10078f8f0:     	mov	w0, #0x2                ; =2
10078f8f4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10078f8f8:     	mov	x22, x0
10078f8fc:     	mov	x1, x26
10078f900:     	mov	x2, x21
10078f904:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f908:     	ldr	x23, [x23, #0x10]
10078f90c:     	ldr	x0, [sp, #0x90]
10078f910:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10078f914:     	cbz	x0, 0x10078f9f0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2904>
10078f918:     	mov	x26, x0
10078f91c:     	mov	x0, x22
10078f920:     	mov	x1, x23
10078f924:     	mov	x2, x26
10078f928:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10078f92c:     	ldr	x8, [x26]
10078f930:     	subs	x8, x8, #0x1
10078f934:     	str	x8, [x26]
10078f938:     	b.ne	0x10078f94c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2860>
10078f93c:     	ldr	x8, [x26, #0x8]
10078f940:     	ldr	x8, [x8, #0x30]
10078f944:     	mov	x0, x26
10078f948:     	blr	x8
10078f94c:     	mov	w8, #0x5c               ; =92
10078f950:     	str	w8, [x24, #0x28]
10078f954:     	stur	x22, [x29, #-0xa0]
10078f958:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078f95c:     	ldr	x8, [x8, #0x3a0]
10078f960:     	stur	x8, [x29, #-0x98]
10078f964:     	sub	x2, x29, #0xa0
10078f968:     	mov	x0, x20
10078f96c:     	ldr	x1, [sp, #0x88]
10078f970:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10078f974:     	mov	x23, x0
10078f978:     	ldr	x8, [x22]
10078f97c:     	subs	x8, x8, #0x1
10078f980:     	str	x8, [x22]
10078f984:     	b.ne	0x10078f998 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x28ac>
10078f988:     	ldr	x8, [x22, #0x8]
10078f98c:     	ldr	x8, [x8, #0x30]
10078f990:     	mov	x0, x22
10078f994:     	blr	x8
10078f998:     	cbz	x23, 0x10078fa2c <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2940>
10078f99c:     	ldr	x9, [sp, #0x90]
10078f9a0:     	ldr	x8, [x9]
10078f9a4:     	subs	x8, x8, #0x1
10078f9a8:     	str	x8, [x9]
10078f9ac:     	b.ne	0x10078f9c0 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x28d4>
10078f9b0:     	ldr	x0, [sp, #0x90]
10078f9b4:     	ldr	x8, [x0, #0x8]
10078f9b8:     	ldr	x8, [x8, #0x30]
10078f9bc:     	blr	x8
10078f9c0:     	ldr	x0, [x20, #0x140]
10078f9c4:     	ldr	x8, [sp, #0x98]
10078f9c8:     	str	x8, [x20, #0x140]
10078f9cc:     	cbz	x0, 0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f9d0:     	ldr	x8, [x0]
10078f9d4:     	subs	x8, x8, #0x1
10078f9d8:     	str	x8, [x0]
10078f9dc:     	b.ne	0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f9e0:     	ldr	x8, [x0, #0x8]
10078f9e4:     	ldr	x8, [x8, #0x30]
10078f9e8:     	blr	x8
10078f9ec:     	b	0x10078f024 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x1f38>
10078f9f0:     	ldr	q0, [x20, #0x60]
10078f9f4:     	stur	q0, [x29, #-0xe0]
10078f9f8:     	ldr	x8, [x20, #0x70]
10078f9fc:     	stur	x8, [x29, #-0xd0]
10078fa00:     	stp	xzr, xzr, [x20, #0x68]
10078fa04:     	str	xzr, [x20, #0x60]
10078fa08:     	ldr	x8, [x22]
10078fa0c:     	subs	x8, x8, #0x1
10078fa10:     	str	x8, [x22]
10078fa14:     	b.ne	0x10078fa44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2958>
10078fa18:     	ldr	x8, [x22, #0x8]
10078fa1c:     	ldr	x8, [x8, #0x30]
10078fa20:     	mov	x0, x22
10078fa24:     	blr	x8
10078fa28:     	b	0x10078fa44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2958>
10078fa2c:     	ldr	q0, [x20, #0x60]
10078fa30:     	stur	q0, [x29, #-0xe0]
10078fa34:     	ldr	x8, [x20, #0x70]
10078fa38:     	stur	x8, [x29, #-0xd0]
10078fa3c:     	stp	xzr, xzr, [x20, #0x68]
10078fa40:     	str	xzr, [x20, #0x60]
10078fa44:     	ldur	q0, [x29, #-0xe0]
10078fa48:     	stur	q0, [x29, #-0xa0]
10078fa4c:     	ldur	x8, [x29, #-0xd0]
10078fa50:     	stur	x8, [x29, #-0x90]
10078fa54:     	stp	xzr, xzr, [x29, #-0xd8]
10078fa58:     	stur	xzr, [x29, #-0xe0]
10078fa5c:     	ldr	x9, [sp, #0x90]
10078fa60:     	ldr	x8, [x9]
10078fa64:     	subs	x8, x8, #0x1
10078fa68:     	str	x8, [x9]
10078fa6c:     	b.ne	0x10078fa80 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2994>
10078fa70:     	ldr	x0, [sp, #0x90]
10078fa74:     	ldr	x8, [x0, #0x8]
10078fa78:     	ldr	x8, [x8, #0x30]
10078fa7c:     	blr	x8
10078fa80:     	ldur	q0, [x29, #-0xa0]
10078fa84:     	stur	q0, [x29, #-0xe0]
10078fa88:     	ldur	x8, [x29, #-0x90]
10078fa8c:     	stur	x8, [x29, #-0xd0]
10078fa90:     	mov	w21, #0x5c              ; =92
10078fa94:     	ldur	q0, [x29, #-0xe0]
10078fa98:     	stur	q0, [x29, #-0x100]
10078fa9c:     	ldur	x8, [x29, #-0xd0]
10078faa0:     	stur	x8, [x29, #-0xf0]
10078faa4:     	stp	xzr, xzr, [x29, #-0xd8]
10078faa8:     	stur	xzr, [x29, #-0xe0]
10078faac:     	ldr	x0, [x20, #0x140]
10078fab0:     	ldr	x8, [sp, #0x98]
10078fab4:     	str	x8, [x20, #0x140]
10078fab8:     	cbz	x0, 0x10078fad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29ec>
10078fabc:     	ldr	x8, [x0]
10078fac0:     	subs	x8, x8, #0x1
10078fac4:     	str	x8, [x0]
10078fac8:     	b.ne	0x10078fad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29ec>
10078facc:     	ldr	x8, [x0, #0x8]
10078fad0:     	ldr	x8, [x8, #0x30]
10078fad4:     	blr	x8
10078fad8:     	mov	x23, #0x0               ; =0
10078fadc:     	mov	x22, #0x0               ; =0
10078fae0:     	ldur	q0, [x29, #-0x100]
10078fae4:     	stur	q0, [x29, #-0xe0]
10078fae8:     	ldur	x8, [x29, #-0xf0]
10078faec:     	stur	x8, [x29, #-0xd0]
10078faf0:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
10078faf4:     	mov	x1, x21
10078faf8:     	b	0x10078dad8 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9ec>
10078fafc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078fb00:     	ldr	x2, [x8, #0xe78]
10078fb04:     	sub	x1, x29, #0xe0
10078fb08:     	mov	x0, x20
10078fb0c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078fb10:     	mov	x23, #0x0               ; =0
10078fb14:     	mov	w1, #0x50               ; =80
10078fb18:     	b	0x10078dad4 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x9e8>
10078fb1c:     	mov	w21, #0x59              ; =89
10078fb20:     	ldur	x8, [x29, #-0xd0]
10078fb24:     	cbnz	x8, 0x10078f8ac <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x27c0>
10078fb28:     	b	0x10078fa94 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x29a8>
10078fb2c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078fb30:     	ldr	x2, [x8, #0xef8]
10078fb34:     	sub	x1, x29, #0xe0
10078fb38:     	mov	x0, x20
10078fb3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078fb40:     	b	0x10078fa44 <_impl_backend$services$canvas_mcp_http$$$function__1_start_mcp_server$$$function__5_do_POST+0x2958>

