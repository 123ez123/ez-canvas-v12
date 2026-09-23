; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.resolved_media_files
; NOT original source code.

0000000100dccd68 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file>:
100dccd68:     	sub	sp, sp, #0x140
100dccd6c:     	stp	x28, x27, [sp, #0xe0]
100dccd70:     	stp	x26, x25, [sp, #0xf0]
100dccd74:     	stp	x24, x23, [sp, #0x100]
100dccd78:     	stp	x22, x21, [sp, #0x110]
100dccd7c:     	stp	x20, x19, [sp, #0x120]
100dccd80:     	stp	x29, x30, [sp, #0x130]
100dccd84:     	add	x29, sp, #0x130
100dccd88:     	mov	x21, x0
100dccd8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dccd90:     	ldr	x8, [x8, #0x10]
100dccd94:     	ldr	x8, [x8]
100dccd98:     	stur	x8, [x29, #-0x58]
100dccd9c:     	ldp	x20, x19, [x2]
100dccda0:     	stp	xzr, xzr, [sp, #0x80]
100dccda4:     	str	xzr, [sp, #0x90]
100dccda8:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dccdac:     	ldr	x22, [x26, #0xf18]
100dccdb0:     	cbz	x22, 0x100dccdf0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x88>
100dccdb4:     	ldr	x8, [x22]
100dccdb8:     	cmp	x8, #0x2
100dccdbc:     	b.lt	0x100dccdcc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x64>
100dccdc0:     	sub	x8, x8, #0x1
100dccdc4:     	str	x8, [x22]
100dccdc8:     	b	0x100dccdf0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x88>
100dccdcc:     	ldr	x9, [x22, #0x10]
100dccdd0:     	cbz	x9, 0x100dcce18 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xb0>
100dccdd4:     	subs	x8, x8, #0x1
100dccdd8:     	str	x8, [x22]
100dccddc:     	b.ne	0x100dccdf0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x88>
100dccde0:     	ldr	x8, [x22, #0x8]
100dccde4:     	ldr	x8, [x8, #0x30]
100dccde8:     	mov	x0, x22
100dccdec:     	blr	x8
100dccdf0:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dccdf4:     	add	x23, x23, #0xf10
100dccdf8:     	ldr	x1, [x23]
100dccdfc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dcce00:     	ldr	x2, [x8, #0xd80]
100dcce04:     	mov	x0, x21
100dcce08:     	mov	w3, #0x18               ; =24
100dcce0c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dcce10:     	mov	x22, x0
100dcce14:     	str	x0, [x23, #0x8]
100dcce18:     	ldr	x9, [x21, #0x38]
100dcce1c:     	add	x10, x22, #0x58
100dcce20:     	ldr	x8, [x9, #0x8]
100dcce24:     	str	x8, [x22, #0x88]
100dcce28:     	str	x10, [x9, #0x8]
100dcce2c:     	cbz	x8, 0x100dcce78 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x110>
100dcce30:     	ldrb	w9, [x8, #0x45]
100dcce34:     	cmp	w9, #0x1
100dcce38:     	b.eq	0x100dcce58 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf0>
100dcce3c:     	ldr	x9, [x8, #0x38]
100dcce40:     	ldr	x10, [x8, #0x20]
100dcce44:     	ldrsw	x11, [x10, #0xa8]
100dcce48:     	add	x10, x10, x11, lsl #1
100dcce4c:     	add	x10, x10, #0xb8
100dcce50:     	cmp	x9, x10
100dcce54:     	b.lo	0x100dcce78 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x110>
100dcce58:     	ldr	x9, [x22, #0x80]
100dcce5c:     	cbz	x9, 0x100dcce78 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x110>
100dcce60:     	ldr	x8, [x8, #0x28]
100dcce64:     	str	x8, [x9, #0x10]
100dcce68:     	cbz	x8, 0x100dcce78 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x110>
100dcce6c:     	ldr	x9, [x8]
100dcce70:     	add	x9, x9, #0x1
100dcce74:     	str	x9, [x8]
100dcce78:     	str	wzr, [x22, #0x40]
100dcce7c:     	ldr	x8, [x22]
100dcce80:     	add	x8, x8, #0x1
100dcce84:     	str	x8, [x22]
100dcce88:     	mov	x0, x21
100dcce8c:     	mov	x1, x20
100dcce90:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100dcce94:     	mov	x23, x0
100dcce98:     	cbz	x0, 0x100dccef4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x18c>
100dcce9c:     	mov	x0, x21
100dccea0:     	mov	x1, x19
100dccea4:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100dccea8:     	cbz	x0, 0x100dccf14 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1ac>
100dcceac:     	mov	x24, x0
100dcceb0:     	mov	x0, x23
100dcceb4:     	mov	x1, x24
100dcceb8:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100dccebc:     	mov	x25, x0
100dccec0:     	ldr	x8, [x23]
100dccec4:     	subs	x8, x8, #0x1
100dccec8:     	str	x8, [x23]
100dccecc:     	b.eq	0x100dccf58 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1f0>
100dcced0:     	ldr	x8, [x24]
100dcced4:     	subs	x8, x8, #0x1
100dcced8:     	str	x8, [x24]
100dccedc:     	b.eq	0x100dccf78 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x210>
100dccee0:     	cmp	w25, #0x1
100dccee4:     	b.eq	0x100dccf90 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x228>
100dccee8:     	cmn	w25, #0x1
100dcceec:     	b.ne	0x100dcd044 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x2dc>
100dccef0:     	mov	x23, #0x0               ; =0
100dccef4:     	ldr	q0, [x21, #0x60]
100dccef8:     	str	q0, [sp, #0x80]
100dccefc:     	ldr	x8, [x21, #0x70]
100dccf00:     	str	x8, [sp, #0x90]
100dccf04:     	stp	xzr, xzr, [x21, #0x68]
100dccf08:     	str	xzr, [x21, #0x60]
100dccf0c:     	mov	w1, #0x8                ; =8
100dccf10:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dccf14:     	ldr	q0, [x21, #0x60]
100dccf18:     	str	q0, [sp, #0x80]
100dccf1c:     	ldr	x8, [x21, #0x70]
100dccf20:     	str	x8, [sp, #0x90]
100dccf24:     	stp	xzr, xzr, [x21, #0x68]
100dccf28:     	str	xzr, [x21, #0x60]
100dccf2c:     	ldr	x8, [x23]
100dccf30:     	subs	x8, x8, #0x1
100dccf34:     	str	x8, [x23]
100dccf38:     	b.ne	0x100dccf4c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1e4>
100dccf3c:     	ldr	x8, [x23, #0x8]
100dccf40:     	ldr	x8, [x8, #0x30]
100dccf44:     	mov	x0, x23
100dccf48:     	blr	x8
100dccf4c:     	mov	x23, #0x0               ; =0
100dccf50:     	mov	w1, #0x8                ; =8
100dccf54:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dccf58:     	ldr	x8, [x23, #0x8]
100dccf5c:     	ldr	x8, [x8, #0x30]
100dccf60:     	mov	x0, x23
100dccf64:     	blr	x8
100dccf68:     	ldr	x8, [x24]
100dccf6c:     	subs	x8, x8, #0x1
100dccf70:     	str	x8, [x24]
100dccf74:     	b.ne	0x100dccee0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x178>
100dccf78:     	ldr	x8, [x24, #0x8]
100dccf7c:     	ldr	x8, [x8, #0x30]
100dccf80:     	mov	x0, x24
100dccf84:     	blr	x8
100dccf88:     	cmp	w25, #0x1
100dccf8c:     	b.ne	0x100dccee8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x180>
100dccf90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dccf94:     	ldr	x8, [x8, #0x388]
100dccf98:     	ldr	x9, [x8]
100dccf9c:     	add	x9, x9, #0x1
100dccfa0:     	str	x9, [x8]
100dccfa4:     	ldr	x8, [x21, #0x38]
100dccfa8:     	ldr	x9, [x8, #0x8]
100dccfac:     	ldp	x21, x9, [x9, #0x28]
100dccfb0:     	str	x9, [x8, #0x8]
100dccfb4:     	mov	w8, #-0x1               ; =-1
100dccfb8:     	str	w8, [x21, #0x40]
100dccfbc:     	ldr	x0, [x21, #0x10]
100dccfc0:     	cbz	x0, 0x100dccfe4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x27c>
100dccfc4:     	str	xzr, [x21, #0x10]
100dccfc8:     	ldr	x8, [x0]
100dccfcc:     	subs	x8, x8, #0x1
100dccfd0:     	str	x8, [x0]
100dccfd4:     	b.ne	0x100dccfe4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x27c>
100dccfd8:     	ldr	x8, [x0, #0x8]
100dccfdc:     	ldr	x8, [x8, #0x30]
100dccfe0:     	blr	x8
100dccfe4:     	ldr	x8, [x21]
100dccfe8:     	subs	x8, x8, #0x1
100dccfec:     	str	x8, [x21]
100dccff0:     	b.ne	0x100dcd004 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x29c>
100dccff4:     	ldr	x8, [x21, #0x8]
100dccff8:     	ldr	x8, [x8, #0x30]
100dccffc:     	mov	x0, x21
100dcd000:     	blr	x8
100dcd004:     	str	xzr, [x21, #0x88]
100dcd008:     	ldr	x8, [x20]
100dcd00c:     	subs	x8, x8, #0x1
100dcd010:     	str	x8, [x20]
100dcd014:     	b.ne	0x100dcd028 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x2c0>
100dcd018:     	ldr	x8, [x20, #0x8]
100dcd01c:     	ldr	x8, [x8, #0x30]
100dcd020:     	mov	x0, x20
100dcd024:     	blr	x8
100dcd028:     	ldr	x8, [x19]
100dcd02c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcd030:     	ldr	x0, [x0, #0x388]
100dcd034:     	subs	x8, x8, #0x1
100dcd038:     	str	x8, [x19]
100dcd03c:     	b.ne	0x100dcdce4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf7c>
100dcd040:     	b	0x100dcdccc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf64>
100dcd044:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100dcd048:     	mov	x1, x0
100dcd04c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd050:     	ldr	x2, [x8, #0xf30]
100dcd054:     	mov	x0, x21
100dcd058:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dcd05c:     	mov	x23, x0
100dcd060:     	cbz	x0, 0x100dcd1d0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x468>
100dcd064:     	mov	x0, x21
100dcd068:     	mov	x1, x19
100dcd06c:     	bl	0x10256caac <_OS_PATH_DIRNAME>
100dcd070:     	cbz	x0, 0x100dcd154 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x3ec>
100dcd074:     	mov	x24, x0
100dcd078:     	mov	w8, #0xa                ; =10
100dcd07c:     	str	w8, [x22, #0x28]
100dcd080:     	stur	x0, [x29, #-0x70]
100dcd084:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd088:     	add	x8, x8, #0xf38
100dcd08c:     	ldp	x9, x4, [x8]
100dcd090:     	sub	x2, x29, #0x70
100dcd094:     	add	x3, x9, #0x18
100dcd098:     	mov	x0, x21
100dcd09c:     	mov	x1, x23
100dcd0a0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100dcd0a4:     	mov	x25, x0
100dcd0a8:     	ldr	x8, [x23]
100dcd0ac:     	subs	x8, x8, #0x1
100dcd0b0:     	str	x8, [x23]
100dcd0b4:     	b.eq	0x100dcd198 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x430>
100dcd0b8:     	ldr	x8, [x24]
100dcd0bc:     	subs	x8, x8, #0x1
100dcd0c0:     	str	x8, [x24]
100dcd0c4:     	b.eq	0x100dcd1b8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x450>
100dcd0c8:     	cbz	x25, 0x100dcd1cc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x464>
100dcd0cc:     	ldr	x8, [x25]
100dcd0d0:     	subs	x8, x8, #0x1
100dcd0d4:     	str	x8, [x25]
100dcd0d8:     	b.ne	0x100dcd0ec <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x384>
100dcd0dc:     	ldr	x8, [x25, #0x8]
100dcd0e0:     	ldr	x8, [x8, #0x30]
100dcd0e4:     	mov	x0, x25
100dcd0e8:     	blr	x8
100dcd0ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dcd0f0:     	add	x8, x8, #0xf78
100dcd0f4:     	ldr	x1, [x8, #0x268]
100dcd0f8:     	mov	x0, x19
100dcd0fc:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100dcd100:     	mov	x23, x0
100dcd104:     	cbz	x0, 0x100dcd598 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x830>
100dcd108:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dcd10c:     	ldr	x0, [x8, #0xd88]
100dcd110:     	ldr	x24, [x0, #0x20]
100dcd114:     	ldrb	w8, [x24, #0xa]
100dcd118:     	cbz	w8, 0x100dcd260 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x4f8>
100dcd11c:     	ldr	w8, [x24, #0xc]
100dcd120:     	cbnz	w8, 0x100dcd138 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x3d0>
100dcd124:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dcd128:     	ldr	w8, [x9, #0x134]
100dcd12c:     	add	w10, w8, #0x1
100dcd130:     	str	w10, [x9, #0x134]
100dcd134:     	str	w8, [x24, #0xc]
100dcd138:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dcd13c:     	ldr	w10, [x9, #0x130]
100dcd140:     	cmp	w8, w10
100dcd144:     	b.ne	0x100dcd1f0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x488>
100dcd148:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd14c:     	ldr	x0, [x8, #0xf20]
100dcd150:     	b	0x100dcd210 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x4a8>
100dcd154:     	ldr	q0, [x21, #0x60]
100dcd158:     	str	q0, [sp, #0x80]
100dcd15c:     	ldr	x8, [x21, #0x70]
100dcd160:     	str	x8, [sp, #0x90]
100dcd164:     	stp	xzr, xzr, [x21, #0x68]
100dcd168:     	str	xzr, [x21, #0x60]
100dcd16c:     	ldr	x8, [x23]
100dcd170:     	subs	x8, x8, #0x1
100dcd174:     	str	x8, [x23]
100dcd178:     	b.ne	0x100dcd18c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x424>
100dcd17c:     	ldr	x8, [x23, #0x8]
100dcd180:     	ldr	x8, [x8, #0x30]
100dcd184:     	mov	x0, x23
100dcd188:     	blr	x8
100dcd18c:     	mov	x23, #0x0               ; =0
100dcd190:     	mov	w1, #0xa                ; =10
100dcd194:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcd198:     	ldr	x8, [x23, #0x8]
100dcd19c:     	ldr	x8, [x8, #0x30]
100dcd1a0:     	mov	x0, x23
100dcd1a4:     	blr	x8
100dcd1a8:     	ldr	x8, [x24]
100dcd1ac:     	subs	x8, x8, #0x1
100dcd1b0:     	str	x8, [x24]
100dcd1b4:     	b.ne	0x100dcd0c8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x360>
100dcd1b8:     	ldr	x8, [x24, #0x8]
100dcd1bc:     	ldr	x8, [x8, #0x30]
100dcd1c0:     	mov	x0, x24
100dcd1c4:     	blr	x8
100dcd1c8:     	cbnz	x25, 0x100dcd0cc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x364>
100dcd1cc:     	mov	x23, #0x0               ; =0
100dcd1d0:     	ldr	q0, [x21, #0x60]
100dcd1d4:     	str	q0, [sp, #0x80]
100dcd1d8:     	ldr	x8, [x21, #0x70]
100dcd1dc:     	str	x8, [sp, #0x90]
100dcd1e0:     	stp	xzr, xzr, [x21, #0x68]
100dcd1e4:     	str	xzr, [x21, #0x60]
100dcd1e8:     	mov	w1, #0xa                ; =10
100dcd1ec:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcd1f0:     	str	w8, [x9, #0x130]
100dcd1f4:     	adrp	x25, 0x102620000 <_mod_consts+0x1008>
100dcd1f8:     	add	x25, x25, #0xf20
100dcd1fc:     	ldr	x1, [x25, #0x28]
100dcd200:     	ldr	x2, [x1, #0x18]
100dcd204:     	mov	x0, x24
100dcd208:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dcd20c:     	str	x0, [x25]
100dcd210:     	tbnz	x0, #0x3f, 0x100dcd274 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x50c>
100dcd214:     	ldrb	w8, [x24, #0x9]
100dcd218:     	mov	w9, #0x1                ; =1
100dcd21c:     	lsl	x8, x9, x8
100dcd220:     	add	x8, x24, x8
100dcd224:     	add	x25, x8, #0x20
100dcd228:     	add	x8, x25, x0, lsl #4
100dcd22c:     	ldr	x1, [x8, #0x8]
100dcd230:     	cbnz	x1, 0x100dcd2d8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x570>
100dcd234:     	adrp	x27, 0x102620000 <_mod_consts+0x1008>
100dcd238:     	add	x27, x27, #0xf20
100dcd23c:     	ldr	x1, [x27, #0x28]
100dcd240:     	ldr	x2, [x1, #0x18]
100dcd244:     	mov	x0, x24
100dcd248:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dcd24c:     	str	x0, [x27]
100dcd250:     	tbnz	x0, #0x3f, 0x100dcd274 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x50c>
100dcd254:     	add	x8, x25, x0, lsl #4
100dcd258:     	ldr	x1, [x8, #0x8]
100dcd25c:     	b	0x100dcd270 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x508>
100dcd260:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd264:     	ldr	x1, [x8, #0xf48]
100dcd268:     	bl	0x100dccb1c <_GET_STRING_DICT_VALUE>
100dcd26c:     	mov	x1, x0
100dcd270:     	cbnz	x1, 0x100dcd2d8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x570>
100dcd274:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dcd278:     	add	x8, x8, #0x390
100dcd27c:     	ldr	x24, [x8]
100dcd280:     	adrp	x27, 0x102620000 <_mod_consts+0x1008>
100dcd284:     	ldr	x25, [x27, #0xf48]
100dcd288:     	ldr	x2, [x25, #0x18]
100dcd28c:     	cmn	x2, #0x1
100dcd290:     	b.ne	0x100dcd2ac <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x544>
100dcd294:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcd298:     	ldr	x8, [x8, #0x2c0]
100dcd29c:     	ldr	x8, [x8, #0x78]
100dcd2a0:     	mov	x0, x25
100dcd2a4:     	blr	x8
100dcd2a8:     	mov	x2, x0
100dcd2ac:     	ldr	x8, [x24, #0x20]
100dcd2b0:     	ldrb	w8, [x8, #0xa]
100dcd2b4:     	cbz	w8, 0x100dcda8c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd24>
100dcd2b8:     	sub	x3, x29, #0x70
100dcd2bc:     	mov	x0, x24
100dcd2c0:     	mov	x1, x25
100dcd2c4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100dcd2c8:     	ldur	x8, [x29, #-0x70]
100dcd2cc:     	cbz	x8, 0x100dcdaa4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd3c>
100dcd2d0:     	ldr	x1, [x8]
100dcd2d4:     	cbz	x1, 0x100dcdaa4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd3c>
100dcd2d8:     	mov	w8, #0xb                ; =11
100dcd2dc:     	str	w8, [x22, #0x28]
100dcd2e0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd2e4:     	add	x8, x8, #0xf50
100dcd2e8:     	ldp	x2, x8, [x8]
100dcd2ec:     	ldr	x3, [x8, #0x18]
100dcd2f0:     	mov	x0, x21
100dcd2f4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100dcd2f8:     	cbz	x0, 0x100dcd544 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x7dc>
100dcd2fc:     	mov	x25, x0
100dcd300:     	mov	x0, x23
100dcd304:     	mov	x1, x25
100dcd308:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100dcd30c:     	mov	x24, x0
100dcd310:     	ldr	x8, [x23]
100dcd314:     	subs	x8, x8, #0x1
100dcd318:     	str	x8, [x23]
100dcd31c:     	b.eq	0x100dcd560 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x7f8>
100dcd320:     	ldr	x8, [x25]
100dcd324:     	subs	x8, x8, #0x1
100dcd328:     	str	x8, [x25]
100dcd32c:     	b.eq	0x100dcd580 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x818>
100dcd330:     	cbz	x24, 0x100dcd594 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x82c>
100dcd334:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd338:     	ldr	x1, [x8, #0xf60]
100dcd33c:     	mov	x0, x24
100dcd340:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100dcd344:     	mov	x23, x0
100dcd348:     	ldr	x8, [x24]
100dcd34c:     	subs	x8, x8, #0x1
100dcd350:     	str	x8, [x24]
100dcd354:     	b.ne	0x100dcd368 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x600>
100dcd358:     	ldr	x8, [x24, #0x8]
100dcd35c:     	ldr	x8, [x8, #0x30]
100dcd360:     	mov	x0, x24
100dcd364:     	blr	x8
100dcd368:     	cbz	x23, 0x100dcd598 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x830>
100dcd36c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100dcd370:     	mov	x1, x0
100dcd374:     	mov	w8, #0xe                ; =14
100dcd378:     	str	w8, [x22, #0x28]
100dcd37c:     	stp	x20, x23, [x29, #-0x70]
100dcd380:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd384:     	ldr	x2, [x8, #0xf68]
100dcd388:     	sub	x3, x29, #0x70
100dcd38c:     	mov	x0, x21
100dcd390:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100dcd394:     	cbz	x0, 0x100dcd5d4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x86c>
100dcd398:     	ldr	x8, [x0]
100dcd39c:     	subs	x8, x8, #0x1
100dcd3a0:     	str	x8, [x0]
100dcd3a4:     	b.ne	0x100dcd3b4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x64c>
100dcd3a8:     	ldr	x8, [x0, #0x8]
100dcd3ac:     	ldr	x8, [x8, #0x30]
100dcd3b0:     	blr	x8
100dcd3b4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100dcd3b8:     	mov	x1, x0
100dcd3bc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd3c0:     	ldr	x2, [x8, #0xf80]
100dcd3c4:     	mov	x0, x21
100dcd3c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dcd3cc:     	cbz	x0, 0x100dcd5b4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x84c>
100dcd3d0:     	mov	x24, x0
100dcd3d4:     	mov	w8, #0x13               ; =19
100dcd3d8:     	str	w8, [x22, #0x28]
100dcd3dc:     	stp	x23, x19, [x29, #-0x90]
100dcd3e0:     	sub	x2, x29, #0x90
100dcd3e4:     	mov	x0, x21
100dcd3e8:     	mov	x1, x24
100dcd3ec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dcd3f0:     	ldr	x8, [x24]
100dcd3f4:     	subs	x8, x8, #0x1
100dcd3f8:     	str	x8, [x24]
100dcd3fc:     	b.ne	0x100dcd418 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x6b0>
100dcd400:     	ldr	x8, [x24, #0x8]
100dcd404:     	ldr	x8, [x8, #0x30]
100dcd408:     	mov	x25, x0
100dcd40c:     	mov	x0, x24
100dcd410:     	blr	x8
100dcd414:     	mov	x0, x25
100dcd418:     	cbz	x0, 0x100dcd5b4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x84c>
100dcd41c:     	ldr	x8, [x0]
100dcd420:     	subs	x8, x8, #0x1
100dcd424:     	str	x8, [x0]
100dcd428:     	b.ne	0x100dcd438 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x6d0>
100dcd42c:     	ldr	x8, [x0, #0x8]
100dcd430:     	ldr	x8, [x8, #0x30]
100dcd434:     	blr	x8
100dcd438:     	mov	x0, x21
100dcd43c:     	mov	x1, x23
100dcd440:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100dcd444:     	cbz	x0, 0x100dcd728 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9c0>
100dcd448:     	mov	x24, x0
100dcd44c:     	bl	0x100dce134 <_CHECK_IF_TRUE>
100dcd450:     	cmn	w0, #0x1
100dcd454:     	b.eq	0x100dcda2c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xcc4>
100dcd458:     	ldr	x8, [x24]
100dcd45c:     	subs	x8, x8, #0x1
100dcd460:     	str	x8, [x24]
100dcd464:     	b.ne	0x100dcd480 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x718>
100dcd468:     	ldr	x8, [x24, #0x8]
100dcd46c:     	ldr	x8, [x8, #0x30]
100dcd470:     	mov	x25, x0
100dcd474:     	mov	x0, x24
100dcd478:     	blr	x8
100dcd47c:     	mov	x0, x25
100dcd480:     	cbz	w0, 0x100dcd504 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x79c>
100dcd484:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100dcd488:     	mov	x1, x0
100dcd48c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd490:     	ldr	x2, [x8, #0xf88]
100dcd494:     	mov	x0, x21
100dcd498:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dcd49c:     	cbz	x0, 0x100dcda6c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd04>
100dcd4a0:     	mov	x24, x0
100dcd4a4:     	mov	w8, #0x16               ; =22
100dcd4a8:     	str	w8, [x22, #0x28]
100dcd4ac:     	mov	x0, x21
100dcd4b0:     	mov	x1, x24
100dcd4b4:     	mov	x2, x23
100dcd4b8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dcd4bc:     	ldr	x8, [x24]
100dcd4c0:     	subs	x8, x8, #0x1
100dcd4c4:     	str	x8, [x24]
100dcd4c8:     	b.ne	0x100dcd4e4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x77c>
100dcd4cc:     	ldr	x8, [x24, #0x8]
100dcd4d0:     	ldr	x8, [x8, #0x30]
100dcd4d4:     	mov	x25, x0
100dcd4d8:     	mov	x0, x24
100dcd4dc:     	blr	x8
100dcd4e0:     	mov	x0, x25
100dcd4e4:     	cbz	x0, 0x100dcda6c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd04>
100dcd4e8:     	ldr	x8, [x0]
100dcd4ec:     	subs	x8, x8, #0x1
100dcd4f0:     	str	x8, [x0]
100dcd4f4:     	b.ne	0x100dcd504 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x79c>
100dcd4f8:     	ldr	x8, [x0, #0x8]
100dcd4fc:     	ldr	x8, [x8, #0x30]
100dcd500:     	blr	x8
100dcd504:     	ldr	x0, [x21, #0x38]
100dcd508:     	bl	0x100dcccd0 <_popFrameStack>
100dcd50c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcd510:     	ldr	x8, [x8, #0x388]
100dcd514:     	ldr	x9, [x8]
100dcd518:     	add	x9, x9, #0x1
100dcd51c:     	str	x9, [x8]
100dcd520:     	ldr	x8, [x23]
100dcd524:     	subs	x8, x8, #0x1
100dcd528:     	str	x8, [x23]
100dcd52c:     	b.ne	0x100dcd008 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x2a0>
100dcd530:     	ldr	x8, [x23, #0x8]
100dcd534:     	ldr	x8, [x8, #0x30]
100dcd538:     	mov	x0, x23
100dcd53c:     	blr	x8
100dcd540:     	b	0x100dcd008 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x2a0>
100dcd544:     	ldr	q0, [x21, #0x60]
100dcd548:     	str	q0, [sp, #0x80]
100dcd54c:     	ldr	x8, [x21, #0x70]
100dcd550:     	str	x8, [sp, #0x90]
100dcd554:     	stp	xzr, xzr, [x21, #0x68]
100dcd558:     	str	xzr, [x21, #0x60]
100dcd55c:     	b	0x100dcdab4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd4c>
100dcd560:     	ldr	x8, [x23, #0x8]
100dcd564:     	ldr	x8, [x8, #0x30]
100dcd568:     	mov	x0, x23
100dcd56c:     	blr	x8
100dcd570:     	ldr	x8, [x25]
100dcd574:     	subs	x8, x8, #0x1
100dcd578:     	str	x8, [x25]
100dcd57c:     	b.ne	0x100dcd330 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x5c8>
100dcd580:     	ldr	x8, [x25, #0x8]
100dcd584:     	ldr	x8, [x8, #0x30]
100dcd588:     	mov	x0, x25
100dcd58c:     	blr	x8
100dcd590:     	cbnz	x24, 0x100dcd334 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x5cc>
100dcd594:     	mov	x23, #0x0               ; =0
100dcd598:     	ldr	q0, [x21, #0x60]
100dcd59c:     	str	q0, [sp, #0x80]
100dcd5a0:     	ldr	x8, [x21, #0x70]
100dcd5a4:     	str	x8, [sp, #0x90]
100dcd5a8:     	stp	xzr, xzr, [x21, #0x68]
100dcd5ac:     	str	xzr, [x21, #0x60]
100dcd5b0:     	b	0x100dcdad8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd70>
100dcd5b4:     	ldr	q0, [x21, #0x60]
100dcd5b8:     	str	q0, [sp, #0x80]
100dcd5bc:     	ldr	x8, [x21, #0x70]
100dcd5c0:     	str	x8, [sp, #0x90]
100dcd5c4:     	stp	xzr, xzr, [x21, #0x68]
100dcd5c8:     	str	xzr, [x21, #0x60]
100dcd5cc:     	mov	w1, #0x13               ; =19
100dcd5d0:     	b	0x100dcd7bc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xa54>
100dcd5d4:     	mov	x25, x21
100dcd5d8:     	ldr	q0, [x25, #0x60]!
100dcd5dc:     	str	q0, [sp, #0x80]
100dcd5e0:     	ldr	x8, [x25, #0x10]
100dcd5e4:     	stp	xzr, xzr, [x25]
100dcd5e8:     	str	xzr, [x25, #0x10]
100dcd5ec:     	stur	x8, [x29, #-0x60]
100dcd5f0:     	ldr	q0, [sp, #0x80]
100dcd5f4:     	stur	q0, [x29, #-0x70]
100dcd5f8:     	stp	xzr, xzr, [sp, #0x88]
100dcd5fc:     	str	xzr, [sp, #0x80]
100dcd600:     	ldr	x24, [x25, #0xe0]
100dcd604:     	cbz	x24, 0x100dcd614 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x8ac>
100dcd608:     	ldr	x8, [x24]
100dcd60c:     	add	x8, x8, #0x1
100dcd610:     	str	x8, [x24]
100dcd614:     	ldur	x27, [x29, #-0x60]
100dcd618:     	mov	x0, x22
100dcd61c:     	mov	w1, #0xe                ; =14
100dcd620:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dcd624:     	cbz	x27, 0x100dcd638 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x8d0>
100dcd628:     	str	x27, [x0, #0x10]
100dcd62c:     	ldr	x8, [x27]
100dcd630:     	add	x8, x8, #0x1
100dcd634:     	str	x8, [x27]
100dcd638:     	ldur	x8, [x29, #-0x60]
100dcd63c:     	cbz	x8, 0x100dcd668 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x900>
100dcd640:     	ldr	x9, [x8]
100dcd644:     	subs	x9, x9, #0x1
100dcd648:     	str	x9, [x8]
100dcd64c:     	b.ne	0x100dcd668 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x900>
100dcd650:     	ldr	x9, [x8, #0x8]
100dcd654:     	ldr	x9, [x9, #0x30]
100dcd658:     	mov	x27, x0
100dcd65c:     	mov	x0, x8
100dcd660:     	blr	x9
100dcd664:     	mov	x0, x27
100dcd668:     	stur	x0, [x29, #-0x60]
100dcd66c:     	sub	x1, x29, #0x70
100dcd670:     	mov	x0, x21
100dcd674:     	bl	0x100dcddac <_PUBLISH_CURRENT_EXCEPTION>
100dcd678:     	ldr	x8, [x21, #0x140]
100dcd67c:     	ldr	x1, [x8, #0x8]
100dcd680:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcd684:     	ldr	x8, [x8, #0x160]
100dcd688:     	ldr	x2, [x8]
100dcd68c:     	mov	x0, x21
100dcd690:     	bl	0x100dcdeec <_EXCEPTION_MATCH_BOOL>
100dcd694:     	cbz	w0, 0x100dcd6f4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x98c>
100dcd698:     	bl	0x100dce010 <_module_var_accessor_backend$services$resolved_media_files$shutil>
100dcd69c:     	cbz	x0, 0x100dcdd74 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x100c>
100dcd6a0:     	mov	x1, x0
100dcd6a4:     	mov	w8, #0x12               ; =18
100dcd6a8:     	str	w8, [x22, #0x28]
100dcd6ac:     	stp	x20, x23, [x29, #-0x90]
100dcd6b0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd6b4:     	ldr	x2, [x8, #0xf78]
100dcd6b8:     	sub	x3, x29, #0x90
100dcd6bc:     	mov	x0, x21
100dcd6c0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100dcd6c4:     	cbz	x0, 0x100dcd748 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9e0>
100dcd6c8:     	ldr	x8, [x0]
100dcd6cc:     	subs	x8, x8, #0x1
100dcd6d0:     	str	x8, [x0]
100dcd6d4:     	b.ne	0x100dcd6e4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x97c>
100dcd6d8:     	ldr	x8, [x0, #0x8]
100dcd6dc:     	ldr	x8, [x8, #0x30]
100dcd6e0:     	blr	x8
100dcd6e4:     	ldr	x0, [x21, #0x140]
100dcd6e8:     	str	x24, [x21, #0x140]
100dcd6ec:     	cbnz	x0, 0x100dcd398 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x630>
100dcd6f0:     	b	0x100dcd3b4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x64c>
100dcd6f4:     	add	x1, sp, #0x80
100dcd6f8:     	mov	x0, x21
100dcd6fc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dcd700:     	tbz	w0, #0x0, 0x100dcdd9c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1034>
100dcd704:     	mov	w1, #0x0                ; =0
100dcd708:     	ldr	x8, [sp, #0x90]
100dcd70c:     	cbz	x8, 0x100dcd764 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9fc>
100dcd710:     	ldr	x9, [x8, #0x18]
100dcd714:     	cmp	x9, x22
100dcd718:     	b.ne	0x100dcd764 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9fc>
100dcd71c:     	ldr	w8, [x8, #0x24]
100dcd720:     	str	w8, [x22, #0x28]
100dcd724:     	b	0x100dcd764 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9fc>
100dcd728:     	ldr	q0, [x21, #0x60]
100dcd72c:     	str	q0, [sp, #0x80]
100dcd730:     	ldr	x8, [x21, #0x70]
100dcd734:     	str	x8, [sp, #0x90]
100dcd738:     	stp	xzr, xzr, [x21, #0x68]
100dcd73c:     	str	xzr, [x21, #0x60]
100dcd740:     	mov	w1, #0x15               ; =21
100dcd744:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcd748:     	ldr	q0, [x21, #0x60]
100dcd74c:     	str	q0, [sp, #0x80]
100dcd750:     	ldr	x8, [x21, #0x70]
100dcd754:     	str	x8, [sp, #0x90]
100dcd758:     	stp	xzr, xzr, [x25, #0x8]
100dcd75c:     	str	xzr, [x25]
100dcd760:     	mov	w1, #0x12               ; =18
100dcd764:     	ldr	q0, [sp, #0x80]
100dcd768:     	stur	q0, [x29, #-0x90]
100dcd76c:     	ldr	x8, [sp, #0x90]
100dcd770:     	stur	x8, [x29, #-0x80]
100dcd774:     	stp	xzr, xzr, [sp, #0x88]
100dcd778:     	str	xzr, [sp, #0x80]
100dcd77c:     	ldr	x0, [x21, #0x140]
100dcd780:     	str	x24, [x21, #0x140]
100dcd784:     	cbz	x0, 0x100dcd7ac <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xa44>
100dcd788:     	ldr	x8, [x0]
100dcd78c:     	subs	x8, x8, #0x1
100dcd790:     	str	x8, [x0]
100dcd794:     	b.ne	0x100dcd7ac <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xa44>
100dcd798:     	ldr	x8, [x0, #0x8]
100dcd79c:     	ldr	x8, [x8, #0x30]
100dcd7a0:     	mov	x24, x1
100dcd7a4:     	blr	x8
100dcd7a8:     	mov	x1, x24
100dcd7ac:     	ldur	q0, [x29, #-0x90]
100dcd7b0:     	str	q0, [sp, #0x80]
100dcd7b4:     	ldur	x8, [x29, #-0x80]
100dcd7b8:     	str	x8, [sp, #0x90]
100dcd7bc:     	ldr	q0, [sp, #0x80]
100dcd7c0:     	str	q0, [sp, #0x60]
100dcd7c4:     	ldr	x8, [sp, #0x90]
100dcd7c8:     	str	x8, [sp, #0x70]
100dcd7cc:     	stp	xzr, xzr, [sp, #0x88]
100dcd7d0:     	str	xzr, [sp, #0x80]
100dcd7d4:     	ldr	x25, [x21, #0x140]
100dcd7d8:     	cbz	x25, 0x100dcd7e8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xa80>
100dcd7dc:     	ldr	x8, [x25]
100dcd7e0:     	add	x8, x8, #0x1
100dcd7e4:     	str	x8, [x25]
100dcd7e8:     	ldr	x24, [sp, #0x70]
100dcd7ec:     	cbz	x24, 0x100dcd810 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xaa8>
100dcd7f0:     	cbz	w1, 0x100dcd84c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xae4>
100dcd7f4:     	mov	x0, x22
100dcd7f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dcd7fc:     	str	x24, [x0, #0x10]
100dcd800:     	ldr	x8, [x24]
100dcd804:     	add	x8, x8, #0x1
100dcd808:     	str	x8, [x24]
100dcd80c:     	b	0x100dcd818 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xab0>
100dcd810:     	mov	x0, x22
100dcd814:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dcd818:     	ldr	x8, [sp, #0x70]
100dcd81c:     	cbz	x8, 0x100dcd848 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xae0>
100dcd820:     	ldr	x9, [x8]
100dcd824:     	subs	x9, x9, #0x1
100dcd828:     	str	x9, [x8]
100dcd82c:     	b.ne	0x100dcd848 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xae0>
100dcd830:     	ldr	x9, [x8, #0x8]
100dcd834:     	ldr	x9, [x9, #0x30]
100dcd838:     	mov	x24, x0
100dcd83c:     	mov	x0, x8
100dcd840:     	blr	x9
100dcd844:     	mov	x0, x24
100dcd848:     	str	x0, [sp, #0x70]
100dcd84c:     	add	x1, sp, #0x60
100dcd850:     	mov	x0, x21
100dcd854:     	bl	0x100dcddac <_PUBLISH_CURRENT_EXCEPTION>
100dcd858:     	mov	x0, x21
100dcd85c:     	mov	x1, x23
100dcd860:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100dcd864:     	cbz	x0, 0x100dcd958 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xbf0>
100dcd868:     	mov	x24, x0
100dcd86c:     	bl	0x100dce134 <_CHECK_IF_TRUE>
100dcd870:     	cmn	w0, #0x1
100dcd874:     	b.eq	0x100dcd974 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc0c>
100dcd878:     	ldr	x8, [x24]
100dcd87c:     	subs	x8, x8, #0x1
100dcd880:     	str	x8, [x24]
100dcd884:     	b.ne	0x100dcd8a0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xb38>
100dcd888:     	ldr	x8, [x24, #0x8]
100dcd88c:     	ldr	x8, [x8, #0x30]
100dcd890:     	mov	x27, x0
100dcd894:     	mov	x0, x24
100dcd898:     	blr	x8
100dcd89c:     	mov	x0, x27
100dcd8a0:     	cbz	w0, 0x100dcd924 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xbbc>
100dcd8a4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100dcd8a8:     	mov	x1, x0
100dcd8ac:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcd8b0:     	ldr	x2, [x8, #0xf88]
100dcd8b4:     	mov	x0, x21
100dcd8b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dcd8bc:     	cbz	x0, 0x100dcda0c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xca4>
100dcd8c0:     	mov	x24, x0
100dcd8c4:     	mov	w8, #0x16               ; =22
100dcd8c8:     	str	w8, [x22, #0x28]
100dcd8cc:     	mov	x0, x21
100dcd8d0:     	mov	x1, x24
100dcd8d4:     	mov	x2, x23
100dcd8d8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dcd8dc:     	ldr	x8, [x24]
100dcd8e0:     	subs	x8, x8, #0x1
100dcd8e4:     	str	x8, [x24]
100dcd8e8:     	b.ne	0x100dcd904 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xb9c>
100dcd8ec:     	ldr	x8, [x24, #0x8]
100dcd8f0:     	ldr	x8, [x8, #0x30]
100dcd8f4:     	mov	x27, x0
100dcd8f8:     	mov	x0, x24
100dcd8fc:     	blr	x8
100dcd900:     	mov	x0, x27
100dcd904:     	cbz	x0, 0x100dcda0c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xca4>
100dcd908:     	ldr	x8, [x0]
100dcd90c:     	subs	x8, x8, #0x1
100dcd910:     	str	x8, [x0]
100dcd914:     	b.ne	0x100dcd924 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xbbc>
100dcd918:     	ldr	x8, [x0, #0x8]
100dcd91c:     	ldr	x8, [x8, #0x30]
100dcd920:     	blr	x8
100dcd924:     	add	x1, sp, #0x80
100dcd928:     	mov	x0, x21
100dcd92c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dcd930:     	tbz	w0, #0x0, 0x100dcdd8c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1024>
100dcd934:     	mov	w1, #0x0                ; =0
100dcd938:     	ldr	x8, [sp, #0x90]
100dcd93c:     	cbz	x8, 0x100dcd9b0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc48>
100dcd940:     	ldr	x9, [x8, #0x18]
100dcd944:     	cmp	x9, x22
100dcd948:     	b.ne	0x100dcd9b0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc48>
100dcd94c:     	ldr	w8, [x8, #0x24]
100dcd950:     	str	w8, [x22, #0x28]
100dcd954:     	b	0x100dcd9b0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc48>
100dcd958:     	ldr	q0, [x21, #0x60]
100dcd95c:     	str	q0, [sp, #0x80]
100dcd960:     	ldr	x8, [x21, #0x70]
100dcd964:     	str	x8, [sp, #0x90]
100dcd968:     	stp	xzr, xzr, [x21, #0x68]
100dcd96c:     	str	xzr, [x21, #0x60]
100dcd970:     	b	0x100dcd9ac <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc44>
100dcd974:     	ldr	q0, [x21, #0x60]
100dcd978:     	str	q0, [sp, #0x80]
100dcd97c:     	ldr	x8, [x21, #0x70]
100dcd980:     	str	x8, [sp, #0x90]
100dcd984:     	stp	xzr, xzr, [x21, #0x68]
100dcd988:     	str	xzr, [x21, #0x60]
100dcd98c:     	ldr	x8, [x24]
100dcd990:     	subs	x8, x8, #0x1
100dcd994:     	str	x8, [x24]
100dcd998:     	b.ne	0x100dcd9ac <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc44>
100dcd99c:     	ldr	x8, [x24, #0x8]
100dcd9a0:     	ldr	x8, [x8, #0x30]
100dcd9a4:     	mov	x0, x24
100dcd9a8:     	blr	x8
100dcd9ac:     	mov	w1, #0x15               ; =21
100dcd9b0:     	ldr	q0, [sp, #0x80]
100dcd9b4:     	str	q0, [sp, #0x40]
100dcd9b8:     	ldr	x8, [sp, #0x90]
100dcd9bc:     	str	x8, [sp, #0x50]
100dcd9c0:     	stp	xzr, xzr, [sp, #0x88]
100dcd9c4:     	str	xzr, [sp, #0x80]
100dcd9c8:     	ldr	x0, [x21, #0x140]
100dcd9cc:     	str	x25, [x21, #0x140]
100dcd9d0:     	cbz	x0, 0x100dcd9f8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc90>
100dcd9d4:     	ldr	x8, [x0]
100dcd9d8:     	subs	x8, x8, #0x1
100dcd9dc:     	str	x8, [x0]
100dcd9e0:     	b.ne	0x100dcd9f8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc90>
100dcd9e4:     	ldr	x8, [x0, #0x8]
100dcd9e8:     	ldr	x8, [x8, #0x30]
100dcd9ec:     	mov	x24, x1
100dcd9f0:     	blr	x8
100dcd9f4:     	mov	x1, x24
100dcd9f8:     	ldr	q0, [sp, #0x40]
100dcd9fc:     	str	q0, [sp, #0x80]
100dcda00:     	ldr	x8, [sp, #0x50]
100dcda04:     	str	x8, [sp, #0x90]
100dcda08:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcda0c:     	ldr	q0, [x21, #0x60]
100dcda10:     	str	q0, [sp, #0x80]
100dcda14:     	ldr	x8, [x21, #0x70]
100dcda18:     	str	x8, [sp, #0x90]
100dcda1c:     	stp	xzr, xzr, [x21, #0x68]
100dcda20:     	str	xzr, [x21, #0x60]
100dcda24:     	mov	w1, #0x16               ; =22
100dcda28:     	b	0x100dcd9b0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc48>
100dcda2c:     	ldr	q0, [x21, #0x60]
100dcda30:     	str	q0, [sp, #0x80]
100dcda34:     	ldr	x8, [x21, #0x70]
100dcda38:     	str	x8, [sp, #0x90]
100dcda3c:     	stp	xzr, xzr, [x21, #0x68]
100dcda40:     	str	xzr, [x21, #0x60]
100dcda44:     	ldr	x8, [x24]
100dcda48:     	subs	x8, x8, #0x1
100dcda4c:     	str	x8, [x24]
100dcda50:     	b.ne	0x100dcda64 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xcfc>
100dcda54:     	ldr	x8, [x24, #0x8]
100dcda58:     	ldr	x8, [x8, #0x30]
100dcda5c:     	mov	x0, x24
100dcda60:     	blr	x8
100dcda64:     	mov	w1, #0x15               ; =21
100dcda68:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcda6c:     	ldr	q0, [x21, #0x60]
100dcda70:     	str	q0, [sp, #0x80]
100dcda74:     	ldr	x8, [x21, #0x70]
100dcda78:     	str	x8, [sp, #0x90]
100dcda7c:     	stp	xzr, xzr, [x21, #0x68]
100dcda80:     	str	xzr, [x21, #0x60]
100dcda84:     	mov	w1, #0x16               ; =22
100dcda88:     	b	0x100dcdadc <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd74>
100dcda8c:     	sub	x3, x29, #0x70
100dcda90:     	mov	x0, x24
100dcda94:     	mov	x1, x25
100dcda98:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100dcda9c:     	ldur	x8, [x29, #-0x70]
100dcdaa0:     	cbnz	x8, 0x100dcd2d0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x568>
100dcdaa4:     	ldr	x2, [x27, #0xf48]
100dcdaa8:     	add	x1, sp, #0x80
100dcdaac:     	mov	x0, x21
100dcdab0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcdab4:     	ldr	x8, [x23]
100dcdab8:     	subs	x8, x8, #0x1
100dcdabc:     	str	x8, [x23]
100dcdac0:     	b.ne	0x100dcdad4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xd6c>
100dcdac4:     	ldr	x8, [x23, #0x8]
100dcdac8:     	ldr	x8, [x8, #0x30]
100dcdacc:     	mov	x0, x23
100dcdad0:     	blr	x8
100dcdad4:     	mov	x23, #0x0               ; =0
100dcdad8:     	mov	w1, #0xb                ; =11
100dcdadc:     	ldr	x24, [sp, #0x90]
100dcdae0:     	cbz	x24, 0x100dcdb14 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xdac>
100dcdae4:     	ldr	x8, [x24, #0x18]
100dcdae8:     	cmp	x8, x22
100dcdaec:     	b.eq	0x100dcdb50 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xde8>
100dcdaf0:     	mov	x0, x22
100dcdaf4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dcdaf8:     	str	x24, [x0, #0x10]
100dcdafc:     	ldr	x8, [x24]
100dcdb00:     	add	x8, x8, #0x1
100dcdb04:     	str	x8, [x24]
100dcdb08:     	ldr	x8, [sp, #0x90]
100dcdb0c:     	cbnz	x8, 0x100dcdb24 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xdbc>
100dcdb10:     	b	0x100dcdb4c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xde4>
100dcdb14:     	mov	x0, x22
100dcdb18:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dcdb1c:     	ldr	x8, [sp, #0x90]
100dcdb20:     	cbz	x8, 0x100dcdb4c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xde4>
100dcdb24:     	ldr	x9, [x8]
100dcdb28:     	subs	x9, x9, #0x1
100dcdb2c:     	str	x9, [x8]
100dcdb30:     	b.ne	0x100dcdb4c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xde4>
100dcdb34:     	ldr	x9, [x8, #0x8]
100dcdb38:     	ldr	x9, [x9, #0x30]
100dcdb3c:     	mov	x24, x0
100dcdb40:     	mov	x0, x8
100dcdb44:     	blr	x9
100dcdb48:     	mov	x0, x24
100dcdb4c:     	str	x0, [sp, #0x90]
100dcdb50:     	stp	x19, x23, [sp, #0x8]
100dcdb54:     	str	x20, [sp]
100dcdb58:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dcdb5c:     	add	x1, x1, #0x97d
100dcdb60:     	mov	x0, x22
100dcdb64:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dcdb68:     	ldr	x0, [x26, #0xf18]
100dcdb6c:     	cmp	x22, x0
100dcdb70:     	b.ne	0x100dcdb94 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe2c>
100dcdb74:     	ldr	x8, [x0]
100dcdb78:     	subs	x8, x8, #0x1
100dcdb7c:     	str	x8, [x0]
100dcdb80:     	b.ne	0x100dcdb90 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe28>
100dcdb84:     	ldr	x8, [x0, #0x8]
100dcdb88:     	ldr	x8, [x8, #0x30]
100dcdb8c:     	blr	x8
100dcdb90:     	str	xzr, [x26, #0xf18]
100dcdb94:     	ldr	x8, [x21, #0x38]
100dcdb98:     	ldr	x9, [x8, #0x8]
100dcdb9c:     	ldp	x22, x9, [x9, #0x28]
100dcdba0:     	str	x9, [x8, #0x8]
100dcdba4:     	mov	w8, #-0x1               ; =-1
100dcdba8:     	str	w8, [x22, #0x40]
100dcdbac:     	ldr	x0, [x22, #0x10]
100dcdbb0:     	cbz	x0, 0x100dcdbc8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe60>
100dcdbb4:     	str	xzr, [x22, #0x10]
100dcdbb8:     	ldr	x8, [x0]
100dcdbbc:     	subs	x8, x8, #0x1
100dcdbc0:     	str	x8, [x0]
100dcdbc4:     	b.eq	0x100dcdd50 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xfe8>
100dcdbc8:     	ldr	x8, [x22]
100dcdbcc:     	subs	x8, x8, #0x1
100dcdbd0:     	str	x8, [x22]
100dcdbd4:     	b.ne	0x100dcdbe8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe80>
100dcdbd8:     	ldr	x8, [x22, #0x8]
100dcdbdc:     	ldr	x8, [x8, #0x30]
100dcdbe0:     	mov	x0, x22
100dcdbe4:     	blr	x8
100dcdbe8:     	str	xzr, [x22, #0x88]
100dcdbec:     	ldr	q0, [sp, #0x80]
100dcdbf0:     	str	q0, [sp, #0x20]
100dcdbf4:     	ldr	x8, [sp, #0x90]
100dcdbf8:     	str	x8, [sp, #0x30]
100dcdbfc:     	stp	xzr, xzr, [sp, #0x80]
100dcdc00:     	str	xzr, [sp, #0x90]
100dcdc04:     	cbz	x23, 0x100dcdc28 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xec0>
100dcdc08:     	ldr	x8, [x23]
100dcdc0c:     	subs	x8, x8, #0x1
100dcdc10:     	str	x8, [x23]
100dcdc14:     	b.ne	0x100dcdc28 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xec0>
100dcdc18:     	ldr	x8, [x23, #0x8]
100dcdc1c:     	ldr	x8, [x8, #0x30]
100dcdc20:     	mov	x0, x23
100dcdc24:     	blr	x8
100dcdc28:     	ldr	q0, [sp, #0x20]
100dcdc2c:     	str	q0, [sp, #0x80]
100dcdc30:     	ldr	x8, [sp, #0x30]
100dcdc34:     	str	x8, [sp, #0x90]
100dcdc38:     	ldr	x8, [x20]
100dcdc3c:     	subs	x8, x8, #0x1
100dcdc40:     	str	x8, [x20]
100dcdc44:     	b.eq	0x100dcdd1c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xfb4>
100dcdc48:     	ldr	x8, [x19]
100dcdc4c:     	subs	x8, x8, #0x1
100dcdc50:     	str	x8, [x19]
100dcdc54:     	b.eq	0x100dcdd3c <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xfd4>
100dcdc58:     	ldr	x8, [sp, #0x90]
100dcdc5c:     	ldp	x0, x20, [x21, #0x60]
100dcdc60:     	ldr	x19, [x21, #0x70]
100dcdc64:     	ldr	q0, [sp, #0x80]
100dcdc68:     	str	q0, [x21, #0x60]
100dcdc6c:     	str	x8, [x21, #0x70]
100dcdc70:     	cbz	x0, 0x100dcdc90 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf28>
100dcdc74:     	ldr	x8, [x0]
100dcdc78:     	subs	x8, x8, #0x1
100dcdc7c:     	str	x8, [x0]
100dcdc80:     	b.ne	0x100dcdc90 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf28>
100dcdc84:     	ldr	x8, [x0, #0x8]
100dcdc88:     	ldr	x8, [x8, #0x30]
100dcdc8c:     	blr	x8
100dcdc90:     	cbz	x20, 0x100dcdcb4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf4c>
100dcdc94:     	ldr	x8, [x20]
100dcdc98:     	subs	x8, x8, #0x1
100dcdc9c:     	str	x8, [x20]
100dcdca0:     	b.ne	0x100dcdcb4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf4c>
100dcdca4:     	ldr	x8, [x20, #0x8]
100dcdca8:     	ldr	x8, [x8, #0x30]
100dcdcac:     	mov	x0, x20
100dcdcb0:     	blr	x8
100dcdcb4:     	mov	x0, #0x0                ; =0
100dcdcb8:     	cbz	x19, 0x100dcdce4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf7c>
100dcdcbc:     	ldr	x8, [x19]
100dcdcc0:     	subs	x8, x8, #0x1
100dcdcc4:     	str	x8, [x19]
100dcdcc8:     	b.ne	0x100dcdce4 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xf7c>
100dcdccc:     	ldr	x8, [x19, #0x8]
100dcdcd0:     	ldr	x8, [x8, #0x30]
100dcdcd4:     	mov	x20, x0
100dcdcd8:     	mov	x0, x19
100dcdcdc:     	blr	x8
100dcdce0:     	mov	x0, x20
100dcdce4:     	ldur	x8, [x29, #-0x58]
100dcdce8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcdcec:     	ldr	x9, [x9, #0x10]
100dcdcf0:     	ldr	x9, [x9]
100dcdcf4:     	cmp	x9, x8
100dcdcf8:     	b.ne	0x100dcdd70 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x1008>
100dcdcfc:     	ldp	x29, x30, [sp, #0x130]
100dcdd00:     	ldp	x20, x19, [sp, #0x120]
100dcdd04:     	ldp	x22, x21, [sp, #0x110]
100dcdd08:     	ldp	x24, x23, [sp, #0x100]
100dcdd0c:     	ldp	x26, x25, [sp, #0xf0]
100dcdd10:     	ldp	x28, x27, [sp, #0xe0]
100dcdd14:     	add	sp, sp, #0x140
100dcdd18:     	ret
100dcdd1c:     	ldr	x8, [x20, #0x8]
100dcdd20:     	ldr	x8, [x8, #0x30]
100dcdd24:     	mov	x0, x20
100dcdd28:     	blr	x8
100dcdd2c:     	ldr	x8, [x19]
100dcdd30:     	subs	x8, x8, #0x1
100dcdd34:     	str	x8, [x19]
100dcdd38:     	b.ne	0x100dcdc58 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xef0>
100dcdd3c:     	ldr	x8, [x19, #0x8]
100dcdd40:     	ldr	x8, [x8, #0x30]
100dcdd44:     	mov	x0, x19
100dcdd48:     	blr	x8
100dcdd4c:     	b	0x100dcdc58 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xef0>
100dcdd50:     	ldr	x8, [x0, #0x8]
100dcdd54:     	ldr	x8, [x8, #0x30]
100dcdd58:     	blr	x8
100dcdd5c:     	ldr	x8, [x22]
100dcdd60:     	subs	x8, x8, #0x1
100dcdd64:     	str	x8, [x22]
100dcdd68:     	b.ne	0x100dcdbe8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe80>
100dcdd6c:     	b	0x100dcdbd8 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xe70>
100dcdd70:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100dcdd74:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcdd78:     	ldr	x2, [x8, #0xf70]
100dcdd7c:     	add	x1, sp, #0x80
100dcdd80:     	mov	x0, x21
100dcdd84:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcdd88:     	b	0x100dcd760 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9f8>
100dcdd8c:     	mov	w1, #0xc                ; =12
100dcdd90:     	ldr	x8, [sp, #0x90]
100dcdd94:     	cbnz	x8, 0x100dcd940 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xbd8>
100dcdd98:     	b	0x100dcd9b0 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0xc48>
100dcdd9c:     	mov	w1, #0xd                ; =13
100dcdda0:     	ldr	x8, [sp, #0x90]
100dcdda4:     	cbnz	x8, 0x100dcd710 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9a8>
100dcdda8:     	b	0x100dcd764 <_impl_backend$services$resolved_media_files$$$function__1_prepare_resolved_media_file+0x9fc>

