; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_agent_review
; NOT original source code.

000000010083ec54 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result>:
10083ec54:     	sub	sp, sp, #0xa0
10083ec58:     	stp	x28, x27, [sp, #0x40]
10083ec5c:     	stp	x26, x25, [sp, #0x50]
10083ec60:     	stp	x24, x23, [sp, #0x60]
10083ec64:     	stp	x22, x21, [sp, #0x70]
10083ec68:     	stp	x20, x19, [sp, #0x80]
10083ec6c:     	stp	x29, x30, [sp, #0x90]
10083ec70:     	add	x29, sp, #0x90
10083ec74:     	mov	x22, x0
10083ec78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083ec7c:     	ldr	x8, [x8, #0x10]
10083ec80:     	ldr	x8, [x8]
10083ec84:     	str	x8, [sp, #0x38]
10083ec88:     	ldp	x21, x20, [x2]
10083ec8c:     	ldr	x19, [x2, #0x10]
10083ec90:     	adrp	x27, 0x102606000 <__MergedGlobals.82+0x288>
10083ec94:     	ldr	x23, [x27, #0x1d8]
10083ec98:     	cbz	x23, 0x10083ecd8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x84>
10083ec9c:     	ldr	x8, [x23]
10083eca0:     	cmp	x8, #0x2
10083eca4:     	b.lt	0x10083ecb4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x60>
10083eca8:     	sub	x8, x8, #0x1
10083ecac:     	str	x8, [x23]
10083ecb0:     	b	0x10083ecd8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x84>
10083ecb4:     	ldr	x9, [x23, #0x10]
10083ecb8:     	cbz	x9, 0x10083ed00 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xac>
10083ecbc:     	subs	x8, x8, #0x1
10083ecc0:     	str	x8, [x23]
10083ecc4:     	b.ne	0x10083ecd8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x84>
10083ecc8:     	ldr	x8, [x23, #0x8]
10083eccc:     	ldr	x8, [x8, #0x30]
10083ecd0:     	mov	x0, x23
10083ecd4:     	blr	x8
10083ecd8:     	adrp	x24, 0x102606000 <__MergedGlobals.82+0x288>
10083ecdc:     	add	x24, x24, #0x1c0
10083ece0:     	ldr	x1, [x24]
10083ece4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10083ece8:     	ldr	x2, [x8, #0xb20]
10083ecec:     	mov	x0, x22
10083ecf0:     	mov	w3, #0x20               ; =32
10083ecf4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10083ecf8:     	mov	x23, x0
10083ecfc:     	str	x0, [x24, #0x18]
10083ed00:     	ldr	x9, [x22, #0x38]
10083ed04:     	add	x10, x23, #0x58
10083ed08:     	ldr	x8, [x9, #0x8]
10083ed0c:     	str	x8, [x23, #0x88]
10083ed10:     	str	x10, [x9, #0x8]
10083ed14:     	cbz	x8, 0x10083ed60 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x10c>
10083ed18:     	ldrb	w9, [x8, #0x45]
10083ed1c:     	cmp	w9, #0x1
10083ed20:     	b.eq	0x10083ed40 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xec>
10083ed24:     	ldr	x9, [x8, #0x38]
10083ed28:     	ldr	x10, [x8, #0x20]
10083ed2c:     	ldrsw	x11, [x10, #0xa8]
10083ed30:     	add	x10, x10, x11, lsl #1
10083ed34:     	add	x10, x10, #0xb8
10083ed38:     	cmp	x9, x10
10083ed3c:     	b.lo	0x10083ed60 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x10c>
10083ed40:     	ldr	x9, [x23, #0x80]
10083ed44:     	cbz	x9, 0x10083ed60 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x10c>
10083ed48:     	ldr	x8, [x8, #0x28]
10083ed4c:     	str	x8, [x9, #0x10]
10083ed50:     	cbz	x8, 0x10083ed60 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x10c>
10083ed54:     	ldr	x9, [x8]
10083ed58:     	add	x9, x9, #0x1
10083ed5c:     	str	x9, [x8]
10083ed60:     	str	wzr, [x23, #0x40]
10083ed64:     	ldr	x8, [x23]
10083ed68:     	add	x8, x8, #0x1
10083ed6c:     	str	x8, [x23]
10083ed70:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083ed74:     	ldr	x2, [x8, #0x230]
10083ed78:     	mov	x0, x22
10083ed7c:     	mov	x1, x21
10083ed80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083ed84:     	cbz	x0, 0x10083ee24 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x1d0>
10083ed88:     	mov	x26, x0
10083ed8c:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083ed90:     	add	x28, x28, #0xf78
10083ed94:     	ldr	x2, [x28, #0x160]
10083ed98:     	mov	x0, x22
10083ed9c:     	mov	x1, x20
10083eda0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083eda4:     	cbz	x0, 0x10083ee54 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x200>
10083eda8:     	mov	x24, x0
10083edac:     	mov	w8, #0x9                ; =9
10083edb0:     	str	w8, [x23, #0x28]
10083edb4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083edb8:     	ldr	x2, [x8, #0x238]
10083edbc:     	mov	x0, x22
10083edc0:     	mov	x1, x24
10083edc4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083edc8:     	mov	x25, x0
10083edcc:     	ldr	x8, [x24]
10083edd0:     	subs	x8, x8, #0x1
10083edd4:     	str	x8, [x24]
10083edd8:     	b.eq	0x10083ee40 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x1ec>
10083eddc:     	cbz	x25, 0x10083ee54 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x200>
10083ede0:     	mov	w8, #0x9                ; =9
10083ede4:     	str	w8, [x23, #0x28]
10083ede8:     	mov	x0, x22
10083edec:     	mov	x1, x26
10083edf0:     	mov	x2, x25
10083edf4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10083edf8:     	mov	x24, x0
10083edfc:     	ldr	x8, [x26]
10083ee00:     	subs	x8, x8, #0x1
10083ee04:     	str	x8, [x26]
10083ee08:     	b.eq	0x10083eeb4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x260>
10083ee0c:     	ldr	x8, [x25]
10083ee10:     	subs	x8, x8, #0x1
10083ee14:     	str	x8, [x25]
10083ee18:     	b.eq	0x10083eed4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x280>
10083ee1c:     	cbnz	x24, 0x10083eee8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x294>
10083ee20:     	b	0x10083ee28 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x1d4>
10083ee24:     	mov	x24, #0x0               ; =0
10083ee28:     	ldr	q0, [x22, #0x60]
10083ee2c:     	str	q0, [sp, #0x20]
10083ee30:     	ldr	x25, [x22, #0x70]
10083ee34:     	str	xzr, [x22, #0x70]
10083ee38:     	mov	w1, #0x9                ; =9
10083ee3c:     	b	0x10083f1a4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x550>
10083ee40:     	ldr	x8, [x24, #0x8]
10083ee44:     	ldr	x8, [x8, #0x30]
10083ee48:     	mov	x0, x24
10083ee4c:     	blr	x8
10083ee50:     	cbnz	x25, 0x10083ede0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x18c>
10083ee54:     	ldr	q0, [x22, #0x60]
10083ee58:     	str	q0, [sp, #0x20]
10083ee5c:     	ldr	x25, [x22, #0x70]
10083ee60:     	stp	xzr, xzr, [x22, #0x68]
10083ee64:     	str	xzr, [x22, #0x60]
10083ee68:     	ldr	x8, [x26]
10083ee6c:     	subs	x8, x8, #0x1
10083ee70:     	str	x8, [x26]
10083ee74:     	b.eq	0x10083ee94 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x240>
10083ee78:     	mov	x24, #0x0               ; =0
10083ee7c:     	mov	w1, #0x9                ; =9
10083ee80:     	cbnz	x25, 0x10083f1ac <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x558>
10083ee84:     	mov	x0, x23
10083ee88:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083ee8c:     	mov	x26, x0
10083ee90:     	b	0x10083f1e8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x594>
10083ee94:     	ldr	x8, [x26, #0x8]
10083ee98:     	ldr	x8, [x8, #0x30]
10083ee9c:     	mov	x0, x26
10083eea0:     	blr	x8
10083eea4:     	mov	x24, #0x0               ; =0
10083eea8:     	mov	w1, #0x9                ; =9
10083eeac:     	cbnz	x25, 0x10083f1ac <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x558>
10083eeb0:     	b	0x10083ee84 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x230>
10083eeb4:     	ldr	x8, [x26, #0x8]
10083eeb8:     	ldr	x8, [x8, #0x30]
10083eebc:     	mov	x0, x26
10083eec0:     	blr	x8
10083eec4:     	ldr	x8, [x25]
10083eec8:     	subs	x8, x8, #0x1
10083eecc:     	str	x8, [x25]
10083eed0:     	b.ne	0x10083ee1c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x1c8>
10083eed4:     	ldr	x8, [x25, #0x8]
10083eed8:     	ldr	x8, [x8, #0x30]
10083eedc:     	mov	x0, x25
10083eee0:     	blr	x8
10083eee4:     	cbz	x24, 0x10083ee28 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x1d4>
10083eee8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083eeec:     	ldr	x26, [x26, #0x3a0]
10083eef0:     	cmp	x19, x26
10083eef4:     	b.eq	0x10083ef3c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x2e8>
10083eef8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083eefc:     	ldr	x8, [x8, #0x380]
10083ef00:     	cmp	x19, x8
10083ef04:     	b.eq	0x10083ef84 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x330>
10083ef08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083ef0c:     	ldr	x8, [x8, #0x388]
10083ef10:     	cmp	x19, x8
10083ef14:     	b.eq	0x10083ef84 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x330>
10083ef18:     	ldr	x8, [x19, #0x8]
10083ef1c:     	ldr	x9, [x8, #0x60]
10083ef20:     	cbz	x9, 0x10083ef44 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x2f0>
10083ef24:     	ldr	x9, [x9, #0x48]
10083ef28:     	cbz	x9, 0x10083ef44 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x2f0>
10083ef2c:     	mov	x0, x19
10083ef30:     	blr	x9
10083ef34:     	sxtw	x0, w0
10083ef38:     	b	0x10083ef74 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x320>
10083ef3c:     	mov	x8, x26
10083ef40:     	b	0x10083ef88 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x334>
10083ef44:     	ldr	x9, [x8, #0x70]
10083ef48:     	cbz	x9, 0x10083ef54 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x300>
10083ef4c:     	ldr	x9, [x9]
10083ef50:     	cbnz	x9, 0x10083ef6c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x318>
10083ef54:     	ldr	x9, [x8, #0x68]
10083ef58:     	mov	x8, x19
10083ef5c:     	cbz	x9, 0x10083ef88 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x334>
10083ef60:     	ldr	x9, [x9]
10083ef64:     	mov	x8, x19
10083ef68:     	cbz	x9, 0x10083ef88 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x334>
10083ef6c:     	mov	x0, x19
10083ef70:     	blr	x9
10083ef74:     	mov	x8, x19
10083ef78:     	cmp	x0, #0x0
10083ef7c:     	b.gt	0x10083ef88 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x334>
10083ef80:     	cbnz	x0, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083ef84:     	ldr	x8, [x28, #0x48]
10083ef88:     	mov	x0, x8
10083ef8c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10083ef90:     	cbz	x0, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083ef94:     	mov	x25, x0
10083ef98:     	mov	x28, x26
10083ef9c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083efa0:     	ldr	x2, [x8, #0x240]
10083efa4:     	mov	x0, x22
10083efa8:     	mov	x1, x25
10083efac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083efb0:     	mov	x26, x0
10083efb4:     	ldr	x8, [x25]
10083efb8:     	subs	x8, x8, #0x1
10083efbc:     	str	x8, [x25]
10083efc0:     	b.ne	0x10083efd4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x380>
10083efc4:     	ldr	x8, [x25, #0x8]
10083efc8:     	ldr	x8, [x8, #0x30]
10083efcc:     	mov	x0, x25
10083efd0:     	blr	x8
10083efd4:     	cbz	x26, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083efd8:     	mov	w8, #0xa                ; =10
10083efdc:     	str	w8, [x23, #0x28]
10083efe0:     	mov	x0, x22
10083efe4:     	mov	x1, x26
10083efe8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083efec:     	mov	x25, x0
10083eff0:     	ldr	x8, [x26]
10083eff4:     	subs	x8, x8, #0x1
10083eff8:     	str	x8, [x26]
10083effc:     	b.ne	0x10083f010 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x3bc>
10083f000:     	ldr	x8, [x26, #0x8]
10083f004:     	ldr	x8, [x8, #0x30]
10083f008:     	mov	x0, x26
10083f00c:     	blr	x8
10083f010:     	cbz	x25, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083f014:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083f018:     	ldr	x2, [x8, #0x248]
10083f01c:     	mov	x0, x22
10083f020:     	mov	x1, x25
10083f024:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083f028:     	mov	x26, x0
10083f02c:     	ldr	x8, [x25]
10083f030:     	subs	x8, x8, #0x1
10083f034:     	str	x8, [x25]
10083f038:     	b.ne	0x10083f04c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x3f8>
10083f03c:     	ldr	x8, [x25, #0x8]
10083f040:     	ldr	x8, [x8, #0x30]
10083f044:     	mov	x0, x25
10083f048:     	blr	x8
10083f04c:     	cbz	x26, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083f050:     	mov	w8, #0xa                ; =10
10083f054:     	str	w8, [x23, #0x28]
10083f058:     	mov	x0, x22
10083f05c:     	mov	x1, x26
10083f060:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083f064:     	mov	x25, x0
10083f068:     	ldr	x8, [x26]
10083f06c:     	subs	x8, x8, #0x1
10083f070:     	str	x8, [x26]
10083f074:     	b.ne	0x10083f088 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x434>
10083f078:     	ldr	x8, [x26, #0x8]
10083f07c:     	ldr	x8, [x8, #0x30]
10083f080:     	mov	x0, x26
10083f084:     	blr	x8
10083f088:     	cbz	x25, 0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083f08c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083f090:     	ldr	x1, [x8, #0x250]
10083f094:     	mov	x0, x25
10083f098:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083f09c:     	mov	x26, x0
10083f0a0:     	ldr	x8, [x25]
10083f0a4:     	subs	x8, x8, #0x1
10083f0a8:     	str	x8, [x25]
10083f0ac:     	b.ne	0x10083f0c0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x46c>
10083f0b0:     	ldr	x8, [x25, #0x8]
10083f0b4:     	ldr	x8, [x8, #0x30]
10083f0b8:     	mov	x0, x25
10083f0bc:     	blr	x8
10083f0c0:     	cmp	w26, #0x1
10083f0c4:     	b.eq	0x10083f0d4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x480>
10083f0c8:     	cmn	w26, #0x1
10083f0cc:     	b.eq	0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083f0d0:     	b	0x10083f4c4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x870>
10083f0d4:     	mov	x0, x24
10083f0d8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10083f0dc:     	cmn	w0, #0x1
10083f0e0:     	b.eq	0x10083f190 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x53c>
10083f0e4:     	cbz	w0, 0x10083f4c4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x870>
10083f0e8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083f0ec:     	ldr	x0, [x0, #0x3a0]
10083f0f0:     	ldr	x8, [x0]
10083f0f4:     	add	x8, x8, #0x1
10083f0f8:     	str	x8, [x0]
10083f0fc:     	ldr	x8, [x22, #0x38]
10083f100:     	ldr	x9, [x8, #0x8]
10083f104:     	ldp	x22, x9, [x9, #0x28]
10083f108:     	str	x9, [x8, #0x8]
10083f10c:     	mov	w8, #-0x1               ; =-1
10083f110:     	str	w8, [x22, #0x40]
10083f114:     	ldr	x8, [x22, #0x10]
10083f118:     	mov	x23, x0
10083f11c:     	cbz	x8, 0x10083f148 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x4f4>
10083f120:     	str	xzr, [x22, #0x10]
10083f124:     	ldr	x9, [x8]
10083f128:     	subs	x9, x9, #0x1
10083f12c:     	str	x9, [x8]
10083f130:     	b.ne	0x10083f148 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x4f4>
10083f134:     	ldr	x9, [x8, #0x8]
10083f138:     	ldr	x9, [x9, #0x30]
10083f13c:     	mov	x0, x8
10083f140:     	blr	x9
10083f144:     	mov	x0, x23
10083f148:     	ldr	x8, [x22]
10083f14c:     	subs	x8, x8, #0x1
10083f150:     	str	x8, [x22]
10083f154:     	b.eq	0x10083f43c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x7e8>
10083f158:     	str	xzr, [x22, #0x88]
10083f15c:     	ldr	x8, [x24]
10083f160:     	subs	x8, x8, #0x1
10083f164:     	str	x8, [x24]
10083f168:     	b.eq	0x10083f464 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x810>
10083f16c:     	ldr	x8, [x21]
10083f170:     	subs	x8, x8, #0x1
10083f174:     	str	x8, [x21]
10083f178:     	b.eq	0x10083f488 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x834>
10083f17c:     	ldr	x8, [x20]
10083f180:     	subs	x8, x8, #0x1
10083f184:     	str	x8, [x20]
10083f188:     	b.ne	0x10083f3dc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x788>
10083f18c:     	b	0x10083f4ac <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x858>
10083f190:     	ldr	q0, [x22, #0x60]
10083f194:     	str	q0, [sp, #0x20]
10083f198:     	ldr	x25, [x22, #0x70]
10083f19c:     	str	xzr, [x22, #0x70]
10083f1a0:     	mov	w1, #0xa                ; =10
10083f1a4:     	stp	xzr, xzr, [x22, #0x60]
10083f1a8:     	cbz	x25, 0x10083ee84 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x230>
10083f1ac:     	ldr	x8, [x25, #0x18]
10083f1b0:     	cmp	x8, x23
10083f1b4:     	b.eq	0x10083f1e4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x590>
10083f1b8:     	mov	x0, x23
10083f1bc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083f1c0:     	mov	x26, x0
10083f1c4:     	str	x25, [x0, #0x10]
10083f1c8:     	ldr	x8, [x25]
10083f1cc:     	cbnz	x8, 0x10083f1e8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x594>
10083f1d0:     	ldr	x8, [x25, #0x8]
10083f1d4:     	ldr	x8, [x8, #0x30]
10083f1d8:     	mov	x0, x25
10083f1dc:     	blr	x8
10083f1e0:     	b	0x10083f1e8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x594>
10083f1e4:     	mov	x26, x25
10083f1e8:     	stp	x19, x24, [sp, #0x10]
10083f1ec:     	stp	x21, x20, [sp]
10083f1f0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10083f1f4:     	add	x1, x1, #0xc2b
10083f1f8:     	mov	x0, x23
10083f1fc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10083f200:     	ldr	x0, [x27, #0x1d8]
10083f204:     	cmp	x23, x0
10083f208:     	b.ne	0x10083f22c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x5d8>
10083f20c:     	ldr	x8, [x0]
10083f210:     	subs	x8, x8, #0x1
10083f214:     	str	x8, [x0]
10083f218:     	b.ne	0x10083f228 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x5d4>
10083f21c:     	ldr	x8, [x0, #0x8]
10083f220:     	ldr	x8, [x8, #0x30]
10083f224:     	blr	x8
10083f228:     	str	xzr, [x27, #0x1d8]
10083f22c:     	ldr	x8, [x22, #0x38]
10083f230:     	ldr	x9, [x8, #0x8]
10083f234:     	ldp	x23, x9, [x9, #0x28]
10083f238:     	str	x9, [x8, #0x8]
10083f23c:     	mov	w8, #-0x1               ; =-1
10083f240:     	str	w8, [x23, #0x40]
10083f244:     	ldr	x0, [x23, #0x10]
10083f248:     	cbz	x0, 0x10083f260 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x60c>
10083f24c:     	str	xzr, [x23, #0x10]
10083f250:     	ldr	x8, [x0]
10083f254:     	subs	x8, x8, #0x1
10083f258:     	str	x8, [x0]
10083f25c:     	b.eq	0x10083f27c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x628>
10083f260:     	ldr	x8, [x23]
10083f264:     	subs	x8, x8, #0x1
10083f268:     	str	x8, [x23]
10083f26c:     	b.eq	0x10083f298 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x644>
10083f270:     	str	xzr, [x23, #0x88]
10083f274:     	cbnz	x24, 0x10083f2b0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x65c>
10083f278:     	b	0x10083f2c0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x66c>
10083f27c:     	ldr	x8, [x0, #0x8]
10083f280:     	ldr	x8, [x8, #0x30]
10083f284:     	blr	x8
10083f288:     	ldr	x8, [x23]
10083f28c:     	subs	x8, x8, #0x1
10083f290:     	str	x8, [x23]
10083f294:     	b.ne	0x10083f270 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x61c>
10083f298:     	ldr	x8, [x23, #0x8]
10083f29c:     	ldr	x8, [x8, #0x30]
10083f2a0:     	mov	x0, x23
10083f2a4:     	blr	x8
10083f2a8:     	str	xzr, [x23, #0x88]
10083f2ac:     	cbz	x24, 0x10083f2c0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x66c>
10083f2b0:     	ldr	x8, [x24]
10083f2b4:     	subs	x8, x8, #0x1
10083f2b8:     	str	x8, [x24]
10083f2bc:     	b.eq	0x10083f30c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x6b8>
10083f2c0:     	ldr	x8, [x21]
10083f2c4:     	subs	x8, x8, #0x1
10083f2c8:     	str	x8, [x21]
10083f2cc:     	b.eq	0x10083f32c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x6d8>
10083f2d0:     	ldr	x8, [x20]
10083f2d4:     	subs	x8, x8, #0x1
10083f2d8:     	str	x8, [x20]
10083f2dc:     	b.eq	0x10083f34c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x6f8>
10083f2e0:     	ldr	x8, [x19]
10083f2e4:     	subs	x8, x8, #0x1
10083f2e8:     	str	x8, [x19]
10083f2ec:     	b.eq	0x10083f36c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x718>
10083f2f0:     	ldp	x0, x20, [x22, #0x60]
10083f2f4:     	ldr	x19, [x22, #0x70]
10083f2f8:     	ldr	q0, [sp, #0x20]
10083f2fc:     	str	q0, [x22, #0x60]
10083f300:     	str	x26, [x22, #0x70]
10083f304:     	cbnz	x0, 0x10083f394 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x740>
10083f308:     	b	0x10083f3b0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x75c>
10083f30c:     	ldr	x8, [x24, #0x8]
10083f310:     	ldr	x8, [x8, #0x30]
10083f314:     	mov	x0, x24
10083f318:     	blr	x8
10083f31c:     	ldr	x8, [x21]
10083f320:     	subs	x8, x8, #0x1
10083f324:     	str	x8, [x21]
10083f328:     	b.ne	0x10083f2d0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x67c>
10083f32c:     	ldr	x8, [x21, #0x8]
10083f330:     	ldr	x8, [x8, #0x30]
10083f334:     	mov	x0, x21
10083f338:     	blr	x8
10083f33c:     	ldr	x8, [x20]
10083f340:     	subs	x8, x8, #0x1
10083f344:     	str	x8, [x20]
10083f348:     	b.ne	0x10083f2e0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x68c>
10083f34c:     	ldr	x8, [x20, #0x8]
10083f350:     	ldr	x8, [x8, #0x30]
10083f354:     	mov	x0, x20
10083f358:     	blr	x8
10083f35c:     	ldr	x8, [x19]
10083f360:     	subs	x8, x8, #0x1
10083f364:     	str	x8, [x19]
10083f368:     	b.ne	0x10083f2f0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x69c>
10083f36c:     	ldr	x8, [x19, #0x8]
10083f370:     	ldr	x8, [x8, #0x30]
10083f374:     	mov	x0, x19
10083f378:     	blr	x8
10083f37c:     	ldp	x0, x20, [x22, #0x60]
10083f380:     	ldr	x19, [x22, #0x70]
10083f384:     	ldr	q0, [sp, #0x20]
10083f388:     	str	q0, [x22, #0x60]
10083f38c:     	str	x26, [x22, #0x70]
10083f390:     	cbz	x0, 0x10083f3b0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x75c>
10083f394:     	ldr	x8, [x0]
10083f398:     	subs	x8, x8, #0x1
10083f39c:     	str	x8, [x0]
10083f3a0:     	b.ne	0x10083f3b0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x75c>
10083f3a4:     	ldr	x8, [x0, #0x8]
10083f3a8:     	ldr	x8, [x8, #0x30]
10083f3ac:     	blr	x8
10083f3b0:     	cbz	x20, 0x10083f3d4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x780>
10083f3b4:     	ldr	x8, [x20]
10083f3b8:     	subs	x8, x8, #0x1
10083f3bc:     	str	x8, [x20]
10083f3c0:     	b.ne	0x10083f3d4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x780>
10083f3c4:     	ldr	x8, [x20, #0x8]
10083f3c8:     	ldr	x8, [x8, #0x30]
10083f3cc:     	mov	x0, x20
10083f3d0:     	blr	x8
10083f3d4:     	mov	x0, #0x0                ; =0
10083f3d8:     	cbz	x19, 0x10083f404 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x7b0>
10083f3dc:     	ldr	x8, [x19]
10083f3e0:     	subs	x8, x8, #0x1
10083f3e4:     	str	x8, [x19]
10083f3e8:     	b.ne	0x10083f404 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x7b0>
10083f3ec:     	ldr	x8, [x19, #0x8]
10083f3f0:     	ldr	x8, [x8, #0x30]
10083f3f4:     	mov	x20, x0
10083f3f8:     	mov	x0, x19
10083f3fc:     	blr	x8
10083f400:     	mov	x0, x20
10083f404:     	ldr	x8, [sp, #0x38]
10083f408:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083f40c:     	ldr	x9, [x9, #0x10]
10083f410:     	ldr	x9, [x9]
10083f414:     	cmp	x9, x8
10083f418:     	b.ne	0x10083f6c0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa6c>
10083f41c:     	ldp	x29, x30, [sp, #0x90]
10083f420:     	ldp	x20, x19, [sp, #0x80]
10083f424:     	ldp	x22, x21, [sp, #0x70]
10083f428:     	ldp	x24, x23, [sp, #0x60]
10083f42c:     	ldp	x26, x25, [sp, #0x50]
10083f430:     	ldp	x28, x27, [sp, #0x40]
10083f434:     	add	sp, sp, #0xa0
10083f438:     	ret
10083f43c:     	ldr	x8, [x22, #0x8]
10083f440:     	ldr	x8, [x8, #0x30]
10083f444:     	mov	x0, x22
10083f448:     	blr	x8
10083f44c:     	mov	x0, x23
10083f450:     	str	xzr, [x22, #0x88]
10083f454:     	ldr	x8, [x24]
10083f458:     	subs	x8, x8, #0x1
10083f45c:     	str	x8, [x24]
10083f460:     	b.ne	0x10083f16c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x518>
10083f464:     	ldr	x8, [x24, #0x8]
10083f468:     	ldr	x8, [x8, #0x30]
10083f46c:     	mov	x0, x24
10083f470:     	blr	x8
10083f474:     	mov	x0, x23
10083f478:     	ldr	x8, [x21]
10083f47c:     	subs	x8, x8, #0x1
10083f480:     	str	x8, [x21]
10083f484:     	b.ne	0x10083f17c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x528>
10083f488:     	ldr	x8, [x21, #0x8]
10083f48c:     	ldr	x8, [x8, #0x30]
10083f490:     	mov	x0, x21
10083f494:     	blr	x8
10083f498:     	mov	x0, x23
10083f49c:     	ldr	x8, [x20]
10083f4a0:     	subs	x8, x8, #0x1
10083f4a4:     	str	x8, [x20]
10083f4a8:     	b.ne	0x10083f3dc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x788>
10083f4ac:     	ldr	x8, [x20, #0x8]
10083f4b0:     	ldr	x8, [x8, #0x30]
10083f4b4:     	mov	x0, x20
10083f4b8:     	blr	x8
10083f4bc:     	mov	x0, x23
10083f4c0:     	b	0x10083f3dc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x788>
10083f4c4:     	mov	x0, x24
10083f4c8:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10083f4cc:     	cbz	x0, 0x10083f5b8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x964>
10083f4d0:     	mov	x25, x0
10083f4d4:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10083f4d8:     	str	x0, [sp, #0x30]
10083f4dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10083f4e0:     	ldr	x1, [x8, #0xb20]
10083f4e4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083f4e8:     	add	x8, x8, #0x188
10083f4ec:     	ldp	x2, x3, [x8, #0xe0]
10083f4f0:     	ldr	x4, [x8]
10083f4f4:     	adrp	x0, 0x10083f000 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x3ac>
10083f4f8:     	add	x0, x0, #0x784
10083f4fc:     	add	x5, sp, #0x30
10083f500:     	mov	w6, #0x1                ; =1
10083f504:     	mov	w7, #0x478              ; =1144
10083f508:     	bl	0x102405f44 <_Nuitka_Generator_New>
10083f50c:     	mov	x26, x0
10083f510:     	ldr	x8, [x25]
10083f514:     	subs	x8, x8, #0x1
10083f518:     	str	x8, [x25]
10083f51c:     	b.ne	0x10083f530 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x8dc>
10083f520:     	ldr	x8, [x25, #0x8]
10083f524:     	ldr	x8, [x8, #0x30]
10083f528:     	mov	x0, x25
10083f52c:     	blr	x8
10083f530:     	mov	x0, x22
10083f534:     	mov	x1, x26
10083f538:     	bl	0x10256facc <_BUILTIN_ANY>
10083f53c:     	ldr	x8, [x26]
10083f540:     	subs	x8, x8, #0x1
10083f544:     	str	x8, [x26]
10083f548:     	b.ne	0x10083f564 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x910>
10083f54c:     	ldr	x8, [x26, #0x8]
10083f550:     	ldr	x8, [x8, #0x30]
10083f554:     	mov	x25, x0
10083f558:     	mov	x0, x26
10083f55c:     	blr	x8
10083f560:     	mov	x0, x25
10083f564:     	cbz	x0, 0x10083f5b8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x964>
10083f568:     	cmp	x0, x28
10083f56c:     	b.eq	0x10083f5d0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x97c>
10083f570:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083f574:     	ldr	x8, [x8, #0x380]
10083f578:     	cmp	x0, x8
10083f57c:     	b.eq	0x10083f618 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9c4>
10083f580:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083f584:     	ldr	x8, [x8, #0x388]
10083f588:     	cmp	x0, x8
10083f58c:     	b.eq	0x10083f618 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9c4>
10083f590:     	mov	x25, x0
10083f594:     	ldr	x8, [x0, #0x8]
10083f598:     	ldr	x9, [x8, #0x60]
10083f59c:     	cbz	x9, 0x10083f5d8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x984>
10083f5a0:     	ldr	x9, [x9, #0x48]
10083f5a4:     	cbz	x9, 0x10083f5d8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x984>
10083f5a8:     	mov	x0, x25
10083f5ac:     	blr	x9
10083f5b0:     	sxtw	x0, w0
10083f5b4:     	b	0x10083f60c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9b8>
10083f5b8:     	ldr	q0, [x22, #0x60]
10083f5bc:     	str	q0, [sp, #0x20]
10083f5c0:     	ldr	x25, [x22, #0x70]
10083f5c4:     	str	xzr, [x22, #0x70]
10083f5c8:     	mov	w1, #0xc                ; =12
10083f5cc:     	b	0x10083f1a4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x550>
10083f5d0:     	mov	x0, x28
10083f5d4:     	b	0x10083f0fc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x4a8>
10083f5d8:     	ldr	x9, [x8, #0x70]
10083f5dc:     	cbz	x9, 0x10083f5f4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9a0>
10083f5e0:     	ldr	x9, [x9]
10083f5e4:     	cbz	x9, 0x10083f5f4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9a0>
10083f5e8:     	mov	x0, x25
10083f5ec:     	blr	x9
10083f5f0:     	b	0x10083f60c <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9b8>
10083f5f4:     	ldr	x8, [x8, #0x68]
10083f5f8:     	cbz	x8, 0x10083f6b8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa64>
10083f5fc:     	ldr	x8, [x8]
10083f600:     	cbz	x8, 0x10083f6b8 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa64>
10083f604:     	mov	x0, x25
10083f608:     	blr	x8
10083f60c:     	cmp	x0, #0x0
10083f610:     	mov	x0, x25
10083f614:     	b.gt	0x10083f0fc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x4a8>
10083f618:     	ldr	x8, [x0]
10083f61c:     	subs	x8, x8, #0x1
10083f620:     	str	x8, [x0]
10083f624:     	b.ne	0x10083f634 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x9e0>
10083f628:     	ldr	x8, [x0, #0x8]
10083f62c:     	ldr	x8, [x8, #0x30]
10083f630:     	blr	x8
10083f634:     	mov	w8, #0xd                ; =13
10083f638:     	str	w8, [x23, #0x28]
10083f63c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083f640:     	ldr	x2, [x8, #0x258]
10083f644:     	mov	x0, x22
10083f648:     	mov	x1, x21
10083f64c:     	mov	x3, x20
10083f650:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083f654:     	cbz	x0, 0x10083f6a0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa4c>
10083f658:     	mov	x25, x0
10083f65c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10083f660:     	mov	x26, x0
10083f664:     	ldr	x8, [x25]
10083f668:     	subs	x8, x8, #0x1
10083f66c:     	str	x8, [x25]
10083f670:     	b.ne	0x10083f684 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa30>
10083f674:     	ldr	x8, [x25, #0x8]
10083f678:     	ldr	x8, [x8, #0x30]
10083f67c:     	mov	x0, x25
10083f680:     	blr	x8
10083f684:     	cmn	w26, #0x1
10083f688:     	b.eq	0x10083f6a0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0xa4c>
10083f68c:     	cmp	w26, #0x0
10083f690:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083f694:     	ldr	x8, [x8, #0x380]
10083f698:     	csel	x0, x8, x28, eq
10083f69c:     	b	0x10083f0f0 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x49c>
10083f6a0:     	ldr	q0, [x22, #0x60]
10083f6a4:     	str	q0, [sp, #0x20]
10083f6a8:     	ldr	x25, [x22, #0x70]
10083f6ac:     	str	xzr, [x22, #0x70]
10083f6b0:     	mov	w1, #0xd                ; =13
10083f6b4:     	b	0x10083f1a4 <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x550>
10083f6b8:     	mov	x0, x25
10083f6bc:     	b	0x10083f0fc <_impl_backend$services$custom_provider_agent_review$$$function__1__agent_profile_has_direct_result+0x4a8>
10083f6c0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100840308 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result>:
100840308:     	sub	sp, sp, #0xb0
10084030c:     	stp	x28, x27, [sp, #0x50]
100840310:     	stp	x26, x25, [sp, #0x60]
100840314:     	stp	x24, x23, [sp, #0x70]
100840318:     	stp	x22, x21, [sp, #0x80]
10084031c:     	stp	x20, x19, [sp, #0x90]
100840320:     	stp	x29, x30, [sp, #0xa0]
100840324:     	add	x29, sp, #0xa0
100840328:     	mov	x22, x0
10084032c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840330:     	ldr	x8, [x8, #0x10]
100840334:     	ldr	x8, [x8]
100840338:     	str	x8, [sp, #0x48]
10084033c:     	ldp	x21, x20, [x2]
100840340:     	ldr	x19, [x2, #0x10]
100840344:     	adrp	x26, 0x102606000 <__MergedGlobals.82+0x288>
100840348:     	ldr	x23, [x26, #0x1e8]
10084034c:     	cbz	x23, 0x10084038c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x84>
100840350:     	ldr	x8, [x23]
100840354:     	cmp	x8, #0x2
100840358:     	b.lt	0x100840368 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x60>
10084035c:     	sub	x8, x8, #0x1
100840360:     	str	x8, [x23]
100840364:     	b	0x10084038c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x84>
100840368:     	ldr	x9, [x23, #0x10]
10084036c:     	cbz	x9, 0x1008403b4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0xac>
100840370:     	subs	x8, x8, #0x1
100840374:     	str	x8, [x23]
100840378:     	b.ne	0x10084038c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x84>
10084037c:     	ldr	x8, [x23, #0x8]
100840380:     	ldr	x8, [x8, #0x30]
100840384:     	mov	x0, x23
100840388:     	blr	x8
10084038c:     	adrp	x24, 0x102606000 <__MergedGlobals.82+0x288>
100840390:     	add	x24, x24, #0x1b8
100840394:     	ldr	x1, [x24]
100840398:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10084039c:     	ldr	x2, [x8, #0xb20]
1008403a0:     	mov	x0, x22
1008403a4:     	mov	w3, #0x18               ; =24
1008403a8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008403ac:     	mov	x23, x0
1008403b0:     	str	x0, [x24, #0x30]
1008403b4:     	ldr	x9, [x22, #0x38]
1008403b8:     	add	x10, x23, #0x58
1008403bc:     	ldr	x8, [x9, #0x8]
1008403c0:     	str	x8, [x23, #0x88]
1008403c4:     	str	x10, [x9, #0x8]
1008403c8:     	cbz	x8, 0x100840414 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x10c>
1008403cc:     	ldrb	w9, [x8, #0x45]
1008403d0:     	cmp	w9, #0x1
1008403d4:     	b.eq	0x1008403f4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0xec>
1008403d8:     	ldr	x9, [x8, #0x38]
1008403dc:     	ldr	x10, [x8, #0x20]
1008403e0:     	ldrsw	x11, [x10, #0xa8]
1008403e4:     	add	x10, x10, x11, lsl #1
1008403e8:     	add	x10, x10, #0xb8
1008403ec:     	cmp	x9, x10
1008403f0:     	b.lo	0x100840414 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x10c>
1008403f4:     	ldr	x9, [x23, #0x80]
1008403f8:     	cbz	x9, 0x100840414 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x10c>
1008403fc:     	ldr	x8, [x8, #0x28]
100840400:     	str	x8, [x9, #0x10]
100840404:     	cbz	x8, 0x100840414 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x10c>
100840408:     	ldr	x9, [x8]
10084040c:     	add	x9, x9, #0x1
100840410:     	str	x9, [x8]
100840414:     	str	wzr, [x23, #0x40]
100840418:     	ldr	x8, [x23]
10084041c:     	add	x8, x8, #0x1
100840420:     	str	x8, [x23]
100840424:     	mov	w8, #0x12               ; =18
100840428:     	str	w8, [x23, #0x28]
10084042c:     	stp	x20, x19, [sp, #0x38]
100840430:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840434:     	ldr	x2, [x8, #0x278]
100840438:     	add	x3, sp, #0x38
10084043c:     	mov	x0, x22
100840440:     	mov	x1, x21
100840444:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100840448:     	cbz	x0, 0x100840630 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x328>
10084044c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840450:     	ldr	x24, [x24, #0x3a0]
100840454:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840458:     	ldr	x25, [x25, #0x380]
10084045c:     	cmp	x0, x24
100840460:     	b.eq	0x100840608 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x300>
100840464:     	mov	w27, #0x0               ; =0
100840468:     	cmp	x0, x25
10084046c:     	b.eq	0x1008404d8 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1d0>
100840470:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840474:     	ldr	x8, [x8, #0x388]
100840478:     	cmp	x0, x8
10084047c:     	b.eq	0x1008404d8 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1d0>
100840480:     	ldr	x8, [x0, #0x8]
100840484:     	ldr	x9, [x8, #0x60]
100840488:     	cbz	x9, 0x1008404b0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1a8>
10084048c:     	ldr	x9, [x9, #0x48]
100840490:     	cbz	x9, 0x1008404b0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1a8>
100840494:     	mov	x28, x0
100840498:     	blr	x9
10084049c:     	sxtw	x0, w0
1008404a0:     	cmp	x0, #0x0
1008404a4:     	b.le	0x1008404d0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1c8>
1008404a8:     	mov	w27, #0x1               ; =1
1008404ac:     	b	0x1008404d4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1cc>
1008404b0:     	ldr	x9, [x8, #0x70]
1008404b4:     	cbz	x9, 0x1008405e4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x2dc>
1008404b8:     	ldr	x9, [x9]
1008404bc:     	cbz	x9, 0x1008405e4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x2dc>
1008404c0:     	mov	x28, x0
1008404c4:     	blr	x9
1008404c8:     	cmp	x0, #0x0
1008404cc:     	b.gt	0x1008404a8 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1a0>
1008404d0:     	csetm	w27, ne
1008404d4:     	mov	x0, x28
1008404d8:     	ldr	x8, [x0]
1008404dc:     	subs	x8, x8, #0x1
1008404e0:     	str	x8, [x0]
1008404e4:     	b.eq	0x10084061c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x314>
1008404e8:     	cmn	w27, #0x1
1008404ec:     	b.eq	0x100840630 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x328>
1008404f0:     	cmp	w27, #0x0
1008404f4:     	csel	x23, x25, x24, eq
1008404f8:     	ldr	x8, [x23]
1008404fc:     	add	x8, x8, #0x1
100840500:     	str	x8, [x23]
100840504:     	ldr	x8, [x22, #0x38]
100840508:     	ldr	x9, [x8, #0x8]
10084050c:     	ldp	x22, x9, [x9, #0x28]
100840510:     	str	x9, [x8, #0x8]
100840514:     	mov	w8, #-0x1               ; =-1
100840518:     	str	w8, [x22, #0x40]
10084051c:     	ldr	x0, [x22, #0x10]
100840520:     	cbz	x0, 0x100840538 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x230>
100840524:     	str	xzr, [x22, #0x10]
100840528:     	ldr	x8, [x0]
10084052c:     	subs	x8, x8, #0x1
100840530:     	str	x8, [x0]
100840534:     	b.eq	0x100840570 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x268>
100840538:     	ldr	x8, [x22]
10084053c:     	subs	x8, x8, #0x1
100840540:     	str	x8, [x22]
100840544:     	b.eq	0x10084058c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x284>
100840548:     	str	xzr, [x22, #0x88]
10084054c:     	ldr	x8, [x21]
100840550:     	subs	x8, x8, #0x1
100840554:     	str	x8, [x21]
100840558:     	b.eq	0x1008405b0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x2a8>
10084055c:     	ldr	x8, [x20]
100840560:     	subs	x8, x8, #0x1
100840564:     	str	x8, [x20]
100840568:     	b.ne	0x100840864 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x55c>
10084056c:     	b	0x1008405d0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x2c8>
100840570:     	ldr	x8, [x0, #0x8]
100840574:     	ldr	x8, [x8, #0x30]
100840578:     	blr	x8
10084057c:     	ldr	x8, [x22]
100840580:     	subs	x8, x8, #0x1
100840584:     	str	x8, [x22]
100840588:     	b.ne	0x100840548 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x240>
10084058c:     	ldr	x8, [x22, #0x8]
100840590:     	ldr	x8, [x8, #0x30]
100840594:     	mov	x0, x22
100840598:     	blr	x8
10084059c:     	str	xzr, [x22, #0x88]
1008405a0:     	ldr	x8, [x21]
1008405a4:     	subs	x8, x8, #0x1
1008405a8:     	str	x8, [x21]
1008405ac:     	b.ne	0x10084055c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x254>
1008405b0:     	ldr	x8, [x21, #0x8]
1008405b4:     	ldr	x8, [x8, #0x30]
1008405b8:     	mov	x0, x21
1008405bc:     	blr	x8
1008405c0:     	ldr	x8, [x20]
1008405c4:     	subs	x8, x8, #0x1
1008405c8:     	str	x8, [x20]
1008405cc:     	b.ne	0x100840864 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x55c>
1008405d0:     	ldr	x8, [x20, #0x8]
1008405d4:     	ldr	x8, [x8, #0x30]
1008405d8:     	mov	x0, x20
1008405dc:     	blr	x8
1008405e0:     	b	0x100840864 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x55c>
1008405e4:     	ldr	x8, [x8, #0x68]
1008405e8:     	cbz	x8, 0x100840608 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x300>
1008405ec:     	ldr	x8, [x8]
1008405f0:     	cbz	x8, 0x100840608 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x300>
1008405f4:     	mov	x28, x0
1008405f8:     	blr	x8
1008405fc:     	cmp	x0, #0x0
100840600:     	b.gt	0x1008404a8 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1a0>
100840604:     	b	0x1008404d0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1c8>
100840608:     	mov	w27, #0x1               ; =1
10084060c:     	ldr	x8, [x0]
100840610:     	subs	x8, x8, #0x1
100840614:     	str	x8, [x0]
100840618:     	b.ne	0x1008404e8 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1e0>
10084061c:     	ldr	x8, [x0, #0x8]
100840620:     	ldr	x8, [x8, #0x30]
100840624:     	blr	x8
100840628:     	cmn	w27, #0x1
10084062c:     	b.ne	0x1008404f0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x1e8>
100840630:     	ldr	q0, [x22, #0x60]
100840634:     	str	q0, [sp, #0x20]
100840638:     	ldr	x25, [x22, #0x70]
10084063c:     	stp	xzr, xzr, [x22, #0x68]
100840640:     	str	xzr, [x22, #0x60]
100840644:     	cbz	x25, 0x100840684 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x37c>
100840648:     	ldr	x8, [x25, #0x18]
10084064c:     	cmp	x8, x23
100840650:     	b.eq	0x100840698 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x390>
100840654:     	mov	x0, x23
100840658:     	mov	w1, #0x12               ; =18
10084065c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100840660:     	mov	x24, x0
100840664:     	str	x25, [x0, #0x10]
100840668:     	ldr	x8, [x25]
10084066c:     	cbnz	x8, 0x10084069c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x394>
100840670:     	ldr	x8, [x25, #0x8]
100840674:     	ldr	x8, [x8, #0x30]
100840678:     	mov	x0, x25
10084067c:     	blr	x8
100840680:     	b	0x10084069c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x394>
100840684:     	mov	x0, x23
100840688:     	mov	w1, #0x12               ; =18
10084068c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100840690:     	mov	x24, x0
100840694:     	b	0x10084069c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x394>
100840698:     	mov	x24, x25
10084069c:     	stp	x20, x19, [sp, #0x8]
1008406a0:     	str	x21, [sp]
1008406a4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008406a8:     	add	x1, x1, #0x97d
1008406ac:     	mov	x0, x23
1008406b0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008406b4:     	ldr	x0, [x26, #0x1e8]
1008406b8:     	cmp	x23, x0
1008406bc:     	b.ne	0x1008406e0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x3d8>
1008406c0:     	ldr	x8, [x0]
1008406c4:     	subs	x8, x8, #0x1
1008406c8:     	str	x8, [x0]
1008406cc:     	b.ne	0x1008406dc <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x3d4>
1008406d0:     	ldr	x8, [x0, #0x8]
1008406d4:     	ldr	x8, [x8, #0x30]
1008406d8:     	blr	x8
1008406dc:     	str	xzr, [x26, #0x1e8]
1008406e0:     	ldr	x8, [x22, #0x38]
1008406e4:     	ldr	x9, [x8, #0x8]
1008406e8:     	ldp	x23, x9, [x9, #0x28]
1008406ec:     	str	x9, [x8, #0x8]
1008406f0:     	mov	w8, #-0x1               ; =-1
1008406f4:     	str	w8, [x23, #0x40]
1008406f8:     	ldr	x0, [x23, #0x10]
1008406fc:     	cbz	x0, 0x100840714 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x40c>
100840700:     	str	xzr, [x23, #0x10]
100840704:     	ldr	x8, [x0]
100840708:     	subs	x8, x8, #0x1
10084070c:     	str	x8, [x0]
100840710:     	b.eq	0x100840774 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x46c>
100840714:     	ldr	x8, [x23]
100840718:     	subs	x8, x8, #0x1
10084071c:     	str	x8, [x23]
100840720:     	b.eq	0x100840790 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x488>
100840724:     	str	xzr, [x23, #0x88]
100840728:     	ldr	x8, [x21]
10084072c:     	subs	x8, x8, #0x1
100840730:     	str	x8, [x21]
100840734:     	b.eq	0x1008407b4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x4ac>
100840738:     	ldr	x8, [x20]
10084073c:     	subs	x8, x8, #0x1
100840740:     	str	x8, [x20]
100840744:     	b.eq	0x1008407d4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x4cc>
100840748:     	ldr	x8, [x19]
10084074c:     	subs	x8, x8, #0x1
100840750:     	str	x8, [x19]
100840754:     	b.eq	0x1008407f4 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x4ec>
100840758:     	ldp	x0, x20, [x22, #0x60]
10084075c:     	ldr	x19, [x22, #0x70]
100840760:     	ldr	q0, [sp, #0x20]
100840764:     	str	q0, [x22, #0x60]
100840768:     	str	x24, [x22, #0x70]
10084076c:     	cbnz	x0, 0x10084081c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x514>
100840770:     	b	0x100840838 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x530>
100840774:     	ldr	x8, [x0, #0x8]
100840778:     	ldr	x8, [x8, #0x30]
10084077c:     	blr	x8
100840780:     	ldr	x8, [x23]
100840784:     	subs	x8, x8, #0x1
100840788:     	str	x8, [x23]
10084078c:     	b.ne	0x100840724 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x41c>
100840790:     	ldr	x8, [x23, #0x8]
100840794:     	ldr	x8, [x8, #0x30]
100840798:     	mov	x0, x23
10084079c:     	blr	x8
1008407a0:     	str	xzr, [x23, #0x88]
1008407a4:     	ldr	x8, [x21]
1008407a8:     	subs	x8, x8, #0x1
1008407ac:     	str	x8, [x21]
1008407b0:     	b.ne	0x100840738 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x430>
1008407b4:     	ldr	x8, [x21, #0x8]
1008407b8:     	ldr	x8, [x8, #0x30]
1008407bc:     	mov	x0, x21
1008407c0:     	blr	x8
1008407c4:     	ldr	x8, [x20]
1008407c8:     	subs	x8, x8, #0x1
1008407cc:     	str	x8, [x20]
1008407d0:     	b.ne	0x100840748 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x440>
1008407d4:     	ldr	x8, [x20, #0x8]
1008407d8:     	ldr	x8, [x8, #0x30]
1008407dc:     	mov	x0, x20
1008407e0:     	blr	x8
1008407e4:     	ldr	x8, [x19]
1008407e8:     	subs	x8, x8, #0x1
1008407ec:     	str	x8, [x19]
1008407f0:     	b.ne	0x100840758 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x450>
1008407f4:     	ldr	x8, [x19, #0x8]
1008407f8:     	ldr	x8, [x8, #0x30]
1008407fc:     	mov	x0, x19
100840800:     	blr	x8
100840804:     	ldp	x0, x20, [x22, #0x60]
100840808:     	ldr	x19, [x22, #0x70]
10084080c:     	ldr	q0, [sp, #0x20]
100840810:     	str	q0, [x22, #0x60]
100840814:     	str	x24, [x22, #0x70]
100840818:     	cbz	x0, 0x100840838 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x530>
10084081c:     	ldr	x8, [x0]
100840820:     	subs	x8, x8, #0x1
100840824:     	str	x8, [x0]
100840828:     	b.ne	0x100840838 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x530>
10084082c:     	ldr	x8, [x0, #0x8]
100840830:     	ldr	x8, [x8, #0x30]
100840834:     	blr	x8
100840838:     	cbz	x20, 0x10084085c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x554>
10084083c:     	ldr	x8, [x20]
100840840:     	subs	x8, x8, #0x1
100840844:     	str	x8, [x20]
100840848:     	b.ne	0x10084085c <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x554>
10084084c:     	ldr	x8, [x20, #0x8]
100840850:     	ldr	x8, [x8, #0x30]
100840854:     	mov	x0, x20
100840858:     	blr	x8
10084085c:     	mov	x23, #0x0               ; =0
100840860:     	cbz	x19, 0x100840884 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x57c>
100840864:     	ldr	x8, [x19]
100840868:     	subs	x8, x8, #0x1
10084086c:     	str	x8, [x19]
100840870:     	b.ne	0x100840884 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x57c>
100840874:     	ldr	x8, [x19, #0x8]
100840878:     	ldr	x8, [x8, #0x30]
10084087c:     	mov	x0, x19
100840880:     	blr	x8
100840884:     	ldr	x8, [sp, #0x48]
100840888:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084088c:     	ldr	x9, [x9, #0x10]
100840890:     	ldr	x9, [x9]
100840894:     	cmp	x9, x8
100840898:     	b.ne	0x1008408c0 <_impl_backend$services$custom_provider_agent_review$$$function__2__agent_profile_has_async_result+0x5b8>
10084089c:     	mov	x0, x23
1008408a0:     	ldp	x29, x30, [sp, #0xa0]
1008408a4:     	ldp	x20, x19, [sp, #0x90]
1008408a8:     	ldp	x22, x21, [sp, #0x80]
1008408ac:     	ldp	x24, x23, [sp, #0x70]
1008408b0:     	ldp	x26, x25, [sp, #0x60]
1008408b4:     	ldp	x28, x27, [sp, #0x50]
1008408b8:     	add	sp, sp, #0xb0
1008408bc:     	ret
1008408c0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001008408c4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature>:
1008408c4:     	sub	sp, sp, #0x170
1008408c8:     	stp	x28, x27, [sp, #0x110]
1008408cc:     	stp	x26, x25, [sp, #0x120]
1008408d0:     	stp	x24, x23, [sp, #0x130]
1008408d4:     	stp	x22, x21, [sp, #0x140]
1008408d8:     	stp	x20, x19, [sp, #0x150]
1008408dc:     	stp	x29, x30, [sp, #0x160]
1008408e0:     	add	x29, sp, #0x160
1008408e4:     	mov	x22, x0
1008408e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008408ec:     	ldr	x8, [x8, #0x10]
1008408f0:     	ldr	x8, [x8]
1008408f4:     	stur	x8, [x29, #-0x60]
1008408f8:     	ldp	x21, x8, [x2]
1008408fc:     	str	x8, [sp, #0x58]
100840900:     	ldr	x19, [x2, #0x10]
100840904:     	stp	xzr, xzr, [x29, #-0xa0]
100840908:     	stur	xzr, [x29, #-0x90]
10084090c:     	adrp	x27, 0x102606000 <__MergedGlobals.82+0x288>
100840910:     	ldr	x23, [x27, #0x1f0]
100840914:     	cbz	x23, 0x100840954 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x90>
100840918:     	ldr	x8, [x23]
10084091c:     	cmp	x8, #0x2
100840920:     	b.lt	0x100840930 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x6c>
100840924:     	sub	x8, x8, #0x1
100840928:     	str	x8, [x23]
10084092c:     	b	0x100840954 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x90>
100840930:     	ldr	x9, [x23, #0x10]
100840934:     	cbz	x9, 0x10084097c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xb8>
100840938:     	subs	x8, x8, #0x1
10084093c:     	str	x8, [x23]
100840940:     	b.ne	0x100840954 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x90>
100840944:     	ldr	x8, [x23, #0x8]
100840948:     	ldr	x8, [x8, #0x30]
10084094c:     	mov	x0, x23
100840950:     	blr	x8
100840954:     	adrp	x24, 0x102606000 <__MergedGlobals.82+0x288>
100840958:     	add	x24, x24, #0x1a8
10084095c:     	ldr	x1, [x24]
100840960:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100840964:     	ldr	x2, [x8, #0xb20]
100840968:     	mov	x0, x22
10084096c:     	mov	w3, #0x30               ; =48
100840970:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100840974:     	mov	x23, x0
100840978:     	str	x0, [x24, #0x48]
10084097c:     	ldr	x9, [x22, #0x38]
100840980:     	add	x10, x23, #0x58
100840984:     	ldr	x8, [x9, #0x8]
100840988:     	str	x8, [x23, #0x88]
10084098c:     	str	x10, [x9, #0x8]
100840990:     	cbz	x8, 0x1008409dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x118>
100840994:     	ldrb	w9, [x8, #0x45]
100840998:     	cmp	w9, #0x1
10084099c:     	b.eq	0x1008409bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf8>
1008409a0:     	ldr	x9, [x8, #0x38]
1008409a4:     	ldr	x10, [x8, #0x20]
1008409a8:     	ldrsw	x11, [x10, #0xa8]
1008409ac:     	add	x10, x10, x11, lsl #1
1008409b0:     	add	x10, x10, #0xb8
1008409b4:     	cmp	x9, x10
1008409b8:     	b.lo	0x1008409dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x118>
1008409bc:     	ldr	x9, [x23, #0x80]
1008409c0:     	cbz	x9, 0x1008409dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x118>
1008409c4:     	ldr	x8, [x8, #0x28]
1008409c8:     	str	x8, [x9, #0x10]
1008409cc:     	cbz	x8, 0x1008409dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x118>
1008409d0:     	ldr	x9, [x8]
1008409d4:     	add	x9, x9, #0x1
1008409d8:     	str	x9, [x8]
1008409dc:     	str	wzr, [x23, #0x40]
1008409e0:     	ldr	x8, [x23]
1008409e4:     	add	x8, x8, #0x1
1008409e8:     	str	x8, [x23]
1008409ec:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008409f0:     	ldr	x0, [x0, #0x3a0]
1008409f4:     	cmp	x19, x0
1008409f8:     	b.eq	0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
1008409fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840a00:     	ldr	x8, [x8, #0x380]
100840a04:     	cmp	x19, x8
100840a08:     	b.eq	0x100840ab8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1f4>
100840a0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840a10:     	ldr	x8, [x8, #0x388]
100840a14:     	cmp	x19, x8
100840a18:     	b.eq	0x100840ab8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1f4>
100840a1c:     	ldr	x8, [x19, #0x8]
100840a20:     	ldr	x9, [x8, #0x60]
100840a24:     	cbz	x9, 0x100840a4c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x188>
100840a28:     	ldr	x9, [x9, #0x48]
100840a2c:     	cbz	x9, 0x100840a4c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x188>
100840a30:     	mov	x0, x19
100840a34:     	blr	x9
100840a38:     	sxtw	x8, w0
100840a3c:     	mov	x0, x19
100840a40:     	cmp	x8, #0x0
100840a44:     	b.gt	0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
100840a48:     	b	0x100840aa8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1e4>
100840a4c:     	ldr	x9, [x8, #0x70]
100840a50:     	cbz	x9, 0x100840a78 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1b4>
100840a54:     	ldr	x9, [x9]
100840a58:     	cbz	x9, 0x100840a78 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1b4>
100840a5c:     	mov	x0, x19
100840a60:     	blr	x9
100840a64:     	mov	x8, x0
100840a68:     	mov	x0, x19
100840a6c:     	cmp	x8, #0x0
100840a70:     	b.gt	0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
100840a74:     	b	0x100840aa8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1e4>
100840a78:     	ldr	x8, [x8, #0x68]
100840a7c:     	mov	x0, x19
100840a80:     	cbz	x8, 0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
100840a84:     	ldr	x8, [x8]
100840a88:     	mov	x0, x19
100840a8c:     	cbz	x8, 0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
100840a90:     	mov	x0, x19
100840a94:     	blr	x8
100840a98:     	mov	x8, x0
100840a9c:     	mov	x0, x19
100840aa0:     	cmp	x8, #0x0
100840aa4:     	b.gt	0x100840ac4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x200>
100840aa8:     	cbz	x8, 0x100840ab8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1f4>
100840aac:     	mov	x20, x27
100840ab0:     	mov	x24, #0x0               ; =0
100840ab4:     	b	0x100841020 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x75c>
100840ab8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100840abc:     	add	x8, x8, #0xf78
100840ac0:     	ldr	x0, [x8, #0x48]
100840ac4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100840ac8:     	mov	x24, x0
100840acc:     	cbz	x0, 0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840ad0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840ad4:     	ldr	x2, [x8, #0x240]
100840ad8:     	mov	x0, x22
100840adc:     	mov	x1, x24
100840ae0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840ae4:     	mov	x25, x0
100840ae8:     	ldr	x8, [x24]
100840aec:     	subs	x8, x8, #0x1
100840af0:     	str	x8, [x24]
100840af4:     	b.eq	0x100840b00 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x23c>
100840af8:     	cbnz	x25, 0x100840b14 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x250>
100840afc:     	b	0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840b00:     	ldr	x8, [x24, #0x8]
100840b04:     	ldr	x8, [x8, #0x30]
100840b08:     	mov	x0, x24
100840b0c:     	blr	x8
100840b10:     	cbz	x25, 0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840b14:     	mov	w8, #0x16               ; =22
100840b18:     	str	w8, [x23, #0x28]
100840b1c:     	mov	x0, x22
100840b20:     	mov	x1, x25
100840b24:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100840b28:     	mov	x24, x0
100840b2c:     	ldr	x8, [x25]
100840b30:     	subs	x8, x8, #0x1
100840b34:     	str	x8, [x25]
100840b38:     	b.eq	0x100840b44 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x280>
100840b3c:     	cbnz	x24, 0x100840b58 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x294>
100840b40:     	b	0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840b44:     	ldr	x8, [x25, #0x8]
100840b48:     	ldr	x8, [x8, #0x30]
100840b4c:     	mov	x0, x25
100840b50:     	blr	x8
100840b54:     	cbz	x24, 0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840b58:     	adrp	x28, 0x102606000 <__MergedGlobals.82+0x288>
100840b5c:     	ldr	x2, [x28, #0x248]
100840b60:     	mov	x0, x22
100840b64:     	mov	x1, x24
100840b68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840b6c:     	mov	x25, x0
100840b70:     	ldr	x8, [x24]
100840b74:     	subs	x8, x8, #0x1
100840b78:     	str	x8, [x24]
100840b7c:     	b.eq	0x100840b88 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x2c4>
100840b80:     	cbnz	x25, 0x100840b9c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x2d8>
100840b84:     	b	0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840b88:     	ldr	x8, [x24, #0x8]
100840b8c:     	ldr	x8, [x8, #0x30]
100840b90:     	mov	x0, x24
100840b94:     	blr	x8
100840b98:     	cbz	x25, 0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840b9c:     	mov	w8, #0x16               ; =22
100840ba0:     	str	w8, [x23, #0x28]
100840ba4:     	mov	x0, x22
100840ba8:     	mov	x1, x25
100840bac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100840bb0:     	mov	x24, x0
100840bb4:     	ldr	x8, [x25]
100840bb8:     	subs	x8, x8, #0x1
100840bbc:     	str	x8, [x25]
100840bc0:     	b.eq	0x100840bcc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x308>
100840bc4:     	cbnz	x24, 0x100840be0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x31c>
100840bc8:     	b	0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840bcc:     	ldr	x8, [x25, #0x8]
100840bd0:     	ldr	x8, [x8, #0x30]
100840bd4:     	mov	x0, x25
100840bd8:     	blr	x8
100840bdc:     	cbz	x24, 0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840be0:     	adrp	x20, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100840be4:     	add	x20, x20, #0xf78
100840be8:     	ldr	x2, [x20, #0x348]
100840bec:     	mov	x0, x22
100840bf0:     	mov	x1, x24
100840bf4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840bf8:     	mov	x25, x0
100840bfc:     	ldr	x8, [x24]
100840c00:     	subs	x8, x8, #0x1
100840c04:     	str	x8, [x24]
100840c08:     	b.ne	0x100840c1c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x358>
100840c0c:     	ldr	x8, [x24, #0x8]
100840c10:     	ldr	x8, [x8, #0x30]
100840c14:     	mov	x0, x24
100840c18:     	blr	x8
100840c1c:     	cbz	x25, 0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840c20:     	mov	w8, #0x16               ; =22
100840c24:     	str	w8, [x23, #0x28]
100840c28:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840c2c:     	ldr	x2, [x8, #0x280]
100840c30:     	mov	x0, x22
100840c34:     	mov	x1, x25
100840c38:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100840c3c:     	mov	x24, x0
100840c40:     	ldr	x8, [x25]
100840c44:     	subs	x8, x8, #0x1
100840c48:     	str	x8, [x25]
100840c4c:     	b.ne	0x100840c60 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x39c>
100840c50:     	ldr	x8, [x25, #0x8]
100840c54:     	ldr	x8, [x8, #0x30]
100840c58:     	mov	x0, x25
100840c5c:     	blr	x8
100840c60:     	cbz	x24, 0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840c64:     	ldr	x8, [x24, #0x8]
100840c68:     	ldr	x9, [x8, #0x70]
100840c6c:     	cbz	x9, 0x100840ca4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x3e0>
100840c70:     	ldr	x9, [x9, #0x8]
100840c74:     	cbz	x9, 0x100840ca4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x3e0>
100840c78:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840c7c:     	ldr	x10, [x10, #0x230]
100840c80:     	cmp	x8, x10
100840c84:     	b.eq	0x100840d68 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x4a4>
100840c88:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840c8c:     	ldr	x10, [x10, #0x2c0]
100840c90:     	cmp	x8, x10
100840c94:     	b.eq	0x100840d8c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x4c8>
100840c98:     	ldr	x1, [x20, #0x10]
100840c9c:     	mov	x0, x24
100840ca0:     	b	0x100840cbc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x3f8>
100840ca4:     	ldr	x9, [x8, #0x68]
100840ca8:     	cbz	x9, 0x100840cc8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x404>
100840cac:     	ldr	x9, [x9, #0x18]
100840cb0:     	cbz	x9, 0x100840cc8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x404>
100840cb4:     	mov	x0, x24
100840cb8:     	mov	x1, #0x0                ; =0
100840cbc:     	blr	x9
100840cc0:     	mov	x25, x0
100840cc4:     	b	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840cc8:     	ldrb	w8, [x8, #0xab]
100840ccc:     	tbnz	w8, #0x7, 0x100840ce8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x424>
100840cd0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100840cd4:     	add	x0, x0, #0xa31
100840cd8:     	mov	x1, x24
100840cdc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100840ce0:     	mov	x25, #0x0               ; =0
100840ce4:     	b	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840ce8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840cec:     	ldr	x8, [x8, #0x2b8]
100840cf0:     	cmp	x24, x8
100840cf4:     	b.eq	0x100840da8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x4e4>
100840cf8:     	ldr	x2, [x20, #0x310]
100840cfc:     	mov	x0, x22
100840d00:     	mov	x1, x24
100840d04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840d08:     	cbz	x0, 0x100840ea4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x5e0>
100840d0c:     	mov	x28, x0
100840d10:     	mov	x0, #0x0                ; =0
100840d14:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100840d18:     	mov	x26, x0
100840d1c:     	mov	x0, x22
100840d20:     	mov	x1, x28
100840d24:     	mov	x2, x26
100840d28:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100840d2c:     	mov	x25, x0
100840d30:     	ldr	x8, [x28]
100840d34:     	subs	x8, x8, #0x1
100840d38:     	str	x8, [x28]
100840d3c:     	b.ne	0x100840d50 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x48c>
100840d40:     	ldr	x8, [x28, #0x8]
100840d44:     	ldr	x8, [x8, #0x30]
100840d48:     	mov	x0, x28
100840d4c:     	blr	x8
100840d50:     	ldr	x8, [x26]
100840d54:     	subs	x8, x8, #0x1
100840d58:     	str	x8, [x26]
100840d5c:     	adrp	x28, 0x102606000 <__MergedGlobals.82+0x288>
100840d60:     	b.ne	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840d64:     	b	0x100840dd8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x514>
100840d68:     	ldr	x8, [x24, #0x10]
100840d6c:     	cmp	x8, #0x0
100840d70:     	b.le	0x100840dec <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x528>
100840d74:     	ldr	x8, [x24, #0x18]
100840d78:     	ldr	x25, [x8]
100840d7c:     	ldr	x8, [x25]
100840d80:     	add	x8, x8, #0x1
100840d84:     	str	x8, [x25]
100840d88:     	b	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840d8c:     	ldr	x8, [x10, #0x68]
100840d90:     	ldr	x8, [x8, #0x18]
100840d94:     	mov	x0, x24
100840d98:     	mov	x1, #0x0                ; =0
100840d9c:     	blr	x8
100840da0:     	mov	x25, x0
100840da4:     	b	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840da8:     	mov	x0, #0x0                ; =0
100840dac:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100840db0:     	mov	x26, x0
100840db4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840db8:     	ldr	x0, [x0, #0x2b8]
100840dbc:     	mov	x1, x26
100840dc0:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100840dc4:     	mov	x25, x0
100840dc8:     	ldr	x8, [x26]
100840dcc:     	subs	x8, x8, #0x1
100840dd0:     	str	x8, [x26]
100840dd4:     	b.ne	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840dd8:     	ldr	x8, [x26, #0x8]
100840ddc:     	ldr	x8, [x8, #0x30]
100840de0:     	mov	x0, x26
100840de4:     	blr	x8
100840de8:     	b	0x100840ecc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x608>
100840dec:     	mov	x28, x20
100840df0:     	mov	x20, x27
100840df4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840df8:     	ldr	x8, [x8, #0x120]
100840dfc:     	ldr	x27, [x8]
100840e00:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100840e04:     	add	x0, x0, #0xa52
100840e08:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
100840e0c:     	mov	x8, x0
100840e10:     	ldp	x0, x26, [x22, #0x60]
100840e14:     	ldr	x25, [x22, #0x70]
100840e18:     	str	x27, [x22, #0x60]
100840e1c:     	ldr	x9, [x27]
100840e20:     	add	x9, x9, #0x1
100840e24:     	str	x9, [x27]
100840e28:     	stp	x8, xzr, [x22, #0x68]
100840e2c:     	cbz	x0, 0x100840e4c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x588>
100840e30:     	ldr	x8, [x0]
100840e34:     	subs	x8, x8, #0x1
100840e38:     	str	x8, [x0]
100840e3c:     	b.ne	0x100840e4c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x588>
100840e40:     	ldr	x8, [x0, #0x8]
100840e44:     	ldr	x8, [x8, #0x30]
100840e48:     	blr	x8
100840e4c:     	cbz	x26, 0x100840e70 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x5ac>
100840e50:     	ldr	x8, [x26]
100840e54:     	subs	x8, x8, #0x1
100840e58:     	str	x8, [x26]
100840e5c:     	b.ne	0x100840e70 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x5ac>
100840e60:     	ldr	x8, [x26, #0x8]
100840e64:     	ldr	x8, [x8, #0x30]
100840e68:     	mov	x0, x26
100840e6c:     	blr	x8
100840e70:     	mov	x27, x20
100840e74:     	cbz	x25, 0x100840ec4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x600>
100840e78:     	ldr	x8, [x25]
100840e7c:     	subs	x8, x8, #0x1
100840e80:     	str	x8, [x25]
100840e84:     	mov	x20, x28
100840e88:     	b.ne	0x100840e9c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x5d8>
100840e8c:     	ldr	x8, [x25, #0x8]
100840e90:     	ldr	x8, [x8, #0x30]
100840e94:     	mov	x0, x25
100840e98:     	blr	x8
100840e9c:     	mov	x25, #0x0               ; =0
100840ea0:     	b	0x100840ec8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x604>
100840ea4:     	ldr	x2, [x24, #0x18]
100840ea8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100840eac:     	ldr	x8, [x8, #0x1c0]
100840eb0:     	ldr	x0, [x8]
100840eb4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100840eb8:     	add	x1, x1, #0xa12
100840ebc:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100840ec0:     	b	0x100840ce0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x41c>
100840ec4:     	mov	x20, x28
100840ec8:     	adrp	x28, 0x102606000 <__MergedGlobals.82+0x288>
100840ecc:     	ldr	x8, [x24]
100840ed0:     	subs	x8, x8, #0x1
100840ed4:     	str	x8, [x24]
100840ed8:     	b.ne	0x100840eec <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x628>
100840edc:     	ldr	x8, [x24, #0x8]
100840ee0:     	ldr	x8, [x8, #0x30]
100840ee4:     	mov	x0, x24
100840ee8:     	blr	x8
100840eec:     	cbz	x25, 0x100841028 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x764>
100840ef0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840ef4:     	ldr	x2, [x8, #0x288]
100840ef8:     	mov	x0, x22
100840efc:     	mov	x1, x25
100840f00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840f04:     	mov	x26, x0
100840f08:     	ldr	x8, [x25]
100840f0c:     	subs	x8, x8, #0x1
100840f10:     	str	x8, [x25]
100840f14:     	b.ne	0x100840f28 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x664>
100840f18:     	ldr	x8, [x25, #0x8]
100840f1c:     	ldr	x8, [x8, #0x30]
100840f20:     	mov	x0, x25
100840f24:     	blr	x8
100840f28:     	cbz	x26, 0x100841368 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xaa4>
100840f2c:     	mov	w8, #0x16               ; =22
100840f30:     	str	w8, [x23, #0x28]
100840f34:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840f38:     	ldr	x2, [x8, #0x290]
100840f3c:     	mov	x0, x22
100840f40:     	mov	x1, x26
100840f44:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100840f48:     	mov	x24, x0
100840f4c:     	ldr	x8, [x26]
100840f50:     	subs	x8, x8, #0x1
100840f54:     	str	x8, [x26]
100840f58:     	b.ne	0x100840f6c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x6a8>
100840f5c:     	ldr	x8, [x26, #0x8]
100840f60:     	ldr	x8, [x8, #0x30]
100840f64:     	mov	x0, x26
100840f68:     	blr	x8
100840f6c:     	cbz	x24, 0x10084101c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x758>
100840f70:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100840f74:     	ldr	x2, [x8, #0x298]
100840f78:     	mov	x0, x22
100840f7c:     	mov	x1, x21
100840f80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840f84:     	mov	x26, x0
100840f88:     	cbz	x0, 0x100841010 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x74c>
100840f8c:     	ldr	x2, [x20, #0x160]
100840f90:     	mov	x0, x22
100840f94:     	mov	x1, x26
100840f98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100840f9c:     	mov	x25, x0
100840fa0:     	ldr	x8, [x26]
100840fa4:     	subs	x8, x8, #0x1
100840fa8:     	str	x8, [x26]
100840fac:     	b.ne	0x100840fc0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x6fc>
100840fb0:     	ldr	x8, [x26, #0x8]
100840fb4:     	ldr	x8, [x8, #0x30]
100840fb8:     	mov	x0, x26
100840fbc:     	blr	x8
100840fc0:     	cbz	x25, 0x100841378 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xab4>
100840fc4:     	ldr	x8, [x20]
100840fc8:     	mov	w9, #0x17               ; =23
100840fcc:     	str	w9, [x23, #0x28]
100840fd0:     	ldr	x9, [sp, #0x58]
100840fd4:     	stp	x9, x8, [x29, #-0x80]
100840fd8:     	sub	x2, x29, #0x80
100840fdc:     	mov	x0, x22
100840fe0:     	mov	x1, x25
100840fe4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100840fe8:     	mov	x26, x0
100840fec:     	ldr	x8, [x25]
100840ff0:     	subs	x8, x8, #0x1
100840ff4:     	str	x8, [x25]
100840ff8:     	b.ne	0x10084100c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x748>
100840ffc:     	ldr	x8, [x25, #0x8]
100841000:     	ldr	x8, [x8, #0x30]
100841004:     	mov	x0, x25
100841008:     	blr	x8
10084100c:     	cbnz	x26, 0x1008413a0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xadc>
100841010:     	mov	x20, x27
100841014:     	mov	x25, #0x0               ; =0
100841018:     	b	0x100841380 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xabc>
10084101c:     	mov	x20, x27
100841020:     	mov	x25, #0x0               ; =0
100841024:     	b	0x100841030 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x76c>
100841028:     	mov	x20, x27
10084102c:     	mov	x24, #0x0               ; =0
100841030:     	mov	x26, #0x0               ; =0
100841034:     	ldr	q0, [x22, #0x60]
100841038:     	stur	q0, [x29, #-0xa0]
10084103c:     	ldr	x27, [x22, #0x70]
100841040:     	stur	x27, [x29, #-0x90]
100841044:     	stp	xzr, xzr, [x22, #0x68]
100841048:     	str	xzr, [x22, #0x60]
10084104c:     	mov	w28, #0x16              ; =22
100841050:     	cbz	x27, 0x100841088 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x7c4>
100841054:     	ldr	x8, [x27, #0x18]
100841058:     	cmp	x8, x23
10084105c:     	b.eq	0x1008410c8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x804>
100841060:     	mov	x0, x23
100841064:     	mov	x1, x28
100841068:     	bl	0x102443930 <_MAKE_TRACEBACK>
10084106c:     	str	x27, [x0, #0x10]
100841070:     	ldr	x8, [x27]
100841074:     	add	x8, x8, #0x1
100841078:     	str	x8, [x27]
10084107c:     	ldur	x8, [x29, #-0x90]
100841080:     	cbnz	x8, 0x10084109c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x7d8>
100841084:     	b	0x1008410c4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x800>
100841088:     	mov	x0, x23
10084108c:     	mov	x1, x28
100841090:     	bl	0x102443930 <_MAKE_TRACEBACK>
100841094:     	ldur	x8, [x29, #-0x90]
100841098:     	cbz	x8, 0x1008410c4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x800>
10084109c:     	ldr	x9, [x8]
1008410a0:     	subs	x9, x9, #0x1
1008410a4:     	str	x9, [x8]
1008410a8:     	b.ne	0x1008410c4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x800>
1008410ac:     	ldr	x9, [x8, #0x8]
1008410b0:     	ldr	x9, [x9, #0x30]
1008410b4:     	mov	x27, x0
1008410b8:     	mov	x0, x8
1008410bc:     	blr	x9
1008410c0:     	mov	x0, x27
1008410c4:     	stur	x0, [x29, #-0x90]
1008410c8:     	stp	x26, x25, [sp, #0x20]
1008410cc:     	stp	x19, x24, [sp, #0x10]
1008410d0:     	ldr	x27, [sp, #0x58]
1008410d4:     	stp	x21, x27, [sp]
1008410d8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008410dc:     	add	x1, x1, #0xd69
1008410e0:     	mov	x0, x23
1008410e4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008410e8:     	ldr	x0, [x20, #0x1f0]
1008410ec:     	cmp	x23, x0
1008410f0:     	b.ne	0x100841114 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x850>
1008410f4:     	ldr	x8, [x0]
1008410f8:     	subs	x8, x8, #0x1
1008410fc:     	str	x8, [x0]
100841100:     	b.ne	0x100841110 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x84c>
100841104:     	ldr	x8, [x0, #0x8]
100841108:     	ldr	x8, [x8, #0x30]
10084110c:     	blr	x8
100841110:     	str	xzr, [x20, #0x1f0]
100841114:     	ldr	x8, [x22, #0x38]
100841118:     	ldr	x9, [x8, #0x8]
10084111c:     	ldp	x23, x9, [x9, #0x28]
100841120:     	str	x9, [x8, #0x8]
100841124:     	mov	w8, #-0x1               ; =-1
100841128:     	str	w8, [x23, #0x40]
10084112c:     	ldr	x0, [x23, #0x10]
100841130:     	cbz	x0, 0x100841148 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x884>
100841134:     	str	xzr, [x23, #0x10]
100841138:     	ldr	x8, [x0]
10084113c:     	subs	x8, x8, #0x1
100841140:     	str	x8, [x0]
100841144:     	b.eq	0x100841348 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xa84>
100841148:     	ldr	x8, [x23]
10084114c:     	subs	x8, x8, #0x1
100841150:     	str	x8, [x23]
100841154:     	b.ne	0x100841168 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x8a4>
100841158:     	ldr	x8, [x23, #0x8]
10084115c:     	ldr	x8, [x8, #0x30]
100841160:     	mov	x0, x23
100841164:     	blr	x8
100841168:     	str	xzr, [x23, #0x88]
10084116c:     	ldur	q0, [x29, #-0xa0]
100841170:     	str	q0, [sp, #0x60]
100841174:     	ldur	x8, [x29, #-0x90]
100841178:     	str	x8, [sp, #0x70]
10084117c:     	stp	xzr, xzr, [x29, #-0xa0]
100841180:     	stur	xzr, [x29, #-0x90]
100841184:     	cbz	x24, 0x1008411a8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x8e4>
100841188:     	ldr	x8, [x24]
10084118c:     	subs	x8, x8, #0x1
100841190:     	str	x8, [x24]
100841194:     	b.ne	0x1008411a8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x8e4>
100841198:     	ldr	x8, [x24, #0x8]
10084119c:     	ldr	x8, [x8, #0x30]
1008411a0:     	mov	x0, x24
1008411a4:     	blr	x8
1008411a8:     	cbz	x26, 0x1008411cc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x908>
1008411ac:     	ldr	x8, [x26]
1008411b0:     	subs	x8, x8, #0x1
1008411b4:     	str	x8, [x26]
1008411b8:     	b.ne	0x1008411cc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x908>
1008411bc:     	ldr	x8, [x26, #0x8]
1008411c0:     	ldr	x8, [x8, #0x30]
1008411c4:     	mov	x0, x26
1008411c8:     	blr	x8
1008411cc:     	cbz	x25, 0x1008411f0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x92c>
1008411d0:     	ldr	x8, [x25]
1008411d4:     	subs	x8, x8, #0x1
1008411d8:     	str	x8, [x25]
1008411dc:     	b.ne	0x1008411f0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x92c>
1008411e0:     	ldr	x8, [x25, #0x8]
1008411e4:     	ldr	x8, [x8, #0x30]
1008411e8:     	mov	x0, x25
1008411ec:     	blr	x8
1008411f0:     	ldr	q0, [sp, #0x60]
1008411f4:     	stur	q0, [x29, #-0xa0]
1008411f8:     	ldr	x8, [sp, #0x70]
1008411fc:     	stur	x8, [x29, #-0x90]
100841200:     	ldr	x8, [x21]
100841204:     	subs	x8, x8, #0x1
100841208:     	str	x8, [x21]
10084120c:     	b.eq	0x1008412f4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xa30>
100841210:     	ldr	x8, [x27]
100841214:     	subs	x8, x8, #0x1
100841218:     	str	x8, [x27]
10084121c:     	b.eq	0x100841314 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xa50>
100841220:     	ldr	x8, [x19]
100841224:     	subs	x8, x8, #0x1
100841228:     	str	x8, [x19]
10084122c:     	b.eq	0x100841334 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xa70>
100841230:     	ldur	x8, [x29, #-0x90]
100841234:     	ldp	x0, x20, [x22, #0x60]
100841238:     	ldr	x19, [x22, #0x70]
10084123c:     	ldur	q0, [x29, #-0xa0]
100841240:     	str	q0, [x22, #0x60]
100841244:     	str	x8, [x22, #0x70]
100841248:     	cbz	x0, 0x100841268 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9a4>
10084124c:     	ldr	x8, [x0]
100841250:     	subs	x8, x8, #0x1
100841254:     	str	x8, [x0]
100841258:     	b.ne	0x100841268 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9a4>
10084125c:     	ldr	x8, [x0, #0x8]
100841260:     	ldr	x8, [x8, #0x30]
100841264:     	blr	x8
100841268:     	cbz	x20, 0x10084128c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9c8>
10084126c:     	ldr	x8, [x20]
100841270:     	subs	x8, x8, #0x1
100841274:     	str	x8, [x20]
100841278:     	b.ne	0x10084128c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9c8>
10084127c:     	ldr	x8, [x20, #0x8]
100841280:     	ldr	x8, [x8, #0x30]
100841284:     	mov	x0, x20
100841288:     	blr	x8
10084128c:     	mov	x0, #0x0                ; =0
100841290:     	cbz	x19, 0x1008412bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9f8>
100841294:     	ldr	x8, [x19]
100841298:     	subs	x8, x8, #0x1
10084129c:     	str	x8, [x19]
1008412a0:     	b.ne	0x1008412bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9f8>
1008412a4:     	ldr	x8, [x19, #0x8]
1008412a8:     	ldr	x8, [x8, #0x30]
1008412ac:     	mov	x20, x0
1008412b0:     	mov	x0, x19
1008412b4:     	blr	x8
1008412b8:     	mov	x0, x20
1008412bc:     	ldur	x8, [x29, #-0x60]
1008412c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008412c4:     	ldr	x9, [x9, #0x10]
1008412c8:     	ldr	x9, [x9]
1008412cc:     	cmp	x9, x8
1008412d0:     	b.ne	0x1008419b8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x10f4>
1008412d4:     	ldp	x29, x30, [sp, #0x160]
1008412d8:     	ldp	x20, x19, [sp, #0x150]
1008412dc:     	ldp	x22, x21, [sp, #0x140]
1008412e0:     	ldp	x24, x23, [sp, #0x130]
1008412e4:     	ldp	x26, x25, [sp, #0x120]
1008412e8:     	ldp	x28, x27, [sp, #0x110]
1008412ec:     	add	sp, sp, #0x170
1008412f0:     	ret
1008412f4:     	ldr	x8, [x21, #0x8]
1008412f8:     	ldr	x8, [x8, #0x30]
1008412fc:     	mov	x0, x21
100841300:     	blr	x8
100841304:     	ldr	x8, [x27]
100841308:     	subs	x8, x8, #0x1
10084130c:     	str	x8, [x27]
100841310:     	b.ne	0x100841220 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x95c>
100841314:     	ldr	x8, [x27, #0x8]
100841318:     	ldr	x8, [x8, #0x30]
10084131c:     	mov	x0, x27
100841320:     	blr	x8
100841324:     	ldr	x8, [x19]
100841328:     	subs	x8, x8, #0x1
10084132c:     	str	x8, [x19]
100841330:     	b.ne	0x100841230 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x96c>
100841334:     	ldr	x8, [x19, #0x8]
100841338:     	ldr	x8, [x8, #0x30]
10084133c:     	mov	x0, x19
100841340:     	blr	x8
100841344:     	b	0x100841230 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x96c>
100841348:     	ldr	x8, [x0, #0x8]
10084134c:     	ldr	x8, [x8, #0x30]
100841350:     	blr	x8
100841354:     	ldr	x8, [x23]
100841358:     	subs	x8, x8, #0x1
10084135c:     	str	x8, [x23]
100841360:     	b.ne	0x100841168 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x8a4>
100841364:     	b	0x100841158 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x894>
100841368:     	mov	x20, x27
10084136c:     	mov	x24, #0x0               ; =0
100841370:     	mov	x25, #0x0               ; =0
100841374:     	b	0x100841034 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x770>
100841378:     	mov	x20, x27
10084137c:     	mov	x26, #0x0               ; =0
100841380:     	ldr	q0, [x22, #0x60]
100841384:     	stur	q0, [x29, #-0xa0]
100841388:     	ldr	x27, [x22, #0x70]
10084138c:     	stur	x27, [x29, #-0x90]
100841390:     	stp	xzr, xzr, [x22, #0x68]
100841394:     	str	xzr, [x22, #0x60]
100841398:     	mov	w28, #0x17              ; =23
10084139c:     	b	0x100841050 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x78c>
1008413a0:     	mov	x0, x26
1008413a4:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
1008413a8:     	ldr	x8, [x26]
1008413ac:     	subs	x8, x8, #0x1
1008413b0:     	str	x8, [x26]
1008413b4:     	str	x0, [sp, #0x40]
1008413b8:     	b.ne	0x1008413d0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xb0c>
1008413bc:     	ldr	x8, [x26, #0x8]
1008413c0:     	ldr	x8, [x8, #0x30]
1008413c4:     	mov	x0, x26
1008413c8:     	blr	x8
1008413cc:     	ldr	x0, [sp, #0x40]
1008413d0:     	cbz	x0, 0x100841774 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xeb0>
1008413d4:     	mov	x8, #0x0                ; =0
1008413d8:     	mov	x25, #0x0               ; =0
1008413dc:     	mov	x26, #0x0               ; =0
1008413e0:     	str	x8, [sp, #0x50]
1008413e4:     	ldr	x8, [x0, #0x8]
1008413e8:     	ldr	x8, [x8, #0xe0]
1008413ec:     	cbz	x8, 0x1008419bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x10f8>
1008413f0:     	blr	x8
1008413f4:     	cbz	x0, 0x1008419cc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1108>
1008413f8:     	mov	x20, x0
1008413fc:     	ldr	x0, [sp, #0x50]
100841400:     	cbz	x0, 0x100841420 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xb5c>
100841404:     	ldr	x8, [x0]
100841408:     	subs	x8, x8, #0x1
10084140c:     	str	x8, [x0]
100841410:     	b.ne	0x100841420 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xb5c>
100841414:     	ldr	x8, [x0, #0x8]
100841418:     	ldr	x8, [x8, #0x30]
10084141c:     	blr	x8
100841420:     	str	x20, [sp, #0x38]
100841424:     	mov	x0, x20
100841428:     	bl	0x1024a0f78 <_MAKE_UNPACK_ITERATOR>
10084142c:     	cbz	x0, 0x100841800 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf3c>
100841430:     	ldr	x8, [x0, #0x8]
100841434:     	ldr	x8, [x8, #0xe0]
100841438:     	mov	x20, x0
10084143c:     	blr	x8
100841440:     	str	x0, [sp, #0x48]
100841444:     	cbz	x0, 0x100841c38 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1374>
100841448:     	ldr	x8, [x20, #0x8]
10084144c:     	ldr	x8, [x8, #0xe0]
100841450:     	mov	x0, x20
100841454:     	blr	x8
100841458:     	str	x0, [sp, #0x50]
10084145c:     	cbz	x0, 0x100841c58 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1394>
100841460:     	sub	x1, x29, #0xa0
100841464:     	mov	x0, x22
100841468:     	mov	x2, x20
10084146c:     	bl	0x100841ce8 <_UNPACK_ITERATOR_CHECK>
100841470:     	tbz	w0, #0x0, 0x10084182c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf68>
100841474:     	ldr	x8, [x20]
100841478:     	subs	x8, x8, #0x1
10084147c:     	str	x8, [x20]
100841480:     	b.ne	0x100841494 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xbd0>
100841484:     	ldr	x8, [x20, #0x8]
100841488:     	ldr	x8, [x8, #0x30]
10084148c:     	mov	x0, x20
100841490:     	blr	x8
100841494:     	ldr	x8, [sp, #0x48]
100841498:     	ldr	x9, [x8]
10084149c:     	add	x9, x9, #0x1
1008414a0:     	str	x9, [x8]
1008414a4:     	cbz	x26, 0x1008414cc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc08>
1008414a8:     	ldr	x9, [x26]
1008414ac:     	subs	x9, x9, #0x1
1008414b0:     	str	x9, [x26]
1008414b4:     	b.ne	0x1008414cc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc08>
1008414b8:     	ldr	x8, [x26, #0x8]
1008414bc:     	ldr	x8, [x8, #0x30]
1008414c0:     	mov	x0, x26
1008414c4:     	blr	x8
1008414c8:     	ldr	x8, [sp, #0x48]
1008414cc:     	ldr	x9, [x8]
1008414d0:     	subs	x9, x9, #0x1
1008414d4:     	str	x9, [x8]
1008414d8:     	b.ne	0x1008414ec <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc28>
1008414dc:     	ldr	x8, [x8, #0x8]
1008414e0:     	ldr	x8, [x8, #0x30]
1008414e4:     	ldr	x0, [sp, #0x48]
1008414e8:     	blr	x8
1008414ec:     	ldr	x9, [sp, #0x50]
1008414f0:     	ldr	x8, [x9]
1008414f4:     	add	x8, x8, #0x1
1008414f8:     	str	x8, [x9]
1008414fc:     	cbz	x25, 0x100841520 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc5c>
100841500:     	ldr	x8, [x25]
100841504:     	subs	x8, x8, #0x1
100841508:     	str	x8, [x25]
10084150c:     	b.ne	0x100841520 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc5c>
100841510:     	ldr	x8, [x25, #0x8]
100841514:     	ldr	x8, [x8, #0x30]
100841518:     	mov	x0, x25
10084151c:     	blr	x8
100841520:     	ldr	x9, [sp, #0x50]
100841524:     	ldr	x8, [x9]
100841528:     	subs	x8, x8, #0x1
10084152c:     	str	x8, [x9]
100841530:     	b.ne	0x100841544 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xc80>
100841534:     	ldr	x0, [sp, #0x50]
100841538:     	ldr	x8, [x0, #0x8]
10084153c:     	ldr	x8, [x8, #0x30]
100841540:     	blr	x8
100841544:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100841548:     	ldr	x2, [x8, #0x2a8]
10084154c:     	mov	x0, x22
100841550:     	mov	x1, x24
100841554:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100841558:     	str	x0, [sp, #0x30]
10084155c:     	cbz	x0, 0x1008417e0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf1c>
100841560:     	ldr	x2, [x28, #0x248]
100841564:     	mov	x0, x22
100841568:     	ldr	x1, [sp, #0x48]
10084156c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100841570:     	cbz	x0, 0x10084179c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xed8>
100841574:     	mov	x26, x0
100841578:     	mov	w8, #0x18               ; =24
10084157c:     	str	w8, [x23, #0x28]
100841580:     	mov	x0, x22
100841584:     	mov	x1, x26
100841588:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084158c:     	mov	x25, x0
100841590:     	ldr	x8, [x26]
100841594:     	subs	x8, x8, #0x1
100841598:     	str	x8, [x26]
10084159c:     	b.ne	0x1008415b0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xcec>
1008415a0:     	ldr	x8, [x26, #0x8]
1008415a4:     	ldr	x8, [x8, #0x30]
1008415a8:     	mov	x0, x26
1008415ac:     	blr	x8
1008415b0:     	cbz	x25, 0x10084179c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xed8>
1008415b4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008415b8:     	ldr	x2, [x8, #0x288]
1008415bc:     	mov	x0, x22
1008415c0:     	mov	x1, x25
1008415c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008415c8:     	mov	x26, x0
1008415cc:     	ldr	x8, [x25]
1008415d0:     	subs	x8, x8, #0x1
1008415d4:     	str	x8, [x25]
1008415d8:     	b.ne	0x1008415ec <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xd28>
1008415dc:     	ldr	x8, [x25, #0x8]
1008415e0:     	ldr	x8, [x8, #0x30]
1008415e4:     	mov	x0, x25
1008415e8:     	blr	x8
1008415ec:     	cbz	x26, 0x10084179c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xed8>
1008415f0:     	mov	w8, #0x18               ; =24
1008415f4:     	str	w8, [x23, #0x28]
1008415f8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008415fc:     	ldr	x2, [x8, #0x290]
100841600:     	mov	x0, x22
100841604:     	mov	x1, x26
100841608:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084160c:     	mov	x25, x0
100841610:     	ldr	x8, [x26]
100841614:     	subs	x8, x8, #0x1
100841618:     	str	x8, [x26]
10084161c:     	b.ne	0x100841630 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xd6c>
100841620:     	ldr	x8, [x26, #0x8]
100841624:     	ldr	x8, [x8, #0x30]
100841628:     	mov	x0, x26
10084162c:     	blr	x8
100841630:     	cbz	x25, 0x10084179c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xed8>
100841634:     	mov	w8, #0x18               ; =24
100841638:     	str	w8, [x23, #0x28]
10084163c:     	mov	x0, x22
100841640:     	ldr	x20, [sp, #0x30]
100841644:     	mov	x1, x20
100841648:     	mov	x2, x25
10084164c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100841650:     	mov	x26, x0
100841654:     	ldr	x8, [x20]
100841658:     	subs	x8, x8, #0x1
10084165c:     	str	x8, [x20]
100841660:     	b.eq	0x10084167c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xdb8>
100841664:     	ldr	x8, [x25]
100841668:     	subs	x8, x8, #0x1
10084166c:     	str	x8, [x25]
100841670:     	b.eq	0x10084169c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xdd8>
100841674:     	cbnz	x26, 0x1008416b0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xdec>
100841678:     	b	0x1008417e0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf1c>
10084167c:     	ldr	x8, [x20, #0x8]
100841680:     	ldr	x8, [x8, #0x30]
100841684:     	mov	x0, x20
100841688:     	blr	x8
10084168c:     	ldr	x8, [x25]
100841690:     	subs	x8, x8, #0x1
100841694:     	str	x8, [x25]
100841698:     	b.ne	0x100841674 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xdb0>
10084169c:     	ldr	x8, [x25, #0x8]
1008416a0:     	ldr	x8, [x8, #0x30]
1008416a4:     	mov	x0, x25
1008416a8:     	blr	x8
1008416ac:     	cbz	x26, 0x1008417e0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf1c>
1008416b0:     	mov	x20, x27
1008416b4:     	mov	x0, x26
1008416b8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008416bc:     	cmn	w0, #0x1
1008416c0:     	b.eq	0x1008418f4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1030>
1008416c4:     	mov	x25, x0
1008416c8:     	ldr	x8, [x26]
1008416cc:     	subs	x8, x8, #0x1
1008416d0:     	str	x8, [x26]
1008416d4:     	b.ne	0x1008416e8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe24>
1008416d8:     	ldr	x8, [x26, #0x8]
1008416dc:     	ldr	x8, [x8, #0x30]
1008416e0:     	mov	x0, x26
1008416e4:     	blr	x8
1008416e8:     	cbnz	w25, 0x100841940 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x107c>
1008416ec:     	ldr	x25, [x22, #0x10]
1008416f0:     	ldr	x8, [x25, #0x28]
1008416f4:     	add	x8, x8, #0x160
1008416f8:     	ldar	w8, [x8]
1008416fc:     	cbnz	w8, 0x10084170c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe48>
100841700:     	add	x8, x25, #0x78
100841704:     	ldar	w8, [x8]
100841708:     	cbz	w8, 0x10084171c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe58>
10084170c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100841710:     	tbz	w0, #0x1f, 0x10084171c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe58>
100841714:     	ldur	x8, [x22, #0x60]
100841718:     	cbnz	x8, 0x100841758 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe94>
10084171c:     	add	x8, x25, #0x68
100841720:     	ldar	w8, [x8]
100841724:     	cbz	w8, 0x100841734 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xe70>
100841728:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10084172c:     	mov	x0, x22
100841730:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100841734:     	ldr	x1, [x22, #0x90]
100841738:     	ldp	x8, x0, [sp, #0x38]
10084173c:     	ldp	x26, x25, [sp, #0x48]
100841740:     	mov	x27, x20
100841744:     	cbz	x1, 0x1008413e0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xb1c>
100841748:     	str	xzr, [x22, #0x90]
10084174c:     	mov	x0, x22
100841750:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
100841754:     	ldr	x8, [x22, #0x60]
100841758:     	stur	x8, [x29, #-0xa0]
10084175c:     	ldur	q0, [x22, #0x68]
100841760:     	stur	q0, [x29, #-0x98]
100841764:     	stp	xzr, xzr, [x22, #0x60]
100841768:     	stur	xzr, [x22, #0x70]
10084176c:     	mov	w28, #0x17              ; =23
100841770:     	b	0x100841920 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x105c>
100841774:     	mov	x20, x27
100841778:     	mov	x25, #0x0               ; =0
10084177c:     	mov	x26, #0x0               ; =0
100841780:     	ldr	q0, [x22, #0x60]
100841784:     	stur	q0, [x29, #-0xa0]
100841788:     	ldr	x27, [x22, #0x70]
10084178c:     	stur	x27, [x29, #-0x90]
100841790:     	stp	xzr, xzr, [x22, #0x68]
100841794:     	stur	xzr, [x22, #0x60]
100841798:     	b	0x100841398 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xad4>
10084179c:     	mov	x20, x27
1008417a0:     	ldr	q0, [x22, #0x60]
1008417a4:     	stur	q0, [x29, #-0xa0]
1008417a8:     	ldr	x8, [x22, #0x70]
1008417ac:     	stur	x8, [x29, #-0x90]
1008417b0:     	stp	xzr, xzr, [x22, #0x68]
1008417b4:     	stur	xzr, [x22, #0x60]
1008417b8:     	ldr	x9, [sp, #0x30]
1008417bc:     	ldr	x8, [x9]
1008417c0:     	subs	x8, x8, #0x1
1008417c4:     	str	x8, [x9]
1008417c8:     	b.ne	0x10084191c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1058>
1008417cc:     	ldr	x0, [sp, #0x30]
1008417d0:     	ldr	x8, [x0, #0x8]
1008417d4:     	ldr	x8, [x8, #0x30]
1008417d8:     	blr	x8
1008417dc:     	b	0x10084191c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1058>
1008417e0:     	mov	x20, x27
1008417e4:     	ldr	q0, [x22, #0x60]
1008417e8:     	stur	q0, [x29, #-0xa0]
1008417ec:     	ldr	x8, [x22, #0x70]
1008417f0:     	stur	x8, [x29, #-0x90]
1008417f4:     	stp	xzr, xzr, [x22, #0x68]
1008417f8:     	stur	xzr, [x22, #0x60]
1008417fc:     	b	0x10084191c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1058>
100841800:     	mov	x20, x27
100841804:     	ldr	q0, [x22, #0x60]
100841808:     	stur	q0, [x29, #-0xa0]
10084180c:     	ldr	x8, [x22, #0x70]
100841810:     	stur	x8, [x29, #-0x90]
100841814:     	stp	xzr, xzr, [x22, #0x68]
100841818:     	stur	xzr, [x22, #0x60]
10084181c:     	str	x8, [sp, #0xb0]
100841820:     	ldur	q0, [x29, #-0xa0]
100841824:     	str	q0, [sp, #0xa0]
100841828:     	b	0x1008418dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1018>
10084182c:     	mov	x28, x20
100841830:     	mov	x20, x27
100841834:     	ldur	q0, [x29, #-0xa0]
100841838:     	stur	q0, [x29, #-0x80]
10084183c:     	ldur	x8, [x29, #-0x90]
100841840:     	stur	x8, [x29, #-0x70]
100841844:     	stp	xzr, xzr, [x29, #-0x98]
100841848:     	stur	xzr, [x29, #-0xa0]
10084184c:     	ldr	x8, [x28]
100841850:     	subs	x8, x8, #0x1
100841854:     	str	x8, [x28]
100841858:     	b.ne	0x10084186c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xfa8>
10084185c:     	mov	x0, x28
100841860:     	ldr	x8, [x28, #0x8]
100841864:     	ldr	x8, [x8, #0x30]
100841868:     	blr	x8
10084186c:     	ldur	q0, [x29, #-0x80]
100841870:     	str	q0, [sp, #0xa0]
100841874:     	ldur	x8, [x29, #-0x70]
100841878:     	str	x8, [sp, #0xb0]
10084187c:     	stp	xzr, xzr, [x29, #-0x98]
100841880:     	stur	xzr, [x29, #-0xa0]
100841884:     	ldr	x8, [sp, #0x48]
100841888:     	cbz	x8, 0x1008418b0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xfec>
10084188c:     	ldr	x8, [sp, #0x48]
100841890:     	ldr	x9, [x8]
100841894:     	subs	x9, x9, #0x1
100841898:     	str	x9, [x8]
10084189c:     	b.ne	0x1008418b0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xfec>
1008418a0:     	ldr	x0, [sp, #0x48]
1008418a4:     	ldr	x8, [x0, #0x8]
1008418a8:     	ldr	x8, [x8, #0x30]
1008418ac:     	blr	x8
1008418b0:     	ldr	x8, [sp, #0x50]
1008418b4:     	cbz	x8, 0x1008418dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1018>
1008418b8:     	ldr	x9, [sp, #0x50]
1008418bc:     	ldr	x8, [x9]
1008418c0:     	subs	x8, x8, #0x1
1008418c4:     	str	x8, [x9]
1008418c8:     	b.ne	0x1008418dc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1018>
1008418cc:     	ldr	x0, [sp, #0x50]
1008418d0:     	ldr	x8, [x0, #0x8]
1008418d4:     	ldr	x8, [x8, #0x30]
1008418d8:     	blr	x8
1008418dc:     	ldr	q0, [sp, #0xa0]
1008418e0:     	stur	q0, [x29, #-0xa0]
1008418e4:     	ldr	x8, [sp, #0xb0]
1008418e8:     	stur	x8, [x29, #-0x90]
1008418ec:     	mov	w28, #0x17              ; =23
1008418f0:     	b	0x100841924 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1060>
1008418f4:     	ldr	q0, [x22, #0x60]
1008418f8:     	stur	q0, [x29, #-0xa0]
1008418fc:     	ldr	x8, [x22, #0x70]
100841900:     	stur	x8, [x29, #-0x90]
100841904:     	stp	xzr, xzr, [x22, #0x68]
100841908:     	stur	xzr, [x22, #0x60]
10084190c:     	ldr	x8, [x26]
100841910:     	subs	x8, x8, #0x1
100841914:     	str	x8, [x26]
100841918:     	b.eq	0x1008419a8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x10e4>
10084191c:     	mov	w28, #0x18              ; =24
100841920:     	ldp	x26, x25, [sp, #0x48]
100841924:     	ldur	q0, [x29, #-0xa0]
100841928:     	str	q0, [sp, #0x80]
10084192c:     	ldur	x8, [x29, #-0x90]
100841930:     	str	x8, [sp, #0x90]
100841934:     	stp	xzr, xzr, [x29, #-0x98]
100841938:     	stur	xzr, [x29, #-0xa0]
10084193c:     	b	0x100841b90 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x12cc>
100841940:     	ldr	x8, [sp, #0x48]
100841944:     	ldr	x9, [x8]
100841948:     	add	x9, x9, #0x1
10084194c:     	str	x9, [x8]
100841950:     	ldr	x9, [sp, #0x38]
100841954:     	ldr	x8, [x9]
100841958:     	subs	x8, x8, #0x1
10084195c:     	str	x8, [x9]
100841960:     	b.ne	0x100841974 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x10b0>
100841964:     	ldr	x0, [sp, #0x38]
100841968:     	ldr	x8, [x0, #0x8]
10084196c:     	ldr	x8, [x8, #0x30]
100841970:     	blr	x8
100841974:     	ldr	x9, [sp, #0x40]
100841978:     	ldr	x8, [x9]
10084197c:     	subs	x8, x8, #0x1
100841980:     	str	x8, [x9]
100841984:     	b.ne	0x100841998 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x10d4>
100841988:     	ldr	x0, [sp, #0x40]
10084198c:     	ldr	x8, [x0, #0x8]
100841990:     	ldr	x8, [x8, #0x30]
100841994:     	blr	x8
100841998:     	ldr	x0, [x22, #0x38]
10084199c:     	bl	0x10083ebbc <_popFrameStack>
1008419a0:     	ldr	x26, [sp, #0x48]
1008419a4:     	b	0x100841aac <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x11e8>
1008419a8:     	ldr	x8, [x26, #0x8]
1008419ac:     	ldr	x8, [x8, #0x30]
1008419b0:     	mov	x0, x26
1008419b4:     	b	0x1008417d8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf14>
1008419b8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1008419bc:     	mov	x1, x0
1008419c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008419c4:     	add	x0, x0, #0x9c7
1008419c8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1008419cc:     	mov	x20, x27
1008419d0:     	mov	x0, x22
1008419d4:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008419d8:     	tbz	w0, #0x0, 0x100841b58 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1294>
1008419dc:     	ldr	x8, [x22, #0x38]
1008419e0:     	ldr	x9, [x8, #0x8]
1008419e4:     	ldp	x22, x9, [x9, #0x28]
1008419e8:     	str	x9, [x8, #0x8]
1008419ec:     	mov	w8, #-0x1               ; =-1
1008419f0:     	str	w8, [x22, #0x40]
1008419f4:     	ldr	x0, [x22, #0x10]
1008419f8:     	cbz	x0, 0x100841a1c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1158>
1008419fc:     	str	xzr, [x22, #0x10]
100841a00:     	ldr	x8, [x0]
100841a04:     	subs	x8, x8, #0x1
100841a08:     	str	x8, [x0]
100841a0c:     	b.ne	0x100841a1c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1158>
100841a10:     	ldr	x8, [x0, #0x8]
100841a14:     	ldr	x8, [x8, #0x30]
100841a18:     	blr	x8
100841a1c:     	ldr	x8, [x22]
100841a20:     	subs	x8, x8, #0x1
100841a24:     	str	x8, [x22]
100841a28:     	b.ne	0x100841a3c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1178>
100841a2c:     	ldr	x8, [x22, #0x8]
100841a30:     	ldr	x8, [x8, #0x30]
100841a34:     	mov	x0, x22
100841a38:     	blr	x8
100841a3c:     	str	xzr, [x22, #0x88]
100841a40:     	ldr	x8, [sp, #0x50]
100841a44:     	cbz	x8, 0x100841a6c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x11a8>
100841a48:     	ldr	x9, [sp, #0x50]
100841a4c:     	ldr	x8, [x9]
100841a50:     	subs	x8, x8, #0x1
100841a54:     	str	x8, [x9]
100841a58:     	b.ne	0x100841a6c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x11a8>
100841a5c:     	ldr	x0, [sp, #0x50]
100841a60:     	ldr	x8, [x0, #0x8]
100841a64:     	ldr	x8, [x8, #0x30]
100841a68:     	blr	x8
100841a6c:     	ldr	x9, [sp, #0x40]
100841a70:     	ldr	x8, [x9]
100841a74:     	subs	x8, x8, #0x1
100841a78:     	str	x8, [x9]
100841a7c:     	b.ne	0x100841a90 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x11cc>
100841a80:     	ldr	x0, [sp, #0x40]
100841a84:     	ldr	x8, [x0, #0x8]
100841a88:     	ldr	x8, [x8, #0x30]
100841a8c:     	blr	x8
100841a90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100841a94:     	add	x8, x8, #0xf78
100841a98:     	ldr	x8, [x8, #0x48]
100841a9c:     	ldr	x9, [x8]
100841aa0:     	add	x9, x9, #0x1
100841aa4:     	stp	x8, x25, [sp, #0x48]
100841aa8:     	str	x9, [x8]
100841aac:     	ldr	x8, [x24]
100841ab0:     	subs	x8, x8, #0x1
100841ab4:     	str	x8, [x24]
100841ab8:     	b.ne	0x100841acc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1208>
100841abc:     	ldr	x8, [x24, #0x8]
100841ac0:     	ldr	x8, [x8, #0x30]
100841ac4:     	mov	x0, x24
100841ac8:     	blr	x8
100841acc:     	cbz	x26, 0x100841af0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x122c>
100841ad0:     	ldr	x8, [x26]
100841ad4:     	subs	x8, x8, #0x1
100841ad8:     	str	x8, [x26]
100841adc:     	b.ne	0x100841af0 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x122c>
100841ae0:     	ldr	x8, [x26, #0x8]
100841ae4:     	ldr	x8, [x8, #0x30]
100841ae8:     	mov	x0, x26
100841aec:     	blr	x8
100841af0:     	ldr	x8, [sp, #0x50]
100841af4:     	cbz	x8, 0x100841b1c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1258>
100841af8:     	ldr	x9, [sp, #0x50]
100841afc:     	ldr	x8, [x9]
100841b00:     	subs	x8, x8, #0x1
100841b04:     	str	x8, [x9]
100841b08:     	b.ne	0x100841b1c <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1258>
100841b0c:     	ldr	x0, [sp, #0x50]
100841b10:     	ldr	x8, [x0, #0x8]
100841b14:     	ldr	x8, [x8, #0x30]
100841b18:     	blr	x8
100841b1c:     	ldr	x8, [x21]
100841b20:     	subs	x8, x8, #0x1
100841b24:     	str	x8, [x21]
100841b28:     	b.eq	0x100841bec <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1328>
100841b2c:     	ldr	x9, [sp, #0x58]
100841b30:     	ldr	x8, [x9]
100841b34:     	subs	x8, x8, #0x1
100841b38:     	str	x8, [x9]
100841b3c:     	b.eq	0x100841c10 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x134c>
100841b40:     	ldr	x8, [x19]
100841b44:     	subs	x8, x8, #0x1
100841b48:     	str	x8, [x19]
100841b4c:     	ldr	x0, [sp, #0x48]
100841b50:     	b.ne	0x1008412bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9f8>
100841b54:     	b	0x1008412a4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9e0>
100841b58:     	ldr	q0, [x22, #0x60]
100841b5c:     	stur	q0, [x29, #-0xa0]
100841b60:     	ldr	x8, [x22, #0x70]
100841b64:     	stp	xzr, xzr, [x22, #0x68]
100841b68:     	stur	xzr, [x22, #0x60]
100841b6c:     	str	x8, [sp, #0x90]
100841b70:     	ldur	q0, [x29, #-0xa0]
100841b74:     	str	q0, [sp, #0x80]
100841b78:     	stp	xzr, xzr, [x29, #-0x98]
100841b7c:     	stur	xzr, [x29, #-0xa0]
100841b80:     	mov	w28, #0x17              ; =23
100841b84:     	ldr	x8, [sp, #0x50]
100841b88:     	str	x8, [sp, #0x38]
100841b8c:     	cbz	x8, 0x100841bb4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x12f0>
100841b90:     	ldr	x9, [sp, #0x38]
100841b94:     	ldr	x8, [x9]
100841b98:     	subs	x8, x8, #0x1
100841b9c:     	str	x8, [x9]
100841ba0:     	b.ne	0x100841bb4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x12f0>
100841ba4:     	ldr	x0, [sp, #0x38]
100841ba8:     	ldr	x8, [x0, #0x8]
100841bac:     	ldr	x8, [x8, #0x30]
100841bb0:     	blr	x8
100841bb4:     	ldr	x9, [sp, #0x40]
100841bb8:     	ldr	x8, [x9]
100841bbc:     	subs	x8, x8, #0x1
100841bc0:     	str	x8, [x9]
100841bc4:     	b.ne	0x100841bd8 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x1314>
100841bc8:     	ldr	x0, [sp, #0x40]
100841bcc:     	ldr	x8, [x0, #0x8]
100841bd0:     	ldr	x8, [x8, #0x30]
100841bd4:     	blr	x8
100841bd8:     	ldr	q0, [sp, #0x80]
100841bdc:     	stur	q0, [x29, #-0xa0]
100841be0:     	ldr	x27, [sp, #0x90]
100841be4:     	stur	x27, [x29, #-0x90]
100841be8:     	b	0x100841050 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x78c>
100841bec:     	ldr	x8, [x21, #0x8]
100841bf0:     	ldr	x8, [x8, #0x30]
100841bf4:     	mov	x0, x21
100841bf8:     	blr	x8
100841bfc:     	ldr	x9, [sp, #0x58]
100841c00:     	ldr	x8, [x9]
100841c04:     	subs	x8, x8, #0x1
100841c08:     	str	x8, [x9]
100841c0c:     	b.ne	0x100841b40 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x127c>
100841c10:     	ldr	x0, [sp, #0x58]
100841c14:     	ldr	x8, [x0, #0x8]
100841c18:     	ldr	x8, [x8, #0x30]
100841c1c:     	blr	x8
100841c20:     	ldr	x8, [x19]
100841c24:     	subs	x8, x8, #0x1
100841c28:     	str	x8, [x19]
100841c2c:     	ldr	x0, [sp, #0x48]
100841c30:     	b.ne	0x1008412bc <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9f8>
100841c34:     	b	0x1008412a4 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x9e0>
100841c38:     	mov	x28, x20
100841c3c:     	mov	x20, x27
100841c40:     	add	x0, x22, #0x60
100841c44:     	sub	x1, x29, #0xa0
100841c48:     	sub	x3, x29, #0x80
100841c4c:     	mov	x2, x22
100841c50:     	bl	0x1024a1374 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature.cold.2>
100841c54:     	b	0x100841c74 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0x13b0>
100841c58:     	mov	x28, x20
100841c5c:     	mov	x20, x27
100841c60:     	add	x0, x22, #0x60
100841c64:     	sub	x1, x29, #0xa0
100841c68:     	sub	x3, x29, #0x80
100841c6c:     	mov	x2, x22
100841c70:     	bl	0x1024a1308 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature.cold.1>
100841c74:     	ldur	x8, [x29, #-0x80]
100841c78:     	str	x8, [sp, #0x50]
100841c7c:     	b	0x100841834 <_impl_backend$services$custom_provider_agent_review$$$function__3__agent_operation_signature+0xf70>

00000001008420b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations>:
1008420b4:     	stp	x28, x27, [sp, #-0x60]!
1008420b8:     	stp	x26, x25, [sp, #0x10]
1008420bc:     	stp	x24, x23, [sp, #0x20]
1008420c0:     	stp	x22, x21, [sp, #0x30]
1008420c4:     	stp	x20, x19, [sp, #0x40]
1008420c8:     	stp	x29, x30, [sp, #0x50]
1008420cc:     	add	x29, sp, #0x50
1008420d0:     	sub	sp, sp, #0x1d0
1008420d4:     	mov	x22, x0
1008420d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008420dc:     	ldr	x8, [x8, #0x10]
1008420e0:     	ldr	x8, [x8]
1008420e4:     	stur	x8, [x29, #-0x60]
1008420e8:     	ldp	x21, x28, [x2]
1008420ec:     	ldr	x26, [x2, #0x10]
1008420f0:     	stp	xzr, xzr, [x29, #-0xa0]
1008420f4:     	stur	xzr, [x29, #-0x90]
1008420f8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008420fc:     	ldr	x23, [x25, #0x1f8]
100842100:     	cbz	x23, 0x100842140 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8c>
100842104:     	ldr	x8, [x23]
100842108:     	cmp	x8, #0x2
10084210c:     	b.lt	0x10084211c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x68>
100842110:     	sub	x8, x8, #0x1
100842114:     	str	x8, [x23]
100842118:     	b	0x100842140 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8c>
10084211c:     	ldr	x9, [x23, #0x10]
100842120:     	cbz	x9, 0x100842168 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xb4>
100842124:     	subs	x8, x8, #0x1
100842128:     	str	x8, [x23]
10084212c:     	b.ne	0x100842140 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8c>
100842130:     	ldr	x8, [x23, #0x8]
100842134:     	ldr	x8, [x8, #0x30]
100842138:     	mov	x0, x23
10084213c:     	blr	x8
100842140:     	adrp	x19, 0x102606000 <__MergedGlobals.82+0x288>
100842144:     	add	x19, x19, #0x1a0
100842148:     	ldr	x1, [x19]
10084214c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100842150:     	ldr	x2, [x8, #0xb20]
100842154:     	mov	x0, x22
100842158:     	mov	w3, #0x70               ; =112
10084215c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100842160:     	mov	x23, x0
100842164:     	str	x0, [x19, #0x58]
100842168:     	ldr	x9, [x22, #0x38]
10084216c:     	add	x10, x23, #0x58
100842170:     	ldr	x8, [x9, #0x8]
100842174:     	str	x8, [x23, #0x88]
100842178:     	str	x10, [x9, #0x8]
10084217c:     	cbz	x8, 0x1008421c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x114>
100842180:     	ldrb	w9, [x8, #0x45]
100842184:     	cmp	w9, #0x1
100842188:     	b.eq	0x1008421a8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf4>
10084218c:     	ldr	x9, [x8, #0x38]
100842190:     	ldr	x10, [x8, #0x20]
100842194:     	ldrsw	x11, [x10, #0xa8]
100842198:     	add	x10, x10, x11, lsl #1
10084219c:     	add	x10, x10, #0xb8
1008421a0:     	cmp	x9, x10
1008421a4:     	b.lo	0x1008421c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x114>
1008421a8:     	ldr	x9, [x23, #0x80]
1008421ac:     	cbz	x9, 0x1008421c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x114>
1008421b0:     	ldr	x8, [x8, #0x28]
1008421b4:     	str	x8, [x9, #0x10]
1008421b8:     	cbz	x8, 0x1008421c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x114>
1008421bc:     	ldr	x9, [x8]
1008421c0:     	add	x9, x9, #0x1
1008421c4:     	str	x9, [x8]
1008421c8:     	str	wzr, [x23, #0x40]
1008421cc:     	ldr	x8, [x23]
1008421d0:     	add	x8, x8, #0x1
1008421d4:     	str	x8, [x23]
1008421d8:     	bl	0x100844a74 <_module_var_accessor_backend$services$custom_provider_agent_review$json>
1008421dc:     	str	x28, [sp, #0xd8]
1008421e0:     	cbz	x0, 0x100843170 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x10bc>
1008421e4:     	mov	x1, x0
1008421e8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008421ec:     	ldr	x2, [x8, #0x2b8]
1008421f0:     	mov	x0, x22
1008421f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008421f8:     	cbz	x0, 0x1008423d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x320>
1008421fc:     	mov	x19, x0
100842200:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100842204:     	ldr	x0, [x0, #0x3a0]
100842208:     	cmp	x28, x0
10084220c:     	b.eq	0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
100842210:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100842214:     	ldr	x8, [x8, #0x380]
100842218:     	cmp	x28, x8
10084221c:     	b.eq	0x1008422c0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x20c>
100842220:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100842224:     	ldr	x8, [x8, #0x388]
100842228:     	cmp	x28, x8
10084222c:     	b.eq	0x1008422c0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x20c>
100842230:     	ldr	x8, [x28, #0x8]
100842234:     	ldr	x9, [x8, #0x60]
100842238:     	cbz	x9, 0x100842260 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ac>
10084223c:     	ldr	x9, [x9, #0x48]
100842240:     	cbz	x9, 0x100842260 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ac>
100842244:     	mov	x0, x28
100842248:     	blr	x9
10084224c:     	sxtw	x8, w0
100842250:     	mov	x0, x28
100842254:     	cmp	x8, #0x0
100842258:     	b.gt	0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
10084225c:     	b	0x1008422bc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x208>
100842260:     	ldr	x9, [x8, #0x70]
100842264:     	cbz	x9, 0x10084228c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1d8>
100842268:     	ldr	x9, [x9]
10084226c:     	cbz	x9, 0x10084228c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1d8>
100842270:     	mov	x0, x28
100842274:     	blr	x9
100842278:     	mov	x8, x0
10084227c:     	mov	x0, x28
100842280:     	cmp	x8, #0x0
100842284:     	b.gt	0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
100842288:     	b	0x1008422bc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x208>
10084228c:     	ldr	x8, [x8, #0x68]
100842290:     	mov	x0, x28
100842294:     	cbz	x8, 0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
100842298:     	ldr	x8, [x8]
10084229c:     	mov	x0, x28
1008422a0:     	cbz	x8, 0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
1008422a4:     	mov	x0, x28
1008422a8:     	blr	x8
1008422ac:     	mov	x8, x0
1008422b0:     	mov	x0, x28
1008422b4:     	cmp	x8, #0x0
1008422b8:     	b.gt	0x1008422cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x218>
1008422bc:     	cbnz	x8, 0x100842364 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2b0>
1008422c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008422c4:     	add	x8, x8, #0xf78
1008422c8:     	ldr	x0, [x8, #0x48]
1008422cc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1008422d0:     	cbz	x0, 0x100842364 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2b0>
1008422d4:     	mov	x20, x0
1008422d8:     	mov	w8, #0x1f               ; =31
1008422dc:     	str	w8, [x23, #0x28]
1008422e0:     	mov	x0, x22
1008422e4:     	mov	x1, x19
1008422e8:     	mov	x2, x20
1008422ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008422f0:     	mov	x24, x0
1008422f4:     	ldr	x8, [x19]
1008422f8:     	subs	x8, x8, #0x1
1008422fc:     	str	x8, [x19]
100842300:     	b.eq	0x1008423a0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2ec>
100842304:     	ldr	x8, [x20]
100842308:     	subs	x8, x8, #0x1
10084230c:     	str	x8, [x20]
100842310:     	b.eq	0x1008423c0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x30c>
100842314:     	cbz	x24, 0x1008423d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x320>
100842318:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084231c:     	ldr	x1, [x1, #0x98]
100842320:     	mov	x0, x24
100842324:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100842328:     	cbz	w0, 0x100842e38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd84>
10084232c:     	cmn	w0, #0x1
100842330:     	str	x26, [sp, #0xb8]
100842334:     	b.ne	0x100842b04 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xa50>
100842338:     	mov	x15, #0x0               ; =0
10084233c:     	str	xzr, [sp, #0xe0]
100842340:     	mov	x9, #0x0                ; =0
100842344:     	mov	x10, #0x0               ; =0
100842348:     	mov	x11, #0x0               ; =0
10084234c:     	mov	x12, #0x0               ; =0
100842350:     	mov	x13, #0x0               ; =0
100842354:     	mov	x14, #0x0               ; =0
100842358:     	mov	x27, #0x0               ; =0
10084235c:     	mov	x20, #0x0               ; =0
100842360:     	b	0x10084314c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1098>
100842364:     	ldr	q0, [x22, #0x60]
100842368:     	stur	q0, [x29, #-0xa0]
10084236c:     	ldr	x8, [x22, #0x70]
100842370:     	stur	x8, [x29, #-0x90]
100842374:     	stp	xzr, xzr, [x22, #0x68]
100842378:     	str	xzr, [x22, #0x60]
10084237c:     	ldr	x8, [x19]
100842380:     	subs	x8, x8, #0x1
100842384:     	str	x8, [x19]
100842388:     	b.ne	0x1008423ec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x338>
10084238c:     	ldr	x8, [x19, #0x8]
100842390:     	ldr	x8, [x8, #0x30]
100842394:     	mov	x0, x19
100842398:     	blr	x8
10084239c:     	b	0x1008423ec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x338>
1008423a0:     	ldr	x8, [x19, #0x8]
1008423a4:     	ldr	x8, [x8, #0x30]
1008423a8:     	mov	x0, x19
1008423ac:     	blr	x8
1008423b0:     	ldr	x8, [x20]
1008423b4:     	subs	x8, x8, #0x1
1008423b8:     	str	x8, [x20]
1008423bc:     	b.ne	0x100842314 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x260>
1008423c0:     	ldr	x8, [x20, #0x8]
1008423c4:     	ldr	x8, [x8, #0x30]
1008423c8:     	mov	x0, x20
1008423cc:     	blr	x8
1008423d0:     	cbnz	x24, 0x100842318 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x264>
1008423d4:     	ldr	q0, [x22, #0x60]
1008423d8:     	stur	q0, [x29, #-0xa0]
1008423dc:     	ldr	x8, [x22, #0x70]
1008423e0:     	stur	x8, [x29, #-0x90]
1008423e4:     	stp	xzr, xzr, [x22, #0x68]
1008423e8:     	str	xzr, [x22, #0x60]
1008423ec:     	ldur	q0, [x29, #-0xa0]
1008423f0:     	stur	q0, [x29, #-0x80]
1008423f4:     	ldur	x8, [x29, #-0x90]
1008423f8:     	stur	x8, [x29, #-0x70]
1008423fc:     	stp	xzr, xzr, [x29, #-0x98]
100842400:     	stur	xzr, [x29, #-0xa0]
100842404:     	ldr	x24, [x22, #0x140]
100842408:     	cbz	x24, 0x100842418 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x364>
10084240c:     	ldr	x8, [x24]
100842410:     	add	x8, x8, #0x1
100842414:     	str	x8, [x24]
100842418:     	ldur	x19, [x29, #-0x70]
10084241c:     	mov	x0, x23
100842420:     	mov	w1, #0x1f               ; =31
100842424:     	bl	0x102443930 <_MAKE_TRACEBACK>
100842428:     	cbz	x19, 0x10084243c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x388>
10084242c:     	str	x19, [x0, #0x10]
100842430:     	ldr	x8, [x19]
100842434:     	add	x8, x8, #0x1
100842438:     	str	x8, [x19]
10084243c:     	ldur	x8, [x29, #-0x70]
100842440:     	cbz	x8, 0x10084246c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x3b8>
100842444:     	ldr	x9, [x8]
100842448:     	subs	x9, x9, #0x1
10084244c:     	str	x9, [x8]
100842450:     	b.ne	0x10084246c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x3b8>
100842454:     	ldr	x9, [x8, #0x8]
100842458:     	ldr	x9, [x9, #0x30]
10084245c:     	mov	x19, x0
100842460:     	mov	x0, x8
100842464:     	blr	x9
100842468:     	mov	x0, x19
10084246c:     	stur	x0, [x29, #-0x70]
100842470:     	sub	x1, x29, #0x80
100842474:     	mov	x0, x22
100842478:     	bl	0x100844b98 <_PUBLISH_CURRENT_EXCEPTION>
10084247c:     	ldr	x8, [x22, #0x140]
100842480:     	ldr	x19, [x8, #0x8]
100842484:     	bl	0x100844a74 <_module_var_accessor_backend$services$custom_provider_agent_review$json>
100842488:     	cbz	x0, 0x100843188 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x10d4>
10084248c:     	mov	x1, x0
100842490:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100842494:     	ldr	x2, [x8, #0x2c0]
100842498:     	mov	x0, x22
10084249c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008424a0:     	cbz	x0, 0x100842538 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x484>
1008424a4:     	mov	x20, x0
1008424a8:     	mov	x27, x25
1008424ac:     	mov	x25, x21
1008424b0:     	mov	x0, x22
1008424b4:     	mov	w1, #0x2                ; =2
1008424b8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008424bc:     	mov	x21, x0
1008424c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008424c4:     	ldr	x8, [x8, #0x1c0]
1008424c8:     	str	x20, [x0, #0x18]
1008424cc:     	ldr	x8, [x8]
1008424d0:     	ldr	x9, [x8]
1008424d4:     	add	x9, x9, #0x1
1008424d8:     	str	x9, [x8]
1008424dc:     	str	x8, [x0, #0x20]
1008424e0:     	mov	x0, x22
1008424e4:     	mov	x1, x19
1008424e8:     	mov	x2, x21
1008424ec:     	bl	0x100844cd8 <_EXCEPTION_MATCH_BOOL>
1008424f0:     	ldr	x9, [x21]
1008424f4:     	subs	x9, x9, #0x1
1008424f8:     	str	x9, [x21]
1008424fc:     	b.eq	0x100842a4c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x998>
100842500:     	cbz	w0, 0x100842a68 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x9b4>
100842504:     	cmn	w0, #0x1
100842508:     	mov	x21, x25
10084250c:     	b.ne	0x100842ac8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xa14>
100842510:     	str	x26, [sp, #0xb8]
100842514:     	ldr	q0, [x22, #0x60]
100842518:     	stur	q0, [x29, #-0xa0]
10084251c:     	ldr	x8, [x22, #0x70]
100842520:     	stur	x8, [x29, #-0x90]
100842524:     	stp	xzr, xzr, [x22, #0x68]
100842528:     	str	xzr, [x22, #0x60]
10084252c:     	mov	w1, #0x20               ; =32
100842530:     	mov	x25, x27
100842534:     	b	0x100842558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a4>
100842538:     	str	x26, [sp, #0xb8]
10084253c:     	ldr	q0, [x22, #0x60]
100842540:     	stur	q0, [x29, #-0xa0]
100842544:     	ldr	x8, [x22, #0x70]
100842548:     	stur	x8, [x29, #-0x90]
10084254c:     	stp	xzr, xzr, [x22, #0x68]
100842550:     	str	xzr, [x22, #0x60]
100842554:     	mov	w1, #0x20               ; =32
100842558:     	ldur	q0, [x29, #-0xa0]
10084255c:     	stur	q0, [x29, #-0xc0]
100842560:     	ldur	x8, [x29, #-0x90]
100842564:     	stur	x8, [x29, #-0xb0]
100842568:     	stp	xzr, xzr, [x29, #-0x98]
10084256c:     	stur	xzr, [x29, #-0xa0]
100842570:     	ldr	x0, [x22, #0x140]
100842574:     	str	x24, [x22, #0x140]
100842578:     	cbz	x0, 0x1008425a0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4ec>
10084257c:     	ldr	x8, [x0]
100842580:     	subs	x8, x8, #0x1
100842584:     	str	x8, [x0]
100842588:     	b.ne	0x1008425a0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4ec>
10084258c:     	ldr	x8, [x0, #0x8]
100842590:     	ldr	x8, [x8, #0x30]
100842594:     	mov	x19, x1
100842598:     	blr	x8
10084259c:     	mov	x1, x19
1008425a0:     	mov	x24, #0x0               ; =0
1008425a4:     	mov	x15, #0x0               ; =0
1008425a8:     	str	xzr, [sp, #0xe0]
1008425ac:     	mov	x9, #0x0                ; =0
1008425b0:     	mov	x10, #0x0               ; =0
1008425b4:     	mov	x11, #0x0               ; =0
1008425b8:     	mov	x12, #0x0               ; =0
1008425bc:     	mov	x13, #0x0               ; =0
1008425c0:     	mov	x14, #0x0               ; =0
1008425c4:     	mov	x27, #0x0               ; =0
1008425c8:     	mov	x20, #0x0               ; =0
1008425cc:     	ldur	x8, [x29, #-0xb0]
1008425d0:     	stur	x8, [x29, #-0x90]
1008425d4:     	ldur	q0, [x29, #-0xc0]
1008425d8:     	stur	q0, [x29, #-0xa0]
1008425dc:     	ldur	x26, [x29, #-0x90]
1008425e0:     	str	x15, [sp, #0xd0]
1008425e4:     	stp	x10, x9, [sp, #0xe8]
1008425e8:     	str	x11, [sp, #0xf8]
1008425ec:     	cbz	x26, 0x100842648 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x594>
1008425f0:     	ldr	x8, [x26, #0x18]
1008425f4:     	cmp	x8, x23
1008425f8:     	b.eq	0x1008426d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x61c>
1008425fc:     	stp	x12, x14, [sp, #0xc0]
100842600:     	str	x13, [sp, #0xb0]
100842604:     	mov	x19, x22
100842608:     	mov	x22, x27
10084260c:     	mov	x0, x23
100842610:     	mov	x27, x20
100842614:     	mov	x20, x24
100842618:     	mov	x24, x25
10084261c:     	mov	x25, x21
100842620:     	mov	x21, x28
100842624:     	bl	0x102443930 <_MAKE_TRACEBACK>
100842628:     	mov	x28, x0
10084262c:     	str	x26, [x0, #0x10]
100842630:     	ldr	x8, [x26]
100842634:     	add	x8, x8, #0x1
100842638:     	str	x8, [x26]
10084263c:     	ldur	x0, [x29, #-0x90]
100842640:     	cbnz	x0, 0x100842680 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x5cc>
100842644:     	b	0x10084269c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x5e8>
100842648:     	stp	x12, x14, [sp, #0xc0]
10084264c:     	str	x13, [sp, #0xb0]
100842650:     	mov	x19, x22
100842654:     	mov	x22, x27
100842658:     	mov	x0, x23
10084265c:     	mov	x27, x20
100842660:     	mov	x20, x24
100842664:     	mov	x24, x25
100842668:     	mov	x25, x21
10084266c:     	mov	x21, x28
100842670:     	bl	0x102443930 <_MAKE_TRACEBACK>
100842674:     	mov	x28, x0
100842678:     	ldur	x0, [x29, #-0x90]
10084267c:     	cbz	x0, 0x10084269c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x5e8>
100842680:     	ldr	x8, [x0]
100842684:     	subs	x8, x8, #0x1
100842688:     	str	x8, [x0]
10084268c:     	b.ne	0x10084269c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x5e8>
100842690:     	ldr	x8, [x0, #0x8]
100842694:     	ldr	x8, [x8, #0x30]
100842698:     	blr	x8
10084269c:     	stur	x28, [x29, #-0x90]
1008426a0:     	mov	x28, x21
1008426a4:     	mov	x21, x25
1008426a8:     	mov	x25, x24
1008426ac:     	mov	x24, x20
1008426b0:     	mov	x20, x27
1008426b4:     	mov	x27, x22
1008426b8:     	mov	x22, x19
1008426bc:     	ldp	x14, x15, [sp, #0xc8]
1008426c0:     	ldp	x10, x9, [sp, #0xe8]
1008426c4:     	ldr	x11, [sp, #0xf8]
1008426c8:     	ldr	x12, [sp, #0xc0]
1008426cc:     	ldr	x13, [sp, #0xb0]
1008426d0:     	ldr	x8, [sp, #0xe0]
1008426d4:     	stp	x8, x15, [sp, #0x60]
1008426d8:     	stp	x10, x9, [sp, #0x50]
1008426dc:     	mov	x8, x21
1008426e0:     	stp	x12, x11, [sp, #0x40]
1008426e4:     	mov	x9, x28
1008426e8:     	mov	x28, x12
1008426ec:     	mov	x21, x13
1008426f0:     	stp	x14, x13, [sp, #0x30]
1008426f4:     	mov	x19, x14
1008426f8:     	stp	x20, x27, [sp, #0x20]
1008426fc:     	ldr	x26, [sp, #0xb8]
100842700:     	stp	x26, x24, [sp, #0x10]
100842704:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100842708:     	add	x1, x1, #0xdba
10084270c:     	stp	x8, x9, [sp]
100842710:     	str	x8, [sp, #0xb0]
100842714:     	mov	x0, x23
100842718:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10084271c:     	ldr	x0, [x25, #0x1f8]
100842720:     	cmp	x23, x0
100842724:     	b.ne	0x100842748 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x694>
100842728:     	ldr	x8, [x0]
10084272c:     	subs	x8, x8, #0x1
100842730:     	str	x8, [x0]
100842734:     	b.ne	0x100842744 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x690>
100842738:     	ldr	x8, [x0, #0x8]
10084273c:     	ldr	x8, [x8, #0x30]
100842740:     	blr	x8
100842744:     	str	xzr, [x25, #0x1f8]
100842748:     	ldr	x8, [x22, #0x38]
10084274c:     	ldr	x9, [x8, #0x8]
100842750:     	ldp	x23, x9, [x9, #0x28]
100842754:     	str	x9, [x8, #0x8]
100842758:     	mov	w8, #-0x1               ; =-1
10084275c:     	str	w8, [x23, #0x40]
100842760:     	ldr	x0, [x23, #0x10]
100842764:     	cbz	x0, 0x10084277c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x6c8>
100842768:     	str	xzr, [x23, #0x10]
10084276c:     	ldr	x8, [x0]
100842770:     	subs	x8, x8, #0x1
100842774:     	str	x8, [x0]
100842778:     	b.eq	0x100842aa8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x9f4>
10084277c:     	ldr	x8, [x23]
100842780:     	subs	x8, x8, #0x1
100842784:     	str	x8, [x23]
100842788:     	b.ne	0x10084279c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x6e8>
10084278c:     	ldr	x8, [x23, #0x8]
100842790:     	ldr	x8, [x8, #0x30]
100842794:     	mov	x0, x23
100842798:     	blr	x8
10084279c:     	str	xzr, [x23, #0x88]
1008427a0:     	ldur	q0, [x29, #-0xa0]
1008427a4:     	str	q0, [sp, #0x100]
1008427a8:     	ldur	x8, [x29, #-0x90]
1008427ac:     	str	x8, [sp, #0x110]
1008427b0:     	stp	xzr, xzr, [x29, #-0xa0]
1008427b4:     	stur	xzr, [x29, #-0x90]
1008427b8:     	cbz	x24, 0x1008427dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x728>
1008427bc:     	ldr	x8, [x24]
1008427c0:     	subs	x8, x8, #0x1
1008427c4:     	str	x8, [x24]
1008427c8:     	b.ne	0x1008427dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x728>
1008427cc:     	ldr	x8, [x24, #0x8]
1008427d0:     	ldr	x8, [x8, #0x30]
1008427d4:     	mov	x0, x24
1008427d8:     	blr	x8
1008427dc:     	cbz	x20, 0x100842800 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x74c>
1008427e0:     	ldr	x8, [x20]
1008427e4:     	subs	x8, x8, #0x1
1008427e8:     	str	x8, [x20]
1008427ec:     	b.ne	0x100842800 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x74c>
1008427f0:     	ldr	x8, [x20, #0x8]
1008427f4:     	ldr	x8, [x8, #0x30]
1008427f8:     	mov	x0, x20
1008427fc:     	blr	x8
100842800:     	cbz	x27, 0x100842824 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x770>
100842804:     	ldr	x8, [x27]
100842808:     	subs	x8, x8, #0x1
10084280c:     	str	x8, [x27]
100842810:     	b.ne	0x100842824 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x770>
100842814:     	ldr	x8, [x27, #0x8]
100842818:     	ldr	x8, [x8, #0x30]
10084281c:     	mov	x0, x27
100842820:     	blr	x8
100842824:     	cbz	x19, 0x100842848 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x794>
100842828:     	ldr	x8, [x19]
10084282c:     	subs	x8, x8, #0x1
100842830:     	str	x8, [x19]
100842834:     	b.ne	0x100842848 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x794>
100842838:     	ldr	x8, [x19, #0x8]
10084283c:     	ldr	x8, [x8, #0x30]
100842840:     	mov	x0, x19
100842844:     	blr	x8
100842848:     	ldr	x20, [sp, #0xe0]
10084284c:     	cbz	x21, 0x100842870 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x7bc>
100842850:     	ldr	x8, [x21]
100842854:     	subs	x8, x8, #0x1
100842858:     	str	x8, [x21]
10084285c:     	b.ne	0x100842870 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x7bc>
100842860:     	ldr	x8, [x21, #0x8]
100842864:     	ldr	x8, [x8, #0x30]
100842868:     	mov	x0, x21
10084286c:     	blr	x8
100842870:     	cbz	x28, 0x100842894 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x7e0>
100842874:     	ldr	x8, [x28]
100842878:     	subs	x8, x8, #0x1
10084287c:     	str	x8, [x28]
100842880:     	b.ne	0x100842894 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x7e0>
100842884:     	ldr	x8, [x28, #0x8]
100842888:     	ldr	x8, [x8, #0x30]
10084288c:     	mov	x0, x28
100842890:     	blr	x8
100842894:     	ldr	x0, [sp, #0xf8]
100842898:     	ldr	x23, [sp, #0xd8]
10084289c:     	cbz	x0, 0x1008428bc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x808>
1008428a0:     	ldr	x8, [x0]
1008428a4:     	subs	x8, x8, #0x1
1008428a8:     	str	x8, [x0]
1008428ac:     	b.ne	0x1008428bc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x808>
1008428b0:     	ldr	x8, [x0, #0x8]
1008428b4:     	ldr	x8, [x8, #0x30]
1008428b8:     	blr	x8
1008428bc:     	ldr	x0, [sp, #0xe8]
1008428c0:     	ldr	x21, [sp, #0xb0]
1008428c4:     	cbz	x0, 0x1008428e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x830>
1008428c8:     	ldr	x8, [x0]
1008428cc:     	subs	x8, x8, #0x1
1008428d0:     	str	x8, [x0]
1008428d4:     	b.ne	0x1008428e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x830>
1008428d8:     	ldr	x8, [x0, #0x8]
1008428dc:     	ldr	x8, [x8, #0x30]
1008428e0:     	blr	x8
1008428e4:     	ldr	x0, [sp, #0xf0]
1008428e8:     	cbz	x0, 0x100842908 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x854>
1008428ec:     	ldr	x8, [x0]
1008428f0:     	subs	x8, x8, #0x1
1008428f4:     	str	x8, [x0]
1008428f8:     	b.ne	0x100842908 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x854>
1008428fc:     	ldr	x8, [x0, #0x8]
100842900:     	ldr	x8, [x8, #0x30]
100842904:     	blr	x8
100842908:     	cbz	x20, 0x10084292c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x878>
10084290c:     	ldr	x8, [x20]
100842910:     	subs	x8, x8, #0x1
100842914:     	str	x8, [x20]
100842918:     	b.ne	0x10084292c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x878>
10084291c:     	ldr	x8, [x20, #0x8]
100842920:     	ldr	x8, [x8, #0x30]
100842924:     	mov	x0, x20
100842928:     	blr	x8
10084292c:     	ldr	x0, [sp, #0xd0]
100842930:     	cbz	x0, 0x100842950 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x89c>
100842934:     	ldr	x8, [x0]
100842938:     	subs	x8, x8, #0x1
10084293c:     	str	x8, [x0]
100842940:     	b.ne	0x100842950 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x89c>
100842944:     	ldr	x8, [x0, #0x8]
100842948:     	ldr	x8, [x8, #0x30]
10084294c:     	blr	x8
100842950:     	ldr	q0, [sp, #0x100]
100842954:     	stur	q0, [x29, #-0xa0]
100842958:     	ldr	x8, [sp, #0x110]
10084295c:     	stur	x8, [x29, #-0x90]
100842960:     	ldr	x8, [x21]
100842964:     	subs	x8, x8, #0x1
100842968:     	str	x8, [x21]
10084296c:     	b.eq	0x1008429f8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x944>
100842970:     	ldr	x8, [x23]
100842974:     	subs	x8, x8, #0x1
100842978:     	str	x8, [x23]
10084297c:     	b.eq	0x100842a18 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x964>
100842980:     	ldr	x8, [x26]
100842984:     	subs	x8, x8, #0x1
100842988:     	str	x8, [x26]
10084298c:     	b.eq	0x100842a38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x984>
100842990:     	ldur	x8, [x29, #-0x90]
100842994:     	ldp	x0, x19, [x22, #0x60]
100842998:     	ldr	x26, [x22, #0x70]
10084299c:     	ldur	q0, [x29, #-0xa0]
1008429a0:     	str	q0, [x22, #0x60]
1008429a4:     	str	x8, [x22, #0x70]
1008429a8:     	cbz	x0, 0x1008429c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x914>
1008429ac:     	ldr	x8, [x0]
1008429b0:     	subs	x8, x8, #0x1
1008429b4:     	str	x8, [x0]
1008429b8:     	b.ne	0x1008429c8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x914>
1008429bc:     	ldr	x8, [x0, #0x8]
1008429c0:     	ldr	x8, [x8, #0x30]
1008429c4:     	blr	x8
1008429c8:     	cbz	x19, 0x1008429ec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x938>
1008429cc:     	ldr	x8, [x19]
1008429d0:     	subs	x8, x8, #0x1
1008429d4:     	str	x8, [x19]
1008429d8:     	b.ne	0x1008429ec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x938>
1008429dc:     	ldr	x8, [x19, #0x8]
1008429e0:     	ldr	x8, [x8, #0x30]
1008429e4:     	mov	x0, x19
1008429e8:     	blr	x8
1008429ec:     	mov	x25, #0x0               ; =0
1008429f0:     	cbnz	x26, 0x100843068 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfb4>
1008429f4:     	b	0x100843088 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfd4>
1008429f8:     	ldr	x8, [x21, #0x8]
1008429fc:     	ldr	x8, [x8, #0x30]
100842a00:     	mov	x0, x21
100842a04:     	blr	x8
100842a08:     	ldr	x8, [x23]
100842a0c:     	subs	x8, x8, #0x1
100842a10:     	str	x8, [x23]
100842a14:     	b.ne	0x100842980 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8cc>
100842a18:     	ldr	x8, [x23, #0x8]
100842a1c:     	ldr	x8, [x8, #0x30]
100842a20:     	mov	x0, x23
100842a24:     	blr	x8
100842a28:     	ldr	x8, [x26]
100842a2c:     	subs	x8, x8, #0x1
100842a30:     	str	x8, [x26]
100842a34:     	b.ne	0x100842990 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8dc>
100842a38:     	ldr	x8, [x26, #0x8]
100842a3c:     	ldr	x8, [x8, #0x30]
100842a40:     	mov	x0, x26
100842a44:     	blr	x8
100842a48:     	b	0x100842990 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x8dc>
100842a4c:     	ldr	x9, [x21, #0x8]
100842a50:     	ldr	x9, [x9, #0x30]
100842a54:     	mov	x19, x0
100842a58:     	mov	x0, x21
100842a5c:     	blr	x9
100842a60:     	mov	x0, x19
100842a64:     	cbnz	w0, 0x100842504 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x450>
100842a68:     	sub	x1, x29, #0xa0
100842a6c:     	mov	x0, x22
100842a70:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100842a74:     	mov	x21, x25
100842a78:     	tbz	w0, #0x0, 0x1008431d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x111c>
100842a7c:     	mov	w1, #0x0                ; =0
100842a80:     	mov	x25, x27
100842a84:     	ldur	x8, [x29, #-0x90]
100842a88:     	str	x26, [sp, #0xb8]
100842a8c:     	cbz	x8, 0x100842558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a4>
100842a90:     	ldr	x9, [x8, #0x18]
100842a94:     	cmp	x9, x23
100842a98:     	b.ne	0x100842558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a4>
100842a9c:     	ldr	w8, [x8, #0x24]
100842aa0:     	str	w8, [x23, #0x28]
100842aa4:     	b	0x100842558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a4>
100842aa8:     	ldr	x8, [x0, #0x8]
100842aac:     	ldr	x8, [x8, #0x30]
100842ab0:     	blr	x8
100842ab4:     	ldr	x8, [x23]
100842ab8:     	subs	x8, x8, #0x1
100842abc:     	str	x8, [x23]
100842ac0:     	b.ne	0x10084279c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x6e8>
100842ac4:     	b	0x10084278c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x6d8>
100842ac8:     	mov	x0, x22
100842acc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100842ad0:     	mov	x25, x0
100842ad4:     	ldr	x0, [x22, #0x140]
100842ad8:     	str	x24, [x22, #0x140]
100842adc:     	cbz	x0, 0x100842afc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xa48>
100842ae0:     	ldr	x8, [x0]
100842ae4:     	subs	x8, x8, #0x1
100842ae8:     	str	x8, [x0]
100842aec:     	b.ne	0x100842afc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xa48>
100842af0:     	ldr	x8, [x0, #0x8]
100842af4:     	ldr	x8, [x8, #0x30]
100842af8:     	blr	x8
100842afc:     	mov	x24, #0x0               ; =0
100842b00:     	b	0x100842e44 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd90>
100842b04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100842b08:     	add	x8, x8, #0xf78
100842b0c:     	ldr	x2, [x8, #0x160]
100842b10:     	mov	x0, x22
100842b14:     	mov	x1, x24
100842b18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100842b1c:     	mov	x20, x0
100842b20:     	cbz	x0, 0x100843128 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1074>
100842b24:     	mov	w8, #0x22               ; =34
100842b28:     	str	w8, [x23, #0x28]
100842b2c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100842b30:     	ldr	x2, [x8, #0x2c8]
100842b34:     	mov	x0, x22
100842b38:     	mov	x1, x20
100842b3c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100842b40:     	mov	x19, x0
100842b44:     	ldr	x8, [x20]
100842b48:     	subs	x8, x8, #0x1
100842b4c:     	str	x8, [x20]
100842b50:     	b.ne	0x100842b64 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xab0>
100842b54:     	ldr	x8, [x20, #0x8]
100842b58:     	ldr	x8, [x8, #0x30]
100842b5c:     	mov	x0, x20
100842b60:     	blr	x8
100842b64:     	cbz	x19, 0x100842338 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x284>
100842b68:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100842b6c:     	ldr	x1, [x8, #0x2d0]
100842b70:     	mov	x0, x19
100842b74:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100842b78:     	ldr	x8, [x19]
100842b7c:     	subs	x8, x8, #0x1
100842b80:     	str	x8, [x19]
100842b84:     	b.ne	0x100842ba0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xaec>
100842b88:     	ldr	x8, [x19, #0x8]
100842b8c:     	ldr	x8, [x8, #0x30]
100842b90:     	mov	x20, x0
100842b94:     	mov	x0, x19
100842b98:     	blr	x8
100842b9c:     	mov	x0, x20
100842ba0:     	cmp	w0, #0x1
100842ba4:     	ldr	x26, [sp, #0xb8]
100842ba8:     	b.eq	0x100842e38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd84>
100842bac:     	cmn	w0, #0x1
100842bb0:     	b.eq	0x100842338 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x284>
100842bb4:     	str	x21, [sp, #0xb0]
100842bb8:     	mov	x0, x26
100842bbc:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100842bc0:     	cbz	x0, 0x1008431a4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x10f0>
100842bc4:     	mov	x19, x0
100842bc8:     	str	x24, [sp, #0xa0]
100842bcc:     	mov	x0, x22
100842bd0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100842bd4:     	str	x0, [sp, #0xa8]
100842bd8:     	mov	x27, #0x0               ; =0
100842bdc:     	mov	x21, #0x0               ; =0
100842be0:     	mov	x24, #0x0               ; =0
100842be4:     	mov	w28, #0x25              ; =37
100842be8:     	ldr	x8, [x19, #0x8]
100842bec:     	ldr	x8, [x8, #0xe0]
100842bf0:     	cbz	x8, 0x100843318 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1264>
100842bf4:     	mov	x0, x19
100842bf8:     	blr	x8
100842bfc:     	cbz	x0, 0x100843328 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1274>
100842c00:     	mov	x20, x0
100842c04:     	cbz	x27, 0x100842c28 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xb74>
100842c08:     	ldr	x8, [x27]
100842c0c:     	subs	x8, x8, #0x1
100842c10:     	str	x8, [x27]
100842c14:     	b.ne	0x100842c28 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xb74>
100842c18:     	ldr	x8, [x27, #0x8]
100842c1c:     	ldr	x8, [x8, #0x30]
100842c20:     	mov	x0, x27
100842c24:     	blr	x8
100842c28:     	mov	x0, x20
100842c2c:     	bl	0x1024a0f78 <_MAKE_UNPACK_ITERATOR>
100842c30:     	cbz	x0, 0x10084320c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1158>
100842c34:     	mov	x27, x0
100842c38:     	ldr	x8, [x0, #0x8]
100842c3c:     	ldr	x8, [x8, #0xe0]
100842c40:     	blr	x8
100842c44:     	mov	x25, x0
100842c48:     	cbz	x0, 0x100844518 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2464>
100842c4c:     	ldr	x8, [x27, #0x8]
100842c50:     	ldr	x8, [x8, #0xe0]
100842c54:     	mov	x0, x27
100842c58:     	blr	x8
100842c5c:     	cbz	x0, 0x100844538 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2484>
100842c60:     	mov	x26, x0
100842c64:     	sub	x1, x29, #0xa0
100842c68:     	mov	x0, x22
100842c6c:     	mov	x2, x27
100842c70:     	bl	0x100841ce8 <_UNPACK_ITERATOR_CHECK>
100842c74:     	tbz	w0, #0x0, 0x100843238 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1184>
100842c78:     	ldr	x8, [x27]
100842c7c:     	subs	x8, x8, #0x1
100842c80:     	str	x8, [x27]
100842c84:     	b.ne	0x100842c98 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xbe4>
100842c88:     	ldr	x8, [x27, #0x8]
100842c8c:     	ldr	x8, [x8, #0x30]
100842c90:     	mov	x0, x27
100842c94:     	blr	x8
100842c98:     	ldr	x8, [x25]
100842c9c:     	add	x8, x8, #0x1
100842ca0:     	str	x8, [x25]
100842ca4:     	cbz	x24, 0x100842cc8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc14>
100842ca8:     	ldr	x8, [x24]
100842cac:     	subs	x8, x8, #0x1
100842cb0:     	str	x8, [x24]
100842cb4:     	b.ne	0x100842cc8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc14>
100842cb8:     	ldr	x8, [x24, #0x8]
100842cbc:     	ldr	x8, [x8, #0x30]
100842cc0:     	mov	x0, x24
100842cc4:     	blr	x8
100842cc8:     	ldr	x8, [x25]
100842ccc:     	subs	x8, x8, #0x1
100842cd0:     	str	x8, [x25]
100842cd4:     	b.ne	0x100842ce8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc34>
100842cd8:     	ldr	x8, [x25, #0x8]
100842cdc:     	ldr	x8, [x8, #0x30]
100842ce0:     	mov	x0, x25
100842ce4:     	blr	x8
100842ce8:     	ldr	x8, [x26]
100842cec:     	add	x8, x8, #0x1
100842cf0:     	str	x8, [x26]
100842cf4:     	cbz	x21, 0x100842d18 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc64>
100842cf8:     	ldr	x8, [x21]
100842cfc:     	subs	x8, x8, #0x1
100842d00:     	str	x8, [x21]
100842d04:     	b.ne	0x100842d18 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc64>
100842d08:     	ldr	x8, [x21, #0x8]
100842d0c:     	ldr	x8, [x8, #0x30]
100842d10:     	mov	x0, x21
100842d14:     	blr	x8
100842d18:     	ldr	x8, [x26]
100842d1c:     	subs	x8, x8, #0x1
100842d20:     	str	x8, [x26]
100842d24:     	b.ne	0x100842d38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xc84>
100842d28:     	ldr	x8, [x26, #0x8]
100842d2c:     	ldr	x8, [x8, #0x30]
100842d30:     	mov	x0, x26
100842d34:     	blr	x8
100842d38:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100842d3c:     	ldr	x2, [x8, #0x248]
100842d40:     	mov	x0, x22
100842d44:     	mov	x1, x25
100842d48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100842d4c:     	cbz	x0, 0x1008431e8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1134>
100842d50:     	mov	x24, x0
100842d54:     	str	w28, [x23, #0x28]
100842d58:     	mov	x0, x22
100842d5c:     	mov	x1, x24
100842d60:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100842d64:     	mov	x21, x0
100842d68:     	ldr	x8, [x24]
100842d6c:     	subs	x8, x8, #0x1
100842d70:     	str	x8, [x24]
100842d74:     	b.ne	0x100842d88 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xcd4>
100842d78:     	ldr	x8, [x24, #0x8]
100842d7c:     	ldr	x8, [x8, #0x30]
100842d80:     	mov	x0, x24
100842d84:     	blr	x8
100842d88:     	cbz	x21, 0x1008431e8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1134>
100842d8c:     	ldr	x0, [sp, #0xa8]
100842d90:     	mov	x1, x21
100842d94:     	mov	x2, x26
100842d98:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100842d9c:     	mov	x24, x0
100842da0:     	ldr	x8, [x21]
100842da4:     	subs	x8, x8, #0x1
100842da8:     	str	x8, [x21]
100842dac:     	b.ne	0x100842dc0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd0c>
100842db0:     	ldr	x8, [x21, #0x8]
100842db4:     	ldr	x8, [x8, #0x30]
100842db8:     	mov	x0, x21
100842dbc:     	blr	x8
100842dc0:     	cbnz	w24, 0x1008431e8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1134>
100842dc4:     	ldr	x21, [x22, #0x10]
100842dc8:     	ldr	x8, [x21, #0x28]
100842dcc:     	add	x8, x8, #0x160
100842dd0:     	ldar	w8, [x8]
100842dd4:     	cbnz	w8, 0x100842de4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd30>
100842dd8:     	add	x8, x21, #0x78
100842ddc:     	ldar	w8, [x8]
100842de0:     	cbz	w8, 0x100842df4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd40>
100842de4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100842de8:     	tbz	w0, #0x1f, 0x100842df4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd40>
100842dec:     	ldur	x8, [x22, #0x60]
100842df0:     	cbnz	x8, 0x1008432f4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1240>
100842df4:     	add	x8, x21, #0x68
100842df8:     	ldar	w8, [x8]
100842dfc:     	cbz	w8, 0x100842e0c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xd58>
100842e00:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100842e04:     	mov	x0, x22
100842e08:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100842e0c:     	ldr	x1, [x22, #0x90]
100842e10:     	mov	x27, x20
100842e14:     	mov	x21, x26
100842e18:     	mov	x24, x25
100842e1c:     	cbz	x1, 0x100842be8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xb34>
100842e20:     	str	xzr, [x22, #0x90]
100842e24:     	mov	x0, x22
100842e28:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
100842e2c:     	mov	x9, x22
100842e30:     	ldr	x8, [x22, #0x60]
100842e34:     	b	0x1008432f8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1244>
100842e38:     	mov	x0, x22
100842e3c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100842e40:     	mov	x25, x0
100842e44:     	mov	x19, #0x0               ; =0
100842e48:     	mov	x27, #0x0               ; =0
100842e4c:     	stp	xzr, xzr, [sp, #0xe8]
100842e50:     	str	xzr, [sp, #0xf8]
100842e54:     	stp	xzr, xzr, [sp, #0xc0]
100842e58:     	mov	x28, #0x0               ; =0
100842e5c:     	mov	x23, #0x0               ; =0
100842e60:     	mov	x20, #0x0               ; =0
100842e64:     	ldr	x8, [x22, #0x38]
100842e68:     	ldr	x9, [x8, #0x8]
100842e6c:     	ldp	x22, x9, [x9, #0x28]
100842e70:     	str	x9, [x8, #0x8]
100842e74:     	mov	w8, #-0x1               ; =-1
100842e78:     	str	w8, [x22, #0x40]
100842e7c:     	ldr	x0, [x22, #0x10]
100842e80:     	cbz	x0, 0x100842ea4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xdf0>
100842e84:     	str	xzr, [x22, #0x10]
100842e88:     	ldr	x8, [x0]
100842e8c:     	subs	x8, x8, #0x1
100842e90:     	str	x8, [x0]
100842e94:     	b.ne	0x100842ea4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xdf0>
100842e98:     	ldr	x8, [x0, #0x8]
100842e9c:     	ldr	x8, [x8, #0x30]
100842ea0:     	blr	x8
100842ea4:     	ldr	x8, [x22]
100842ea8:     	subs	x8, x8, #0x1
100842eac:     	str	x8, [x22]
100842eb0:     	b.ne	0x100842ec4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe10>
100842eb4:     	ldr	x8, [x22, #0x8]
100842eb8:     	ldr	x8, [x8, #0x30]
100842ebc:     	mov	x0, x22
100842ec0:     	blr	x8
100842ec4:     	str	xzr, [x22, #0x88]
100842ec8:     	ldr	x22, [sp, #0xd8]
100842ecc:     	cbz	x24, 0x100842ef0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe3c>
100842ed0:     	ldr	x8, [x24]
100842ed4:     	subs	x8, x8, #0x1
100842ed8:     	str	x8, [x24]
100842edc:     	b.ne	0x100842ef0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe3c>
100842ee0:     	ldr	x8, [x24, #0x8]
100842ee4:     	ldr	x8, [x8, #0x30]
100842ee8:     	mov	x0, x24
100842eec:     	blr	x8
100842ef0:     	cbz	x20, 0x100842f14 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe60>
100842ef4:     	ldr	x8, [x20]
100842ef8:     	subs	x8, x8, #0x1
100842efc:     	str	x8, [x20]
100842f00:     	b.ne	0x100842f14 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe60>
100842f04:     	ldr	x8, [x20, #0x8]
100842f08:     	ldr	x8, [x8, #0x30]
100842f0c:     	mov	x0, x20
100842f10:     	blr	x8
100842f14:     	cbz	x23, 0x100842f38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe84>
100842f18:     	ldr	x8, [x23]
100842f1c:     	subs	x8, x8, #0x1
100842f20:     	str	x8, [x23]
100842f24:     	b.ne	0x100842f38 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xe84>
100842f28:     	ldr	x8, [x23, #0x8]
100842f2c:     	ldr	x8, [x8, #0x30]
100842f30:     	mov	x0, x23
100842f34:     	blr	x8
100842f38:     	ldr	x0, [sp, #0xc8]
100842f3c:     	cbz	x0, 0x100842f5c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xea8>
100842f40:     	ldr	x8, [x0]
100842f44:     	subs	x8, x8, #0x1
100842f48:     	str	x8, [x0]
100842f4c:     	b.ne	0x100842f5c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xea8>
100842f50:     	ldr	x8, [x0, #0x8]
100842f54:     	ldr	x8, [x8, #0x30]
100842f58:     	blr	x8
100842f5c:     	cbz	x28, 0x100842f80 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xecc>
100842f60:     	ldr	x8, [x28]
100842f64:     	subs	x8, x8, #0x1
100842f68:     	str	x8, [x28]
100842f6c:     	b.ne	0x100842f80 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xecc>
100842f70:     	ldr	x8, [x28, #0x8]
100842f74:     	ldr	x8, [x8, #0x30]
100842f78:     	mov	x0, x28
100842f7c:     	blr	x8
100842f80:     	ldr	x0, [sp, #0xc0]
100842f84:     	cbz	x0, 0x100842fa4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xef0>
100842f88:     	ldr	x8, [x0]
100842f8c:     	subs	x8, x8, #0x1
100842f90:     	str	x8, [x0]
100842f94:     	b.ne	0x100842fa4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xef0>
100842f98:     	ldr	x8, [x0, #0x8]
100842f9c:     	ldr	x8, [x8, #0x30]
100842fa0:     	blr	x8
100842fa4:     	ldr	x0, [sp, #0xf8]
100842fa8:     	cbz	x0, 0x100842fc8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf14>
100842fac:     	ldr	x8, [x0]
100842fb0:     	subs	x8, x8, #0x1
100842fb4:     	str	x8, [x0]
100842fb8:     	b.ne	0x100842fc8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf14>
100842fbc:     	ldr	x8, [x0, #0x8]
100842fc0:     	ldr	x8, [x8, #0x30]
100842fc4:     	blr	x8
100842fc8:     	ldr	x0, [sp, #0xe8]
100842fcc:     	cbz	x0, 0x100842fec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf38>
100842fd0:     	ldr	x8, [x0]
100842fd4:     	subs	x8, x8, #0x1
100842fd8:     	str	x8, [x0]
100842fdc:     	b.ne	0x100842fec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf38>
100842fe0:     	ldr	x8, [x0, #0x8]
100842fe4:     	ldr	x8, [x8, #0x30]
100842fe8:     	blr	x8
100842fec:     	ldr	x0, [sp, #0xf0]
100842ff0:     	cbz	x0, 0x100843010 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf5c>
100842ff4:     	ldr	x8, [x0]
100842ff8:     	subs	x8, x8, #0x1
100842ffc:     	str	x8, [x0]
100843000:     	b.ne	0x100843010 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf5c>
100843004:     	ldr	x8, [x0, #0x8]
100843008:     	ldr	x8, [x8, #0x30]
10084300c:     	blr	x8
100843010:     	cbz	x27, 0x100843034 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf80>
100843014:     	ldr	x8, [x27]
100843018:     	subs	x8, x8, #0x1
10084301c:     	str	x8, [x27]
100843020:     	b.ne	0x100843034 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf80>
100843024:     	ldr	x8, [x27, #0x8]
100843028:     	ldr	x8, [x8, #0x30]
10084302c:     	mov	x0, x27
100843030:     	blr	x8
100843034:     	cbz	x19, 0x100843048 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xf94>
100843038:     	ldr	x8, [x19]
10084303c:     	subs	x8, x8, #0x1
100843040:     	str	x8, [x19]
100843044:     	b.eq	0x1008430c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1010>
100843048:     	ldr	x8, [x21]
10084304c:     	subs	x8, x8, #0x1
100843050:     	str	x8, [x21]
100843054:     	b.eq	0x1008430e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1030>
100843058:     	ldr	x8, [x22]
10084305c:     	subs	x8, x8, #0x1
100843060:     	str	x8, [x22]
100843064:     	b.eq	0x100843104 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1050>
100843068:     	ldr	x8, [x26]
10084306c:     	subs	x8, x8, #0x1
100843070:     	str	x8, [x26]
100843074:     	b.ne	0x100843088 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfd4>
100843078:     	ldr	x8, [x26, #0x8]
10084307c:     	ldr	x8, [x8, #0x30]
100843080:     	mov	x0, x26
100843084:     	blr	x8
100843088:     	ldur	x8, [x29, #-0x60]
10084308c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100843090:     	ldr	x9, [x9, #0x10]
100843094:     	ldr	x9, [x9]
100843098:     	cmp	x9, x8
10084309c:     	b.ne	0x100843314 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1260>
1008430a0:     	mov	x0, x25
1008430a4:     	add	sp, sp, #0x1d0
1008430a8:     	ldp	x29, x30, [sp, #0x50]
1008430ac:     	ldp	x20, x19, [sp, #0x40]
1008430b0:     	ldp	x22, x21, [sp, #0x30]
1008430b4:     	ldp	x24, x23, [sp, #0x20]
1008430b8:     	ldp	x26, x25, [sp, #0x10]
1008430bc:     	ldp	x28, x27, [sp], #0x60
1008430c0:     	ret
1008430c4:     	ldr	x8, [x19, #0x8]
1008430c8:     	ldr	x8, [x8, #0x30]
1008430cc:     	mov	x0, x19
1008430d0:     	blr	x8
1008430d4:     	ldr	x8, [x21]
1008430d8:     	subs	x8, x8, #0x1
1008430dc:     	str	x8, [x21]
1008430e0:     	b.ne	0x100843058 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfa4>
1008430e4:     	ldr	x8, [x21, #0x8]
1008430e8:     	ldr	x8, [x8, #0x30]
1008430ec:     	mov	x0, x21
1008430f0:     	blr	x8
1008430f4:     	ldr	x8, [x22]
1008430f8:     	subs	x8, x8, #0x1
1008430fc:     	str	x8, [x22]
100843100:     	b.ne	0x100843068 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfb4>
100843104:     	ldr	x8, [x22, #0x8]
100843108:     	ldr	x8, [x8, #0x30]
10084310c:     	mov	x0, x22
100843110:     	blr	x8
100843114:     	ldr	x8, [x26]
100843118:     	subs	x8, x8, #0x1
10084311c:     	str	x8, [x26]
100843120:     	b.ne	0x100843088 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfd4>
100843124:     	b	0x100843078 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xfc4>
100843128:     	mov	x15, #0x0               ; =0
10084312c:     	str	xzr, [sp, #0xe0]
100843130:     	mov	x9, #0x0                ; =0
100843134:     	mov	x10, #0x0               ; =0
100843138:     	mov	x11, #0x0               ; =0
10084313c:     	mov	x12, #0x0               ; =0
100843140:     	mov	x13, #0x0               ; =0
100843144:     	mov	x14, #0x0               ; =0
100843148:     	mov	x27, #0x0               ; =0
10084314c:     	ldr	q0, [x22, #0x60]
100843150:     	stur	q0, [x29, #-0xa0]
100843154:     	ldr	x8, [x22, #0x70]
100843158:     	stur	x8, [x29, #-0x90]
10084315c:     	stp	xzr, xzr, [x22, #0x68]
100843160:     	str	xzr, [x22, #0x60]
100843164:     	mov	w1, #0x22               ; =34
100843168:     	ldr	x28, [sp, #0xd8]
10084316c:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
100843170:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843174:     	ldr	x2, [x8, #0x2b0]
100843178:     	sub	x1, x29, #0xa0
10084317c:     	mov	x0, x22
100843180:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100843184:     	b	0x1008423ec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x338>
100843188:     	str	x26, [sp, #0xb8]
10084318c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843190:     	ldr	x2, [x8, #0x2b0]
100843194:     	sub	x1, x29, #0xa0
100843198:     	mov	x0, x22
10084319c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008431a0:     	b	0x100842554 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a0>
1008431a4:     	ldr	q0, [x22, #0x60]
1008431a8:     	stur	q0, [x29, #-0xa0]
1008431ac:     	ldr	x8, [x22, #0x70]
1008431b0:     	stur	x8, [x29, #-0x90]
1008431b4:     	stp	xzr, xzr, [x22, #0x68]
1008431b8:     	str	xzr, [x22, #0x60]
1008431bc:     	stur	x8, [x29, #-0xf0]
1008431c0:     	ldur	q0, [x29, #-0xa0]
1008431c4:     	stur	q0, [x29, #-0x100]
1008431c8:     	ldr	x28, [sp, #0xd8]
1008431cc:     	b	0x10084348c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x13d8>
1008431d0:     	mov	w1, #0x1e               ; =30
1008431d4:     	mov	x25, x27
1008431d8:     	ldur	x8, [x29, #-0x90]
1008431dc:     	str	x26, [sp, #0xb8]
1008431e0:     	cbnz	x8, 0x100842a90 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x9dc>
1008431e4:     	b	0x100842558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x4a4>
1008431e8:     	ldr	q0, [x22, #0x60]
1008431ec:     	stur	q0, [x29, #-0xa0]
1008431f0:     	ldr	x8, [x22, #0x70]
1008431f4:     	stur	x8, [x29, #-0x90]
1008431f8:     	stp	xzr, xzr, [x22, #0x68]
1008431fc:     	stur	xzr, [x22, #0x60]
100843200:     	mov	x21, x26
100843204:     	mov	x24, x25
100843208:     	b	0x100843388 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x12d4>
10084320c:     	ldr	q0, [x22, #0x60]
100843210:     	stur	q0, [x29, #-0xa0]
100843214:     	ldr	x8, [x22, #0x70]
100843218:     	stur	x8, [x29, #-0x90]
10084321c:     	stp	xzr, xzr, [x22, #0x68]
100843220:     	str	x22, [sp, #0x98]
100843224:     	stur	xzr, [x22, #0x60]
100843228:     	stur	x8, [x29, #-0xb0]
10084322c:     	ldur	q0, [x29, #-0xa0]
100843230:     	stur	q0, [x29, #-0xc0]
100843234:     	b	0x1008432d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1220>
100843238:     	str	x22, [sp, #0x98]
10084323c:     	ldur	q0, [x29, #-0xa0]
100843240:     	stur	q0, [x29, #-0x80]
100843244:     	ldur	x8, [x29, #-0x90]
100843248:     	stur	x8, [x29, #-0x70]
10084324c:     	stp	xzr, xzr, [x29, #-0x98]
100843250:     	stur	xzr, [x29, #-0xa0]
100843254:     	ldr	x8, [x27]
100843258:     	subs	x8, x8, #0x1
10084325c:     	str	x8, [x27]
100843260:     	b.ne	0x100843274 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x11c0>
100843264:     	ldr	x8, [x27, #0x8]
100843268:     	ldr	x8, [x8, #0x30]
10084326c:     	mov	x0, x27
100843270:     	blr	x8
100843274:     	ldur	q0, [x29, #-0x80]
100843278:     	stur	q0, [x29, #-0xc0]
10084327c:     	ldur	x8, [x29, #-0x70]
100843280:     	stur	x8, [x29, #-0xb0]
100843284:     	stp	xzr, xzr, [x29, #-0x98]
100843288:     	stur	xzr, [x29, #-0xa0]
10084328c:     	cbz	x25, 0x1008432b0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x11fc>
100843290:     	ldr	x8, [x25]
100843294:     	subs	x8, x8, #0x1
100843298:     	str	x8, [x25]
10084329c:     	b.ne	0x1008432b0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x11fc>
1008432a0:     	ldr	x8, [x25, #0x8]
1008432a4:     	ldr	x8, [x8, #0x30]
1008432a8:     	mov	x0, x25
1008432ac:     	blr	x8
1008432b0:     	cbz	x26, 0x1008432d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1220>
1008432b4:     	ldr	x8, [x26]
1008432b8:     	subs	x8, x8, #0x1
1008432bc:     	str	x8, [x26]
1008432c0:     	b.ne	0x1008432d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1220>
1008432c4:     	ldr	x8, [x26, #0x8]
1008432c8:     	ldr	x8, [x8, #0x30]
1008432cc:     	mov	x0, x26
1008432d0:     	blr	x8
1008432d4:     	ldur	q0, [x29, #-0xc0]
1008432d8:     	stur	q0, [x29, #-0xa0]
1008432dc:     	ldur	x8, [x29, #-0xb0]
1008432e0:     	stur	x8, [x29, #-0x90]
1008432e4:     	ldr	x28, [sp, #0xd8]
1008432e8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008432ec:     	ldr	x22, [sp, #0x98]
1008432f0:     	b	0x100843390 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x12dc>
1008432f4:     	mov	x9, x22
1008432f8:     	stur	x8, [x29, #-0xa0]
1008432fc:     	mov	x22, x9
100843300:     	ldur	q0, [x9, #0x68]
100843304:     	stur	q0, [x29, #-0x98]
100843308:     	stp	xzr, xzr, [x9, #0x60]
10084330c:     	stur	xzr, [x9, #0x70]
100843310:     	b	0x100843200 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x114c>
100843314:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100843318:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084331c:     	add	x0, x0, #0x9c7
100843320:     	mov	x1, x19
100843324:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100843328:     	mov	x0, x22
10084332c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100843330:     	tbz	w0, #0x0, 0x10084336c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x12b8>
100843334:     	ldr	x20, [sp, #0xa8]
100843338:     	ldr	x8, [x20]
10084333c:     	add	x8, x8, #0x1
100843340:     	str	x8, [x20]
100843344:     	ldr	x8, [x19]
100843348:     	subs	x8, x8, #0x1
10084334c:     	str	x8, [x19]
100843350:     	b.eq	0x1008434d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x141c>
100843354:     	ldr	x8, [x20]
100843358:     	subs	x8, x8, #0x1
10084335c:     	str	x8, [x20]
100843360:     	b.eq	0x1008434f0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x143c>
100843364:     	cbnz	x27, 0x100843504 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1450>
100843368:     	b	0x100843524 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1470>
10084336c:     	ldr	q0, [x22, #0x60]
100843370:     	stur	q0, [x29, #-0xa0]
100843374:     	ldr	x8, [x22, #0x70]
100843378:     	stur	x8, [x29, #-0x90]
10084337c:     	stp	xzr, xzr, [x22, #0x68]
100843380:     	stur	xzr, [x22, #0x60]
100843384:     	mov	x20, x27
100843388:     	ldr	x28, [sp, #0xd8]
10084338c:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
100843390:     	ldur	q0, [x29, #-0xa0]
100843394:     	stur	q0, [x29, #-0xe0]
100843398:     	ldur	x8, [x29, #-0x90]
10084339c:     	stur	x8, [x29, #-0xd0]
1008433a0:     	stp	xzr, xzr, [x29, #-0x98]
1008433a4:     	stur	xzr, [x29, #-0xa0]
1008433a8:     	ldr	x8, [x19]
1008433ac:     	subs	x8, x8, #0x1
1008433b0:     	str	x8, [x19]
1008433b4:     	b.eq	0x1008433d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1320>
1008433b8:     	ldr	x0, [sp, #0xa8]
1008433bc:     	ldr	x8, [x0]
1008433c0:     	subs	x8, x8, #0x1
1008433c4:     	str	x8, [x0]
1008433c8:     	b.eq	0x1008433f8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1344>
1008433cc:     	cbnz	x20, 0x100843408 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1354>
1008433d0:     	b	0x100843428 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1374>
1008433d4:     	ldr	x8, [x19, #0x8]
1008433d8:     	ldr	x8, [x8, #0x30]
1008433dc:     	mov	x0, x19
1008433e0:     	blr	x8
1008433e4:     	ldr	x0, [sp, #0xa8]
1008433e8:     	ldr	x8, [x0]
1008433ec:     	subs	x8, x8, #0x1
1008433f0:     	str	x8, [x0]
1008433f4:     	b.ne	0x1008433cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1318>
1008433f8:     	ldr	x8, [x0, #0x8]
1008433fc:     	ldr	x8, [x8, #0x30]
100843400:     	blr	x8
100843404:     	cbz	x20, 0x100843428 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1374>
100843408:     	ldr	x8, [x20]
10084340c:     	subs	x8, x8, #0x1
100843410:     	str	x8, [x20]
100843414:     	b.ne	0x100843428 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1374>
100843418:     	ldr	x8, [x20, #0x8]
10084341c:     	ldr	x8, [x8, #0x30]
100843420:     	mov	x0, x20
100843424:     	blr	x8
100843428:     	ldur	q0, [x29, #-0xe0]
10084342c:     	stur	q0, [x29, #-0x100]
100843430:     	ldur	x8, [x29, #-0xd0]
100843434:     	stur	x8, [x29, #-0xf0]
100843438:     	stp	xzr, xzr, [x29, #-0x98]
10084343c:     	stur	xzr, [x29, #-0xa0]
100843440:     	cbz	x24, 0x100843464 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x13b0>
100843444:     	ldr	x8, [x24]
100843448:     	subs	x8, x8, #0x1
10084344c:     	str	x8, [x24]
100843450:     	b.ne	0x100843464 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x13b0>
100843454:     	ldr	x8, [x24, #0x8]
100843458:     	ldr	x8, [x8, #0x30]
10084345c:     	mov	x0, x24
100843460:     	blr	x8
100843464:     	ldr	x24, [sp, #0xa0]
100843468:     	cbz	x21, 0x10084348c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x13d8>
10084346c:     	ldr	x8, [x21]
100843470:     	subs	x8, x8, #0x1
100843474:     	str	x8, [x21]
100843478:     	b.ne	0x10084348c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x13d8>
10084347c:     	ldr	x8, [x21, #0x8]
100843480:     	ldr	x8, [x8, #0x30]
100843484:     	mov	x0, x21
100843488:     	blr	x8
10084348c:     	mov	x15, #0x0               ; =0
100843490:     	str	xzr, [sp, #0xe0]
100843494:     	mov	x9, #0x0                ; =0
100843498:     	mov	x10, #0x0               ; =0
10084349c:     	mov	x11, #0x0               ; =0
1008434a0:     	mov	x12, #0x0               ; =0
1008434a4:     	mov	x13, #0x0               ; =0
1008434a8:     	mov	x14, #0x0               ; =0
1008434ac:     	mov	x27, #0x0               ; =0
1008434b0:     	mov	x20, #0x0               ; =0
1008434b4:     	ldur	q0, [x29, #-0x100]
1008434b8:     	stur	q0, [x29, #-0xa0]
1008434bc:     	ldur	x8, [x29, #-0xf0]
1008434c0:     	stur	x8, [x29, #-0x90]
1008434c4:     	mov	w1, #0x24               ; =36
1008434c8:     	ldr	x21, [sp, #0xb0]
1008434cc:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
1008434d0:     	ldr	x8, [x19, #0x8]
1008434d4:     	ldr	x8, [x8, #0x30]
1008434d8:     	mov	x0, x19
1008434dc:     	blr	x8
1008434e0:     	ldr	x8, [x20]
1008434e4:     	subs	x8, x8, #0x1
1008434e8:     	str	x8, [x20]
1008434ec:     	b.ne	0x100843364 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x12b0>
1008434f0:     	ldr	x8, [x20, #0x8]
1008434f4:     	ldr	x8, [x8, #0x30]
1008434f8:     	mov	x0, x20
1008434fc:     	blr	x8
100843500:     	cbz	x27, 0x100843524 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1470>
100843504:     	ldr	x8, [x27]
100843508:     	subs	x8, x8, #0x1
10084350c:     	str	x8, [x27]
100843510:     	b.ne	0x100843524 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1470>
100843514:     	ldr	x8, [x27, #0x8]
100843518:     	ldr	x8, [x8, #0x30]
10084351c:     	mov	x0, x27
100843520:     	blr	x8
100843524:     	cbz	x24, 0x100843548 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1494>
100843528:     	ldr	x8, [x24]
10084352c:     	subs	x8, x8, #0x1
100843530:     	str	x8, [x24]
100843534:     	b.ne	0x100843548 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1494>
100843538:     	ldr	x8, [x24, #0x8]
10084353c:     	ldr	x8, [x8, #0x30]
100843540:     	mov	x0, x24
100843544:     	blr	x8
100843548:     	cbz	x21, 0x10084356c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x14b8>
10084354c:     	ldr	x8, [x21]
100843550:     	subs	x8, x8, #0x1
100843554:     	str	x8, [x21]
100843558:     	b.ne	0x10084356c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x14b8>
10084355c:     	ldr	x8, [x21, #0x8]
100843560:     	ldr	x8, [x8, #0x30]
100843564:     	mov	x0, x21
100843568:     	blr	x8
10084356c:     	mov	x0, x22
100843570:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100843574:     	mov	x27, x0
100843578:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084357c:     	add	x8, x8, #0xf78
100843580:     	ldr	x2, [x8, #0x160]
100843584:     	mov	x0, x22
100843588:     	ldr	x24, [sp, #0xa0]
10084358c:     	mov	x1, x24
100843590:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843594:     	cbz	x0, 0x100843668 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x15b4>
100843598:     	mov	x20, x0
10084359c:     	mov	w8, #0x29               ; =41
1008435a0:     	str	w8, [x23, #0x28]
1008435a4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008435a8:     	ldr	x2, [x8, #0x2d8]
1008435ac:     	mov	x0, x22
1008435b0:     	mov	x1, x20
1008435b4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008435b8:     	mov	x19, x0
1008435bc:     	ldr	x8, [x20]
1008435c0:     	subs	x8, x8, #0x1
1008435c4:     	str	x8, [x20]
1008435c8:     	b.ne	0x1008435dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1528>
1008435cc:     	ldr	x8, [x20, #0x8]
1008435d0:     	ldr	x8, [x8, #0x30]
1008435d4:     	mov	x0, x20
1008435d8:     	blr	x8
1008435dc:     	cbz	x19, 0x100843668 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x15b4>
1008435e0:     	mov	x26, x27
1008435e4:     	mov	x0, x19
1008435e8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008435ec:     	cmn	w0, #0x1
1008435f0:     	b.ne	0x1008436b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1600>
1008435f4:     	ldr	q0, [x22, #0x60]
1008435f8:     	stur	q0, [x29, #-0xa0]
1008435fc:     	ldr	x8, [x22, #0x70]
100843600:     	stur	x8, [x29, #-0x90]
100843604:     	stp	xzr, xzr, [x22, #0x68]
100843608:     	stur	xzr, [x22, #0x60]
10084360c:     	ldr	x8, [x19]
100843610:     	subs	x8, x8, #0x1
100843614:     	str	x8, [x19]
100843618:     	b.ne	0x10084362c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1578>
10084361c:     	ldr	x8, [x19, #0x8]
100843620:     	ldr	x8, [x8, #0x30]
100843624:     	mov	x0, x19
100843628:     	blr	x8
10084362c:     	mov	x15, #0x0               ; =0
100843630:     	str	xzr, [sp, #0xe0]
100843634:     	mov	x9, #0x0                ; =0
100843638:     	mov	x10, #0x0               ; =0
10084363c:     	mov	x11, #0x0               ; =0
100843640:     	mov	x12, #0x0               ; =0
100843644:     	mov	x13, #0x0               ; =0
100843648:     	mov	x14, #0x0               ; =0
10084364c:     	mov	w1, #0x29               ; =41
100843650:     	ldr	x28, [sp, #0xd8]
100843654:     	ldp	x20, x21, [sp, #0xa8]
100843658:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
10084365c:     	ldr	x24, [sp, #0xa0]
100843660:     	mov	x27, x26
100843664:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
100843668:     	mov	x15, #0x0               ; =0
10084366c:     	str	xzr, [sp, #0xe0]
100843670:     	mov	x9, #0x0                ; =0
100843674:     	mov	x10, #0x0               ; =0
100843678:     	mov	x11, #0x0               ; =0
10084367c:     	mov	x12, #0x0               ; =0
100843680:     	mov	x13, #0x0               ; =0
100843684:     	mov	x14, #0x0               ; =0
100843688:     	ldr	q0, [x22, #0x60]
10084368c:     	stur	q0, [x29, #-0xa0]
100843690:     	ldr	x8, [x22, #0x70]
100843694:     	stur	x8, [x29, #-0x90]
100843698:     	stp	xzr, xzr, [x22, #0x68]
10084369c:     	stur	xzr, [x22, #0x60]
1008436a0:     	mov	w1, #0x29               ; =41
1008436a4:     	ldr	x28, [sp, #0xd8]
1008436a8:     	ldp	x20, x21, [sp, #0xa8]
1008436ac:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008436b0:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
1008436b4:     	str	x22, [sp, #0x98]
1008436b8:     	cmp	w0, #0x1
1008436bc:     	b.eq	0x1008436f0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x163c>
1008436c0:     	ldr	x8, [x19]
1008436c4:     	subs	x8, x8, #0x1
1008436c8:     	str	x8, [x19]
1008436cc:     	b.ne	0x1008436e0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x162c>
1008436d0:     	ldr	x8, [x19, #0x8]
1008436d4:     	ldr	x8, [x8, #0x30]
1008436d8:     	mov	x0, x19
1008436dc:     	blr	x8
1008436e0:     	ldr	x0, [sp, #0x98]
1008436e4:     	mov	x1, #0x0                ; =0
1008436e8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1008436ec:     	mov	x19, x0
1008436f0:     	mov	x0, x19
1008436f4:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
1008436f8:     	mov	x25, x0
1008436fc:     	ldr	x8, [x19]
100843700:     	subs	x8, x8, #0x1
100843704:     	str	x8, [x19]
100843708:     	b.ne	0x10084371c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1668>
10084370c:     	ldr	x8, [x19, #0x8]
100843710:     	ldr	x8, [x8, #0x30]
100843714:     	mov	x0, x19
100843718:     	blr	x8
10084371c:     	cbz	x25, 0x1008443e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2330>
100843720:     	mov	x20, #0x0               ; =0
100843724:     	mov	x19, #0x0               ; =0
100843728:     	stp	xzr, xzr, [sp, #0x80]
10084372c:     	mov	x27, #0x0               ; =0
100843730:     	str	xzr, [sp, #0xc8]
100843734:     	str	xzr, [sp, #0x90]
100843738:     	mov	x22, #0x0               ; =0
10084373c:     	str	x20, [sp, #0xd0]
100843740:     	ldr	x8, [sp, #0xc8]
100843744:     	str	x8, [sp, #0xc0]
100843748:     	ldp	x8, x28, [sp, #0x88]
10084374c:     	stp	x19, x8, [sp, #0xe0]
100843750:     	ldr	x8, [sp, #0x80]
100843754:     	stp	x8, x27, [sp, #0xf0]
100843758:     	mov	x19, x22
10084375c:     	b	0x100843784 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x16d0>
100843760:     	mov	x19, x22
100843764:     	ldr	x8, [x22]
100843768:     	add	x8, x8, #0x1
10084376c:     	str	x8, [x22]
100843770:     	mov	x0, x19
100843774:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100843778:     	ldr	x1, [x1, #0x98]
10084377c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100843780:     	cbnz	w0, 0x100843804 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1750>
100843784:     	str	x19, [sp, #0xc8]
100843788:     	ldr	x8, [x25, #0x8]
10084378c:     	ldr	x8, [x8, #0xe0]
100843790:     	cbz	x8, 0x100844688 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x25d4>
100843794:     	mov	x0, x25
100843798:     	blr	x8
10084379c:     	cbz	x0, 0x100844698 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x25e4>
1008437a0:     	mov	x22, x0
1008437a4:     	ldr	x8, [sp, #0xc8]
1008437a8:     	cbz	x8, 0x100843760 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x16ac>
1008437ac:     	ldr	x20, [sp, #0xc8]
1008437b0:     	ldr	x8, [x20]
1008437b4:     	subs	x8, x8, #0x1
1008437b8:     	str	x8, [x20]
1008437bc:     	b.ne	0x1008437d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x171c>
1008437c0:     	ldr	x8, [x20, #0x8]
1008437c4:     	ldr	x8, [x8, #0x30]
1008437c8:     	mov	x0, x20
1008437cc:     	blr	x8
1008437d0:     	mov	x19, x22
1008437d4:     	ldr	x8, [x22]
1008437d8:     	add	x8, x8, #0x1
1008437dc:     	str	x8, [x22]
1008437e0:     	ldr	x8, [x20]
1008437e4:     	subs	x8, x8, #0x1
1008437e8:     	str	x8, [x20]
1008437ec:     	b.ne	0x100843770 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x16bc>
1008437f0:     	ldr	x0, [sp, #0xc8]
1008437f4:     	ldr	x8, [x0, #0x8]
1008437f8:     	ldr	x8, [x8, #0x30]
1008437fc:     	blr	x8
100843800:     	b	0x100843770 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x16bc>
100843804:     	cmn	w0, #0x1
100843808:     	b.eq	0x100844424 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2370>
10084380c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843810:     	add	x8, x8, #0xf78
100843814:     	ldr	x2, [x8, #0x160]
100843818:     	ldr	x0, [sp, #0x98]
10084381c:     	mov	x1, x22
100843820:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843824:     	cbz	x0, 0x1008445c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2510>
100843828:     	mov	x19, x0
10084382c:     	mov	w8, #0x2c               ; =44
100843830:     	str	w8, [x23, #0x28]
100843834:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843838:     	ldr	x2, [x8, #0x2e0]
10084383c:     	ldr	x0, [sp, #0x98]
100843840:     	mov	x1, x19
100843844:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843848:     	mov	x20, x0
10084384c:     	ldr	x8, [x19]
100843850:     	subs	x8, x8, #0x1
100843854:     	str	x8, [x19]
100843858:     	b.ne	0x10084386c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x17b8>
10084385c:     	ldr	x8, [x19, #0x8]
100843860:     	ldr	x8, [x8, #0x30]
100843864:     	mov	x0, x19
100843868:     	blr	x8
10084386c:     	cbz	x20, 0x1008445c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2510>
100843870:     	mov	x0, x20
100843874:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100843878:     	ldr	x1, [x1, #0x98]
10084387c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100843880:     	mov	x19, x0
100843884:     	ldr	x8, [x20]
100843888:     	subs	x8, x8, #0x1
10084388c:     	str	x8, [x20]
100843890:     	b.ne	0x1008438a4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x17f0>
100843894:     	ldr	x8, [x20, #0x8]
100843898:     	ldr	x8, [x8, #0x30]
10084389c:     	mov	x0, x20
1008438a0:     	blr	x8
1008438a4:     	cbz	w19, 0x10084391c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1868>
1008438a8:     	cmn	w19, #0x1
1008438ac:     	b.eq	0x1008445c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2510>
1008438b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008438b4:     	add	x8, x8, #0xf78
1008438b8:     	ldr	x2, [x8, #0x160]
1008438bc:     	ldr	x0, [sp, #0x98]
1008438c0:     	mov	x1, x22
1008438c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008438c8:     	cbz	x0, 0x1008445c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2510>
1008438cc:     	mov	x19, x0
1008438d0:     	mov	w8, #0x2c               ; =44
1008438d4:     	str	w8, [x23, #0x28]
1008438d8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008438dc:     	ldr	x2, [x8, #0x2e0]
1008438e0:     	ldr	x0, [sp, #0x98]
1008438e4:     	mov	x1, x19
1008438e8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008438ec:     	str	x0, [sp, #0x90]
1008438f0:     	ldr	x8, [x19]
1008438f4:     	subs	x8, x8, #0x1
1008438f8:     	str	x8, [x19]
1008438fc:     	b.ne	0x100843910 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x185c>
100843900:     	ldr	x8, [x19, #0x8]
100843904:     	ldr	x8, [x8, #0x30]
100843908:     	mov	x0, x19
10084390c:     	blr	x8
100843910:     	ldr	x8, [sp, #0x90]
100843914:     	cbnz	x8, 0x100843928 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1874>
100843918:     	b	0x1008445c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2510>
10084391c:     	ldr	x0, [sp, #0x98]
100843920:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100843924:     	str	x0, [sp, #0x90]
100843928:     	cbz	x28, 0x10084394c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1898>
10084392c:     	ldr	x8, [x28]
100843930:     	subs	x8, x8, #0x1
100843934:     	str	x8, [x28]
100843938:     	b.ne	0x10084394c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1898>
10084393c:     	ldr	x8, [x28, #0x8]
100843940:     	ldr	x8, [x8, #0x30]
100843944:     	mov	x0, x28
100843948:     	blr	x8
10084394c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843950:     	add	x8, x8, #0xf78
100843954:     	ldr	x2, [x8, #0x160]
100843958:     	ldr	x0, [sp, #0x98]
10084395c:     	mov	x1, x22
100843960:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843964:     	cbz	x0, 0x100844588 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24d4>
100843968:     	mov	x27, x0
10084396c:     	mov	w8, #0x2d               ; =45
100843970:     	str	w8, [x23, #0x28]
100843974:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843978:     	ldr	x2, [x8, #0x2e8]
10084397c:     	ldr	x0, [sp, #0x98]
100843980:     	mov	x1, x27
100843984:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843988:     	mov	x19, x0
10084398c:     	ldr	x8, [x27]
100843990:     	subs	x8, x8, #0x1
100843994:     	str	x8, [x27]
100843998:     	b.ne	0x1008439ac <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x18f8>
10084399c:     	ldr	x8, [x27, #0x8]
1008439a0:     	ldr	x8, [x8, #0x30]
1008439a4:     	mov	x0, x27
1008439a8:     	blr	x8
1008439ac:     	cbz	x19, 0x100844588 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24d4>
1008439b0:     	mov	x0, x19
1008439b4:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008439b8:     	cmp	w0, #0x1
1008439bc:     	b.eq	0x100843a00 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x194c>
1008439c0:     	cmn	w0, #0x1
1008439c4:     	b.eq	0x100844850 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x279c>
1008439c8:     	ldr	x8, [x19]
1008439cc:     	subs	x8, x8, #0x1
1008439d0:     	str	x8, [x19]
1008439d4:     	b.ne	0x1008439e8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1934>
1008439d8:     	ldr	x8, [x19, #0x8]
1008439dc:     	ldr	x8, [x8, #0x30]
1008439e0:     	mov	x0, x19
1008439e4:     	blr	x8
1008439e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008439ec:     	add	x8, x8, #0xf78
1008439f0:     	ldr	x19, [x8, #0x48]
1008439f4:     	ldr	x8, [x19]
1008439f8:     	add	x8, x8, #0x1
1008439fc:     	str	x8, [x19]
100843a00:     	mov	x0, x19
100843a04:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100843a08:     	mov	x27, x0
100843a0c:     	ldr	x8, [x19]
100843a10:     	subs	x8, x8, #0x1
100843a14:     	str	x8, [x19]
100843a18:     	b.ne	0x100843a2c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1978>
100843a1c:     	ldr	x8, [x19, #0x8]
100843a20:     	ldr	x8, [x8, #0x30]
100843a24:     	mov	x0, x19
100843a28:     	blr	x8
100843a2c:     	cbz	x27, 0x100844588 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24d4>
100843a30:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843a34:     	ldr	x2, [x8, #0x240]
100843a38:     	ldr	x0, [sp, #0x98]
100843a3c:     	mov	x1, x27
100843a40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843a44:     	mov	x19, x0
100843a48:     	ldr	x8, [x27]
100843a4c:     	subs	x8, x8, #0x1
100843a50:     	str	x8, [x27]
100843a54:     	b.ne	0x100843a68 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x19b4>
100843a58:     	ldr	x8, [x27, #0x8]
100843a5c:     	ldr	x8, [x8, #0x30]
100843a60:     	mov	x0, x27
100843a64:     	blr	x8
100843a68:     	cbz	x19, 0x100844588 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24d4>
100843a6c:     	mov	w8, #0x2d               ; =45
100843a70:     	str	w8, [x23, #0x28]
100843a74:     	ldr	x0, [sp, #0x98]
100843a78:     	mov	x1, x19
100843a7c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100843a80:     	str	x0, [sp, #0xc8]
100843a84:     	ldr	x8, [x19]
100843a88:     	subs	x8, x8, #0x1
100843a8c:     	str	x8, [x19]
100843a90:     	b.ne	0x100843aa4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x19f0>
100843a94:     	ldr	x8, [x19, #0x8]
100843a98:     	ldr	x8, [x8, #0x30]
100843a9c:     	mov	x0, x19
100843aa0:     	blr	x8
100843aa4:     	ldr	x8, [sp, #0xc8]
100843aa8:     	cbz	x8, 0x100844588 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24d4>
100843aac:     	ldr	x8, [sp, #0xc0]
100843ab0:     	cbz	x8, 0x100843ad8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1a24>
100843ab4:     	ldr	x9, [sp, #0xc0]
100843ab8:     	ldr	x8, [x9]
100843abc:     	subs	x8, x8, #0x1
100843ac0:     	str	x8, [x9]
100843ac4:     	b.ne	0x100843ad8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1a24>
100843ac8:     	ldr	x0, [sp, #0xc0]
100843acc:     	ldr	x8, [x0, #0x8]
100843ad0:     	ldr	x8, [x8, #0x30]
100843ad4:     	blr	x8
100843ad8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843adc:     	add	x8, x8, #0xf78
100843ae0:     	ldr	x2, [x8, #0x160]
100843ae4:     	ldr	x0, [sp, #0x98]
100843ae8:     	ldr	x1, [sp, #0xa8]
100843aec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843af0:     	cbz	x0, 0x100844614 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2560>
100843af4:     	mov	x19, x0
100843af8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843afc:     	ldr	x2, [x8, #0x248]
100843b00:     	ldr	x0, [sp, #0x98]
100843b04:     	ldr	x1, [sp, #0xc8]
100843b08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843b0c:     	cbz	x0, 0x100844634 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2580>
100843b10:     	mov	x27, x0
100843b14:     	mov	w8, #0x2e               ; =46
100843b18:     	str	w8, [x23, #0x28]
100843b1c:     	ldr	x0, [sp, #0x98]
100843b20:     	mov	x1, x27
100843b24:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100843b28:     	mov	x20, x0
100843b2c:     	ldr	x8, [x27]
100843b30:     	subs	x8, x8, #0x1
100843b34:     	str	x8, [x27]
100843b38:     	b.ne	0x100843b4c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1a98>
100843b3c:     	ldr	x8, [x27, #0x8]
100843b40:     	ldr	x8, [x8, #0x30]
100843b44:     	mov	x0, x27
100843b48:     	blr	x8
100843b4c:     	cbz	x20, 0x100844634 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2580>
100843b50:     	mov	w8, #0x2e               ; =46
100843b54:     	str	w8, [x23, #0x28]
100843b58:     	ldr	x0, [sp, #0x98]
100843b5c:     	mov	x1, x19
100843b60:     	mov	x2, x20
100843b64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100843b68:     	mov	x27, x0
100843b6c:     	ldr	x8, [x19]
100843b70:     	subs	x8, x8, #0x1
100843b74:     	str	x8, [x19]
100843b78:     	b.eq	0x100843b94 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ae0>
100843b7c:     	ldr	x8, [x20]
100843b80:     	subs	x8, x8, #0x1
100843b84:     	str	x8, [x20]
100843b88:     	b.eq	0x100843bb4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1b00>
100843b8c:     	cbnz	x27, 0x100843bc8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1b14>
100843b90:     	b	0x100844614 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2560>
100843b94:     	ldr	x8, [x19, #0x8]
100843b98:     	ldr	x8, [x8, #0x30]
100843b9c:     	mov	x0, x19
100843ba0:     	blr	x8
100843ba4:     	ldr	x8, [x20]
100843ba8:     	subs	x8, x8, #0x1
100843bac:     	str	x8, [x20]
100843bb0:     	b.ne	0x100843b8c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ad8>
100843bb4:     	ldr	x8, [x20, #0x8]
100843bb8:     	ldr	x8, [x8, #0x30]
100843bbc:     	mov	x0, x20
100843bc0:     	blr	x8
100843bc4:     	cbz	x27, 0x100844614 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2560>
100843bc8:     	ldr	x8, [sp, #0xf8]
100843bcc:     	cbz	x8, 0x100843bf4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1b40>
100843bd0:     	ldr	x9, [sp, #0xf8]
100843bd4:     	ldr	x8, [x9]
100843bd8:     	subs	x8, x8, #0x1
100843bdc:     	str	x8, [x9]
100843be0:     	b.ne	0x100843bf4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1b40>
100843be4:     	ldr	x0, [sp, #0xf8]
100843be8:     	ldr	x8, [x0, #0x8]
100843bec:     	ldr	x8, [x8, #0x30]
100843bf0:     	blr	x8
100843bf4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843bf8:     	add	x8, x8, #0xf78
100843bfc:     	ldr	x2, [x8, #0x160]
100843c00:     	ldr	x0, [sp, #0x98]
100843c04:     	mov	x1, x22
100843c08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843c0c:     	cbz	x0, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843c10:     	mov	x20, x0
100843c14:     	mov	w8, #0x2f               ; =47
100843c18:     	str	w8, [x23, #0x28]
100843c1c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843c20:     	ldr	x2, [x8, #0x2f8]
100843c24:     	ldr	x0, [sp, #0x98]
100843c28:     	mov	x1, x20
100843c2c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843c30:     	mov	x19, x0
100843c34:     	ldr	x8, [x20]
100843c38:     	subs	x8, x8, #0x1
100843c3c:     	str	x8, [x20]
100843c40:     	b.ne	0x100843c54 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ba0>
100843c44:     	ldr	x8, [x20, #0x8]
100843c48:     	ldr	x8, [x8, #0x30]
100843c4c:     	mov	x0, x20
100843c50:     	blr	x8
100843c54:     	cbz	x19, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843c58:     	mov	x0, x19
100843c5c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100843c60:     	cmp	w0, #0x1
100843c64:     	b.eq	0x100843d40 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1c8c>
100843c68:     	cmn	w0, #0x1
100843c6c:     	b.eq	0x100844810 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x275c>
100843c70:     	ldr	x8, [x19]
100843c74:     	subs	x8, x8, #0x1
100843c78:     	str	x8, [x19]
100843c7c:     	b.ne	0x100843c90 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1bdc>
100843c80:     	ldr	x8, [x19, #0x8]
100843c84:     	ldr	x8, [x8, #0x30]
100843c88:     	mov	x0, x19
100843c8c:     	blr	x8
100843c90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843c94:     	add	x8, x8, #0xf78
100843c98:     	ldr	x2, [x8, #0x160]
100843c9c:     	ldp	x1, x0, [sp, #0x90]
100843ca0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843ca4:     	cbz	x0, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843ca8:     	mov	x20, x0
100843cac:     	mov	w8, #0x2f               ; =47
100843cb0:     	str	w8, [x23, #0x28]
100843cb4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843cb8:     	ldr	x2, [x8, #0x2f8]
100843cbc:     	ldr	x0, [sp, #0x98]
100843cc0:     	mov	x1, x20
100843cc4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843cc8:     	mov	x19, x0
100843ccc:     	ldr	x8, [x20]
100843cd0:     	subs	x8, x8, #0x1
100843cd4:     	str	x8, [x20]
100843cd8:     	b.ne	0x100843cec <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1c38>
100843cdc:     	ldr	x8, [x20, #0x8]
100843ce0:     	ldr	x8, [x8, #0x30]
100843ce4:     	mov	x0, x20
100843ce8:     	blr	x8
100843cec:     	cbz	x19, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843cf0:     	mov	x0, x19
100843cf4:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100843cf8:     	cmp	w0, #0x1
100843cfc:     	b.eq	0x100843d40 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1c8c>
100843d00:     	cmn	w0, #0x1
100843d04:     	b.eq	0x100844810 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x275c>
100843d08:     	ldr	x8, [x19]
100843d0c:     	subs	x8, x8, #0x1
100843d10:     	str	x8, [x19]
100843d14:     	b.ne	0x100843d28 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1c74>
100843d18:     	ldr	x8, [x19, #0x8]
100843d1c:     	ldr	x8, [x8, #0x30]
100843d20:     	mov	x0, x19
100843d24:     	blr	x8
100843d28:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843d2c:     	add	x8, x8, #0xf78
100843d30:     	ldr	x19, [x8, #0x48]
100843d34:     	ldr	x8, [x19]
100843d38:     	add	x8, x8, #0x1
100843d3c:     	str	x8, [x19]
100843d40:     	mov	x0, x19
100843d44:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100843d48:     	mov	x20, x0
100843d4c:     	ldr	x8, [x19]
100843d50:     	subs	x8, x8, #0x1
100843d54:     	str	x8, [x19]
100843d58:     	b.ne	0x100843d6c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1cb8>
100843d5c:     	ldr	x8, [x19, #0x8]
100843d60:     	ldr	x8, [x8, #0x30]
100843d64:     	mov	x0, x19
100843d68:     	blr	x8
100843d6c:     	cbz	x20, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843d70:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843d74:     	ldr	x2, [x8, #0x240]
100843d78:     	ldr	x0, [sp, #0x98]
100843d7c:     	mov	x1, x20
100843d80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843d84:     	mov	x24, x0
100843d88:     	ldr	x8, [x20]
100843d8c:     	subs	x8, x8, #0x1
100843d90:     	str	x8, [x20]
100843d94:     	b.ne	0x100843da8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1cf4>
100843d98:     	ldr	x8, [x20, #0x8]
100843d9c:     	ldr	x8, [x8, #0x30]
100843da0:     	mov	x0, x20
100843da4:     	blr	x8
100843da8:     	cbz	x24, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843dac:     	mov	w8, #0x2f               ; =47
100843db0:     	str	w8, [x23, #0x28]
100843db4:     	ldr	x0, [sp, #0x98]
100843db8:     	mov	x1, x24
100843dbc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100843dc0:     	mov	x19, x0
100843dc4:     	ldr	x8, [x24]
100843dc8:     	subs	x8, x8, #0x1
100843dcc:     	str	x8, [x24]
100843dd0:     	b.ne	0x100843de4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1d30>
100843dd4:     	ldr	x8, [x24, #0x8]
100843dd8:     	ldr	x8, [x8, #0x30]
100843ddc:     	mov	x0, x24
100843de0:     	blr	x8
100843de4:     	cbz	x19, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843de8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843dec:     	ldr	x2, [x8, #0x300]
100843df0:     	ldr	x0, [sp, #0x98]
100843df4:     	mov	x1, x19
100843df8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843dfc:     	mov	x20, x0
100843e00:     	ldr	x8, [x19]
100843e04:     	subs	x8, x8, #0x1
100843e08:     	str	x8, [x19]
100843e0c:     	b.ne	0x100843e20 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1d6c>
100843e10:     	ldr	x8, [x19, #0x8]
100843e14:     	ldr	x8, [x8, #0x30]
100843e18:     	mov	x0, x19
100843e1c:     	blr	x8
100843e20:     	cbz	x20, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843e24:     	mov	w8, #0x2f               ; =47
100843e28:     	str	w8, [x23, #0x28]
100843e2c:     	ldr	x0, [sp, #0x98]
100843e30:     	mov	x1, x20
100843e34:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100843e38:     	str	x0, [sp, #0x88]
100843e3c:     	ldr	x8, [x20]
100843e40:     	subs	x8, x8, #0x1
100843e44:     	str	x8, [x20]
100843e48:     	b.ne	0x100843e5c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1da8>
100843e4c:     	ldr	x8, [x20, #0x8]
100843e50:     	ldr	x8, [x8, #0x30]
100843e54:     	mov	x0, x20
100843e58:     	blr	x8
100843e5c:     	ldr	x8, [sp, #0x88]
100843e60:     	cbz	x8, 0x100844558 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24a4>
100843e64:     	ldr	x8, [sp, #0xe8]
100843e68:     	cbz	x8, 0x100843e90 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ddc>
100843e6c:     	ldr	x9, [sp, #0xe8]
100843e70:     	ldr	x8, [x9]
100843e74:     	subs	x8, x8, #0x1
100843e78:     	str	x8, [x9]
100843e7c:     	b.ne	0x100843e90 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ddc>
100843e80:     	ldr	x0, [sp, #0xe8]
100843e84:     	ldr	x8, [x0, #0x8]
100843e88:     	ldr	x8, [x8, #0x30]
100843e8c:     	blr	x8
100843e90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843e94:     	add	x8, x8, #0xf78
100843e98:     	ldr	x2, [x8, #0x160]
100843e9c:     	ldr	x0, [sp, #0x98]
100843ea0:     	mov	x1, x22
100843ea4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843ea8:     	cbz	x0, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100843eac:     	mov	x20, x0
100843eb0:     	mov	w8, #0x30               ; =48
100843eb4:     	str	w8, [x23, #0x28]
100843eb8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843ebc:     	ldr	x2, [x8, #0x308]
100843ec0:     	ldr	x0, [sp, #0x98]
100843ec4:     	mov	x1, x20
100843ec8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843ecc:     	mov	x19, x0
100843ed0:     	ldr	x8, [x20]
100843ed4:     	subs	x8, x8, #0x1
100843ed8:     	str	x8, [x20]
100843edc:     	b.ne	0x100843ef0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1e3c>
100843ee0:     	ldr	x8, [x20, #0x8]
100843ee4:     	ldr	x8, [x8, #0x30]
100843ee8:     	mov	x0, x20
100843eec:     	blr	x8
100843ef0:     	cbz	x19, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100843ef4:     	mov	x0, x19
100843ef8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100843efc:     	cmp	w0, #0x1
100843f00:     	b.eq	0x100843fdc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1f28>
100843f04:     	cmn	w0, #0x1
100843f08:     	b.eq	0x1008448e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2830>
100843f0c:     	ldr	x8, [x19]
100843f10:     	subs	x8, x8, #0x1
100843f14:     	str	x8, [x19]
100843f18:     	b.ne	0x100843f2c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1e78>
100843f1c:     	ldr	x8, [x19, #0x8]
100843f20:     	ldr	x8, [x8, #0x30]
100843f24:     	mov	x0, x19
100843f28:     	blr	x8
100843f2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843f30:     	add	x8, x8, #0xf78
100843f34:     	ldr	x2, [x8, #0x160]
100843f38:     	ldp	x1, x0, [sp, #0x90]
100843f3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100843f40:     	cbz	x0, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100843f44:     	mov	x20, x0
100843f48:     	mov	w8, #0x30               ; =48
100843f4c:     	str	w8, [x23, #0x28]
100843f50:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100843f54:     	ldr	x2, [x8, #0x308]
100843f58:     	ldr	x0, [sp, #0x98]
100843f5c:     	mov	x1, x20
100843f60:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100843f64:     	mov	x19, x0
100843f68:     	ldr	x8, [x20]
100843f6c:     	subs	x8, x8, #0x1
100843f70:     	str	x8, [x20]
100843f74:     	b.ne	0x100843f88 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1ed4>
100843f78:     	ldr	x8, [x20, #0x8]
100843f7c:     	ldr	x8, [x8, #0x30]
100843f80:     	mov	x0, x20
100843f84:     	blr	x8
100843f88:     	cbz	x19, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100843f8c:     	mov	x0, x19
100843f90:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100843f94:     	cmp	w0, #0x1
100843f98:     	b.eq	0x100843fdc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1f28>
100843f9c:     	cmn	w0, #0x1
100843fa0:     	b.eq	0x1008448e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2830>
100843fa4:     	ldr	x8, [x19]
100843fa8:     	subs	x8, x8, #0x1
100843fac:     	str	x8, [x19]
100843fb0:     	b.ne	0x100843fc4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1f10>
100843fb4:     	ldr	x8, [x19, #0x8]
100843fb8:     	ldr	x8, [x8, #0x30]
100843fbc:     	mov	x0, x19
100843fc0:     	blr	x8
100843fc4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100843fc8:     	add	x8, x8, #0xf78
100843fcc:     	ldr	x19, [x8, #0x48]
100843fd0:     	ldr	x8, [x19]
100843fd4:     	add	x8, x8, #0x1
100843fd8:     	str	x8, [x19]
100843fdc:     	mov	x0, x19
100843fe0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100843fe4:     	mov	x20, x0
100843fe8:     	ldr	x8, [x19]
100843fec:     	subs	x8, x8, #0x1
100843ff0:     	str	x8, [x19]
100843ff4:     	b.ne	0x100844008 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1f54>
100843ff8:     	ldr	x8, [x19, #0x8]
100843ffc:     	ldr	x8, [x8, #0x30]
100844000:     	mov	x0, x19
100844004:     	blr	x8
100844008:     	cbz	x20, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
10084400c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100844010:     	ldr	x2, [x8, #0x240]
100844014:     	ldr	x0, [sp, #0x98]
100844018:     	mov	x1, x20
10084401c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100844020:     	mov	x19, x0
100844024:     	ldr	x8, [x20]
100844028:     	subs	x8, x8, #0x1
10084402c:     	str	x8, [x20]
100844030:     	b.ne	0x100844044 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1f90>
100844034:     	ldr	x8, [x20, #0x8]
100844038:     	ldr	x8, [x8, #0x30]
10084403c:     	mov	x0, x20
100844040:     	blr	x8
100844044:     	cbz	x19, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100844048:     	mov	w8, #0x30               ; =48
10084404c:     	str	w8, [x23, #0x28]
100844050:     	ldr	x0, [sp, #0x98]
100844054:     	mov	x1, x19
100844058:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084405c:     	str	x0, [sp, #0x80]
100844060:     	ldr	x8, [x19]
100844064:     	subs	x8, x8, #0x1
100844068:     	str	x8, [x19]
10084406c:     	b.ne	0x100844080 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1fcc>
100844070:     	ldr	x8, [x19, #0x8]
100844074:     	ldr	x8, [x8, #0x30]
100844078:     	mov	x0, x19
10084407c:     	blr	x8
100844080:     	ldr	x8, [sp, #0x80]
100844084:     	cbz	x8, 0x1008445e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2530>
100844088:     	ldr	x8, [sp, #0xf0]
10084408c:     	cbz	x8, 0x1008440b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2000>
100844090:     	ldr	x9, [sp, #0xf0]
100844094:     	ldr	x8, [x9]
100844098:     	subs	x8, x8, #0x1
10084409c:     	str	x8, [x9]
1008440a0:     	b.ne	0x1008440b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2000>
1008440a4:     	ldr	x0, [sp, #0xf0]
1008440a8:     	ldr	x8, [x0, #0x8]
1008440ac:     	ldr	x8, [x8, #0x30]
1008440b0:     	blr	x8
1008440b4:     	mov	x0, x27
1008440b8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008440bc:     	cbz	w0, 0x100844104 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2050>
1008440c0:     	cmn	w0, #0x1
1008440c4:     	b.eq	0x100844898 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x27e4>
1008440c8:     	ldr	x8, [sp, #0xb0]
1008440cc:     	cbz	x8, 0x100844924 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2870>
1008440d0:     	mov	w8, #0x31               ; =49
1008440d4:     	str	w8, [x23, #0x28]
1008440d8:     	ldr	x8, [sp, #0x80]
1008440dc:     	stp	x27, x8, [x29, #-0x80]
1008440e0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008440e4:     	ldr	x2, [x8, #0x318]
1008440e8:     	sub	x3, x29, #0x80
1008440ec:     	ldr	x0, [sp, #0x98]
1008440f0:     	ldr	x1, [sp, #0xb0]
1008440f4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1008440f8:     	mov	x19, x0
1008440fc:     	cbnz	x0, 0x10084411c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2068>
100844100:     	b	0x100844898 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x27e4>
100844104:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100844108:     	add	x8, x8, #0xf78
10084410c:     	ldr	x19, [x8, #0x48]
100844110:     	ldr	x8, [x19]
100844114:     	add	x8, x8, #0x1
100844118:     	str	x8, [x19]
10084411c:     	ldr	x8, [sp, #0xe0]
100844120:     	cbz	x8, 0x100844148 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2094>
100844124:     	ldr	x9, [sp, #0xe0]
100844128:     	ldr	x8, [x9]
10084412c:     	subs	x8, x8, #0x1
100844130:     	str	x8, [x9]
100844134:     	b.ne	0x100844148 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2094>
100844138:     	ldr	x0, [sp, #0xe0]
10084413c:     	ldr	x8, [x0, #0x8]
100844140:     	ldr	x8, [x8, #0x30]
100844144:     	blr	x8
100844148:     	ldr	x0, [sp, #0xc8]
10084414c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100844150:     	cbz	w0, 0x100843740 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x168c>
100844154:     	cmn	w0, #0x1
100844158:     	b.eq	0x1008448b8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2804>
10084415c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100844160:     	ldr	x1, [x8, #0x320]
100844164:     	ldr	x0, [sp, #0x88]
100844168:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10084416c:     	cmp	w0, #0x1
100844170:     	b.eq	0x100843740 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x168c>
100844174:     	cmn	w0, #0x1
100844178:     	b.eq	0x1008448b8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2804>
10084417c:     	mov	x0, x19
100844180:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100844184:     	cbz	w0, 0x100843740 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x168c>
100844188:     	cmn	w0, #0x1
10084418c:     	b.eq	0x1008448b8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2804>
100844190:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100844194:     	ldr	x2, [x8, #0x248]
100844198:     	ldr	x0, [sp, #0x98]
10084419c:     	ldr	x1, [sp, #0xc8]
1008441a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008441a4:     	cbz	x0, 0x100844984 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28d0>
1008441a8:     	mov	x20, x0
1008441ac:     	mov	w8, #0x34               ; =52
1008441b0:     	str	w8, [x23, #0x28]
1008441b4:     	ldr	x0, [sp, #0x98]
1008441b8:     	mov	x1, x20
1008441bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008441c0:     	mov	x24, x0
1008441c4:     	ldr	x8, [x20]
1008441c8:     	subs	x8, x8, #0x1
1008441cc:     	str	x8, [x20]
1008441d0:     	b.ne	0x1008441e4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2130>
1008441d4:     	ldr	x8, [x20, #0x8]
1008441d8:     	ldr	x8, [x8, #0x30]
1008441dc:     	mov	x0, x20
1008441e0:     	blr	x8
1008441e4:     	cbz	x24, 0x100844984 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28d0>
1008441e8:     	ldr	x0, [sp, #0x98]
1008441ec:     	mov	w1, #0x2                ; =2
1008441f0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008441f4:     	mov	x20, x0
1008441f8:     	str	x24, [x0, #0x18]
1008441fc:     	ldr	x8, [x27]
100844200:     	add	x8, x8, #0x1
100844204:     	str	x8, [x27]
100844208:     	str	x27, [x0, #0x20]
10084420c:     	ldr	x8, [sp, #0xd0]
100844210:     	cbz	x8, 0x100844238 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2184>
100844214:     	ldr	x9, [sp, #0xd0]
100844218:     	ldr	x8, [x9]
10084421c:     	subs	x8, x8, #0x1
100844220:     	str	x8, [x9]
100844224:     	b.ne	0x100844238 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2184>
100844228:     	ldr	x0, [sp, #0xd0]
10084422c:     	ldr	x8, [x0, #0x8]
100844230:     	ldr	x8, [x8, #0x30]
100844234:     	blr	x8
100844238:     	cbz	x26, 0x1008449f0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x293c>
10084423c:     	ldr	x21, [sp, #0x98]
100844240:     	mov	x0, x21
100844244:     	mov	x1, #0x0                ; =0
100844248:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084424c:     	mov	x24, x0
100844250:     	mov	x0, x21
100844254:     	mov	x1, x26
100844258:     	mov	x2, x20
10084425c:     	mov	x3, x24
100844260:     	bl	0x102408d20 <_DICT_SETDEFAULT3>
100844264:     	mov	x21, x0
100844268:     	ldr	x8, [x24]
10084426c:     	subs	x8, x8, #0x1
100844270:     	str	x8, [x24]
100844274:     	b.ne	0x100844288 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x21d4>
100844278:     	ldr	x8, [x24, #0x8]
10084427c:     	ldr	x8, [x8, #0x30]
100844280:     	mov	x0, x24
100844284:     	blr	x8
100844288:     	cbz	x21, 0x100844a48 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2994>
10084428c:     	ldr	x8, [x21]
100844290:     	subs	x8, x8, #0x1
100844294:     	str	x8, [x21]
100844298:     	b.ne	0x1008442ac <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x21f8>
10084429c:     	ldr	x8, [x21, #0x8]
1008442a0:     	ldr	x8, [x8, #0x30]
1008442a4:     	mov	x0, x21
1008442a8:     	blr	x8
1008442ac:     	ldr	x0, [sp, #0x98]
1008442b0:     	mov	x1, x26
1008442b4:     	mov	x2, x20
1008442b8:     	bl	0x100844e0c <_LOOKUP_SUBSCRIPT>
1008442bc:     	cbz	x0, 0x1008449a8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28f4>
1008442c0:     	mov	x21, x0
1008442c4:     	mov	x1, x19
1008442c8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1008442cc:     	mov	x24, x0
1008442d0:     	ldr	x8, [x21]
1008442d4:     	subs	x8, x8, #0x1
1008442d8:     	str	x8, [x21]
1008442dc:     	b.ne	0x1008442f0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x223c>
1008442e0:     	ldr	x8, [x21, #0x8]
1008442e4:     	ldr	x8, [x8, #0x30]
1008442e8:     	mov	x0, x21
1008442ec:     	blr	x8
1008442f0:     	cbz	w24, 0x100844300 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x224c>
1008442f4:     	cmn	w24, #0x1
1008442f8:     	b.ne	0x1008443b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2300>
1008442fc:     	b	0x1008449a8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28f4>
100844300:     	ldr	x0, [sp, #0x98]
100844304:     	mov	x1, x26
100844308:     	mov	x2, x20
10084430c:     	bl	0x100844e0c <_LOOKUP_SUBSCRIPT>
100844310:     	cbz	x0, 0x1008449cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2918>
100844314:     	mov	x24, x0
100844318:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084431c:     	ldr	x2, [x8, #0x330]
100844320:     	ldr	x0, [sp, #0x98]
100844324:     	mov	x1, x24
100844328:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084432c:     	mov	x21, x0
100844330:     	ldr	x8, [x24]
100844334:     	subs	x8, x8, #0x1
100844338:     	str	x8, [x24]
10084433c:     	b.ne	0x100844350 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x229c>
100844340:     	ldr	x8, [x24, #0x8]
100844344:     	ldr	x8, [x8, #0x30]
100844348:     	mov	x0, x24
10084434c:     	blr	x8
100844350:     	cbz	x21, 0x1008449cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2918>
100844354:     	mov	w8, #0x37               ; =55
100844358:     	str	w8, [x23, #0x28]
10084435c:     	ldr	x0, [sp, #0x98]
100844360:     	mov	x1, x21
100844364:     	mov	x2, x19
100844368:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10084436c:     	mov	x24, x0
100844370:     	ldr	x8, [x21]
100844374:     	subs	x8, x8, #0x1
100844378:     	str	x8, [x21]
10084437c:     	b.ne	0x100844390 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x22dc>
100844380:     	ldr	x8, [x21, #0x8]
100844384:     	ldr	x8, [x8, #0x30]
100844388:     	mov	x0, x21
10084438c:     	blr	x8
100844390:     	cbz	x24, 0x1008449cc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2918>
100844394:     	ldr	x8, [x24]
100844398:     	subs	x8, x8, #0x1
10084439c:     	str	x8, [x24]
1008443a0:     	b.ne	0x1008443b4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2300>
1008443a4:     	ldr	x8, [x24, #0x8]
1008443a8:     	ldr	x8, [x8, #0x30]
1008443ac:     	mov	x0, x24
1008443b0:     	blr	x8
1008443b4:     	ldr	x0, [sp, #0x98]
1008443b8:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
1008443bc:     	cbnz	w0, 0x10084373c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1688>
1008443c0:     	ldr	x9, [sp, #0x98]
1008443c4:     	ldr	q0, [x9, #0x60]
1008443c8:     	stur	q0, [x29, #-0xa0]
1008443cc:     	ldr	x8, [x9, #0x70]
1008443d0:     	stur	x8, [x29, #-0x90]
1008443d4:     	stp	xzr, xzr, [x9, #0x68]
1008443d8:     	stur	xzr, [x9, #0x60]
1008443dc:     	mov	w8, #0x29               ; =41
1008443e0:     	b	0x100844a68 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x29b4>
1008443e4:     	mov	x15, #0x0               ; =0
1008443e8:     	str	xzr, [sp, #0xe0]
1008443ec:     	mov	x9, #0x0                ; =0
1008443f0:     	mov	x10, #0x0               ; =0
1008443f4:     	mov	x11, #0x0               ; =0
1008443f8:     	mov	x12, #0x0               ; =0
1008443fc:     	mov	x13, #0x0               ; =0
100844400:     	mov	x14, #0x0               ; =0
100844404:     	ldr	x22, [sp, #0x98]
100844408:     	ldr	q0, [x22, #0x60]
10084440c:     	stur	q0, [x29, #-0xa0]
100844410:     	ldr	x8, [x22, #0x70]
100844414:     	stur	x8, [x29, #-0x90]
100844418:     	stp	xzr, xzr, [x22, #0x68]
10084441c:     	stur	xzr, [x22, #0x60]
100844420:     	b	0x10084364c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1598>
100844424:     	ldr	x9, [sp, #0x98]
100844428:     	ldr	q0, [x9, #0x60]
10084442c:     	stur	q0, [x29, #-0xa0]
100844430:     	ldr	x8, [x9, #0x70]
100844434:     	stur	x8, [x29, #-0x90]
100844438:     	stur	xzr, [x9, #0x70]
10084443c:     	mov	w8, #0x2a               ; =42
100844440:     	str	w8, [sp, #0x7c]
100844444:     	ldp	x8, x10, [sp, #0xe8]
100844448:     	stp	x10, x8, [sp, #0x80]
10084444c:     	stp	xzr, xzr, [x9, #0x60]
100844450:     	ldr	x27, [sp, #0xf8]
100844454:     	ldr	x8, [sp, #0xc0]
100844458:     	str	x8, [sp, #0xc8]
10084445c:     	str	x28, [sp, #0x90]
100844460:     	ldur	q0, [x29, #-0xa0]
100844464:     	stur	q0, [x29, #-0x80]
100844468:     	ldur	x8, [x29, #-0x90]
10084446c:     	stur	x8, [x29, #-0x70]
100844470:     	stp	xzr, xzr, [x29, #-0x98]
100844474:     	stur	xzr, [x29, #-0xa0]
100844478:     	ldr	x8, [sp, #0xc8]
10084447c:     	str	x8, [sp, #0xc0]
100844480:     	ldp	x8, x28, [sp, #0x88]
100844484:     	str	x8, [sp, #0xe8]
100844488:     	ldr	x8, [sp, #0x80]
10084448c:     	stp	x8, x27, [sp, #0xf0]
100844490:     	ldr	x8, [x22]
100844494:     	subs	x8, x8, #0x1
100844498:     	str	x8, [x22]
10084449c:     	b.ne	0x1008444b0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23fc>
1008444a0:     	ldr	x8, [x22, #0x8]
1008444a4:     	ldr	x8, [x8, #0x30]
1008444a8:     	mov	x0, x22
1008444ac:     	blr	x8
1008444b0:     	mov	x19, x22
1008444b4:     	ldr	x8, [x25]
1008444b8:     	subs	x8, x8, #0x1
1008444bc:     	str	x8, [x25]
1008444c0:     	b.ne	0x1008444d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2420>
1008444c4:     	ldr	x8, [x25, #0x8]
1008444c8:     	ldr	x8, [x8, #0x30]
1008444cc:     	mov	x0, x25
1008444d0:     	blr	x8
1008444d4:     	ldur	q0, [x29, #-0x80]
1008444d8:     	stur	q0, [x29, #-0xa0]
1008444dc:     	ldur	x8, [x29, #-0x70]
1008444e0:     	stur	x8, [x29, #-0x90]
1008444e4:     	ldp	x15, x8, [sp, #0xd0]
1008444e8:     	ldp	x20, x21, [sp, #0xa8]
1008444ec:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008444f0:     	ldp	x22, x24, [sp, #0x98]
1008444f4:     	mov	x27, x26
1008444f8:     	ldp	x10, x9, [sp, #0xe8]
1008444fc:     	ldr	x11, [sp, #0xf8]
100844500:     	ldr	x12, [sp, #0xc0]
100844504:     	mov	x13, x28
100844508:     	mov	x28, x8
10084450c:     	ldr	w1, [sp, #0x7c]
100844510:     	mov	x14, x19
100844514:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
100844518:     	add	x0, x22, #0x60
10084451c:     	sub	x1, x29, #0xa0
100844520:     	sub	x3, x29, #0x80
100844524:     	str	x22, [sp, #0x98]
100844528:     	mov	x2, x22
10084452c:     	bl	0x1024a1544 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations.cold.2>
100844530:     	ldur	x26, [x29, #-0x80]
100844534:     	b	0x10084323c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1188>
100844538:     	add	x0, x22, #0x60
10084453c:     	sub	x1, x29, #0xa0
100844540:     	sub	x3, x29, #0x80
100844544:     	str	x22, [sp, #0x98]
100844548:     	mov	x2, x22
10084454c:     	bl	0x1024a14d8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations.cold.1>
100844550:     	ldur	x26, [x29, #-0x80]
100844554:     	b	0x10084323c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x1188>
100844558:     	ldr	x9, [sp, #0x98]
10084455c:     	ldr	q0, [x9, #0x60]
100844560:     	stur	q0, [x29, #-0xa0]
100844564:     	ldr	x8, [x9, #0x70]
100844568:     	stur	x8, [x29, #-0x90]
10084456c:     	stp	xzr, xzr, [x9, #0x68]
100844570:     	stur	xzr, [x9, #0x60]
100844574:     	mov	w8, #0x2f               ; =47
100844578:     	str	w8, [sp, #0x7c]
10084457c:     	ldp	x8, x9, [sp, #0xe8]
100844580:     	stp	x9, x8, [sp, #0x80]
100844584:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
100844588:     	ldr	x9, [sp, #0x98]
10084458c:     	ldr	q0, [x9, #0x60]
100844590:     	stur	q0, [x29, #-0xa0]
100844594:     	ldr	x8, [x9, #0x70]
100844598:     	stur	x8, [x29, #-0x90]
10084459c:     	stp	xzr, xzr, [x9, #0x68]
1008445a0:     	mov	w8, #0x2d               ; =45
1008445a4:     	str	w8, [sp, #0x7c]
1008445a8:     	stur	xzr, [x9, #0x60]
1008445ac:     	ldp	x8, x9, [sp, #0xe8]
1008445b0:     	stp	x9, x8, [sp, #0x80]
1008445b4:     	ldr	x27, [sp, #0xf8]
1008445b8:     	ldr	x8, [sp, #0xc0]
1008445bc:     	str	x8, [sp, #0xc8]
1008445c0:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
1008445c4:     	ldr	x9, [sp, #0x98]
1008445c8:     	ldr	q0, [x9, #0x60]
1008445cc:     	stur	q0, [x29, #-0xa0]
1008445d0:     	ldr	x8, [x9, #0x70]
1008445d4:     	stur	x8, [x29, #-0x90]
1008445d8:     	stur	xzr, [x9, #0x70]
1008445dc:     	mov	w8, #0x2c               ; =44
1008445e0:     	b	0x100844440 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x238c>
1008445e4:     	ldr	x9, [sp, #0x98]
1008445e8:     	ldr	q0, [x9, #0x60]
1008445ec:     	stur	q0, [x29, #-0xa0]
1008445f0:     	ldr	x8, [x9, #0x70]
1008445f4:     	stur	x8, [x29, #-0x90]
1008445f8:     	stp	xzr, xzr, [x9, #0x68]
1008445fc:     	stur	xzr, [x9, #0x60]
100844600:     	mov	w8, #0x30               ; =48
100844604:     	str	w8, [sp, #0x7c]
100844608:     	ldr	x8, [sp, #0xf0]
10084460c:     	str	x8, [sp, #0x80]
100844610:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
100844614:     	ldr	x9, [sp, #0x98]
100844618:     	ldr	q0, [x9, #0x60]
10084461c:     	stur	q0, [x29, #-0xa0]
100844620:     	ldr	x8, [x9, #0x70]
100844624:     	stur	x8, [x29, #-0x90]
100844628:     	stp	xzr, xzr, [x9, #0x68]
10084462c:     	stur	xzr, [x9, #0x60]
100844630:     	b	0x100844670 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x25bc>
100844634:     	ldr	x9, [sp, #0x98]
100844638:     	ldr	q0, [x9, #0x60]
10084463c:     	stur	q0, [x29, #-0xa0]
100844640:     	ldr	x8, [x9, #0x70]
100844644:     	stur	x8, [x29, #-0x90]
100844648:     	stp	xzr, xzr, [x9, #0x68]
10084464c:     	stur	xzr, [x9, #0x60]
100844650:     	ldr	x8, [x19]
100844654:     	subs	x8, x8, #0x1
100844658:     	str	x8, [x19]
10084465c:     	b.ne	0x100844670 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x25bc>
100844660:     	ldr	x8, [x19, #0x8]
100844664:     	ldr	x8, [x8, #0x30]
100844668:     	mov	x0, x19
10084466c:     	blr	x8
100844670:     	mov	w8, #0x2e               ; =46
100844674:     	str	w8, [sp, #0x7c]
100844678:     	ldp	x8, x9, [sp, #0xe8]
10084467c:     	stp	x9, x8, [sp, #0x80]
100844680:     	ldr	x27, [sp, #0xf8]
100844684:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
100844688:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084468c:     	add	x0, x0, #0x9c7
100844690:     	mov	x1, x25
100844694:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100844698:     	ldr	x0, [sp, #0x98]
10084469c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008446a0:     	tbz	w0, #0x0, 0x100844720 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x266c>
1008446a4:     	ldr	x8, [sp, #0xc8]
1008446a8:     	cbz	x8, 0x1008446d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x261c>
1008446ac:     	ldr	x9, [sp, #0xc8]
1008446b0:     	ldr	x8, [x9]
1008446b4:     	subs	x8, x8, #0x1
1008446b8:     	str	x8, [x9]
1008446bc:     	b.ne	0x1008446d0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x261c>
1008446c0:     	ldr	x0, [sp, #0xc8]
1008446c4:     	ldr	x8, [x0, #0x8]
1008446c8:     	ldr	x8, [x8, #0x30]
1008446cc:     	blr	x8
1008446d0:     	ldr	x8, [x25]
1008446d4:     	subs	x8, x8, #0x1
1008446d8:     	str	x8, [x25]
1008446dc:     	b.ne	0x1008446f0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x263c>
1008446e0:     	ldr	x8, [x25, #0x8]
1008446e4:     	ldr	x8, [x8, #0x30]
1008446e8:     	mov	x0, x25
1008446ec:     	blr	x8
1008446f0:     	cbz	x26, 0x100844774 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x26c0>
1008446f4:     	mov	x25, x26
1008446f8:     	ldr	x8, [x26]
1008446fc:     	add	x8, x8, #0x1
100844700:     	str	x8, [x26]
100844704:     	mov	x23, x26
100844708:     	ldp	x21, x26, [sp, #0xb0]
10084470c:     	ldp	x24, x20, [sp, #0xa0]
100844710:     	ldr	x22, [sp, #0x98]
100844714:     	ldr	x19, [sp, #0xd0]
100844718:     	ldr	x27, [sp, #0xe0]
10084471c:     	b	0x100842e64 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0xdb0>
100844720:     	ldr	x9, [sp, #0x98]
100844724:     	ldr	q0, [x9, #0x60]
100844728:     	stur	q0, [x29, #-0xa0]
10084472c:     	ldr	x8, [x9, #0x70]
100844730:     	stp	xzr, xzr, [x9, #0x68]
100844734:     	stur	xzr, [x9, #0x60]
100844738:     	stur	x8, [x29, #-0x70]
10084473c:     	ldur	q0, [x29, #-0xa0]
100844740:     	stur	q0, [x29, #-0x80]
100844744:     	stp	xzr, xzr, [x29, #-0x98]
100844748:     	stur	xzr, [x29, #-0xa0]
10084474c:     	mov	w8, #0x29               ; =41
100844750:     	str	w8, [sp, #0x7c]
100844754:     	ldr	x8, [sp, #0xc8]
100844758:     	cbz	x8, 0x1008447f8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2744>
10084475c:     	ldr	x22, [sp, #0xc8]
100844760:     	ldr	x8, [x22]
100844764:     	subs	x8, x8, #0x1
100844768:     	str	x8, [x22]
10084476c:     	b.ne	0x1008444b0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23fc>
100844770:     	b	0x1008444a0 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ec>
100844774:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100844778:     	ldr	x2, [x8, #0x328]
10084477c:     	sub	x1, x29, #0xa0
100844780:     	ldr	x0, [sp, #0x98]
100844784:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100844788:     	ldur	x8, [x29, #-0xa0]
10084478c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100844790:     	ldr	x9, [x9, #0x388]
100844794:     	cmp	x8, x9
100844798:     	b.eq	0x1008447b8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2704>
10084479c:     	cbz	x8, 0x1008447b8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2704>
1008447a0:     	sub	x8, x29, #0xa0
1008447a4:     	sub	x1, x29, #0xa0
1008447a8:     	orr	x2, x8, #0x8
1008447ac:     	add	x3, x8, #0x10
1008447b0:     	ldr	x0, [sp, #0x98]
1008447b4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008447b8:     	ldur	x1, [x29, #-0x98]
1008447bc:     	ldr	x22, [sp, #0x98]
1008447c0:     	ldr	x0, [x22, #0x140]
1008447c4:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008447c8:     	mov	x27, #0x0               ; =0
1008447cc:     	mov	w1, #0x38               ; =56
1008447d0:     	ldp	x15, x8, [sp, #0xd0]
1008447d4:     	ldp	x20, x21, [sp, #0xa8]
1008447d8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008447dc:     	ldr	x24, [sp, #0xa0]
1008447e0:     	ldp	x10, x9, [sp, #0xe8]
1008447e4:     	ldr	x11, [sp, #0xf8]
1008447e8:     	ldp	x12, x14, [sp, #0xc0]
1008447ec:     	mov	x13, x28
1008447f0:     	mov	x28, x8
1008447f4:     	b	0x1008425dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x528>
1008447f8:     	mov	x19, #0x0               ; =0
1008447fc:     	ldr	x8, [x25]
100844800:     	subs	x8, x8, #0x1
100844804:     	str	x8, [x25]
100844808:     	b.ne	0x1008444d4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2420>
10084480c:     	b	0x1008444c4 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2410>
100844810:     	ldr	x9, [sp, #0x98]
100844814:     	ldr	q0, [x9, #0x60]
100844818:     	stur	q0, [x29, #-0xa0]
10084481c:     	ldr	x8, [x9, #0x70]
100844820:     	stur	x8, [x29, #-0x90]
100844824:     	stp	xzr, xzr, [x9, #0x68]
100844828:     	stur	xzr, [x9, #0x60]
10084482c:     	ldr	x8, [x19]
100844830:     	subs	x8, x8, #0x1
100844834:     	str	x8, [x19]
100844838:     	b.ne	0x100844574 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24c0>
10084483c:     	ldr	x8, [x19, #0x8]
100844840:     	ldr	x8, [x8, #0x30]
100844844:     	mov	x0, x19
100844848:     	blr	x8
10084484c:     	b	0x100844574 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24c0>
100844850:     	ldr	x9, [sp, #0x98]
100844854:     	ldr	q0, [x9, #0x60]
100844858:     	stur	q0, [x29, #-0xa0]
10084485c:     	ldr	x8, [x9, #0x70]
100844860:     	stur	x8, [x29, #-0x90]
100844864:     	stp	xzr, xzr, [x9, #0x68]
100844868:     	stur	xzr, [x9, #0x60]
10084486c:     	ldr	x8, [x19]
100844870:     	subs	x8, x8, #0x1
100844874:     	str	x8, [x19]
100844878:     	b.ne	0x10084488c <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x27d8>
10084487c:     	ldr	x8, [x19, #0x8]
100844880:     	ldr	x8, [x8, #0x30]
100844884:     	mov	x0, x19
100844888:     	blr	x8
10084488c:     	mov	w8, #0x2d               ; =45
100844890:     	str	w8, [sp, #0x7c]
100844894:     	b	0x1008445ac <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x24f8>
100844898:     	ldr	x9, [sp, #0x98]
10084489c:     	ldr	q0, [x9, #0x60]
1008448a0:     	stur	q0, [x29, #-0xa0]
1008448a4:     	ldr	x8, [x9, #0x70]
1008448a8:     	stur	x8, [x29, #-0x90]
1008448ac:     	stp	xzr, xzr, [x9, #0x68]
1008448b0:     	stur	xzr, [x9, #0x60]
1008448b4:     	b	0x100844978 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28c4>
1008448b8:     	ldr	x9, [sp, #0x98]
1008448bc:     	ldr	q0, [x9, #0x60]
1008448c0:     	stur	q0, [x29, #-0xa0]
1008448c4:     	ldr	x8, [x9, #0x70]
1008448c8:     	stur	x8, [x29, #-0x90]
1008448cc:     	stp	xzr, xzr, [x9, #0x68]
1008448d0:     	stur	xzr, [x9, #0x60]
1008448d4:     	mov	w8, #0x32               ; =50
1008448d8:     	str	w8, [sp, #0x7c]
1008448dc:     	str	x19, [sp, #0xe0]
1008448e0:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
1008448e4:     	ldr	x9, [sp, #0x98]
1008448e8:     	ldr	q0, [x9, #0x60]
1008448ec:     	stur	q0, [x29, #-0xa0]
1008448f0:     	ldr	x8, [x9, #0x70]
1008448f4:     	stur	x8, [x29, #-0x90]
1008448f8:     	stp	xzr, xzr, [x9, #0x68]
1008448fc:     	stur	xzr, [x9, #0x60]
100844900:     	ldr	x8, [x19]
100844904:     	subs	x8, x8, #0x1
100844908:     	str	x8, [x19]
10084490c:     	b.ne	0x100844600 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x254c>
100844910:     	ldr	x8, [x19, #0x8]
100844914:     	ldr	x8, [x8, #0x30]
100844918:     	mov	x0, x19
10084491c:     	blr	x8
100844920:     	b	0x100844600 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x254c>
100844924:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100844928:     	ldr	x2, [x8, #0x310]
10084492c:     	sub	x1, x29, #0xa0
100844930:     	ldr	x0, [sp, #0x98]
100844934:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100844938:     	ldur	x8, [x29, #-0xa0]
10084493c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100844940:     	ldr	x9, [x9, #0x388]
100844944:     	cmp	x8, x9
100844948:     	b.eq	0x100844968 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28b4>
10084494c:     	cbz	x8, 0x100844968 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x28b4>
100844950:     	sub	x8, x29, #0xa0
100844954:     	sub	x1, x29, #0xa0
100844958:     	orr	x2, x8, #0x8
10084495c:     	add	x3, x8, #0x10
100844960:     	ldr	x0, [sp, #0x98]
100844964:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100844968:     	ldur	x1, [x29, #-0x98]
10084496c:     	ldr	x8, [sp, #0x98]
100844970:     	ldr	x0, [x8, #0x140]
100844974:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100844978:     	mov	w8, #0x31               ; =49
10084497c:     	str	w8, [sp, #0x7c]
100844980:     	b	0x100844460 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x23ac>
100844984:     	ldr	x9, [sp, #0x98]
100844988:     	ldr	q0, [x9, #0x60]
10084498c:     	stur	q0, [x29, #-0xa0]
100844990:     	ldr	x8, [x9, #0x70]
100844994:     	stur	x8, [x29, #-0x90]
100844998:     	stp	xzr, xzr, [x9, #0x68]
10084499c:     	stur	xzr, [x9, #0x60]
1008449a0:     	mov	w8, #0x34               ; =52
1008449a4:     	b	0x1008448d8 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2824>
1008449a8:     	ldr	x9, [sp, #0x98]
1008449ac:     	ldr	q0, [x9, #0x60]
1008449b0:     	stur	q0, [x29, #-0xa0]
1008449b4:     	ldr	x8, [x9, #0x70]
1008449b8:     	stur	x8, [x29, #-0x90]
1008449bc:     	stp	xzr, xzr, [x9, #0x68]
1008449c0:     	stur	xzr, [x9, #0x60]
1008449c4:     	mov	w8, #0x36               ; =54
1008449c8:     	b	0x100844a68 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x29b4>
1008449cc:     	ldr	x9, [sp, #0x98]
1008449d0:     	ldr	q0, [x9, #0x60]
1008449d4:     	stur	q0, [x29, #-0xa0]
1008449d8:     	ldr	x8, [x9, #0x70]
1008449dc:     	stur	x8, [x29, #-0x90]
1008449e0:     	stp	xzr, xzr, [x9, #0x68]
1008449e4:     	stur	xzr, [x9, #0x60]
1008449e8:     	mov	w8, #0x37               ; =55
1008449ec:     	b	0x100844a68 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x29b4>
1008449f0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008449f4:     	ldr	x2, [x8, #0x328]
1008449f8:     	sub	x1, x29, #0xa0
1008449fc:     	ldr	x0, [sp, #0x98]
100844a00:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100844a04:     	ldur	x8, [x29, #-0xa0]
100844a08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100844a0c:     	ldr	x9, [x9, #0x388]
100844a10:     	cmp	x8, x9
100844a14:     	b.eq	0x100844a34 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2980>
100844a18:     	cbz	x8, 0x100844a34 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2980>
100844a1c:     	sub	x8, x29, #0xa0
100844a20:     	sub	x1, x29, #0xa0
100844a24:     	orr	x2, x8, #0x8
100844a28:     	add	x3, x8, #0x10
100844a2c:     	ldr	x0, [sp, #0x98]
100844a30:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100844a34:     	ldur	x1, [x29, #-0x98]
100844a38:     	ldr	x8, [sp, #0x98]
100844a3c:     	ldr	x0, [x8, #0x140]
100844a40:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100844a44:     	b	0x100844a64 <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x29b0>
100844a48:     	ldr	x9, [sp, #0x98]
100844a4c:     	ldr	q0, [x9, #0x60]
100844a50:     	stur	q0, [x29, #-0xa0]
100844a54:     	ldr	x8, [x9, #0x70]
100844a58:     	stur	x8, [x29, #-0x90]
100844a5c:     	stp	xzr, xzr, [x9, #0x68]
100844a60:     	stur	xzr, [x9, #0x60]
100844a64:     	mov	w8, #0x35               ; =53
100844a68:     	str	w8, [sp, #0x7c]
100844a6c:     	str	x20, [sp, #0xd0]
100844a70:     	b	0x1008448dc <_impl_backend$services$custom_provider_agent_review$$$function__4__agent_documented_operations+0x2828>

0000000100845074 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions>:
100845074:     	stp	x28, x27, [sp, #-0x60]!
100845078:     	stp	x26, x25, [sp, #0x10]
10084507c:     	stp	x24, x23, [sp, #0x20]
100845080:     	stp	x22, x21, [sp, #0x30]
100845084:     	stp	x20, x19, [sp, #0x40]
100845088:     	stp	x29, x30, [sp, #0x50]
10084508c:     	add	x29, sp, #0x50
100845090:     	sub	sp, sp, #0x220
100845094:     	mov	x22, x0
100845098:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084509c:     	ldr	x8, [x8, #0x10]
1008450a0:     	ldr	x8, [x8]
1008450a4:     	stur	x8, [x29, #-0x60]
1008450a8:     	ldp	x21, x28, [x2]
1008450ac:     	ldr	x27, [x2, #0x10]
1008450b0:     	stp	xzr, xzr, [x29, #-0xa0]
1008450b4:     	stur	xzr, [x29, #-0x90]
1008450b8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008450bc:     	ldr	x23, [x8, #0x208]
1008450c0:     	cbz	x23, 0x100845100 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8c>
1008450c4:     	ldr	x8, [x23]
1008450c8:     	cmp	x8, #0x2
1008450cc:     	b.lt	0x1008450dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x68>
1008450d0:     	sub	x8, x8, #0x1
1008450d4:     	str	x8, [x23]
1008450d8:     	b	0x100845100 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8c>
1008450dc:     	ldr	x9, [x23, #0x10]
1008450e0:     	cbz	x9, 0x100845128 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xb4>
1008450e4:     	subs	x8, x8, #0x1
1008450e8:     	str	x8, [x23]
1008450ec:     	b.ne	0x100845100 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8c>
1008450f0:     	ldr	x8, [x23, #0x8]
1008450f4:     	ldr	x8, [x8, #0x30]
1008450f8:     	mov	x0, x23
1008450fc:     	blr	x8
100845100:     	adrp	x19, 0x102606000 <__MergedGlobals.82+0x288>
100845104:     	add	x19, x19, #0x198
100845108:     	ldr	x1, [x19]
10084510c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100845110:     	ldr	x2, [x8, #0xb20]
100845114:     	mov	x0, x22
100845118:     	mov	w3, #0x90               ; =144
10084511c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100845120:     	mov	x23, x0
100845124:     	str	x0, [x19, #0x70]
100845128:     	ldr	x9, [x22, #0x38]
10084512c:     	add	x10, x23, #0x58
100845130:     	ldr	x8, [x9, #0x8]
100845134:     	str	x8, [x23, #0x88]
100845138:     	str	x10, [x9, #0x8]
10084513c:     	cbz	x8, 0x100845188 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x114>
100845140:     	ldrb	w9, [x8, #0x45]
100845144:     	cmp	w9, #0x1
100845148:     	b.eq	0x100845168 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf4>
10084514c:     	ldr	x9, [x8, #0x38]
100845150:     	ldr	x10, [x8, #0x20]
100845154:     	ldrsw	x11, [x10, #0xa8]
100845158:     	add	x10, x10, x11, lsl #1
10084515c:     	add	x10, x10, #0xb8
100845160:     	cmp	x9, x10
100845164:     	b.lo	0x100845188 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x114>
100845168:     	ldr	x9, [x23, #0x80]
10084516c:     	cbz	x9, 0x100845188 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x114>
100845170:     	ldr	x8, [x8, #0x28]
100845174:     	str	x8, [x9, #0x10]
100845178:     	cbz	x8, 0x100845188 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x114>
10084517c:     	ldr	x9, [x8]
100845180:     	add	x9, x9, #0x1
100845184:     	str	x9, [x8]
100845188:     	str	wzr, [x23, #0x40]
10084518c:     	ldr	x8, [x23]
100845190:     	add	x8, x8, #0x1
100845194:     	str	x8, [x23]
100845198:     	bl	0x100844a74 <_module_var_accessor_backend$services$custom_provider_agent_review$json>
10084519c:     	str	x27, [sp, #0x128]
1008451a0:     	str	x21, [sp, #0x100]
1008451a4:     	cbz	x0, 0x1008462ec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1278>
1008451a8:     	mov	x1, x0
1008451ac:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008451b0:     	ldr	x2, [x8, #0x2b8]
1008451b4:     	mov	x0, x22
1008451b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008451bc:     	cbz	x0, 0x1008453c4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x350>
1008451c0:     	mov	x19, x0
1008451c4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008451c8:     	ldr	x0, [x0, #0x3a0]
1008451cc:     	cmp	x28, x0
1008451d0:     	b.eq	0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
1008451d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008451d8:     	ldr	x8, [x8, #0x380]
1008451dc:     	cmp	x28, x8
1008451e0:     	b.eq	0x100845284 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x210>
1008451e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008451e8:     	ldr	x8, [x8, #0x388]
1008451ec:     	cmp	x28, x8
1008451f0:     	b.eq	0x100845284 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x210>
1008451f4:     	ldr	x8, [x28, #0x8]
1008451f8:     	ldr	x9, [x8, #0x60]
1008451fc:     	cbz	x9, 0x100845224 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b0>
100845200:     	ldr	x9, [x9, #0x48]
100845204:     	cbz	x9, 0x100845224 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b0>
100845208:     	mov	x0, x28
10084520c:     	blr	x9
100845210:     	sxtw	x8, w0
100845214:     	mov	x0, x28
100845218:     	cmp	x8, #0x0
10084521c:     	b.gt	0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
100845220:     	b	0x100845280 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x20c>
100845224:     	ldr	x9, [x8, #0x70]
100845228:     	cbz	x9, 0x100845250 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1dc>
10084522c:     	ldr	x9, [x9]
100845230:     	cbz	x9, 0x100845250 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1dc>
100845234:     	mov	x0, x28
100845238:     	blr	x9
10084523c:     	mov	x8, x0
100845240:     	mov	x0, x28
100845244:     	cmp	x8, #0x0
100845248:     	b.gt	0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
10084524c:     	b	0x100845280 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x20c>
100845250:     	ldr	x8, [x8, #0x68]
100845254:     	mov	x0, x28
100845258:     	cbz	x8, 0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
10084525c:     	ldr	x8, [x8]
100845260:     	mov	x0, x28
100845264:     	cbz	x8, 0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
100845268:     	mov	x0, x28
10084526c:     	blr	x8
100845270:     	mov	x8, x0
100845274:     	mov	x0, x28
100845278:     	cmp	x8, #0x0
10084527c:     	b.gt	0x100845290 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c>
100845280:     	cbnz	x8, 0x100845354 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e0>
100845284:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100845288:     	add	x8, x8, #0xf78
10084528c:     	ldr	x0, [x8, #0x48]
100845290:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100845294:     	cbz	x0, 0x100845354 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e0>
100845298:     	mov	x20, x0
10084529c:     	mov	w8, #0x3d               ; =61
1008452a0:     	str	w8, [x23, #0x28]
1008452a4:     	mov	x0, x22
1008452a8:     	mov	x1, x19
1008452ac:     	mov	x2, x20
1008452b0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008452b4:     	mov	x24, x0
1008452b8:     	ldr	x8, [x19]
1008452bc:     	subs	x8, x8, #0x1
1008452c0:     	str	x8, [x19]
1008452c4:     	b.eq	0x100845390 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x31c>
1008452c8:     	ldr	x8, [x20]
1008452cc:     	subs	x8, x8, #0x1
1008452d0:     	str	x8, [x20]
1008452d4:     	b.eq	0x1008453b0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x33c>
1008452d8:     	cbz	x24, 0x1008453c4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x350>
1008452dc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008452e0:     	ldr	x1, [x1, #0x98]
1008452e4:     	mov	x0, x24
1008452e8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008452ec:     	cbz	w0, 0x100845ed8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe64>
1008452f0:     	cmn	w0, #0x1
1008452f4:     	stp	x22, x24, [sp, #0x118]
1008452f8:     	b.ne	0x100845bac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xb38>
1008452fc:     	mov	x10, #0x0               ; =0
100845300:     	mov	x11, #0x0               ; =0
100845304:     	mov	x12, #0x0               ; =0
100845308:     	mov	x2, #0x0                ; =0
10084530c:     	mov	x13, #0x0               ; =0
100845310:     	mov	x14, #0x0               ; =0
100845314:     	mov	x15, #0x0               ; =0
100845318:     	mov	x16, #0x0               ; =0
10084531c:     	mov	x27, #0x0               ; =0
100845320:     	mov	x17, #0x0               ; =0
100845324:     	mov	x19, #0x0               ; =0
100845328:     	mov	x9, #0x0                ; =0
10084532c:     	ldr	q0, [x22, #0x60]
100845330:     	stur	q0, [x29, #-0xa0]
100845334:     	ldr	x8, [x22, #0x70]
100845338:     	stur	x8, [x29, #-0x90]
10084533c:     	stp	xzr, xzr, [x22, #0x68]
100845340:     	str	xzr, [x22, #0x60]
100845344:     	mov	x22, #0x0               ; =0
100845348:     	mov	x0, #0x0                ; =0
10084534c:     	mov	w1, #0x40               ; =64
100845350:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
100845354:     	ldr	q0, [x22, #0x60]
100845358:     	stur	q0, [x29, #-0xa0]
10084535c:     	ldr	x8, [x22, #0x70]
100845360:     	stur	x8, [x29, #-0x90]
100845364:     	stp	xzr, xzr, [x22, #0x68]
100845368:     	str	xzr, [x22, #0x60]
10084536c:     	ldr	x8, [x19]
100845370:     	subs	x8, x8, #0x1
100845374:     	str	x8, [x19]
100845378:     	b.ne	0x1008453dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x368>
10084537c:     	ldr	x8, [x19, #0x8]
100845380:     	ldr	x8, [x8, #0x30]
100845384:     	mov	x0, x19
100845388:     	blr	x8
10084538c:     	b	0x1008453dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x368>
100845390:     	ldr	x8, [x19, #0x8]
100845394:     	ldr	x8, [x8, #0x30]
100845398:     	mov	x0, x19
10084539c:     	blr	x8
1008453a0:     	ldr	x8, [x20]
1008453a4:     	subs	x8, x8, #0x1
1008453a8:     	str	x8, [x20]
1008453ac:     	b.ne	0x1008452d8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x264>
1008453b0:     	ldr	x8, [x20, #0x8]
1008453b4:     	ldr	x8, [x8, #0x30]
1008453b8:     	mov	x0, x20
1008453bc:     	blr	x8
1008453c0:     	cbnz	x24, 0x1008452dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x268>
1008453c4:     	ldr	q0, [x22, #0x60]
1008453c8:     	stur	q0, [x29, #-0xa0]
1008453cc:     	ldr	x8, [x22, #0x70]
1008453d0:     	stur	x8, [x29, #-0x90]
1008453d4:     	stp	xzr, xzr, [x22, #0x68]
1008453d8:     	str	xzr, [x22, #0x60]
1008453dc:     	ldur	q0, [x29, #-0xa0]
1008453e0:     	stur	q0, [x29, #-0x80]
1008453e4:     	ldur	x8, [x29, #-0x90]
1008453e8:     	stur	x8, [x29, #-0x70]
1008453ec:     	stp	xzr, xzr, [x29, #-0x98]
1008453f0:     	stur	xzr, [x29, #-0xa0]
1008453f4:     	ldr	x24, [x22, #0x140]
1008453f8:     	cbz	x24, 0x100845408 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x394>
1008453fc:     	ldr	x8, [x24]
100845400:     	add	x8, x8, #0x1
100845404:     	str	x8, [x24]
100845408:     	ldur	x19, [x29, #-0x70]
10084540c:     	mov	x0, x23
100845410:     	mov	w1, #0x3d               ; =61
100845414:     	bl	0x102443930 <_MAKE_TRACEBACK>
100845418:     	cbz	x19, 0x10084542c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3b8>
10084541c:     	str	x19, [x0, #0x10]
100845420:     	ldr	x8, [x19]
100845424:     	add	x8, x8, #0x1
100845428:     	str	x8, [x19]
10084542c:     	ldur	x8, [x29, #-0x70]
100845430:     	cbz	x8, 0x10084545c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3e8>
100845434:     	ldr	x9, [x8]
100845438:     	subs	x9, x9, #0x1
10084543c:     	str	x9, [x8]
100845440:     	b.ne	0x10084545c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3e8>
100845444:     	ldr	x9, [x8, #0x8]
100845448:     	ldr	x9, [x9, #0x30]
10084544c:     	mov	x19, x0
100845450:     	mov	x0, x8
100845454:     	blr	x9
100845458:     	mov	x0, x19
10084545c:     	stur	x0, [x29, #-0x70]
100845460:     	sub	x1, x29, #0x80
100845464:     	mov	x0, x22
100845468:     	bl	0x100844b98 <_PUBLISH_CURRENT_EXCEPTION>
10084546c:     	ldr	x8, [x22, #0x140]
100845470:     	ldr	x19, [x8, #0x8]
100845474:     	bl	0x100844a74 <_module_var_accessor_backend$services$custom_provider_agent_review$json>
100845478:     	cbz	x0, 0x100846304 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1290>
10084547c:     	mov	x1, x0
100845480:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100845484:     	ldr	x2, [x8, #0x2c0]
100845488:     	mov	x0, x22
10084548c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100845490:     	cbz	x0, 0x1008454f4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x480>
100845494:     	mov	x20, x0
100845498:     	mov	x0, x22
10084549c:     	mov	w1, #0x2                ; =2
1008454a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008454a4:     	mov	x21, x0
1008454a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008454ac:     	ldr	x8, [x8, #0x1c0]
1008454b0:     	str	x20, [x0, #0x18]
1008454b4:     	ldr	x8, [x8]
1008454b8:     	ldr	x9, [x8]
1008454bc:     	add	x9, x9, #0x1
1008454c0:     	str	x9, [x8]
1008454c4:     	str	x8, [x0, #0x20]
1008454c8:     	mov	x0, x22
1008454cc:     	mov	x1, x19
1008454d0:     	mov	x2, x21
1008454d4:     	bl	0x100844cd8 <_EXCEPTION_MATCH_BOOL>
1008454d8:     	ldr	x9, [x21]
1008454dc:     	subs	x9, x9, #0x1
1008454e0:     	str	x9, [x21]
1008454e4:     	b.eq	0x100845ad0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa5c>
1008454e8:     	cbz	w0, 0x100845aec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa78>
1008454ec:     	cmn	w0, #0x1
1008454f0:     	b.ne	0x100845b44 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xad0>
1008454f4:     	ldr	q0, [x22, #0x60]
1008454f8:     	stur	q0, [x29, #-0xa0]
1008454fc:     	ldr	x8, [x22, #0x70]
100845500:     	stur	x8, [x29, #-0x90]
100845504:     	stp	xzr, xzr, [x22, #0x68]
100845508:     	str	xzr, [x22, #0x60]
10084550c:     	mov	w1, #0x3e               ; =62
100845510:     	ldur	q0, [x29, #-0xa0]
100845514:     	stur	q0, [x29, #-0xc0]
100845518:     	ldur	x8, [x29, #-0x90]
10084551c:     	stur	x8, [x29, #-0xb0]
100845520:     	stp	xzr, xzr, [x29, #-0x98]
100845524:     	stur	xzr, [x29, #-0xa0]
100845528:     	ldr	x0, [x22, #0x140]
10084552c:     	str	x24, [x22, #0x140]
100845530:     	cbz	x0, 0x100845558 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x4e4>
100845534:     	ldr	x8, [x0]
100845538:     	subs	x8, x8, #0x1
10084553c:     	str	x8, [x0]
100845540:     	b.ne	0x100845558 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x4e4>
100845544:     	ldr	x8, [x0, #0x8]
100845548:     	ldr	x8, [x8, #0x30]
10084554c:     	mov	x19, x1
100845550:     	blr	x8
100845554:     	mov	x1, x19
100845558:     	stp	x22, xzr, [sp, #0x118]
10084555c:     	mov	x10, #0x0               ; =0
100845560:     	mov	x11, #0x0               ; =0
100845564:     	mov	x12, #0x0               ; =0
100845568:     	mov	x2, #0x0                ; =0
10084556c:     	mov	x13, #0x0               ; =0
100845570:     	mov	x14, #0x0               ; =0
100845574:     	mov	x15, #0x0               ; =0
100845578:     	mov	x16, #0x0               ; =0
10084557c:     	mov	x27, #0x0               ; =0
100845580:     	mov	x17, #0x0               ; =0
100845584:     	mov	x22, #0x0               ; =0
100845588:     	mov	x0, #0x0                ; =0
10084558c:     	mov	x19, #0x0               ; =0
100845590:     	mov	x9, #0x0                ; =0
100845594:     	ldur	x8, [x29, #-0xb0]
100845598:     	stur	x8, [x29, #-0x90]
10084559c:     	ldur	q0, [x29, #-0xc0]
1008455a0:     	stur	q0, [x29, #-0xa0]
1008455a4:     	str	x11, [sp, #0x110]
1008455a8:     	ldur	x24, [x29, #-0x90]
1008455ac:     	stp	x13, x15, [sp, #0x130]
1008455b0:     	stp	x16, x14, [sp, #0x140]
1008455b4:     	cbz	x24, 0x100845614 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x5a0>
1008455b8:     	ldr	x8, [x24, #0x18]
1008455bc:     	cmp	x8, x23
1008455c0:     	ldr	x11, [sp, #0x128]
1008455c4:     	b.eq	0x100845698 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x624>
1008455c8:     	stp	x22, x0, [sp, #0xf0]
1008455cc:     	stp	x27, x17, [sp, #0xe0]
1008455d0:     	mov	x22, x2
1008455d4:     	mov	x0, x23
1008455d8:     	mov	x25, x12
1008455dc:     	mov	x26, x10
1008455e0:     	mov	x21, x19
1008455e4:     	mov	x19, x9
1008455e8:     	mov	x20, x28
1008455ec:     	mov	x28, x11
1008455f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008455f4:     	mov	x27, x0
1008455f8:     	str	x24, [x0, #0x10]
1008455fc:     	ldr	x8, [x24]
100845600:     	add	x8, x8, #0x1
100845604:     	str	x8, [x24]
100845608:     	ldur	x0, [x29, #-0x90]
10084560c:     	cbnz	x0, 0x10084564c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x5d8>
100845610:     	b	0x100845668 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x5f4>
100845614:     	stp	x22, x0, [sp, #0xf0]
100845618:     	stp	x27, x17, [sp, #0xe0]
10084561c:     	mov	x22, x2
100845620:     	mov	x0, x23
100845624:     	mov	x25, x12
100845628:     	mov	x26, x10
10084562c:     	mov	x21, x19
100845630:     	mov	x19, x9
100845634:     	mov	x20, x28
100845638:     	ldr	x28, [sp, #0x128]
10084563c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100845640:     	mov	x27, x0
100845644:     	ldur	x0, [x29, #-0x90]
100845648:     	cbz	x0, 0x100845668 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x5f4>
10084564c:     	ldr	x8, [x0]
100845650:     	subs	x8, x8, #0x1
100845654:     	str	x8, [x0]
100845658:     	b.ne	0x100845668 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x5f4>
10084565c:     	ldr	x8, [x0, #0x8]
100845660:     	ldr	x8, [x8, #0x30]
100845664:     	blr	x8
100845668:     	stur	x27, [x29, #-0x90]
10084566c:     	mov	x11, x28
100845670:     	mov	x28, x20
100845674:     	mov	x9, x19
100845678:     	mov	x19, x21
10084567c:     	mov	x10, x26
100845680:     	mov	x12, x25
100845684:     	mov	x2, x22
100845688:     	ldp	x13, x15, [sp, #0x130]
10084568c:     	ldp	x16, x14, [sp, #0x140]
100845690:     	ldp	x27, x17, [sp, #0xe0]
100845694:     	ldp	x22, x0, [sp, #0xf0]
100845698:     	mov	x26, x10
10084569c:     	ldr	x8, [sp, #0x110]
1008456a0:     	stp	x8, x10, [sp, #0x80]
1008456a4:     	str	x12, [sp, #0x108]
1008456a8:     	stp	x2, x12, [sp, #0x70]
1008456ac:     	stp	x14, x13, [sp, #0x60]
1008456b0:     	stp	x16, x15, [sp, #0x50]
1008456b4:     	mov	x10, x28
1008456b8:     	mov	x25, x27
1008456bc:     	stp	x17, x27, [sp, #0x40]
1008456c0:     	mov	x27, x17
1008456c4:     	stp	x0, x22, [sp, #0x30]
1008456c8:     	mov	x28, x0
1008456cc:     	mov	x21, x19
1008456d0:     	stp	x9, x19, [sp, #0x20]
1008456d4:     	mov	x19, x9
1008456d8:     	ldr	x8, [sp, #0x120]
1008456dc:     	stp	x11, x8, [sp, #0x10]
1008456e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008456e4:     	add	x1, x1, #0xbff
1008456e8:     	stp	x2, x10, [sp, #0xd0]
1008456ec:     	ldr	x20, [sp, #0x100]
1008456f0:     	stp	x20, x10, [sp]
1008456f4:     	mov	x0, x23
1008456f8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008456fc:     	adrp	x24, 0x102606000 <__MergedGlobals.82+0x288>
100845700:     	ldr	x0, [x24, #0x208]
100845704:     	cmp	x23, x0
100845708:     	b.ne	0x10084572c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x6b8>
10084570c:     	ldr	x8, [x0]
100845710:     	subs	x8, x8, #0x1
100845714:     	str	x8, [x0]
100845718:     	b.ne	0x100845728 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x6b4>
10084571c:     	ldr	x8, [x0, #0x8]
100845720:     	ldr	x8, [x8, #0x30]
100845724:     	blr	x8
100845728:     	str	xzr, [x24, #0x208]
10084572c:     	ldr	x8, [sp, #0x118]
100845730:     	ldr	x8, [x8, #0x38]
100845734:     	ldr	x9, [x8, #0x8]
100845738:     	ldp	x23, x9, [x9, #0x28]
10084573c:     	str	x9, [x8, #0x8]
100845740:     	mov	w8, #-0x1               ; =-1
100845744:     	str	w8, [x23, #0x40]
100845748:     	ldr	x0, [x23, #0x10]
10084574c:     	cbz	x0, 0x100845764 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x6f0>
100845750:     	str	xzr, [x23, #0x10]
100845754:     	ldr	x8, [x0]
100845758:     	subs	x8, x8, #0x1
10084575c:     	str	x8, [x0]
100845760:     	b.eq	0x100845b20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xaac>
100845764:     	ldr	x8, [x23]
100845768:     	subs	x8, x8, #0x1
10084576c:     	str	x8, [x23]
100845770:     	ldr	x24, [sp, #0x120]
100845774:     	b.ne	0x100845788 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x714>
100845778:     	ldr	x8, [x23, #0x8]
10084577c:     	ldr	x8, [x8, #0x30]
100845780:     	mov	x0, x23
100845784:     	blr	x8
100845788:     	str	xzr, [x23, #0x88]
10084578c:     	ldur	q0, [x29, #-0xa0]
100845790:     	str	q0, [sp, #0x150]
100845794:     	ldur	x8, [x29, #-0x90]
100845798:     	str	x8, [sp, #0x160]
10084579c:     	stp	xzr, xzr, [x29, #-0xa0]
1008457a0:     	stur	xzr, [x29, #-0x90]
1008457a4:     	cbz	x24, 0x1008457c8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x754>
1008457a8:     	ldr	x8, [x24]
1008457ac:     	subs	x8, x8, #0x1
1008457b0:     	str	x8, [x24]
1008457b4:     	b.ne	0x1008457c8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x754>
1008457b8:     	ldr	x8, [x24, #0x8]
1008457bc:     	ldr	x8, [x8, #0x30]
1008457c0:     	mov	x0, x24
1008457c4:     	blr	x8
1008457c8:     	cbz	x19, 0x1008457ec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x778>
1008457cc:     	ldr	x8, [x19]
1008457d0:     	subs	x8, x8, #0x1
1008457d4:     	str	x8, [x19]
1008457d8:     	b.ne	0x1008457ec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x778>
1008457dc:     	ldr	x8, [x19, #0x8]
1008457e0:     	ldr	x8, [x8, #0x30]
1008457e4:     	mov	x0, x19
1008457e8:     	blr	x8
1008457ec:     	cbz	x21, 0x100845810 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x79c>
1008457f0:     	ldr	x8, [x21]
1008457f4:     	subs	x8, x8, #0x1
1008457f8:     	str	x8, [x21]
1008457fc:     	b.ne	0x100845810 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x79c>
100845800:     	ldr	x8, [x21, #0x8]
100845804:     	ldr	x8, [x8, #0x30]
100845808:     	mov	x0, x21
10084580c:     	blr	x8
100845810:     	cbz	x28, 0x100845834 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x7c0>
100845814:     	ldr	x8, [x28]
100845818:     	subs	x8, x8, #0x1
10084581c:     	str	x8, [x28]
100845820:     	b.ne	0x100845834 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x7c0>
100845824:     	ldr	x8, [x28, #0x8]
100845828:     	ldr	x8, [x8, #0x30]
10084582c:     	mov	x0, x28
100845830:     	blr	x8
100845834:     	ldr	x21, [sp, #0x110]
100845838:     	cbz	x22, 0x10084585c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x7e8>
10084583c:     	ldr	x8, [x22]
100845840:     	subs	x8, x8, #0x1
100845844:     	str	x8, [x22]
100845848:     	b.ne	0x10084585c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x7e8>
10084584c:     	ldr	x8, [x22, #0x8]
100845850:     	ldr	x8, [x8, #0x30]
100845854:     	mov	x0, x22
100845858:     	blr	x8
10084585c:     	ldr	x22, [sp, #0x118]
100845860:     	cbz	x27, 0x100845884 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x810>
100845864:     	ldr	x8, [x27]
100845868:     	subs	x8, x8, #0x1
10084586c:     	str	x8, [x27]
100845870:     	b.ne	0x100845884 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x810>
100845874:     	ldr	x8, [x27, #0x8]
100845878:     	ldr	x8, [x8, #0x30]
10084587c:     	mov	x0, x27
100845880:     	blr	x8
100845884:     	cbz	x25, 0x1008458a8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x834>
100845888:     	ldr	x8, [x25]
10084588c:     	subs	x8, x8, #0x1
100845890:     	str	x8, [x25]
100845894:     	b.ne	0x1008458a8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x834>
100845898:     	ldr	x8, [x25, #0x8]
10084589c:     	ldr	x8, [x8, #0x30]
1008458a0:     	mov	x0, x25
1008458a4:     	blr	x8
1008458a8:     	ldr	x0, [sp, #0x140]
1008458ac:     	ldr	x25, [sp, #0xd0]
1008458b0:     	cbz	x0, 0x1008458d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x85c>
1008458b4:     	ldr	x8, [x0]
1008458b8:     	subs	x8, x8, #0x1
1008458bc:     	str	x8, [x0]
1008458c0:     	b.ne	0x1008458d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x85c>
1008458c4:     	ldr	x8, [x0, #0x8]
1008458c8:     	ldr	x8, [x8, #0x30]
1008458cc:     	blr	x8
1008458d0:     	ldr	x0, [sp, #0x138]
1008458d4:     	ldr	x23, [sp, #0xd8]
1008458d8:     	cbz	x0, 0x1008458f8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x884>
1008458dc:     	ldr	x8, [x0]
1008458e0:     	subs	x8, x8, #0x1
1008458e4:     	str	x8, [x0]
1008458e8:     	b.ne	0x1008458f8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x884>
1008458ec:     	ldr	x8, [x0, #0x8]
1008458f0:     	ldr	x8, [x8, #0x30]
1008458f4:     	blr	x8
1008458f8:     	ldr	x0, [sp, #0x148]
1008458fc:     	ldr	x24, [sp, #0x128]
100845900:     	cbz	x0, 0x100845920 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8ac>
100845904:     	ldr	x8, [x0]
100845908:     	subs	x8, x8, #0x1
10084590c:     	str	x8, [x0]
100845910:     	b.ne	0x100845920 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8ac>
100845914:     	ldr	x8, [x0, #0x8]
100845918:     	ldr	x8, [x8, #0x30]
10084591c:     	blr	x8
100845920:     	ldr	x0, [sp, #0x130]
100845924:     	cbz	x0, 0x100845944 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8d0>
100845928:     	ldr	x8, [x0]
10084592c:     	subs	x8, x8, #0x1
100845930:     	str	x8, [x0]
100845934:     	b.ne	0x100845944 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8d0>
100845938:     	ldr	x8, [x0, #0x8]
10084593c:     	ldr	x8, [x8, #0x30]
100845940:     	blr	x8
100845944:     	cbz	x25, 0x100845968 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8f4>
100845948:     	ldr	x8, [x25]
10084594c:     	subs	x8, x8, #0x1
100845950:     	str	x8, [x25]
100845954:     	b.ne	0x100845968 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x8f4>
100845958:     	ldr	x8, [x25, #0x8]
10084595c:     	ldr	x8, [x8, #0x30]
100845960:     	mov	x0, x25
100845964:     	blr	x8
100845968:     	ldr	x0, [sp, #0x108]
10084596c:     	cbz	x0, 0x10084598c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x918>
100845970:     	ldr	x8, [x0]
100845974:     	subs	x8, x8, #0x1
100845978:     	str	x8, [x0]
10084597c:     	b.ne	0x10084598c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x918>
100845980:     	ldr	x8, [x0, #0x8]
100845984:     	ldr	x8, [x8, #0x30]
100845988:     	blr	x8
10084598c:     	cbz	x21, 0x1008459b0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x93c>
100845990:     	ldr	x8, [x21]
100845994:     	subs	x8, x8, #0x1
100845998:     	str	x8, [x21]
10084599c:     	b.ne	0x1008459b0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x93c>
1008459a0:     	ldr	x8, [x21, #0x8]
1008459a4:     	ldr	x8, [x8, #0x30]
1008459a8:     	mov	x0, x21
1008459ac:     	blr	x8
1008459b0:     	cbz	x26, 0x1008459d4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x960>
1008459b4:     	ldr	x8, [x26]
1008459b8:     	subs	x8, x8, #0x1
1008459bc:     	str	x8, [x26]
1008459c0:     	b.ne	0x1008459d4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x960>
1008459c4:     	ldr	x8, [x26, #0x8]
1008459c8:     	ldr	x8, [x8, #0x30]
1008459cc:     	mov	x0, x26
1008459d0:     	blr	x8
1008459d4:     	ldr	q0, [sp, #0x150]
1008459d8:     	stur	q0, [x29, #-0xa0]
1008459dc:     	ldr	x8, [sp, #0x160]
1008459e0:     	stur	x8, [x29, #-0x90]
1008459e4:     	ldr	x8, [x20]
1008459e8:     	subs	x8, x8, #0x1
1008459ec:     	str	x8, [x20]
1008459f0:     	b.eq	0x100845a7c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa08>
1008459f4:     	ldr	x8, [x23]
1008459f8:     	subs	x8, x8, #0x1
1008459fc:     	str	x8, [x23]
100845a00:     	b.eq	0x100845a9c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa28>
100845a04:     	ldr	x8, [x24]
100845a08:     	subs	x8, x8, #0x1
100845a0c:     	str	x8, [x24]
100845a10:     	b.eq	0x100845abc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa48>
100845a14:     	ldur	x8, [x29, #-0x90]
100845a18:     	ldp	x0, x19, [x22, #0x60]
100845a1c:     	ldr	x27, [x22, #0x70]
100845a20:     	ldur	q0, [x29, #-0xa0]
100845a24:     	str	q0, [x22, #0x60]
100845a28:     	str	x8, [x22, #0x70]
100845a2c:     	cbz	x0, 0x100845a4c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9d8>
100845a30:     	ldr	x8, [x0]
100845a34:     	subs	x8, x8, #0x1
100845a38:     	str	x8, [x0]
100845a3c:     	b.ne	0x100845a4c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9d8>
100845a40:     	ldr	x8, [x0, #0x8]
100845a44:     	ldr	x8, [x8, #0x30]
100845a48:     	blr	x8
100845a4c:     	cbz	x19, 0x100845a70 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9fc>
100845a50:     	ldr	x8, [x19]
100845a54:     	subs	x8, x8, #0x1
100845a58:     	str	x8, [x19]
100845a5c:     	b.ne	0x100845a70 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9fc>
100845a60:     	ldr	x8, [x19, #0x8]
100845a64:     	ldr	x8, [x8, #0x30]
100845a68:     	mov	x0, x19
100845a6c:     	blr	x8
100845a70:     	mov	x19, #0x0               ; =0
100845a74:     	cbnz	x27, 0x1008461ac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1138>
100845a78:     	b	0x1008461cc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1158>
100845a7c:     	ldr	x8, [x20, #0x8]
100845a80:     	ldr	x8, [x8, #0x30]
100845a84:     	mov	x0, x20
100845a88:     	blr	x8
100845a8c:     	ldr	x8, [x23]
100845a90:     	subs	x8, x8, #0x1
100845a94:     	str	x8, [x23]
100845a98:     	b.ne	0x100845a04 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x990>
100845a9c:     	ldr	x8, [x23, #0x8]
100845aa0:     	ldr	x8, [x8, #0x30]
100845aa4:     	mov	x0, x23
100845aa8:     	blr	x8
100845aac:     	ldr	x8, [x24]
100845ab0:     	subs	x8, x8, #0x1
100845ab4:     	str	x8, [x24]
100845ab8:     	b.ne	0x100845a14 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9a0>
100845abc:     	ldr	x8, [x24, #0x8]
100845ac0:     	ldr	x8, [x8, #0x30]
100845ac4:     	mov	x0, x24
100845ac8:     	blr	x8
100845acc:     	b	0x100845a14 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x9a0>
100845ad0:     	ldr	x9, [x21, #0x8]
100845ad4:     	ldr	x9, [x9, #0x30]
100845ad8:     	mov	x19, x0
100845adc:     	mov	x0, x21
100845ae0:     	blr	x9
100845ae4:     	mov	x0, x19
100845ae8:     	cbnz	w0, 0x1008454ec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x478>
100845aec:     	sub	x1, x29, #0xa0
100845af0:     	mov	x0, x22
100845af4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100845af8:     	tbz	w0, #0x0, 0x100846344 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12d0>
100845afc:     	mov	w1, #0x0                ; =0
100845b00:     	ldur	x8, [x29, #-0x90]
100845b04:     	cbz	x8, 0x100845510 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x49c>
100845b08:     	ldr	x9, [x8, #0x18]
100845b0c:     	cmp	x9, x23
100845b10:     	b.ne	0x100845510 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x49c>
100845b14:     	ldr	w8, [x8, #0x24]
100845b18:     	str	w8, [x23, #0x28]
100845b1c:     	b	0x100845510 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x49c>
100845b20:     	ldr	x8, [x0, #0x8]
100845b24:     	ldr	x8, [x8, #0x30]
100845b28:     	blr	x8
100845b2c:     	ldr	x8, [x23]
100845b30:     	subs	x8, x8, #0x1
100845b34:     	str	x8, [x23]
100845b38:     	ldr	x24, [sp, #0x120]
100845b3c:     	b.ne	0x100845788 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x714>
100845b40:     	b	0x100845778 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x704>
100845b44:     	mov	x0, x22
100845b48:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100845b4c:     	mov	x19, x0
100845b50:     	ldr	x0, [x22, #0x140]
100845b54:     	str	x24, [x22, #0x140]
100845b58:     	cbz	x0, 0x100845ee8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe74>
100845b5c:     	ldr	x8, [x0]
100845b60:     	subs	x8, x8, #0x1
100845b64:     	str	x8, [x0]
100845b68:     	ldr	x20, [sp, #0x100]
100845b6c:     	b.ne	0x100845b7c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xb08>
100845b70:     	ldr	x8, [x0, #0x8]
100845b74:     	ldr	x8, [x8, #0x30]
100845b78:     	blr	x8
100845b7c:     	mov	x24, #0x0               ; =0
100845b80:     	mov	x21, #0x0               ; =0
100845b84:     	mov	x26, #0x0               ; =0
100845b88:     	str	xzr, [sp, #0x108]
100845b8c:     	mov	x25, #0x0               ; =0
100845b90:     	stp	xzr, xzr, [sp, #0x130]
100845b94:     	stp	xzr, xzr, [sp, #0x140]
100845b98:     	stp	xzr, xzr, [sp, #0xe0]
100845b9c:     	stp	xzr, xzr, [sp, #0xf0]
100845ba0:     	mov	x23, #0x0               ; =0
100845ba4:     	str	xzr, [sp, #0xc8]
100845ba8:     	b	0x100845f18 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xea4>
100845bac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100845bb0:     	add	x8, x8, #0xf78
100845bb4:     	ldr	x2, [x8, #0x160]
100845bb8:     	mov	x0, x22
100845bbc:     	mov	x1, x24
100845bc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100845bc4:     	cbz	x0, 0x10084626c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x11f8>
100845bc8:     	mov	x20, x0
100845bcc:     	mov	w8, #0x40               ; =64
100845bd0:     	str	w8, [x23, #0x28]
100845bd4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100845bd8:     	ldr	x2, [x8, #0x2c8]
100845bdc:     	mov	x0, x22
100845be0:     	mov	x1, x20
100845be4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100845be8:     	mov	x19, x0
100845bec:     	ldr	x8, [x20]
100845bf0:     	subs	x8, x8, #0x1
100845bf4:     	str	x8, [x20]
100845bf8:     	b.ne	0x100845c0c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xb98>
100845bfc:     	ldr	x8, [x20, #0x8]
100845c00:     	ldr	x8, [x8, #0x30]
100845c04:     	mov	x0, x20
100845c08:     	blr	x8
100845c0c:     	cbz	x19, 0x1008462c0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x124c>
100845c10:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100845c14:     	ldr	x1, [x8, #0x2d0]
100845c18:     	mov	x0, x19
100845c1c:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100845c20:     	ldr	x8, [x19]
100845c24:     	subs	x8, x8, #0x1
100845c28:     	str	x8, [x19]
100845c2c:     	b.ne	0x100845c48 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xbd4>
100845c30:     	ldr	x8, [x19, #0x8]
100845c34:     	ldr	x8, [x8, #0x30]
100845c38:     	mov	x20, x0
100845c3c:     	mov	x0, x19
100845c40:     	blr	x8
100845c44:     	mov	x0, x20
100845c48:     	cmp	w0, #0x1
100845c4c:     	b.eq	0x100845ed8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe64>
100845c50:     	cmn	w0, #0x1
100845c54:     	b.eq	0x1008452fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x288>
100845c58:     	mov	x0, x27
100845c5c:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100845c60:     	cbz	x0, 0x10084631c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12a8>
100845c64:     	mov	x19, x0
100845c68:     	str	x28, [sp, #0xd8]
100845c6c:     	mov	x0, x22
100845c70:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100845c74:     	str	x0, [sp, #0xc8]
100845c78:     	mov	x27, #0x0               ; =0
100845c7c:     	mov	x21, #0x0               ; =0
100845c80:     	mov	x24, #0x0               ; =0
100845c84:     	mov	w28, #0x43              ; =67
100845c88:     	ldr	x8, [x19, #0x8]
100845c8c:     	ldr	x8, [x8, #0xe0]
100845c90:     	cbz	x8, 0x1008463c0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x134c>
100845c94:     	mov	x0, x19
100845c98:     	blr	x8
100845c9c:     	cbz	x0, 0x1008463d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x135c>
100845ca0:     	mov	x20, x0
100845ca4:     	cbz	x27, 0x100845cc8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xc54>
100845ca8:     	ldr	x8, [x27]
100845cac:     	subs	x8, x8, #0x1
100845cb0:     	str	x8, [x27]
100845cb4:     	b.ne	0x100845cc8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xc54>
100845cb8:     	ldr	x8, [x27, #0x8]
100845cbc:     	ldr	x8, [x8, #0x30]
100845cc0:     	mov	x0, x27
100845cc4:     	blr	x8
100845cc8:     	mov	x0, x20
100845ccc:     	bl	0x1024a0f78 <_MAKE_UNPACK_ITERATOR>
100845cd0:     	cbz	x0, 0x100846378 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1304>
100845cd4:     	mov	x27, x0
100845cd8:     	ldr	x8, [x0, #0x8]
100845cdc:     	ldr	x8, [x8, #0xe0]
100845ce0:     	blr	x8
100845ce4:     	mov	x25, x0
100845ce8:     	cbz	x0, 0x10084797c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2908>
100845cec:     	ldr	x8, [x27, #0x8]
100845cf0:     	ldr	x8, [x8, #0xe0]
100845cf4:     	mov	x0, x27
100845cf8:     	blr	x8
100845cfc:     	cbz	x0, 0x100847994 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2920>
100845d00:     	mov	x26, x0
100845d04:     	sub	x1, x29, #0xa0
100845d08:     	mov	x0, x22
100845d0c:     	mov	x2, x27
100845d10:     	bl	0x100841ce8 <_UNPACK_ITERATOR_CHECK>
100845d14:     	tbz	w0, #0x0, 0x1008479ac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2938>
100845d18:     	ldr	x8, [x27]
100845d1c:     	subs	x8, x8, #0x1
100845d20:     	str	x8, [x27]
100845d24:     	b.ne	0x100845d38 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xcc4>
100845d28:     	ldr	x8, [x27, #0x8]
100845d2c:     	ldr	x8, [x8, #0x30]
100845d30:     	mov	x0, x27
100845d34:     	blr	x8
100845d38:     	ldr	x8, [x25]
100845d3c:     	add	x8, x8, #0x1
100845d40:     	str	x8, [x25]
100845d44:     	cbz	x24, 0x100845d68 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xcf4>
100845d48:     	ldr	x8, [x24]
100845d4c:     	subs	x8, x8, #0x1
100845d50:     	str	x8, [x24]
100845d54:     	b.ne	0x100845d68 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xcf4>
100845d58:     	ldr	x8, [x24, #0x8]
100845d5c:     	ldr	x8, [x8, #0x30]
100845d60:     	mov	x0, x24
100845d64:     	blr	x8
100845d68:     	ldr	x8, [x25]
100845d6c:     	subs	x8, x8, #0x1
100845d70:     	str	x8, [x25]
100845d74:     	b.ne	0x100845d88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xd14>
100845d78:     	ldr	x8, [x25, #0x8]
100845d7c:     	ldr	x8, [x8, #0x30]
100845d80:     	mov	x0, x25
100845d84:     	blr	x8
100845d88:     	ldr	x8, [x26]
100845d8c:     	add	x8, x8, #0x1
100845d90:     	str	x8, [x26]
100845d94:     	cbz	x21, 0x100845db8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xd44>
100845d98:     	ldr	x8, [x21]
100845d9c:     	subs	x8, x8, #0x1
100845da0:     	str	x8, [x21]
100845da4:     	b.ne	0x100845db8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xd44>
100845da8:     	ldr	x8, [x21, #0x8]
100845dac:     	ldr	x8, [x8, #0x30]
100845db0:     	mov	x0, x21
100845db4:     	blr	x8
100845db8:     	ldr	x8, [x26]
100845dbc:     	subs	x8, x8, #0x1
100845dc0:     	str	x8, [x26]
100845dc4:     	b.ne	0x100845dd8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xd64>
100845dc8:     	ldr	x8, [x26, #0x8]
100845dcc:     	ldr	x8, [x8, #0x30]
100845dd0:     	mov	x0, x26
100845dd4:     	blr	x8
100845dd8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100845ddc:     	ldr	x2, [x8, #0x248]
100845de0:     	mov	x0, x22
100845de4:     	mov	x1, x25
100845de8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100845dec:     	cbz	x0, 0x100846354 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12e0>
100845df0:     	mov	x24, x0
100845df4:     	str	w28, [x23, #0x28]
100845df8:     	mov	x0, x22
100845dfc:     	mov	x1, x24
100845e00:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100845e04:     	mov	x21, x0
100845e08:     	ldr	x8, [x24]
100845e0c:     	subs	x8, x8, #0x1
100845e10:     	str	x8, [x24]
100845e14:     	b.ne	0x100845e28 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xdb4>
100845e18:     	ldr	x8, [x24, #0x8]
100845e1c:     	ldr	x8, [x8, #0x30]
100845e20:     	mov	x0, x24
100845e24:     	blr	x8
100845e28:     	cbz	x21, 0x100846354 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12e0>
100845e2c:     	ldr	x0, [sp, #0xc8]
100845e30:     	mov	x1, x21
100845e34:     	mov	x2, x26
100845e38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100845e3c:     	mov	x24, x0
100845e40:     	ldr	x8, [x21]
100845e44:     	subs	x8, x8, #0x1
100845e48:     	str	x8, [x21]
100845e4c:     	b.ne	0x100845e60 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xdec>
100845e50:     	ldr	x8, [x21, #0x8]
100845e54:     	ldr	x8, [x8, #0x30]
100845e58:     	mov	x0, x21
100845e5c:     	blr	x8
100845e60:     	cbnz	w24, 0x100846354 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12e0>
100845e64:     	ldr	x21, [x22, #0x10]
100845e68:     	ldr	x8, [x21, #0x28]
100845e6c:     	add	x8, x8, #0x160
100845e70:     	ldar	w8, [x8]
100845e74:     	cbnz	w8, 0x100845e84 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe10>
100845e78:     	add	x8, x21, #0x78
100845e7c:     	ldar	w8, [x8]
100845e80:     	cbz	w8, 0x100845e94 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe20>
100845e84:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100845e88:     	tbz	w0, #0x1f, 0x100845e94 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe20>
100845e8c:     	ldur	x8, [x22, #0x60]
100845e90:     	cbnz	x8, 0x1008463a0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x132c>
100845e94:     	add	x8, x21, #0x68
100845e98:     	ldar	w8, [x8]
100845e9c:     	cbz	w8, 0x100845eac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe38>
100845ea0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100845ea4:     	mov	x0, x22
100845ea8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100845eac:     	ldr	x1, [x22, #0x90]
100845eb0:     	mov	x27, x20
100845eb4:     	mov	x21, x26
100845eb8:     	mov	x24, x25
100845ebc:     	cbz	x1, 0x100845c88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xc14>
100845ec0:     	str	xzr, [x22, #0x90]
100845ec4:     	mov	x0, x22
100845ec8:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
100845ecc:     	mov	x9, x22
100845ed0:     	ldr	x8, [x22, #0x60]
100845ed4:     	b	0x1008463a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1330>
100845ed8:     	mov	x0, x22
100845edc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100845ee0:     	mov	x19, x0
100845ee4:     	b	0x100845eec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xe78>
100845ee8:     	mov	x24, #0x0               ; =0
100845eec:     	mov	x21, #0x0               ; =0
100845ef0:     	mov	x26, #0x0               ; =0
100845ef4:     	str	xzr, [sp, #0x108]
100845ef8:     	mov	x25, #0x0               ; =0
100845efc:     	stp	xzr, xzr, [sp, #0x130]
100845f00:     	stp	xzr, xzr, [sp, #0x140]
100845f04:     	stp	xzr, xzr, [sp, #0xe0]
100845f08:     	stp	xzr, xzr, [sp, #0xf0]
100845f0c:     	mov	x23, #0x0               ; =0
100845f10:     	str	xzr, [sp, #0xc8]
100845f14:     	ldr	x20, [sp, #0x100]
100845f18:     	ldr	x8, [x22, #0x38]
100845f1c:     	ldr	x9, [x8, #0x8]
100845f20:     	ldp	x22, x9, [x9, #0x28]
100845f24:     	str	x9, [x8, #0x8]
100845f28:     	mov	w8, #-0x1               ; =-1
100845f2c:     	str	w8, [x22, #0x40]
100845f30:     	ldr	x0, [x22, #0x10]
100845f34:     	cbz	x0, 0x100845f58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xee4>
100845f38:     	str	xzr, [x22, #0x10]
100845f3c:     	ldr	x8, [x0]
100845f40:     	subs	x8, x8, #0x1
100845f44:     	str	x8, [x0]
100845f48:     	b.ne	0x100845f58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xee4>
100845f4c:     	ldr	x8, [x0, #0x8]
100845f50:     	ldr	x8, [x8, #0x30]
100845f54:     	blr	x8
100845f58:     	ldr	x8, [x22]
100845f5c:     	subs	x8, x8, #0x1
100845f60:     	str	x8, [x22]
100845f64:     	b.ne	0x100845f78 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf04>
100845f68:     	ldr	x8, [x22, #0x8]
100845f6c:     	ldr	x8, [x8, #0x30]
100845f70:     	mov	x0, x22
100845f74:     	blr	x8
100845f78:     	str	xzr, [x22, #0x88]
100845f7c:     	cbz	x24, 0x100845fa0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf2c>
100845f80:     	ldr	x8, [x24]
100845f84:     	subs	x8, x8, #0x1
100845f88:     	str	x8, [x24]
100845f8c:     	b.ne	0x100845fa0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf2c>
100845f90:     	ldr	x8, [x24, #0x8]
100845f94:     	ldr	x8, [x8, #0x30]
100845f98:     	mov	x0, x24
100845f9c:     	blr	x8
100845fa0:     	ldr	x0, [sp, #0xc8]
100845fa4:     	ldr	x22, [sp, #0xf0]
100845fa8:     	cbz	x0, 0x100845fc8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf54>
100845fac:     	ldr	x8, [x0]
100845fb0:     	subs	x8, x8, #0x1
100845fb4:     	str	x8, [x0]
100845fb8:     	b.ne	0x100845fc8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf54>
100845fbc:     	ldr	x8, [x0, #0x8]
100845fc0:     	ldr	x8, [x8, #0x30]
100845fc4:     	blr	x8
100845fc8:     	cbz	x23, 0x100845fec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf78>
100845fcc:     	ldr	x8, [x23]
100845fd0:     	subs	x8, x8, #0x1
100845fd4:     	str	x8, [x23]
100845fd8:     	b.ne	0x100845fec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf78>
100845fdc:     	ldr	x8, [x23, #0x8]
100845fe0:     	ldr	x8, [x8, #0x30]
100845fe4:     	mov	x0, x23
100845fe8:     	blr	x8
100845fec:     	ldr	x0, [sp, #0xf8]
100845ff0:     	cbz	x0, 0x100846010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf9c>
100845ff4:     	ldr	x8, [x0]
100845ff8:     	subs	x8, x8, #0x1
100845ffc:     	str	x8, [x0]
100846000:     	b.ne	0x100846010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xf9c>
100846004:     	ldr	x8, [x0, #0x8]
100846008:     	ldr	x8, [x8, #0x30]
10084600c:     	blr	x8
100846010:     	cbz	x22, 0x100846034 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xfc0>
100846014:     	ldr	x8, [x22]
100846018:     	subs	x8, x8, #0x1
10084601c:     	str	x8, [x22]
100846020:     	b.ne	0x100846034 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xfc0>
100846024:     	ldr	x8, [x22, #0x8]
100846028:     	ldr	x8, [x8, #0x30]
10084602c:     	mov	x0, x22
100846030:     	blr	x8
100846034:     	ldr	x0, [sp, #0xe8]
100846038:     	cbz	x0, 0x100846058 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xfe4>
10084603c:     	ldr	x8, [x0]
100846040:     	subs	x8, x8, #0x1
100846044:     	str	x8, [x0]
100846048:     	b.ne	0x100846058 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xfe4>
10084604c:     	ldr	x8, [x0, #0x8]
100846050:     	ldr	x8, [x8, #0x30]
100846054:     	blr	x8
100846058:     	ldr	x0, [sp, #0xe0]
10084605c:     	cbz	x0, 0x10084607c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1008>
100846060:     	ldr	x8, [x0]
100846064:     	subs	x8, x8, #0x1
100846068:     	str	x8, [x0]
10084606c:     	b.ne	0x10084607c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1008>
100846070:     	ldr	x8, [x0, #0x8]
100846074:     	ldr	x8, [x8, #0x30]
100846078:     	blr	x8
10084607c:     	ldr	x0, [sp, #0x140]
100846080:     	cbz	x0, 0x1008460a0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x102c>
100846084:     	ldr	x8, [x0]
100846088:     	subs	x8, x8, #0x1
10084608c:     	str	x8, [x0]
100846090:     	b.ne	0x1008460a0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x102c>
100846094:     	ldr	x8, [x0, #0x8]
100846098:     	ldr	x8, [x8, #0x30]
10084609c:     	blr	x8
1008460a0:     	ldr	x0, [sp, #0x138]
1008460a4:     	cbz	x0, 0x1008460c4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1050>
1008460a8:     	ldr	x8, [x0]
1008460ac:     	subs	x8, x8, #0x1
1008460b0:     	str	x8, [x0]
1008460b4:     	b.ne	0x1008460c4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1050>
1008460b8:     	ldr	x8, [x0, #0x8]
1008460bc:     	ldr	x8, [x8, #0x30]
1008460c0:     	blr	x8
1008460c4:     	ldr	x0, [sp, #0x148]
1008460c8:     	cbz	x0, 0x1008460e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1074>
1008460cc:     	ldr	x8, [x0]
1008460d0:     	subs	x8, x8, #0x1
1008460d4:     	str	x8, [x0]
1008460d8:     	b.ne	0x1008460e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1074>
1008460dc:     	ldr	x8, [x0, #0x8]
1008460e0:     	ldr	x8, [x8, #0x30]
1008460e4:     	blr	x8
1008460e8:     	ldr	x0, [sp, #0x130]
1008460ec:     	cbz	x0, 0x10084610c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1098>
1008460f0:     	ldr	x8, [x0]
1008460f4:     	subs	x8, x8, #0x1
1008460f8:     	str	x8, [x0]
1008460fc:     	b.ne	0x10084610c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1098>
100846100:     	ldr	x8, [x0, #0x8]
100846104:     	ldr	x8, [x8, #0x30]
100846108:     	blr	x8
10084610c:     	cbz	x25, 0x100846130 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x10bc>
100846110:     	ldr	x8, [x25]
100846114:     	subs	x8, x8, #0x1
100846118:     	str	x8, [x25]
10084611c:     	b.ne	0x100846130 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x10bc>
100846120:     	ldr	x8, [x25, #0x8]
100846124:     	ldr	x8, [x8, #0x30]
100846128:     	mov	x0, x25
10084612c:     	blr	x8
100846130:     	ldr	x0, [sp, #0x108]
100846134:     	cbz	x0, 0x100846154 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x10e0>
100846138:     	ldr	x8, [x0]
10084613c:     	subs	x8, x8, #0x1
100846140:     	str	x8, [x0]
100846144:     	b.ne	0x100846154 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x10e0>
100846148:     	ldr	x8, [x0, #0x8]
10084614c:     	ldr	x8, [x8, #0x30]
100846150:     	blr	x8
100846154:     	cbz	x26, 0x100846178 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1104>
100846158:     	ldr	x8, [x26]
10084615c:     	subs	x8, x8, #0x1
100846160:     	str	x8, [x26]
100846164:     	b.ne	0x100846178 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1104>
100846168:     	ldr	x8, [x26, #0x8]
10084616c:     	ldr	x8, [x8, #0x30]
100846170:     	mov	x0, x26
100846174:     	blr	x8
100846178:     	cbz	x21, 0x10084618c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1118>
10084617c:     	ldr	x8, [x21]
100846180:     	subs	x8, x8, #0x1
100846184:     	str	x8, [x21]
100846188:     	b.eq	0x100846208 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1194>
10084618c:     	ldr	x8, [x20]
100846190:     	subs	x8, x8, #0x1
100846194:     	str	x8, [x20]
100846198:     	b.eq	0x100846228 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x11b4>
10084619c:     	ldr	x8, [x28]
1008461a0:     	subs	x8, x8, #0x1
1008461a4:     	str	x8, [x28]
1008461a8:     	b.eq	0x100846248 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x11d4>
1008461ac:     	ldr	x8, [x27]
1008461b0:     	subs	x8, x8, #0x1
1008461b4:     	str	x8, [x27]
1008461b8:     	b.ne	0x1008461cc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1158>
1008461bc:     	ldr	x8, [x27, #0x8]
1008461c0:     	ldr	x8, [x8, #0x30]
1008461c4:     	mov	x0, x27
1008461c8:     	blr	x8
1008461cc:     	ldur	x8, [x29, #-0x60]
1008461d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008461d4:     	ldr	x9, [x9, #0x10]
1008461d8:     	ldr	x9, [x9]
1008461dc:     	cmp	x9, x8
1008461e0:     	b.ne	0x1008463bc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1348>
1008461e4:     	mov	x0, x19
1008461e8:     	add	sp, sp, #0x220
1008461ec:     	ldp	x29, x30, [sp, #0x50]
1008461f0:     	ldp	x20, x19, [sp, #0x40]
1008461f4:     	ldp	x22, x21, [sp, #0x30]
1008461f8:     	ldp	x24, x23, [sp, #0x20]
1008461fc:     	ldp	x26, x25, [sp, #0x10]
100846200:     	ldp	x28, x27, [sp], #0x60
100846204:     	ret
100846208:     	ldr	x8, [x21, #0x8]
10084620c:     	ldr	x8, [x8, #0x30]
100846210:     	mov	x0, x21
100846214:     	blr	x8
100846218:     	ldr	x8, [x20]
10084621c:     	subs	x8, x8, #0x1
100846220:     	str	x8, [x20]
100846224:     	b.ne	0x10084619c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1128>
100846228:     	ldr	x8, [x20, #0x8]
10084622c:     	ldr	x8, [x8, #0x30]
100846230:     	mov	x0, x20
100846234:     	blr	x8
100846238:     	ldr	x8, [x28]
10084623c:     	subs	x8, x8, #0x1
100846240:     	str	x8, [x28]
100846244:     	b.ne	0x1008461ac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1138>
100846248:     	ldr	x8, [x28, #0x8]
10084624c:     	ldr	x8, [x8, #0x30]
100846250:     	mov	x0, x28
100846254:     	blr	x8
100846258:     	ldr	x8, [x27]
10084625c:     	subs	x8, x8, #0x1
100846260:     	str	x8, [x27]
100846264:     	b.ne	0x1008461cc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1158>
100846268:     	b	0x1008461bc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1148>
10084626c:     	mov	x10, #0x0               ; =0
100846270:     	mov	x11, #0x0               ; =0
100846274:     	mov	x12, #0x0               ; =0
100846278:     	mov	x2, #0x0                ; =0
10084627c:     	mov	x13, #0x0               ; =0
100846280:     	mov	x14, #0x0               ; =0
100846284:     	mov	x15, #0x0               ; =0
100846288:     	mov	x16, #0x0               ; =0
10084628c:     	mov	x27, #0x0               ; =0
100846290:     	mov	x17, #0x0               ; =0
100846294:     	mov	x19, #0x0               ; =0
100846298:     	mov	x9, #0x0                ; =0
10084629c:     	ldr	q0, [x22, #0x60]
1008462a0:     	stur	q0, [x29, #-0xa0]
1008462a4:     	ldr	x8, [x22, #0x70]
1008462a8:     	stur	x8, [x29, #-0x90]
1008462ac:     	stp	xzr, xzr, [x22, #0x68]
1008462b0:     	str	xzr, [x22, #0x60]
1008462b4:     	mov	x22, #0x0               ; =0
1008462b8:     	mov	w1, #0x40               ; =64
1008462bc:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
1008462c0:     	mov	x10, #0x0               ; =0
1008462c4:     	mov	x11, #0x0               ; =0
1008462c8:     	mov	x12, #0x0               ; =0
1008462cc:     	mov	x2, #0x0                ; =0
1008462d0:     	mov	x13, #0x0               ; =0
1008462d4:     	mov	x14, #0x0               ; =0
1008462d8:     	mov	x15, #0x0               ; =0
1008462dc:     	mov	x16, #0x0               ; =0
1008462e0:     	mov	x27, #0x0               ; =0
1008462e4:     	mov	x17, #0x0               ; =0
1008462e8:     	b	0x100845328 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b4>
1008462ec:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008462f0:     	ldr	x2, [x8, #0x2b0]
1008462f4:     	sub	x1, x29, #0xa0
1008462f8:     	mov	x0, x22
1008462fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100846300:     	b	0x1008453dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x368>
100846304:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846308:     	ldr	x2, [x8, #0x2b0]
10084630c:     	sub	x1, x29, #0xa0
100846310:     	mov	x0, x22
100846314:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100846318:     	b	0x10084550c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x498>
10084631c:     	ldr	q0, [x22, #0x60]
100846320:     	stur	q0, [x29, #-0xa0]
100846324:     	ldr	x8, [x22, #0x70]
100846328:     	stur	x8, [x29, #-0x90]
10084632c:     	stp	xzr, xzr, [x22, #0x68]
100846330:     	str	xzr, [x22, #0x60]
100846334:     	stur	x8, [x29, #-0xf0]
100846338:     	ldur	q0, [x29, #-0xa0]
10084633c:     	stur	q0, [x29, #-0x100]
100846340:     	b	0x100846530 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x14bc>
100846344:     	mov	w1, #0x3c               ; =60
100846348:     	ldur	x8, [x29, #-0x90]
10084634c:     	cbnz	x8, 0x100845b08 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xa94>
100846350:     	b	0x100845510 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x49c>
100846354:     	ldr	q0, [x22, #0x60]
100846358:     	stur	q0, [x29, #-0xa0]
10084635c:     	ldr	x8, [x22, #0x70]
100846360:     	stur	x8, [x29, #-0x90]
100846364:     	stp	xzr, xzr, [x22, #0x68]
100846368:     	stur	xzr, [x22, #0x60]
10084636c:     	mov	x21, x26
100846370:     	mov	x24, x25
100846374:     	b	0x100846434 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x13c0>
100846378:     	ldr	q0, [x22, #0x60]
10084637c:     	stur	q0, [x29, #-0xa0]
100846380:     	ldr	x8, [x22, #0x70]
100846384:     	stur	x8, [x29, #-0x90]
100846388:     	stp	xzr, xzr, [x22, #0x68]
10084638c:     	stur	xzr, [x22, #0x60]
100846390:     	stur	x8, [x29, #-0xb0]
100846394:     	ldur	q0, [x29, #-0xa0]
100846398:     	stur	q0, [x29, #-0xc0]
10084639c:     	b	0x100847a44 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29d0>
1008463a0:     	mov	x9, x22
1008463a4:     	stur	x8, [x29, #-0xa0]
1008463a8:     	ldur	q0, [x9, #0x68]
1008463ac:     	stur	q0, [x29, #-0x98]
1008463b0:     	stp	xzr, xzr, [x9, #0x60]
1008463b4:     	stur	xzr, [x9, #0x70]
1008463b8:     	b	0x10084636c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x12f8>
1008463bc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1008463c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008463c4:     	add	x0, x0, #0x9c7
1008463c8:     	mov	x1, x19
1008463cc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1008463d0:     	mov	x0, x22
1008463d4:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008463d8:     	tbz	w0, #0x0, 0x100846418 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x13a4>
1008463dc:     	ldr	x9, [sp, #0xc8]
1008463e0:     	ldr	x8, [x9]
1008463e4:     	add	x8, x8, #0x1
1008463e8:     	str	x8, [x9]
1008463ec:     	ldr	x8, [x19]
1008463f0:     	subs	x8, x8, #0x1
1008463f4:     	str	x8, [x19]
1008463f8:     	ldr	x28, [sp, #0xd8]
1008463fc:     	b.eq	0x100846580 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x150c>
100846400:     	ldr	x8, [x9]
100846404:     	subs	x8, x8, #0x1
100846408:     	str	x8, [x9]
10084640c:     	b.eq	0x1008465a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1530>
100846410:     	cbnz	x27, 0x1008465b8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1544>
100846414:     	b	0x1008465d8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1564>
100846418:     	ldr	q0, [x22, #0x60]
10084641c:     	stur	q0, [x29, #-0xa0]
100846420:     	ldr	x8, [x22, #0x70]
100846424:     	stur	x8, [x29, #-0x90]
100846428:     	stp	xzr, xzr, [x22, #0x68]
10084642c:     	stur	xzr, [x22, #0x60]
100846430:     	mov	x20, x27
100846434:     	ldr	x28, [sp, #0xd8]
100846438:     	ldur	q0, [x29, #-0xa0]
10084643c:     	stur	q0, [x29, #-0xe0]
100846440:     	ldur	x8, [x29, #-0x90]
100846444:     	stur	x8, [x29, #-0xd0]
100846448:     	stp	xzr, xzr, [x29, #-0x98]
10084644c:     	stur	xzr, [x29, #-0xa0]
100846450:     	ldr	x8, [x19]
100846454:     	subs	x8, x8, #0x1
100846458:     	str	x8, [x19]
10084645c:     	b.eq	0x10084647c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1408>
100846460:     	ldr	x0, [sp, #0xc8]
100846464:     	ldr	x8, [x0]
100846468:     	subs	x8, x8, #0x1
10084646c:     	str	x8, [x0]
100846470:     	b.eq	0x1008464a0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x142c>
100846474:     	cbnz	x20, 0x1008464b0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x143c>
100846478:     	b	0x1008464d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x145c>
10084647c:     	ldr	x8, [x19, #0x8]
100846480:     	ldr	x8, [x8, #0x30]
100846484:     	mov	x0, x19
100846488:     	blr	x8
10084648c:     	ldr	x0, [sp, #0xc8]
100846490:     	ldr	x8, [x0]
100846494:     	subs	x8, x8, #0x1
100846498:     	str	x8, [x0]
10084649c:     	b.ne	0x100846474 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1400>
1008464a0:     	ldr	x8, [x0, #0x8]
1008464a4:     	ldr	x8, [x8, #0x30]
1008464a8:     	blr	x8
1008464ac:     	cbz	x20, 0x1008464d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x145c>
1008464b0:     	ldr	x8, [x20]
1008464b4:     	subs	x8, x8, #0x1
1008464b8:     	str	x8, [x20]
1008464bc:     	b.ne	0x1008464d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x145c>
1008464c0:     	ldr	x8, [x20, #0x8]
1008464c4:     	ldr	x8, [x8, #0x30]
1008464c8:     	mov	x0, x20
1008464cc:     	blr	x8
1008464d0:     	ldur	q0, [x29, #-0xe0]
1008464d4:     	stur	q0, [x29, #-0x100]
1008464d8:     	ldur	x8, [x29, #-0xd0]
1008464dc:     	stur	x8, [x29, #-0xf0]
1008464e0:     	stp	xzr, xzr, [x29, #-0x98]
1008464e4:     	stur	xzr, [x29, #-0xa0]
1008464e8:     	cbz	x24, 0x10084650c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1498>
1008464ec:     	ldr	x8, [x24]
1008464f0:     	subs	x8, x8, #0x1
1008464f4:     	str	x8, [x24]
1008464f8:     	b.ne	0x10084650c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1498>
1008464fc:     	ldr	x8, [x24, #0x8]
100846500:     	ldr	x8, [x8, #0x30]
100846504:     	mov	x0, x24
100846508:     	blr	x8
10084650c:     	cbz	x21, 0x100846530 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x14bc>
100846510:     	ldr	x8, [x21]
100846514:     	subs	x8, x8, #0x1
100846518:     	str	x8, [x21]
10084651c:     	b.ne	0x100846530 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x14bc>
100846520:     	ldr	x8, [x21, #0x8]
100846524:     	ldr	x8, [x8, #0x30]
100846528:     	mov	x0, x21
10084652c:     	blr	x8
100846530:     	mov	x10, #0x0               ; =0
100846534:     	mov	x11, #0x0               ; =0
100846538:     	mov	x12, #0x0               ; =0
10084653c:     	mov	x2, #0x0                ; =0
100846540:     	mov	x13, #0x0               ; =0
100846544:     	mov	x14, #0x0               ; =0
100846548:     	mov	x15, #0x0               ; =0
10084654c:     	mov	x16, #0x0               ; =0
100846550:     	mov	x27, #0x0               ; =0
100846554:     	mov	x17, #0x0               ; =0
100846558:     	mov	x22, #0x0               ; =0
10084655c:     	mov	x0, #0x0                ; =0
100846560:     	mov	x19, #0x0               ; =0
100846564:     	mov	x9, #0x0                ; =0
100846568:     	ldur	q0, [x29, #-0x100]
10084656c:     	stur	q0, [x29, #-0xa0]
100846570:     	ldur	x8, [x29, #-0xf0]
100846574:     	stur	x8, [x29, #-0x90]
100846578:     	mov	w1, #0x42               ; =66
10084657c:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
100846580:     	ldr	x8, [x19, #0x8]
100846584:     	ldr	x8, [x8, #0x30]
100846588:     	mov	x0, x19
10084658c:     	blr	x8
100846590:     	ldr	x9, [sp, #0xc8]
100846594:     	ldr	x8, [x9]
100846598:     	subs	x8, x8, #0x1
10084659c:     	str	x8, [x9]
1008465a0:     	b.ne	0x100846410 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x139c>
1008465a4:     	ldr	x8, [x9, #0x8]
1008465a8:     	ldr	x8, [x8, #0x30]
1008465ac:     	ldr	x0, [sp, #0xc8]
1008465b0:     	blr	x8
1008465b4:     	cbz	x27, 0x1008465d8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1564>
1008465b8:     	ldr	x8, [x27]
1008465bc:     	subs	x8, x8, #0x1
1008465c0:     	str	x8, [x27]
1008465c4:     	b.ne	0x1008465d8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1564>
1008465c8:     	ldr	x8, [x27, #0x8]
1008465cc:     	ldr	x8, [x8, #0x30]
1008465d0:     	mov	x0, x27
1008465d4:     	blr	x8
1008465d8:     	cbz	x24, 0x1008465fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1588>
1008465dc:     	ldr	x8, [x24]
1008465e0:     	subs	x8, x8, #0x1
1008465e4:     	str	x8, [x24]
1008465e8:     	b.ne	0x1008465fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1588>
1008465ec:     	ldr	x8, [x24, #0x8]
1008465f0:     	ldr	x8, [x8, #0x30]
1008465f4:     	mov	x0, x24
1008465f8:     	blr	x8
1008465fc:     	cbz	x21, 0x100846620 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x15ac>
100846600:     	ldr	x8, [x21]
100846604:     	subs	x8, x8, #0x1
100846608:     	str	x8, [x21]
10084660c:     	b.ne	0x100846620 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x15ac>
100846610:     	ldr	x8, [x21, #0x8]
100846614:     	ldr	x8, [x8, #0x30]
100846618:     	mov	x0, x21
10084661c:     	blr	x8
100846620:     	mov	x0, x22
100846624:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100846628:     	mov	x19, x0
10084662c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846630:     	add	x8, x8, #0xf78
100846634:     	ldr	x2, [x8, #0x160]
100846638:     	mov	x0, x22
10084663c:     	ldr	x1, [sp, #0x120]
100846640:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846644:     	cbz	x0, 0x100846718 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x16a4>
100846648:     	mov	x20, x0
10084664c:     	mov	x24, x19
100846650:     	mov	w8, #0x47               ; =71
100846654:     	str	w8, [x23, #0x28]
100846658:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084665c:     	ldr	x2, [x8, #0x2d8]
100846660:     	mov	x0, x22
100846664:     	mov	x1, x20
100846668:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084666c:     	mov	x19, x0
100846670:     	ldr	x8, [x20]
100846674:     	subs	x8, x8, #0x1
100846678:     	str	x8, [x20]
10084667c:     	b.ne	0x100846690 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x161c>
100846680:     	ldr	x8, [x20, #0x8]
100846684:     	ldr	x8, [x8, #0x30]
100846688:     	mov	x0, x20
10084668c:     	blr	x8
100846690:     	cbz	x19, 0x100846768 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x16f4>
100846694:     	mov	x0, x19
100846698:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084669c:     	cmn	w0, #0x1
1008466a0:     	b.ne	0x1008467c0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x174c>
1008466a4:     	ldr	q0, [x22, #0x60]
1008466a8:     	stur	q0, [x29, #-0xa0]
1008466ac:     	ldr	x8, [x22, #0x70]
1008466b0:     	stur	x8, [x29, #-0x90]
1008466b4:     	stp	xzr, xzr, [x22, #0x68]
1008466b8:     	stur	xzr, [x22, #0x60]
1008466bc:     	ldr	x8, [x19]
1008466c0:     	subs	x8, x8, #0x1
1008466c4:     	str	x8, [x19]
1008466c8:     	b.ne	0x1008466dc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1668>
1008466cc:     	ldr	x8, [x19, #0x8]
1008466d0:     	ldr	x8, [x8, #0x30]
1008466d4:     	mov	x0, x19
1008466d8:     	blr	x8
1008466dc:     	mov	x10, #0x0               ; =0
1008466e0:     	mov	x11, #0x0               ; =0
1008466e4:     	mov	x12, #0x0               ; =0
1008466e8:     	mov	x2, #0x0                ; =0
1008466ec:     	mov	x13, #0x0               ; =0
1008466f0:     	mov	x14, #0x0               ; =0
1008466f4:     	mov	x15, #0x0               ; =0
1008466f8:     	mov	x16, #0x0               ; =0
1008466fc:     	mov	x27, #0x0               ; =0
100846700:     	mov	x17, #0x0               ; =0
100846704:     	mov	x22, #0x0               ; =0
100846708:     	mov	x0, #0x0                ; =0
10084670c:     	mov	w1, #0x47               ; =71
100846710:     	ldr	x28, [sp, #0xd8]
100846714:     	b	0x1008467b4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1740>
100846718:     	mov	x10, #0x0               ; =0
10084671c:     	mov	x11, #0x0               ; =0
100846720:     	mov	x12, #0x0               ; =0
100846724:     	mov	x2, #0x0                ; =0
100846728:     	mov	x13, #0x0               ; =0
10084672c:     	mov	x14, #0x0               ; =0
100846730:     	mov	x15, #0x0               ; =0
100846734:     	mov	x16, #0x0               ; =0
100846738:     	mov	x27, #0x0               ; =0
10084673c:     	mov	x17, #0x0               ; =0
100846740:     	ldr	q0, [x22, #0x60]
100846744:     	stur	q0, [x29, #-0xa0]
100846748:     	ldr	x8, [x22, #0x70]
10084674c:     	stur	x8, [x29, #-0x90]
100846750:     	stp	xzr, xzr, [x22, #0x68]
100846754:     	stur	xzr, [x22, #0x60]
100846758:     	mov	x22, #0x0               ; =0
10084675c:     	mov	w1, #0x47               ; =71
100846760:     	ldr	x9, [sp, #0xc8]
100846764:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
100846768:     	mov	x10, #0x0               ; =0
10084676c:     	mov	x11, #0x0               ; =0
100846770:     	mov	x12, #0x0               ; =0
100846774:     	mov	x2, #0x0                ; =0
100846778:     	mov	x13, #0x0               ; =0
10084677c:     	mov	x14, #0x0               ; =0
100846780:     	mov	x15, #0x0               ; =0
100846784:     	mov	x16, #0x0               ; =0
100846788:     	mov	x27, #0x0               ; =0
10084678c:     	mov	x17, #0x0               ; =0
100846790:     	mov	x0, #0x0                ; =0
100846794:     	ldr	q0, [x22, #0x60]
100846798:     	stur	q0, [x29, #-0xa0]
10084679c:     	ldr	x8, [x22, #0x70]
1008467a0:     	stur	x8, [x29, #-0x90]
1008467a4:     	stp	xzr, xzr, [x22, #0x68]
1008467a8:     	stur	xzr, [x22, #0x60]
1008467ac:     	mov	x22, #0x0               ; =0
1008467b0:     	mov	w1, #0x47               ; =71
1008467b4:     	ldr	x9, [sp, #0xc8]
1008467b8:     	mov	x19, x24
1008467bc:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
1008467c0:     	cmp	w0, #0x1
1008467c4:     	b.eq	0x1008467f8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1784>
1008467c8:     	ldr	x8, [x19]
1008467cc:     	subs	x8, x8, #0x1
1008467d0:     	str	x8, [x19]
1008467d4:     	b.ne	0x1008467e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1774>
1008467d8:     	ldr	x8, [x19, #0x8]
1008467dc:     	ldr	x8, [x8, #0x30]
1008467e0:     	mov	x0, x19
1008467e4:     	blr	x8
1008467e8:     	ldr	x0, [sp, #0x118]
1008467ec:     	mov	x1, #0x0                ; =0
1008467f0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1008467f4:     	mov	x19, x0
1008467f8:     	mov	x0, x19
1008467fc:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100846800:     	str	x0, [sp, #0xc0]
100846804:     	ldr	x8, [x19]
100846808:     	subs	x8, x8, #0x1
10084680c:     	str	x8, [x19]
100846810:     	b.ne	0x100846824 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x17b0>
100846814:     	ldr	x8, [x19, #0x8]
100846818:     	ldr	x8, [x8, #0x30]
10084681c:     	mov	x0, x19
100846820:     	blr	x8
100846824:     	ldr	x8, [sp, #0xc0]
100846828:     	cbz	x8, 0x1008478b0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x283c>
10084682c:     	stp	xzr, xzr, [sp, #0x98]
100846830:     	str	xzr, [sp, #0x110]
100846834:     	mov	x27, #0x0               ; =0
100846838:     	mov	x19, #0x0               ; =0
10084683c:     	mov	x28, #0x0               ; =0
100846840:     	stp	xzr, xzr, [sp, #0xa8]
100846844:     	mov	x26, #0x0               ; =0
100846848:     	str	xzr, [sp, #0xf8]
10084684c:     	str	xzr, [sp, #0xb8]
100846850:     	mov	x22, #0x0               ; =0
100846854:     	str	x27, [sp, #0xd0]
100846858:     	ldr	x8, [sp, #0xa0]
10084685c:     	str	x8, [sp, #0x108]
100846860:     	ldp	x8, x9, [sp, #0xa8]
100846864:     	stp	x19, x9, [sp, #0x130]
100846868:     	stp	x8, x28, [sp, #0x140]
10084686c:     	ldr	x8, [sp, #0xf8]
100846870:     	stp	x26, x8, [sp, #0xe0]
100846874:     	ldr	x8, [sp, #0xb8]
100846878:     	str	x8, [sp, #0xf0]
10084687c:     	mov	x19, x22
100846880:     	b	0x1008468a8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1834>
100846884:     	mov	x19, x22
100846888:     	ldr	x8, [x22]
10084688c:     	add	x8, x8, #0x1
100846890:     	str	x8, [x22]
100846894:     	mov	x0, x19
100846898:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084689c:     	ldr	x1, [x1, #0x98]
1008468a0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008468a4:     	cbnz	w0, 0x100846928 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x18b4>
1008468a8:     	str	x19, [sp, #0xf8]
1008468ac:     	ldr	x0, [sp, #0xc0]
1008468b0:     	ldr	x8, [x0, #0x8]
1008468b4:     	ldr	x8, [x8, #0xe0]
1008468b8:     	cbz	x8, 0x100847b84 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b10>
1008468bc:     	blr	x8
1008468c0:     	cbz	x0, 0x100847b94 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b20>
1008468c4:     	mov	x22, x0
1008468c8:     	ldr	x8, [sp, #0xf8]
1008468cc:     	cbz	x8, 0x100846884 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1810>
1008468d0:     	ldr	x20, [sp, #0xf8]
1008468d4:     	ldr	x8, [x20]
1008468d8:     	subs	x8, x8, #0x1
1008468dc:     	str	x8, [x20]
1008468e0:     	b.ne	0x1008468f4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1880>
1008468e4:     	ldr	x8, [x20, #0x8]
1008468e8:     	ldr	x8, [x8, #0x30]
1008468ec:     	mov	x0, x20
1008468f0:     	blr	x8
1008468f4:     	mov	x19, x22
1008468f8:     	ldr	x8, [x22]
1008468fc:     	add	x8, x8, #0x1
100846900:     	str	x8, [x22]
100846904:     	ldr	x8, [x20]
100846908:     	subs	x8, x8, #0x1
10084690c:     	str	x8, [x20]
100846910:     	b.ne	0x100846894 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1820>
100846914:     	ldr	x0, [sp, #0xf8]
100846918:     	ldr	x8, [x0, #0x8]
10084691c:     	ldr	x8, [x8, #0x30]
100846920:     	blr	x8
100846924:     	b	0x100846894 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1820>
100846928:     	cmn	w0, #0x1
10084692c:     	b.eq	0x100847900 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x288c>
100846930:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846934:     	add	x8, x8, #0xf78
100846938:     	ldr	x2, [x8, #0x160]
10084693c:     	ldr	x0, [sp, #0x118]
100846940:     	mov	x1, x22
100846944:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846948:     	cbz	x0, 0x100847ac0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a4c>
10084694c:     	mov	x19, x0
100846950:     	mov	w8, #0x4a               ; =74
100846954:     	str	w8, [x23, #0x28]
100846958:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084695c:     	ldr	x2, [x8, #0x2e0]
100846960:     	ldr	x0, [sp, #0x118]
100846964:     	mov	x1, x19
100846968:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084696c:     	mov	x25, x0
100846970:     	ldr	x8, [x19]
100846974:     	subs	x8, x8, #0x1
100846978:     	str	x8, [x19]
10084697c:     	b.ne	0x100846990 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x191c>
100846980:     	ldr	x8, [x19, #0x8]
100846984:     	ldr	x8, [x8, #0x30]
100846988:     	mov	x0, x19
10084698c:     	blr	x8
100846990:     	cbz	x25, 0x100847ac0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a4c>
100846994:     	mov	x0, x25
100846998:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084699c:     	ldr	x1, [x1, #0x98]
1008469a0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008469a4:     	mov	x19, x0
1008469a8:     	ldr	x8, [x25]
1008469ac:     	subs	x8, x8, #0x1
1008469b0:     	str	x8, [x25]
1008469b4:     	b.ne	0x1008469c8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1954>
1008469b8:     	ldr	x8, [x25, #0x8]
1008469bc:     	ldr	x8, [x8, #0x30]
1008469c0:     	mov	x0, x25
1008469c4:     	blr	x8
1008469c8:     	cbz	w19, 0x100846a40 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x19cc>
1008469cc:     	cmn	w19, #0x1
1008469d0:     	b.eq	0x100847ac0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a4c>
1008469d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008469d8:     	add	x8, x8, #0xf78
1008469dc:     	ldr	x2, [x8, #0x160]
1008469e0:     	ldr	x0, [sp, #0x118]
1008469e4:     	mov	x1, x22
1008469e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008469ec:     	cbz	x0, 0x100847ac0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a4c>
1008469f0:     	mov	x25, x0
1008469f4:     	mov	w8, #0x4a               ; =74
1008469f8:     	str	w8, [x23, #0x28]
1008469fc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846a00:     	ldr	x2, [x8, #0x2e0]
100846a04:     	ldr	x0, [sp, #0x118]
100846a08:     	mov	x1, x25
100846a0c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100846a10:     	str	x0, [sp, #0xb8]
100846a14:     	ldr	x8, [x25]
100846a18:     	subs	x8, x8, #0x1
100846a1c:     	str	x8, [x25]
100846a20:     	b.ne	0x100846a34 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x19c0>
100846a24:     	ldr	x8, [x25, #0x8]
100846a28:     	ldr	x8, [x8, #0x30]
100846a2c:     	mov	x0, x25
100846a30:     	blr	x8
100846a34:     	ldr	x8, [sp, #0xb8]
100846a38:     	cbnz	x8, 0x100846a4c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x19d8>
100846a3c:     	b	0x100847ac0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a4c>
100846a40:     	ldr	x0, [sp, #0x118]
100846a44:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100846a48:     	str	x0, [sp, #0xb8]
100846a4c:     	ldr	x8, [sp, #0xf0]
100846a50:     	cbz	x8, 0x100846a78 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1a04>
100846a54:     	ldr	x9, [sp, #0xf0]
100846a58:     	ldr	x8, [x9]
100846a5c:     	subs	x8, x8, #0x1
100846a60:     	str	x8, [x9]
100846a64:     	b.ne	0x100846a78 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1a04>
100846a68:     	ldr	x0, [sp, #0xf0]
100846a6c:     	ldr	x8, [x0, #0x8]
100846a70:     	ldr	x8, [x8, #0x30]
100846a74:     	blr	x8
100846a78:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846a7c:     	add	x8, x8, #0xf78
100846a80:     	ldr	x2, [x8, #0x160]
100846a84:     	ldr	x0, [sp, #0x118]
100846a88:     	mov	x1, x22
100846a8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846a90:     	cbz	x0, 0x100847a88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a14>
100846a94:     	mov	x26, x0
100846a98:     	mov	w8, #0x4b               ; =75
100846a9c:     	str	w8, [x23, #0x28]
100846aa0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846aa4:     	ldr	x2, [x8, #0x2e8]
100846aa8:     	ldr	x0, [sp, #0x118]
100846aac:     	mov	x1, x26
100846ab0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100846ab4:     	mov	x25, x0
100846ab8:     	ldr	x8, [x26]
100846abc:     	subs	x8, x8, #0x1
100846ac0:     	str	x8, [x26]
100846ac4:     	b.ne	0x100846ad8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1a64>
100846ac8:     	ldr	x8, [x26, #0x8]
100846acc:     	ldr	x8, [x8, #0x30]
100846ad0:     	mov	x0, x26
100846ad4:     	blr	x8
100846ad8:     	cbz	x25, 0x100847a88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a14>
100846adc:     	mov	x0, x25
100846ae0:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100846ae4:     	cmp	w0, #0x1
100846ae8:     	b.eq	0x100846b2c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1ab8>
100846aec:     	cmn	w0, #0x1
100846af0:     	b.eq	0x100847e20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2dac>
100846af4:     	ldr	x8, [x25]
100846af8:     	subs	x8, x8, #0x1
100846afc:     	str	x8, [x25]
100846b00:     	b.ne	0x100846b14 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1aa0>
100846b04:     	ldr	x8, [x25, #0x8]
100846b08:     	ldr	x8, [x8, #0x30]
100846b0c:     	mov	x0, x25
100846b10:     	blr	x8
100846b14:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846b18:     	add	x8, x8, #0xf78
100846b1c:     	ldr	x25, [x8, #0x48]
100846b20:     	ldr	x8, [x25]
100846b24:     	add	x8, x8, #0x1
100846b28:     	str	x8, [x25]
100846b2c:     	mov	x0, x25
100846b30:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100846b34:     	mov	x26, x0
100846b38:     	ldr	x8, [x25]
100846b3c:     	subs	x8, x8, #0x1
100846b40:     	str	x8, [x25]
100846b44:     	b.ne	0x100846b58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1ae4>
100846b48:     	ldr	x8, [x25, #0x8]
100846b4c:     	ldr	x8, [x8, #0x30]
100846b50:     	mov	x0, x25
100846b54:     	blr	x8
100846b58:     	cbz	x26, 0x100847a88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a14>
100846b5c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846b60:     	ldr	x2, [x8, #0x240]
100846b64:     	ldr	x0, [sp, #0x118]
100846b68:     	mov	x1, x26
100846b6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846b70:     	mov	x25, x0
100846b74:     	ldr	x8, [x26]
100846b78:     	subs	x8, x8, #0x1
100846b7c:     	str	x8, [x26]
100846b80:     	b.ne	0x100846b94 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b20>
100846b84:     	ldr	x8, [x26, #0x8]
100846b88:     	ldr	x8, [x8, #0x30]
100846b8c:     	mov	x0, x26
100846b90:     	blr	x8
100846b94:     	cbz	x25, 0x100847a88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a14>
100846b98:     	mov	w8, #0x4b               ; =75
100846b9c:     	str	w8, [x23, #0x28]
100846ba0:     	ldr	x0, [sp, #0x118]
100846ba4:     	mov	x1, x25
100846ba8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100846bac:     	str	x0, [sp, #0xf8]
100846bb0:     	ldr	x8, [x25]
100846bb4:     	subs	x8, x8, #0x1
100846bb8:     	str	x8, [x25]
100846bbc:     	b.ne	0x100846bd0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b5c>
100846bc0:     	ldr	x8, [x25, #0x8]
100846bc4:     	ldr	x8, [x8, #0x30]
100846bc8:     	mov	x0, x25
100846bcc:     	blr	x8
100846bd0:     	ldr	x8, [sp, #0xf8]
100846bd4:     	cbz	x8, 0x100847a88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a14>
100846bd8:     	ldr	x8, [sp, #0xe8]
100846bdc:     	cbz	x8, 0x100846c04 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b90>
100846be0:     	ldr	x9, [sp, #0xe8]
100846be4:     	ldr	x8, [x9]
100846be8:     	subs	x8, x8, #0x1
100846bec:     	str	x8, [x9]
100846bf0:     	b.ne	0x100846c04 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1b90>
100846bf4:     	ldr	x0, [sp, #0xe8]
100846bf8:     	ldr	x8, [x0, #0x8]
100846bfc:     	ldr	x8, [x8, #0x30]
100846c00:     	blr	x8
100846c04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846c08:     	add	x8, x8, #0xf78
100846c0c:     	ldr	x2, [x8, #0x160]
100846c10:     	ldr	x0, [sp, #0x118]
100846c14:     	ldr	x1, [sp, #0xc8]
100846c18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846c1c:     	cbz	x0, 0x100847b10 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a9c>
100846c20:     	mov	x21, x0
100846c24:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846c28:     	ldr	x2, [x8, #0x248]
100846c2c:     	ldr	x0, [sp, #0x118]
100846c30:     	ldr	x1, [sp, #0xf8]
100846c34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846c38:     	cbz	x0, 0x100847b30 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2abc>
100846c3c:     	mov	x26, x0
100846c40:     	mov	w8, #0x4c               ; =76
100846c44:     	str	w8, [x23, #0x28]
100846c48:     	ldr	x0, [sp, #0x118]
100846c4c:     	mov	x1, x26
100846c50:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100846c54:     	mov	x25, x0
100846c58:     	ldr	x8, [x26]
100846c5c:     	subs	x8, x8, #0x1
100846c60:     	str	x8, [x26]
100846c64:     	b.ne	0x100846c78 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1c04>
100846c68:     	ldr	x8, [x26, #0x8]
100846c6c:     	ldr	x8, [x8, #0x30]
100846c70:     	mov	x0, x26
100846c74:     	blr	x8
100846c78:     	cbz	x25, 0x100847b30 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2abc>
100846c7c:     	mov	w8, #0x4c               ; =76
100846c80:     	str	w8, [x23, #0x28]
100846c84:     	ldr	x0, [sp, #0x118]
100846c88:     	mov	x1, x21
100846c8c:     	mov	x2, x25
100846c90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100846c94:     	mov	x26, x0
100846c98:     	ldr	x8, [x21]
100846c9c:     	subs	x8, x8, #0x1
100846ca0:     	str	x8, [x21]
100846ca4:     	b.eq	0x100846cc0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1c4c>
100846ca8:     	ldr	x8, [x25]
100846cac:     	subs	x8, x8, #0x1
100846cb0:     	str	x8, [x25]
100846cb4:     	b.eq	0x100846ce0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1c6c>
100846cb8:     	cbnz	x26, 0x100846cf4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1c80>
100846cbc:     	b	0x100847b10 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a9c>
100846cc0:     	ldr	x8, [x21, #0x8]
100846cc4:     	ldr	x8, [x8, #0x30]
100846cc8:     	mov	x0, x21
100846ccc:     	blr	x8
100846cd0:     	ldr	x8, [x25]
100846cd4:     	subs	x8, x8, #0x1
100846cd8:     	str	x8, [x25]
100846cdc:     	b.ne	0x100846cb8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1c44>
100846ce0:     	ldr	x8, [x25, #0x8]
100846ce4:     	ldr	x8, [x8, #0x30]
100846ce8:     	mov	x0, x25
100846cec:     	blr	x8
100846cf0:     	cbz	x26, 0x100847b10 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a9c>
100846cf4:     	ldr	x8, [sp, #0xe0]
100846cf8:     	cbz	x8, 0x100846d20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1cac>
100846cfc:     	ldr	x9, [sp, #0xe0]
100846d00:     	ldr	x8, [x9]
100846d04:     	subs	x8, x8, #0x1
100846d08:     	str	x8, [x9]
100846d0c:     	b.ne	0x100846d20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1cac>
100846d10:     	ldr	x0, [sp, #0xe0]
100846d14:     	ldr	x8, [x0, #0x8]
100846d18:     	ldr	x8, [x8, #0x30]
100846d1c:     	blr	x8
100846d20:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846d24:     	add	x8, x8, #0xf78
100846d28:     	ldr	x2, [x8, #0x160]
100846d2c:     	ldr	x0, [sp, #0x118]
100846d30:     	mov	x1, x22
100846d34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846d38:     	cbz	x0, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846d3c:     	mov	x21, x0
100846d40:     	mov	w8, #0x4d               ; =77
100846d44:     	str	w8, [x23, #0x28]
100846d48:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846d4c:     	ldr	x2, [x8, #0x2f8]
100846d50:     	ldr	x0, [sp, #0x118]
100846d54:     	mov	x1, x21
100846d58:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100846d5c:     	mov	x19, x0
100846d60:     	ldr	x8, [x21]
100846d64:     	subs	x8, x8, #0x1
100846d68:     	str	x8, [x21]
100846d6c:     	b.ne	0x100846d80 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1d0c>
100846d70:     	ldr	x8, [x21, #0x8]
100846d74:     	ldr	x8, [x8, #0x30]
100846d78:     	mov	x0, x21
100846d7c:     	blr	x8
100846d80:     	cbz	x19, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846d84:     	mov	x0, x19
100846d88:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100846d8c:     	cmp	w0, #0x1
100846d90:     	b.eq	0x100846e70 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1dfc>
100846d94:     	cmn	w0, #0x1
100846d98:     	b.eq	0x100847de0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2d6c>
100846d9c:     	ldr	x8, [x19]
100846da0:     	subs	x8, x8, #0x1
100846da4:     	str	x8, [x19]
100846da8:     	b.ne	0x100846dbc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1d48>
100846dac:     	ldr	x8, [x19, #0x8]
100846db0:     	ldr	x8, [x8, #0x30]
100846db4:     	mov	x0, x19
100846db8:     	blr	x8
100846dbc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846dc0:     	add	x8, x8, #0xf78
100846dc4:     	ldr	x2, [x8, #0x160]
100846dc8:     	ldr	x0, [sp, #0x118]
100846dcc:     	ldr	x1, [sp, #0xb8]
100846dd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846dd4:     	cbz	x0, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846dd8:     	mov	x21, x0
100846ddc:     	mov	w8, #0x4d               ; =77
100846de0:     	str	w8, [x23, #0x28]
100846de4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846de8:     	ldr	x2, [x8, #0x2f8]
100846dec:     	ldr	x0, [sp, #0x118]
100846df0:     	mov	x1, x21
100846df4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100846df8:     	mov	x19, x0
100846dfc:     	ldr	x8, [x21]
100846e00:     	subs	x8, x8, #0x1
100846e04:     	str	x8, [x21]
100846e08:     	b.ne	0x100846e1c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1da8>
100846e0c:     	ldr	x8, [x21, #0x8]
100846e10:     	ldr	x8, [x8, #0x30]
100846e14:     	mov	x0, x21
100846e18:     	blr	x8
100846e1c:     	cbz	x19, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846e20:     	mov	x0, x19
100846e24:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100846e28:     	cmp	w0, #0x1
100846e2c:     	b.eq	0x100846e70 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1dfc>
100846e30:     	cmn	w0, #0x1
100846e34:     	b.eq	0x100847de0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2d6c>
100846e38:     	ldr	x8, [x19]
100846e3c:     	subs	x8, x8, #0x1
100846e40:     	str	x8, [x19]
100846e44:     	b.ne	0x100846e58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1de4>
100846e48:     	ldr	x8, [x19, #0x8]
100846e4c:     	ldr	x8, [x8, #0x30]
100846e50:     	mov	x0, x19
100846e54:     	blr	x8
100846e58:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846e5c:     	add	x8, x8, #0xf78
100846e60:     	ldr	x19, [x8, #0x48]
100846e64:     	ldr	x8, [x19]
100846e68:     	add	x8, x8, #0x1
100846e6c:     	str	x8, [x19]
100846e70:     	mov	x0, x19
100846e74:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100846e78:     	mov	x21, x0
100846e7c:     	ldr	x8, [x19]
100846e80:     	subs	x8, x8, #0x1
100846e84:     	str	x8, [x19]
100846e88:     	b.ne	0x100846e9c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1e28>
100846e8c:     	ldr	x8, [x19, #0x8]
100846e90:     	ldr	x8, [x8, #0x30]
100846e94:     	mov	x0, x19
100846e98:     	blr	x8
100846e9c:     	cbz	x21, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846ea0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846ea4:     	ldr	x2, [x8, #0x240]
100846ea8:     	ldr	x0, [sp, #0x118]
100846eac:     	mov	x1, x21
100846eb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846eb4:     	mov	x25, x0
100846eb8:     	ldr	x8, [x21]
100846ebc:     	subs	x8, x8, #0x1
100846ec0:     	str	x8, [x21]
100846ec4:     	b.ne	0x100846ed8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1e64>
100846ec8:     	ldr	x8, [x21, #0x8]
100846ecc:     	ldr	x8, [x8, #0x30]
100846ed0:     	mov	x0, x21
100846ed4:     	blr	x8
100846ed8:     	cbz	x25, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846edc:     	mov	w8, #0x4d               ; =77
100846ee0:     	str	w8, [x23, #0x28]
100846ee4:     	ldr	x0, [sp, #0x118]
100846ee8:     	mov	x1, x25
100846eec:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100846ef0:     	mov	x19, x0
100846ef4:     	ldr	x8, [x25]
100846ef8:     	subs	x8, x8, #0x1
100846efc:     	str	x8, [x25]
100846f00:     	b.ne	0x100846f14 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1ea0>
100846f04:     	ldr	x8, [x25, #0x8]
100846f08:     	ldr	x8, [x8, #0x30]
100846f0c:     	mov	x0, x25
100846f10:     	blr	x8
100846f14:     	cbz	x19, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846f18:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846f1c:     	ldr	x2, [x8, #0x300]
100846f20:     	ldr	x0, [sp, #0x118]
100846f24:     	mov	x1, x19
100846f28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846f2c:     	mov	x21, x0
100846f30:     	ldr	x8, [x19]
100846f34:     	subs	x8, x8, #0x1
100846f38:     	str	x8, [x19]
100846f3c:     	b.ne	0x100846f50 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1edc>
100846f40:     	ldr	x8, [x19, #0x8]
100846f44:     	ldr	x8, [x8, #0x30]
100846f48:     	mov	x0, x19
100846f4c:     	blr	x8
100846f50:     	cbz	x21, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846f54:     	mov	w8, #0x4d               ; =77
100846f58:     	str	w8, [x23, #0x28]
100846f5c:     	ldr	x0, [sp, #0x118]
100846f60:     	mov	x1, x21
100846f64:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100846f68:     	str	x0, [sp, #0xa8]
100846f6c:     	ldr	x8, [x21]
100846f70:     	subs	x8, x8, #0x1
100846f74:     	str	x8, [x21]
100846f78:     	b.ne	0x100846f8c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1f18>
100846f7c:     	ldr	x8, [x21, #0x8]
100846f80:     	ldr	x8, [x8, #0x30]
100846f84:     	mov	x0, x21
100846f88:     	blr	x8
100846f8c:     	ldr	x8, [sp, #0xa8]
100846f90:     	cbz	x8, 0x100847a58 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29e4>
100846f94:     	ldr	x8, [sp, #0x140]
100846f98:     	cbz	x8, 0x100846fc0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1f4c>
100846f9c:     	ldr	x9, [sp, #0x140]
100846fa0:     	ldr	x8, [x9]
100846fa4:     	subs	x8, x8, #0x1
100846fa8:     	str	x8, [x9]
100846fac:     	b.ne	0x100846fc0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1f4c>
100846fb0:     	ldr	x0, [sp, #0x140]
100846fb4:     	ldr	x8, [x0, #0x8]
100846fb8:     	ldr	x8, [x8, #0x30]
100846fbc:     	blr	x8
100846fc0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100846fc4:     	add	x8, x8, #0xf78
100846fc8:     	ldr	x2, [x8, #0x160]
100846fcc:     	ldr	x0, [sp, #0x118]
100846fd0:     	mov	x1, x22
100846fd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100846fd8:     	cbz	x0, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
100846fdc:     	mov	x20, x0
100846fe0:     	mov	w8, #0x4e               ; =78
100846fe4:     	str	w8, [x23, #0x28]
100846fe8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100846fec:     	ldr	x2, [x8, #0x308]
100846ff0:     	ldr	x0, [sp, #0x118]
100846ff4:     	mov	x1, x20
100846ff8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100846ffc:     	mov	x19, x0
100847000:     	ldr	x8, [x20]
100847004:     	subs	x8, x8, #0x1
100847008:     	str	x8, [x20]
10084700c:     	b.ne	0x100847020 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1fac>
100847010:     	ldr	x8, [x20, #0x8]
100847014:     	ldr	x8, [x8, #0x30]
100847018:     	mov	x0, x20
10084701c:     	blr	x8
100847020:     	cbz	x19, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
100847024:     	mov	x0, x19
100847028:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084702c:     	cmp	w0, #0x1
100847030:     	b.eq	0x100847110 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x209c>
100847034:     	cmn	w0, #0x1
100847038:     	b.eq	0x100847eb4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e40>
10084703c:     	ldr	x8, [x19]
100847040:     	subs	x8, x8, #0x1
100847044:     	str	x8, [x19]
100847048:     	b.ne	0x10084705c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1fe8>
10084704c:     	ldr	x8, [x19, #0x8]
100847050:     	ldr	x8, [x8, #0x30]
100847054:     	mov	x0, x19
100847058:     	blr	x8
10084705c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100847060:     	add	x8, x8, #0xf78
100847064:     	ldr	x2, [x8, #0x160]
100847068:     	ldr	x0, [sp, #0x118]
10084706c:     	ldr	x1, [sp, #0xb8]
100847070:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100847074:     	cbz	x0, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
100847078:     	mov	x20, x0
10084707c:     	mov	w8, #0x4e               ; =78
100847080:     	str	w8, [x23, #0x28]
100847084:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847088:     	ldr	x2, [x8, #0x308]
10084708c:     	ldr	x0, [sp, #0x118]
100847090:     	mov	x1, x20
100847094:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100847098:     	mov	x19, x0
10084709c:     	ldr	x8, [x20]
1008470a0:     	subs	x8, x8, #0x1
1008470a4:     	str	x8, [x20]
1008470a8:     	b.ne	0x1008470bc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2048>
1008470ac:     	ldr	x8, [x20, #0x8]
1008470b0:     	ldr	x8, [x8, #0x30]
1008470b4:     	mov	x0, x20
1008470b8:     	blr	x8
1008470bc:     	cbz	x19, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
1008470c0:     	mov	x0, x19
1008470c4:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008470c8:     	cmp	w0, #0x1
1008470cc:     	b.eq	0x100847110 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x209c>
1008470d0:     	cmn	w0, #0x1
1008470d4:     	b.eq	0x100847eb4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e40>
1008470d8:     	ldr	x8, [x19]
1008470dc:     	subs	x8, x8, #0x1
1008470e0:     	str	x8, [x19]
1008470e4:     	b.ne	0x1008470f8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2084>
1008470e8:     	ldr	x8, [x19, #0x8]
1008470ec:     	ldr	x8, [x8, #0x30]
1008470f0:     	mov	x0, x19
1008470f4:     	blr	x8
1008470f8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008470fc:     	add	x8, x8, #0xf78
100847100:     	ldr	x19, [x8, #0x48]
100847104:     	ldr	x8, [x19]
100847108:     	add	x8, x8, #0x1
10084710c:     	str	x8, [x19]
100847110:     	mov	x0, x19
100847114:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100847118:     	mov	x20, x0
10084711c:     	ldr	x8, [x19]
100847120:     	subs	x8, x8, #0x1
100847124:     	str	x8, [x19]
100847128:     	b.ne	0x10084713c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x20c8>
10084712c:     	ldr	x8, [x19, #0x8]
100847130:     	ldr	x8, [x8, #0x30]
100847134:     	mov	x0, x19
100847138:     	blr	x8
10084713c:     	cbz	x20, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
100847140:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847144:     	ldr	x2, [x8, #0x240]
100847148:     	ldr	x0, [sp, #0x118]
10084714c:     	mov	x1, x20
100847150:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100847154:     	mov	x19, x0
100847158:     	ldr	x8, [x20]
10084715c:     	subs	x8, x8, #0x1
100847160:     	str	x8, [x20]
100847164:     	b.ne	0x100847178 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2104>
100847168:     	ldr	x8, [x20, #0x8]
10084716c:     	ldr	x8, [x8, #0x30]
100847170:     	mov	x0, x20
100847174:     	blr	x8
100847178:     	cbz	x19, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
10084717c:     	mov	w8, #0x4e               ; =78
100847180:     	str	w8, [x23, #0x28]
100847184:     	ldr	x0, [sp, #0x118]
100847188:     	mov	x1, x19
10084718c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100847190:     	str	x0, [sp, #0xb0]
100847194:     	ldr	x8, [x19]
100847198:     	subs	x8, x8, #0x1
10084719c:     	str	x8, [x19]
1008471a0:     	b.ne	0x1008471b4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2140>
1008471a4:     	ldr	x8, [x19, #0x8]
1008471a8:     	ldr	x8, [x8, #0x30]
1008471ac:     	mov	x0, x19
1008471b0:     	blr	x8
1008471b4:     	ldr	x8, [sp, #0xb0]
1008471b8:     	cbz	x8, 0x100847ae0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a6c>
1008471bc:     	ldr	x8, [sp, #0x138]
1008471c0:     	cbz	x8, 0x1008471e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2174>
1008471c4:     	ldr	x9, [sp, #0x138]
1008471c8:     	ldr	x8, [x9]
1008471cc:     	subs	x8, x8, #0x1
1008471d0:     	str	x8, [x9]
1008471d4:     	b.ne	0x1008471e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2174>
1008471d8:     	ldr	x0, [sp, #0x138]
1008471dc:     	ldr	x8, [x0, #0x8]
1008471e0:     	ldr	x8, [x8, #0x30]
1008471e4:     	blr	x8
1008471e8:     	mov	x0, x26
1008471ec:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008471f0:     	cbz	w0, 0x100847238 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21c4>
1008471f4:     	cmn	w0, #0x1
1008471f8:     	b.eq	0x100847e68 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2df4>
1008471fc:     	ldr	x8, [sp, #0x100]
100847200:     	cbz	x8, 0x100847ef4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e80>
100847204:     	mov	w8, #0x4f               ; =79
100847208:     	str	w8, [x23, #0x28]
10084720c:     	ldr	x8, [sp, #0xb0]
100847210:     	stp	x26, x8, [x29, #-0x80]
100847214:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847218:     	ldr	x2, [x8, #0x318]
10084721c:     	sub	x3, x29, #0x80
100847220:     	ldr	x0, [sp, #0x118]
100847224:     	ldr	x1, [sp, #0x100]
100847228:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10084722c:     	mov	x28, x0
100847230:     	cbnz	x0, 0x100847254 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x21e0>
100847234:     	b	0x100847e68 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2df4>
100847238:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084723c:     	add	x8, x8, #0xf78
100847240:     	ldr	x9, [x8, #0x48]
100847244:     	ldr	x8, [x9]
100847248:     	add	x8, x8, #0x1
10084724c:     	mov	x28, x9
100847250:     	str	x8, [x9]
100847254:     	ldr	x8, [sp, #0x148]
100847258:     	cbz	x8, 0x100847280 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x220c>
10084725c:     	ldr	x9, [sp, #0x148]
100847260:     	ldr	x8, [x9]
100847264:     	subs	x8, x8, #0x1
100847268:     	str	x8, [x9]
10084726c:     	b.ne	0x100847280 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x220c>
100847270:     	ldr	x0, [sp, #0x148]
100847274:     	ldr	x8, [x0, #0x8]
100847278:     	ldr	x8, [x8, #0x30]
10084727c:     	blr	x8
100847280:     	ldr	x19, [sp, #0xf8]
100847284:     	mov	x0, x19
100847288:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084728c:     	ldp	x8, x9, [sp, #0xa8]
100847290:     	str	x9, [sp, #0x138]
100847294:     	stp	x8, x28, [sp, #0x140]
100847298:     	stp	x26, x19, [sp, #0xe0]
10084729c:     	ldr	x8, [sp, #0xb8]
1008472a0:     	str	x8, [sp, #0xf0]
1008472a4:     	cbz	w0, 0x10084687c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1808>
1008472a8:     	cmn	w0, #0x1
1008472ac:     	b.eq	0x100847e88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e14>
1008472b0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008472b4:     	ldr	x1, [x8, #0x338]
1008472b8:     	mov	x0, x26
1008472bc:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
1008472c0:     	ldp	x8, x9, [sp, #0xa8]
1008472c4:     	str	x9, [sp, #0x138]
1008472c8:     	stp	x8, x28, [sp, #0x140]
1008472cc:     	ldr	x8, [sp, #0xf8]
1008472d0:     	stp	x26, x8, [sp, #0xe0]
1008472d4:     	ldr	x8, [sp, #0xb8]
1008472d8:     	str	x8, [sp, #0xf0]
1008472dc:     	cmp	w0, #0x1
1008472e0:     	b.eq	0x10084687c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1808>
1008472e4:     	cmn	w0, #0x1
1008472e8:     	b.eq	0x100847e88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e14>
1008472ec:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008472f0:     	ldr	x1, [x8, #0x320]
1008472f4:     	ldr	x27, [sp, #0xa8]
1008472f8:     	mov	x0, x27
1008472fc:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100847300:     	stp	x27, x28, [sp, #0x140]
100847304:     	ldr	x8, [sp, #0xb0]
100847308:     	str	x8, [sp, #0x138]
10084730c:     	ldr	x8, [sp, #0xf8]
100847310:     	stp	x26, x8, [sp, #0xe0]
100847314:     	ldr	x8, [sp, #0xb8]
100847318:     	str	x8, [sp, #0xf0]
10084731c:     	cmp	w0, #0x1
100847320:     	b.eq	0x10084687c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1808>
100847324:     	cmn	w0, #0x1
100847328:     	b.eq	0x100847e88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e14>
10084732c:     	mov	x0, x28
100847330:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100847334:     	ldp	x8, x9, [sp, #0xa8]
100847338:     	str	x9, [sp, #0x138]
10084733c:     	stp	x8, x28, [sp, #0x140]
100847340:     	ldr	x8, [sp, #0xf8]
100847344:     	stp	x26, x8, [sp, #0xe0]
100847348:     	ldr	x8, [sp, #0xb8]
10084734c:     	str	x8, [sp, #0xf0]
100847350:     	cbz	w0, 0x10084687c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1808>
100847354:     	cmn	w0, #0x1
100847358:     	b.eq	0x100847e88 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e14>
10084735c:     	ldr	x8, [sp, #0x100]
100847360:     	cbz	x8, 0x100847f54 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ee0>
100847364:     	mov	w8, #0x52               ; =82
100847368:     	str	w8, [x23, #0x28]
10084736c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847370:     	ldr	x2, [x8, #0x340]
100847374:     	ldr	x0, [sp, #0x118]
100847378:     	ldr	x1, [sp, #0x100]
10084737c:     	mov	x3, x22
100847380:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100847384:     	cbz	x0, 0x100847fbc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f48>
100847388:     	mov	x19, x0
10084738c:     	ldr	x8, [sp, #0x130]
100847390:     	cbz	x8, 0x1008473b8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2344>
100847394:     	ldr	x9, [sp, #0x130]
100847398:     	ldr	x8, [x9]
10084739c:     	subs	x8, x8, #0x1
1008473a0:     	str	x8, [x9]
1008473a4:     	b.ne	0x1008473b8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2344>
1008473a8:     	ldr	x0, [sp, #0x130]
1008473ac:     	ldr	x8, [x0, #0x8]
1008473b0:     	ldr	x8, [x8, #0x30]
1008473b4:     	blr	x8
1008473b8:     	mov	x0, x19
1008473bc:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
1008473c0:     	cbz	w0, 0x100846860 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x17ec>
1008473c4:     	cmn	w0, #0x1
1008473c8:     	b.eq	0x100847fe0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f6c>
1008473cc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008473d0:     	ldr	x2, [x8, #0x248]
1008473d4:     	ldr	x0, [sp, #0x118]
1008473d8:     	ldr	x1, [sp, #0xf8]
1008473dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008473e0:     	cbz	x0, 0x1008480cc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3058>
1008473e4:     	mov	x20, x0
1008473e8:     	mov	w8, #0x55               ; =85
1008473ec:     	str	w8, [x23, #0x28]
1008473f0:     	ldr	x0, [sp, #0x118]
1008473f4:     	mov	x1, x20
1008473f8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008473fc:     	mov	x21, x0
100847400:     	ldr	x8, [x20]
100847404:     	subs	x8, x8, #0x1
100847408:     	str	x8, [x20]
10084740c:     	b.ne	0x100847420 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x23ac>
100847410:     	ldr	x8, [x20, #0x8]
100847414:     	ldr	x8, [x8, #0x30]
100847418:     	mov	x0, x20
10084741c:     	blr	x8
100847420:     	cbz	x21, 0x1008480cc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3058>
100847424:     	ldr	x0, [sp, #0x118]
100847428:     	mov	w1, #0x3                ; =3
10084742c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100847430:     	str	x21, [x0, #0x18]
100847434:     	ldr	x8, [x26]
100847438:     	add	x8, x8, #0x1
10084743c:     	str	x8, [x26]
100847440:     	str	x26, [x0, #0x20]
100847444:     	ldr	x8, [x28]
100847448:     	add	x8, x8, #0x1
10084744c:     	str	x8, [x28]
100847450:     	mov	x27, x0
100847454:     	str	x28, [x0, #0x28]
100847458:     	ldr	x8, [sp, #0xd0]
10084745c:     	cbz	x8, 0x100847484 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2410>
100847460:     	ldr	x9, [sp, #0xd0]
100847464:     	ldr	x8, [x9]
100847468:     	subs	x8, x8, #0x1
10084746c:     	str	x8, [x9]
100847470:     	b.ne	0x100847484 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2410>
100847474:     	ldr	x0, [sp, #0xd0]
100847478:     	ldr	x8, [x0, #0x8]
10084747c:     	ldr	x8, [x8, #0x30]
100847480:     	blr	x8
100847484:     	cbz	x24, 0x10084818c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3118>
100847488:     	ldr	x20, [sp, #0x118]
10084748c:     	mov	x0, x20
100847490:     	mov	x1, #0x0                ; =0
100847494:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100847498:     	mov	x21, x0
10084749c:     	mov	x0, x20
1008474a0:     	mov	x1, x24
1008474a4:     	mov	x2, x27
1008474a8:     	mov	x3, x21
1008474ac:     	bl	0x102408d20 <_DICT_SETDEFAULT3>
1008474b0:     	str	x0, [sp, #0xa0]
1008474b4:     	ldr	x8, [x21]
1008474b8:     	subs	x8, x8, #0x1
1008474bc:     	str	x8, [x21]
1008474c0:     	b.ne	0x1008474d4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2460>
1008474c4:     	ldr	x8, [x21, #0x8]
1008474c8:     	ldr	x8, [x8, #0x30]
1008474cc:     	mov	x0, x21
1008474d0:     	blr	x8
1008474d4:     	ldr	x8, [sp, #0xa0]
1008474d8:     	cbz	x8, 0x1008481ec <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3178>
1008474dc:     	ldr	x8, [sp, #0x108]
1008474e0:     	cbz	x8, 0x100847508 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2494>
1008474e4:     	ldr	x9, [sp, #0x108]
1008474e8:     	ldr	x8, [x9]
1008474ec:     	subs	x8, x8, #0x1
1008474f0:     	str	x8, [x9]
1008474f4:     	b.ne	0x100847508 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2494>
1008474f8:     	ldr	x0, [sp, #0x108]
1008474fc:     	ldr	x8, [x0, #0x8]
100847500:     	ldr	x8, [x8, #0x30]
100847504:     	blr	x8
100847508:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084750c:     	add	x8, x8, #0xf78
100847510:     	ldr	x2, [x8, #0x160]
100847514:     	ldr	x0, [sp, #0x118]
100847518:     	mov	x1, x19
10084751c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100847520:     	cbz	x0, 0x100848084 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3010>
100847524:     	mov	x21, x0
100847528:     	mov	w8, #0x57               ; =87
10084752c:     	str	w8, [x23, #0x28]
100847530:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847534:     	ldr	x2, [x8, #0x350]
100847538:     	ldr	x0, [sp, #0x118]
10084753c:     	mov	x1, x21
100847540:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100847544:     	mov	x20, x0
100847548:     	ldr	x8, [x21]
10084754c:     	subs	x8, x8, #0x1
100847550:     	str	x8, [x21]
100847554:     	b.ne	0x100847568 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x24f4>
100847558:     	ldr	x8, [x21, #0x8]
10084755c:     	ldr	x8, [x8, #0x30]
100847560:     	mov	x0, x21
100847564:     	blr	x8
100847568:     	cbz	x20, 0x100848084 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3010>
10084756c:     	mov	x0, x20
100847570:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100847574:     	cmp	w0, #0x1
100847578:     	b.eq	0x1008475b4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2540>
10084757c:     	cmn	w0, #0x1
100847580:     	b.eq	0x100848028 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2fb4>
100847584:     	ldr	x8, [x20]
100847588:     	subs	x8, x8, #0x1
10084758c:     	str	x8, [x20]
100847590:     	b.ne	0x1008475a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2530>
100847594:     	ldr	x8, [x20, #0x8]
100847598:     	ldr	x8, [x8, #0x30]
10084759c:     	mov	x0, x20
1008475a0:     	blr	x8
1008475a4:     	ldr	x0, [sp, #0x118]
1008475a8:     	mov	x1, #0x0                ; =0
1008475ac:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1008475b0:     	mov	x20, x0
1008475b4:     	mov	x0, x20
1008475b8:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
1008475bc:     	str	x0, [sp, #0x148]
1008475c0:     	ldr	x8, [x20]
1008475c4:     	subs	x8, x8, #0x1
1008475c8:     	str	x8, [x20]
1008475cc:     	b.ne	0x1008475e0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x256c>
1008475d0:     	ldr	x8, [x20, #0x8]
1008475d4:     	ldr	x8, [x8, #0x30]
1008475d8:     	mov	x0, x20
1008475dc:     	blr	x8
1008475e0:     	ldr	x8, [sp, #0x148]
1008475e4:     	cbz	x8, 0x100848084 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3010>
1008475e8:     	mov	x20, #0x0               ; =0
1008475ec:     	ldr	x21, [sp, #0x98]
1008475f0:     	b	0x10084760c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2598>
1008475f4:     	cmn	w0, #0x1
1008475f8:     	b.eq	0x1008480b8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3044>
1008475fc:     	ldr	x0, [sp, #0x118]
100847600:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
100847604:     	str	x20, [sp, #0x110]
100847608:     	tbz	w0, #0x0, 0x100848070 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ffc>
10084760c:     	str	x21, [sp, #0x98]
100847610:     	mov	x21, x20
100847614:     	ldr	x8, [sp, #0x148]
100847618:     	ldr	x8, [x8, #0x8]
10084761c:     	ldr	x8, [x8, #0xe0]
100847620:     	cbz	x8, 0x100847818 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x27a4>
100847624:     	ldr	x0, [sp, #0x148]
100847628:     	blr	x8
10084762c:     	cbz	x0, 0x100847828 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x27b4>
100847630:     	mov	x20, x0
100847634:     	cbz	x21, 0x100847658 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x25e4>
100847638:     	ldr	x8, [x21]
10084763c:     	subs	x8, x8, #0x1
100847640:     	str	x8, [x21]
100847644:     	b.ne	0x100847658 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x25e4>
100847648:     	ldr	x8, [x21, #0x8]
10084764c:     	ldr	x8, [x8, #0x30]
100847650:     	mov	x0, x21
100847654:     	blr	x8
100847658:     	ldr	x8, [x20]
10084765c:     	add	x8, x8, #0x1
100847660:     	str	x8, [x20]
100847664:     	ldr	x8, [sp, #0x110]
100847668:     	cbz	x8, 0x100847690 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x261c>
10084766c:     	ldr	x9, [sp, #0x110]
100847670:     	ldr	x8, [x9]
100847674:     	subs	x8, x8, #0x1
100847678:     	str	x8, [x9]
10084767c:     	b.ne	0x100847690 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x261c>
100847680:     	ldr	x0, [sp, #0x110]
100847684:     	ldr	x8, [x0, #0x8]
100847688:     	ldr	x8, [x8, #0x30]
10084768c:     	blr	x8
100847690:     	mov	x0, x20
100847694:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100847698:     	mov	x8, x0
10084769c:     	mov	x0, x20
1008476a0:     	cmp	w8, #0x1
1008476a4:     	b.eq	0x1008476bc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2648>
1008476a8:     	cmn	w8, #0x1
1008476ac:     	b.eq	0x100848010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f9c>
1008476b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008476b4:     	add	x8, x8, #0xf78
1008476b8:     	ldr	x0, [x8, #0x48]
1008476bc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1008476c0:     	cbz	x0, 0x100848010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f9c>
1008476c4:     	mov	x21, x0
1008476c8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008476cc:     	ldr	x2, [x8, #0x240]
1008476d0:     	ldr	x0, [sp, #0x118]
1008476d4:     	mov	x1, x21
1008476d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008476dc:     	mov	x25, x0
1008476e0:     	ldr	x8, [x21]
1008476e4:     	subs	x8, x8, #0x1
1008476e8:     	str	x8, [x21]
1008476ec:     	b.ne	0x100847700 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x268c>
1008476f0:     	ldr	x8, [x21, #0x8]
1008476f4:     	ldr	x8, [x8, #0x30]
1008476f8:     	mov	x0, x21
1008476fc:     	blr	x8
100847700:     	cbz	x25, 0x100848010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f9c>
100847704:     	mov	w8, #0x58               ; =88
100847708:     	str	w8, [x23, #0x28]
10084770c:     	ldr	x0, [sp, #0x118]
100847710:     	mov	x1, x25
100847714:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100847718:     	mov	x21, x0
10084771c:     	ldr	x8, [x25]
100847720:     	subs	x8, x8, #0x1
100847724:     	str	x8, [x25]
100847728:     	b.ne	0x10084773c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x26c8>
10084772c:     	ldr	x8, [x25, #0x8]
100847730:     	ldr	x8, [x8, #0x30]
100847734:     	mov	x0, x25
100847738:     	blr	x8
10084773c:     	cbz	x21, 0x100848010 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f9c>
100847740:     	ldr	x8, [sp, #0x98]
100847744:     	cbz	x8, 0x10084776c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x26f8>
100847748:     	ldr	x9, [sp, #0x98]
10084774c:     	ldr	x8, [x9]
100847750:     	subs	x8, x8, #0x1
100847754:     	str	x8, [x9]
100847758:     	b.ne	0x10084776c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x26f8>
10084775c:     	ldr	x0, [sp, #0x98]
100847760:     	ldr	x8, [x0, #0x8]
100847764:     	ldr	x8, [x8, #0x30]
100847768:     	blr	x8
10084776c:     	mov	x0, x21
100847770:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
100847774:     	cbz	w0, 0x1008475fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2588>
100847778:     	cmn	w0, #0x1
10084777c:     	b.eq	0x1008480b8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3044>
100847780:     	ldr	x0, [sp, #0xa0]
100847784:     	mov	x1, x21
100847788:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10084778c:     	cbnz	w0, 0x1008475f4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2580>
100847790:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847794:     	ldr	x2, [x8, #0x330]
100847798:     	ldr	x0, [sp, #0x118]
10084779c:     	ldr	x1, [sp, #0xa0]
1008477a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008477a4:     	cbz	x0, 0x1008480f0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x307c>
1008477a8:     	mov	x25, x0
1008477ac:     	mov	w8, #0x5a               ; =90
1008477b0:     	str	w8, [x23, #0x28]
1008477b4:     	ldr	x0, [sp, #0x118]
1008477b8:     	mov	x1, x25
1008477bc:     	mov	x2, x21
1008477c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008477c4:     	str	x0, [sp, #0x140]
1008477c8:     	ldr	x8, [x25]
1008477cc:     	subs	x8, x8, #0x1
1008477d0:     	str	x8, [x25]
1008477d4:     	b.ne	0x1008477e8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2774>
1008477d8:     	ldr	x8, [x25, #0x8]
1008477dc:     	ldr	x8, [x8, #0x30]
1008477e0:     	mov	x0, x25
1008477e4:     	blr	x8
1008477e8:     	ldr	x8, [sp, #0x140]
1008477ec:     	cbz	x8, 0x1008480f0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x307c>
1008477f0:     	ldr	x9, [sp, #0x140]
1008477f4:     	ldr	x8, [x9]
1008477f8:     	subs	x8, x8, #0x1
1008477fc:     	str	x8, [x9]
100847800:     	b.ne	0x1008475fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2588>
100847804:     	ldr	x0, [sp, #0x140]
100847808:     	ldr	x8, [x0, #0x8]
10084780c:     	ldr	x8, [x8, #0x30]
100847810:     	blr	x8
100847814:     	b	0x1008475fc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2588>
100847818:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084781c:     	add	x0, x0, #0x9c7
100847820:     	ldr	x1, [sp, #0x148]
100847824:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100847828:     	ldr	x0, [sp, #0x118]
10084782c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100847830:     	tbz	w0, #0x0, 0x100848218 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x31a4>
100847834:     	cbz	x21, 0x100847858 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x27e4>
100847838:     	ldr	x8, [x21]
10084783c:     	subs	x8, x8, #0x1
100847840:     	str	x8, [x21]
100847844:     	b.ne	0x100847858 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x27e4>
100847848:     	ldr	x8, [x21, #0x8]
10084784c:     	ldr	x8, [x8, #0x30]
100847850:     	mov	x0, x21
100847854:     	blr	x8
100847858:     	ldr	x9, [sp, #0x148]
10084785c:     	ldr	x8, [x9]
100847860:     	subs	x8, x8, #0x1
100847864:     	str	x8, [x9]
100847868:     	b.ne	0x10084787c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2808>
10084786c:     	ldr	x0, [sp, #0x148]
100847870:     	ldr	x8, [x0, #0x8]
100847874:     	ldr	x8, [x8, #0x30]
100847878:     	blr	x8
10084787c:     	ldr	x0, [sp, #0x118]
100847880:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
100847884:     	cbnz	w0, 0x100846854 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x17e0>
100847888:     	ldr	x9, [sp, #0x118]
10084788c:     	ldr	q0, [x9, #0x60]
100847890:     	stur	q0, [x29, #-0xa0]
100847894:     	ldr	x8, [x9, #0x70]
100847898:     	stur	x8, [x29, #-0x90]
10084789c:     	stp	xzr, xzr, [x9, #0x68]
1008478a0:     	stur	xzr, [x9, #0x60]
1008478a4:     	mov	w8, #0x47               ; =71
1008478a8:     	str	w8, [sp, #0x94]
1008478ac:     	b	0x100847c6c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2bf8>
1008478b0:     	mov	x10, #0x0               ; =0
1008478b4:     	mov	x11, #0x0               ; =0
1008478b8:     	mov	x12, #0x0               ; =0
1008478bc:     	mov	x2, #0x0                ; =0
1008478c0:     	mov	x13, #0x0               ; =0
1008478c4:     	mov	x14, #0x0               ; =0
1008478c8:     	mov	x15, #0x0               ; =0
1008478cc:     	mov	x16, #0x0               ; =0
1008478d0:     	mov	x27, #0x0               ; =0
1008478d4:     	mov	x17, #0x0               ; =0
1008478d8:     	mov	x22, #0x0               ; =0
1008478dc:     	mov	x0, #0x0                ; =0
1008478e0:     	ldr	x9, [sp, #0x118]
1008478e4:     	ldr	q0, [x9, #0x60]
1008478e8:     	stur	q0, [x29, #-0xa0]
1008478ec:     	ldr	x8, [x9, #0x70]
1008478f0:     	stur	x8, [x29, #-0x90]
1008478f4:     	stp	xzr, xzr, [x9, #0x68]
1008478f8:     	stur	xzr, [x9, #0x60]
1008478fc:     	b	0x10084670c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x1698>
100847900:     	ldr	x9, [sp, #0x118]
100847904:     	ldr	q0, [x9, #0x60]
100847908:     	stur	q0, [x29, #-0xa0]
10084790c:     	ldr	x8, [x9, #0x70]
100847910:     	stur	x8, [x29, #-0x90]
100847914:     	stur	xzr, [x9, #0x70]
100847918:     	mov	w8, #0x48               ; =72
10084791c:     	str	w8, [sp, #0x94]
100847920:     	ldp	x10, x8, [sp, #0x138]
100847924:     	stp	x8, x10, [sp, #0xa8]
100847928:     	stp	xzr, xzr, [x9, #0x60]
10084792c:     	ldp	x26, x8, [sp, #0xe0]
100847930:     	str	x8, [sp, #0xf8]
100847934:     	ldr	x8, [sp, #0xf0]
100847938:     	str	x8, [sp, #0xb8]
10084793c:     	ldur	q0, [x29, #-0xa0]
100847940:     	stur	q0, [x29, #-0xc0]
100847944:     	ldur	x8, [x29, #-0x90]
100847948:     	stur	x8, [x29, #-0xb0]
10084794c:     	stp	xzr, xzr, [x29, #-0x98]
100847950:     	ldp	x20, x9, [sp, #0xb0]
100847954:     	stur	xzr, [x29, #-0xa0]
100847958:     	ldr	x8, [sp, #0xf8]
10084795c:     	stp	x8, x9, [sp, #0xe8]
100847960:     	ldr	x21, [sp, #0xa8]
100847964:     	ldr	x8, [x22]
100847968:     	subs	x8, x8, #0x1
10084796c:     	str	x8, [x22]
100847970:     	b.eq	0x100847cb8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2c44>
100847974:     	mov	x25, x22
100847978:     	b	0x100847cf4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2c80>
10084797c:     	add	x0, x22, #0x60
100847980:     	sub	x1, x29, #0xa0
100847984:     	sub	x3, x29, #0x80
100847988:     	mov	x2, x22
10084798c:     	bl	0x1024a1650 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions.cold.2>
100847990:     	b	0x1008479a8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2934>
100847994:     	add	x0, x22, #0x60
100847998:     	sub	x1, x29, #0xa0
10084799c:     	sub	x3, x29, #0x80
1008479a0:     	mov	x2, x22
1008479a4:     	bl	0x1024a15e4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions.cold.1>
1008479a8:     	ldur	x26, [x29, #-0x80]
1008479ac:     	ldur	q0, [x29, #-0xa0]
1008479b0:     	stur	q0, [x29, #-0x80]
1008479b4:     	ldur	x8, [x29, #-0x90]
1008479b8:     	stur	x8, [x29, #-0x70]
1008479bc:     	stp	xzr, xzr, [x29, #-0x98]
1008479c0:     	stur	xzr, [x29, #-0xa0]
1008479c4:     	ldr	x8, [x27]
1008479c8:     	subs	x8, x8, #0x1
1008479cc:     	str	x8, [x27]
1008479d0:     	b.ne	0x1008479e4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2970>
1008479d4:     	ldr	x8, [x27, #0x8]
1008479d8:     	ldr	x8, [x8, #0x30]
1008479dc:     	mov	x0, x27
1008479e0:     	blr	x8
1008479e4:     	ldur	q0, [x29, #-0x80]
1008479e8:     	stur	q0, [x29, #-0xc0]
1008479ec:     	ldur	x8, [x29, #-0x70]
1008479f0:     	stur	x8, [x29, #-0xb0]
1008479f4:     	stp	xzr, xzr, [x29, #-0x98]
1008479f8:     	stur	xzr, [x29, #-0xa0]
1008479fc:     	cbz	x25, 0x100847a20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29ac>
100847a00:     	ldr	x8, [x25]
100847a04:     	subs	x8, x8, #0x1
100847a08:     	str	x8, [x25]
100847a0c:     	b.ne	0x100847a20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29ac>
100847a10:     	ldr	x8, [x25, #0x8]
100847a14:     	ldr	x8, [x8, #0x30]
100847a18:     	mov	x0, x25
100847a1c:     	blr	x8
100847a20:     	cbz	x26, 0x100847a44 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29d0>
100847a24:     	ldr	x8, [x26]
100847a28:     	subs	x8, x8, #0x1
100847a2c:     	str	x8, [x26]
100847a30:     	b.ne	0x100847a44 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x29d0>
100847a34:     	ldr	x8, [x26, #0x8]
100847a38:     	ldr	x8, [x8, #0x30]
100847a3c:     	mov	x0, x26
100847a40:     	blr	x8
100847a44:     	ldur	q0, [x29, #-0xc0]
100847a48:     	stur	q0, [x29, #-0xa0]
100847a4c:     	ldur	x8, [x29, #-0xb0]
100847a50:     	stur	x8, [x29, #-0x90]
100847a54:     	b	0x100846434 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x13c0>
100847a58:     	ldr	x9, [sp, #0x118]
100847a5c:     	ldr	q0, [x9, #0x60]
100847a60:     	stur	q0, [x29, #-0xa0]
100847a64:     	ldr	x8, [x9, #0x70]
100847a68:     	stur	x8, [x29, #-0x90]
100847a6c:     	stp	xzr, xzr, [x9, #0x68]
100847a70:     	stur	xzr, [x9, #0x60]
100847a74:     	mov	w8, #0x4d               ; =77
100847a78:     	str	w8, [sp, #0x94]
100847a7c:     	ldp	x9, x8, [sp, #0x138]
100847a80:     	stp	x8, x9, [sp, #0xa8]
100847a84:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847a88:     	ldr	x9, [sp, #0x118]
100847a8c:     	ldr	q0, [x9, #0x60]
100847a90:     	stur	q0, [x29, #-0xa0]
100847a94:     	ldr	x8, [x9, #0x70]
100847a98:     	stur	x8, [x29, #-0x90]
100847a9c:     	stp	xzr, xzr, [x9, #0x68]
100847aa0:     	mov	w8, #0x4b               ; =75
100847aa4:     	str	w8, [sp, #0x94]
100847aa8:     	stur	xzr, [x9, #0x60]
100847aac:     	ldp	x9, x8, [sp, #0x138]
100847ab0:     	stp	x8, x9, [sp, #0xa8]
100847ab4:     	ldp	x26, x8, [sp, #0xe0]
100847ab8:     	str	x8, [sp, #0xf8]
100847abc:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847ac0:     	ldr	x9, [sp, #0x118]
100847ac4:     	ldr	q0, [x9, #0x60]
100847ac8:     	stur	q0, [x29, #-0xa0]
100847acc:     	ldr	x8, [x9, #0x70]
100847ad0:     	stur	x8, [x29, #-0x90]
100847ad4:     	stur	xzr, [x9, #0x70]
100847ad8:     	mov	w8, #0x4a               ; =74
100847adc:     	b	0x10084791c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28a8>
100847ae0:     	ldr	x9, [sp, #0x118]
100847ae4:     	ldr	q0, [x9, #0x60]
100847ae8:     	stur	q0, [x29, #-0xa0]
100847aec:     	ldr	x8, [x9, #0x70]
100847af0:     	stur	x8, [x29, #-0x90]
100847af4:     	stp	xzr, xzr, [x9, #0x68]
100847af8:     	stur	xzr, [x9, #0x60]
100847afc:     	mov	w8, #0x4e               ; =78
100847b00:     	str	w8, [sp, #0x94]
100847b04:     	ldr	x8, [sp, #0x138]
100847b08:     	str	x8, [sp, #0xb0]
100847b0c:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847b10:     	ldr	x9, [sp, #0x118]
100847b14:     	ldr	q0, [x9, #0x60]
100847b18:     	stur	q0, [x29, #-0xa0]
100847b1c:     	ldr	x8, [x9, #0x70]
100847b20:     	stur	x8, [x29, #-0x90]
100847b24:     	stp	xzr, xzr, [x9, #0x68]
100847b28:     	stur	xzr, [x9, #0x60]
100847b2c:     	b	0x100847b6c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2af8>
100847b30:     	ldr	x9, [sp, #0x118]
100847b34:     	ldr	q0, [x9, #0x60]
100847b38:     	stur	q0, [x29, #-0xa0]
100847b3c:     	ldr	x8, [x9, #0x70]
100847b40:     	stur	x8, [x29, #-0x90]
100847b44:     	stp	xzr, xzr, [x9, #0x68]
100847b48:     	stur	xzr, [x9, #0x60]
100847b4c:     	ldr	x8, [x21]
100847b50:     	subs	x8, x8, #0x1
100847b54:     	str	x8, [x21]
100847b58:     	b.ne	0x100847b6c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2af8>
100847b5c:     	ldr	x8, [x21, #0x8]
100847b60:     	ldr	x8, [x8, #0x30]
100847b64:     	mov	x0, x21
100847b68:     	blr	x8
100847b6c:     	mov	w8, #0x4c               ; =76
100847b70:     	str	w8, [sp, #0x94]
100847b74:     	ldp	x9, x8, [sp, #0x138]
100847b78:     	stp	x8, x9, [sp, #0xa8]
100847b7c:     	ldr	x26, [sp, #0xe0]
100847b80:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847b84:     	mov	x1, x0
100847b88:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100847b8c:     	add	x0, x0, #0x9c7
100847b90:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100847b94:     	ldr	x0, [sp, #0x118]
100847b98:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100847b9c:     	tbz	w0, #0x0, 0x100847c20 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2bac>
100847ba0:     	ldr	x8, [sp, #0xf8]
100847ba4:     	cbz	x8, 0x100847bcc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b58>
100847ba8:     	ldr	x9, [sp, #0xf8]
100847bac:     	ldr	x8, [x9]
100847bb0:     	subs	x8, x8, #0x1
100847bb4:     	str	x8, [x9]
100847bb8:     	b.ne	0x100847bcc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b58>
100847bbc:     	ldr	x0, [sp, #0xf8]
100847bc0:     	ldr	x8, [x0, #0x8]
100847bc4:     	ldr	x8, [x8, #0x30]
100847bc8:     	blr	x8
100847bcc:     	ldr	x9, [sp, #0xc0]
100847bd0:     	ldr	x8, [x9]
100847bd4:     	subs	x8, x8, #0x1
100847bd8:     	str	x8, [x9]
100847bdc:     	b.ne	0x100847bf0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2b7c>
100847be0:     	ldr	x0, [sp, #0xc0]
100847be4:     	ldr	x8, [x0, #0x8]
100847be8:     	ldr	x8, [x8, #0x30]
100847bec:     	blr	x8
100847bf0:     	cbz	x24, 0x100847d60 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2cec>
100847bf4:     	mov	x19, x24
100847bf8:     	ldr	x8, [x24]
100847bfc:     	add	x8, x8, #0x1
100847c00:     	str	x8, [x24]
100847c04:     	mov	x23, x24
100847c08:     	ldp	x24, x27, [sp, #0x120]
100847c0c:     	ldp	x25, x28, [sp, #0xd0]
100847c10:     	ldr	x20, [sp, #0x100]
100847c14:     	ldr	x21, [sp, #0x98]
100847c18:     	ldp	x26, x22, [sp, #0x110]
100847c1c:     	b	0x100845f18 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0xea4>
100847c20:     	ldr	x9, [sp, #0x118]
100847c24:     	ldr	q0, [x9, #0x60]
100847c28:     	ldr	x8, [x9, #0x70]
100847c2c:     	stur	x8, [x29, #-0x90]
100847c30:     	mov	w8, #0x47               ; =71
100847c34:     	str	w8, [sp, #0x94]
100847c38:     	ldr	x22, [sp, #0xf8]
100847c3c:     	ldr	x10, [sp, #0x108]
100847c40:     	stur	q0, [x29, #-0xa0]
100847c44:     	stp	xzr, xzr, [x9, #0x68]
100847c48:     	ldr	x27, [sp, #0xd0]
100847c4c:     	ldp	x19, x11, [sp, #0x130]
100847c50:     	stur	xzr, [x9, #0x60]
100847c54:     	ldp	x8, x28, [sp, #0x140]
100847c58:     	stp	x10, x8, [sp, #0xa0]
100847c5c:     	ldp	x26, x8, [sp, #0xe0]
100847c60:     	str	x8, [sp, #0xf8]
100847c64:     	ldr	x8, [sp, #0xf0]
100847c68:     	stp	x11, x8, [sp, #0xb0]
100847c6c:     	ldur	q0, [x29, #-0xa0]
100847c70:     	stur	q0, [x29, #-0xc0]
100847c74:     	ldur	x8, [x29, #-0x90]
100847c78:     	stur	x8, [x29, #-0xb0]
100847c7c:     	stp	xzr, xzr, [x29, #-0x98]
100847c80:     	stur	xzr, [x29, #-0xa0]
100847c84:     	cbz	x22, 0x100847cd0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2c5c>
100847c88:     	ldp	x20, x9, [sp, #0xb0]
100847c8c:     	ldr	x8, [sp, #0xf8]
100847c90:     	stp	x8, x9, [sp, #0xe8]
100847c94:     	ldp	x8, x21, [sp, #0xa0]
100847c98:     	str	x28, [sp, #0x148]
100847c9c:     	str	x19, [sp, #0x130]
100847ca0:     	str	x27, [sp, #0xd0]
100847ca4:     	str	x8, [sp, #0x108]
100847ca8:     	ldr	x8, [x22]
100847cac:     	subs	x8, x8, #0x1
100847cb0:     	str	x8, [x22]
100847cb4:     	b.ne	0x100847974 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2900>
100847cb8:     	mov	x25, x22
100847cbc:     	ldr	x8, [x22, #0x8]
100847cc0:     	ldr	x8, [x8, #0x30]
100847cc4:     	mov	x0, x22
100847cc8:     	blr	x8
100847ccc:     	b	0x100847cf4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2c80>
100847cd0:     	mov	x25, #0x0               ; =0
100847cd4:     	ldp	x20, x9, [sp, #0xb0]
100847cd8:     	ldr	x8, [sp, #0xf8]
100847cdc:     	stp	x8, x9, [sp, #0xe8]
100847ce0:     	ldp	x8, x21, [sp, #0xa0]
100847ce4:     	str	x28, [sp, #0x148]
100847ce8:     	str	x19, [sp, #0x130]
100847cec:     	str	x27, [sp, #0xd0]
100847cf0:     	str	x8, [sp, #0x108]
100847cf4:     	ldr	x9, [sp, #0xc0]
100847cf8:     	ldr	x8, [x9]
100847cfc:     	subs	x8, x8, #0x1
100847d00:     	str	x8, [x9]
100847d04:     	b.ne	0x100847d18 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ca4>
100847d08:     	ldr	x0, [sp, #0xc0]
100847d0c:     	ldr	x8, [x0, #0x8]
100847d10:     	ldr	x8, [x8, #0x30]
100847d14:     	blr	x8
100847d18:     	ldur	q0, [x29, #-0xc0]
100847d1c:     	stur	q0, [x29, #-0xa0]
100847d20:     	ldur	x8, [x29, #-0xb0]
100847d24:     	stur	x8, [x29, #-0x90]
100847d28:     	ldp	x2, x28, [sp, #0xd0]
100847d2c:     	ldr	x9, [sp, #0xc8]
100847d30:     	mov	x19, x24
100847d34:     	ldr	x10, [sp, #0x98]
100847d38:     	ldp	x12, x11, [sp, #0x108]
100847d3c:     	ldr	x13, [sp, #0x130]
100847d40:     	ldr	x14, [sp, #0x148]
100847d44:     	mov	x15, x20
100847d48:     	mov	x16, x21
100847d4c:     	mov	x27, x26
100847d50:     	ldp	x17, x22, [sp, #0xe8]
100847d54:     	ldr	w1, [sp, #0x94]
100847d58:     	mov	x0, x25
100847d5c:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
100847d60:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847d64:     	ldr	x2, [x8, #0x348]
100847d68:     	sub	x1, x29, #0xa0
100847d6c:     	ldr	x0, [sp, #0x118]
100847d70:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100847d74:     	ldur	x8, [x29, #-0xa0]
100847d78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100847d7c:     	ldr	x9, [x9, #0x388]
100847d80:     	cmp	x8, x9
100847d84:     	b.eq	0x100847da4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2d30>
100847d88:     	cbz	x8, 0x100847da4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2d30>
100847d8c:     	sub	x8, x29, #0xa0
100847d90:     	sub	x1, x29, #0xa0
100847d94:     	orr	x2, x8, #0x8
100847d98:     	add	x3, x8, #0x10
100847d9c:     	ldr	x0, [sp, #0x118]
100847da0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100847da4:     	ldur	x1, [x29, #-0x98]
100847da8:     	ldr	x8, [sp, #0x118]
100847dac:     	ldr	x0, [x8, #0x140]
100847db0:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100847db4:     	mov	x19, #0x0               ; =0
100847db8:     	mov	w1, #0x5b               ; =91
100847dbc:     	ldp	x2, x28, [sp, #0xd0]
100847dc0:     	ldr	x9, [sp, #0xc8]
100847dc4:     	ldr	x10, [sp, #0x98]
100847dc8:     	ldp	x12, x11, [sp, #0x108]
100847dcc:     	ldp	x13, x15, [sp, #0x130]
100847dd0:     	ldp	x16, x14, [sp, #0x140]
100847dd4:     	ldp	x27, x17, [sp, #0xe0]
100847dd8:     	ldp	x22, x0, [sp, #0xf0]
100847ddc:     	b	0x1008455a4 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x530>
100847de0:     	ldr	x9, [sp, #0x118]
100847de4:     	ldr	q0, [x9, #0x60]
100847de8:     	stur	q0, [x29, #-0xa0]
100847dec:     	ldr	x8, [x9, #0x70]
100847df0:     	stur	x8, [x29, #-0x90]
100847df4:     	stp	xzr, xzr, [x9, #0x68]
100847df8:     	stur	xzr, [x9, #0x60]
100847dfc:     	ldr	x8, [x19]
100847e00:     	subs	x8, x8, #0x1
100847e04:     	str	x8, [x19]
100847e08:     	b.ne	0x100847a74 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a00>
100847e0c:     	ldr	x8, [x19, #0x8]
100847e10:     	ldr	x8, [x8, #0x30]
100847e14:     	mov	x0, x19
100847e18:     	blr	x8
100847e1c:     	b	0x100847a74 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a00>
100847e20:     	ldr	x9, [sp, #0x118]
100847e24:     	ldr	q0, [x9, #0x60]
100847e28:     	stur	q0, [x29, #-0xa0]
100847e2c:     	ldr	x8, [x9, #0x70]
100847e30:     	stur	x8, [x29, #-0x90]
100847e34:     	stp	xzr, xzr, [x9, #0x68]
100847e38:     	stur	xzr, [x9, #0x60]
100847e3c:     	ldr	x8, [x25]
100847e40:     	subs	x8, x8, #0x1
100847e44:     	str	x8, [x25]
100847e48:     	b.ne	0x100847e5c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2de8>
100847e4c:     	ldr	x8, [x25, #0x8]
100847e50:     	ldr	x8, [x8, #0x30]
100847e54:     	mov	x0, x25
100847e58:     	blr	x8
100847e5c:     	mov	w8, #0x4b               ; =75
100847e60:     	str	w8, [sp, #0x94]
100847e64:     	b	0x100847aac <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a38>
100847e68:     	ldr	x9, [sp, #0x118]
100847e6c:     	ldr	q0, [x9, #0x60]
100847e70:     	stur	q0, [x29, #-0xa0]
100847e74:     	ldr	x8, [x9, #0x70]
100847e78:     	stur	x8, [x29, #-0x90]
100847e7c:     	stp	xzr, xzr, [x9, #0x68]
100847e80:     	stur	xzr, [x9, #0x60]
100847e84:     	b	0x100847f48 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ed4>
100847e88:     	ldr	x9, [sp, #0x118]
100847e8c:     	ldr	q0, [x9, #0x60]
100847e90:     	stur	q0, [x29, #-0xa0]
100847e94:     	ldr	x8, [x9, #0x70]
100847e98:     	stur	x8, [x29, #-0x90]
100847e9c:     	stp	xzr, xzr, [x9, #0x68]
100847ea0:     	stur	xzr, [x9, #0x60]
100847ea4:     	mov	w8, #0x50               ; =80
100847ea8:     	str	w8, [sp, #0x94]
100847eac:     	str	x28, [sp, #0x148]
100847eb0:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847eb4:     	ldr	x9, [sp, #0x118]
100847eb8:     	ldr	q0, [x9, #0x60]
100847ebc:     	stur	q0, [x29, #-0xa0]
100847ec0:     	ldr	x8, [x9, #0x70]
100847ec4:     	stur	x8, [x29, #-0x90]
100847ec8:     	stp	xzr, xzr, [x9, #0x68]
100847ecc:     	stur	xzr, [x9, #0x60]
100847ed0:     	ldr	x8, [x19]
100847ed4:     	subs	x8, x8, #0x1
100847ed8:     	str	x8, [x19]
100847edc:     	b.ne	0x100847afc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a88>
100847ee0:     	ldr	x8, [x19, #0x8]
100847ee4:     	ldr	x8, [x8, #0x30]
100847ee8:     	mov	x0, x19
100847eec:     	blr	x8
100847ef0:     	b	0x100847afc <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2a88>
100847ef4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847ef8:     	ldr	x2, [x8, #0x310]
100847efc:     	sub	x1, x29, #0xa0
100847f00:     	ldr	x0, [sp, #0x118]
100847f04:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100847f08:     	ldur	x8, [x29, #-0xa0]
100847f0c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100847f10:     	ldr	x9, [x9, #0x388]
100847f14:     	cmp	x8, x9
100847f18:     	b.eq	0x100847f38 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ec4>
100847f1c:     	cbz	x8, 0x100847f38 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ec4>
100847f20:     	sub	x8, x29, #0xa0
100847f24:     	sub	x1, x29, #0xa0
100847f28:     	orr	x2, x8, #0x8
100847f2c:     	add	x3, x8, #0x10
100847f30:     	ldr	x0, [sp, #0x118]
100847f34:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100847f38:     	ldur	x1, [x29, #-0x98]
100847f3c:     	ldr	x8, [sp, #0x118]
100847f40:     	ldr	x0, [x8, #0x140]
100847f44:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100847f48:     	mov	w8, #0x4f               ; =79
100847f4c:     	str	w8, [sp, #0x94]
100847f50:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100847f54:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100847f58:     	ldr	x2, [x8, #0x310]
100847f5c:     	sub	x1, x29, #0xa0
100847f60:     	ldr	x0, [sp, #0x118]
100847f64:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100847f68:     	ldur	x8, [x29, #-0xa0]
100847f6c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100847f70:     	ldr	x9, [x9, #0x388]
100847f74:     	cmp	x8, x9
100847f78:     	b.eq	0x100847f98 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f24>
100847f7c:     	cbz	x8, 0x100847f98 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f24>
100847f80:     	sub	x8, x29, #0xa0
100847f84:     	sub	x1, x29, #0xa0
100847f88:     	orr	x2, x8, #0x8
100847f8c:     	add	x3, x8, #0x10
100847f90:     	ldr	x0, [sp, #0x118]
100847f94:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100847f98:     	ldur	x1, [x29, #-0x98]
100847f9c:     	ldr	x8, [sp, #0x118]
100847fa0:     	ldr	x0, [x8, #0x140]
100847fa4:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100847fa8:     	str	xzr, [sp, #0x98]
100847fac:     	stp	xzr, xzr, [sp, #0x108]
100847fb0:     	str	xzr, [sp, #0xd0]
100847fb4:     	str	xzr, [sp, #0x130]
100847fb8:     	b	0x100847fd8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f64>
100847fbc:     	ldr	x9, [sp, #0x118]
100847fc0:     	ldr	q0, [x9, #0x60]
100847fc4:     	stur	q0, [x29, #-0xa0]
100847fc8:     	ldr	x8, [x9, #0x70]
100847fcc:     	stur	x8, [x29, #-0x90]
100847fd0:     	stp	xzr, xzr, [x9, #0x68]
100847fd4:     	stur	xzr, [x9, #0x60]
100847fd8:     	mov	w8, #0x52               ; =82
100847fdc:     	b	0x100847ea8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2e34>
100847fe0:     	ldr	x9, [sp, #0x118]
100847fe4:     	ldr	q0, [x9, #0x60]
100847fe8:     	stur	q0, [x29, #-0xa0]
100847fec:     	ldr	x8, [x9, #0x70]
100847ff0:     	stur	x8, [x29, #-0x90]
100847ff4:     	stp	xzr, xzr, [x9, #0x68]
100847ff8:     	stur	xzr, [x9, #0x60]
100847ffc:     	mov	w8, #0x53               ; =83
100848000:     	str	w8, [sp, #0x94]
100848004:     	str	x19, [sp, #0x130]
100848008:     	str	x28, [sp, #0x148]
10084800c:     	b	0x10084793c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x28c8>
100848010:     	ldr	x8, [sp, #0x118]
100848014:     	ldur	x8, [x8, #0x60]
100848018:     	stur	x8, [x29, #-0xa0]
10084801c:     	mov	w8, #0x58               ; =88
100848020:     	str	w8, [sp, #0x94]
100848024:     	b	0x100848108 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3094>
100848028:     	ldr	x9, [sp, #0x118]
10084802c:     	ldr	q0, [x9, #0x60]
100848030:     	stur	q0, [x29, #-0xa0]
100848034:     	ldr	x8, [x9, #0x70]
100848038:     	stur	x8, [x29, #-0x90]
10084803c:     	stp	xzr, xzr, [x9, #0x68]
100848040:     	stur	xzr, [x9, #0x60]
100848044:     	ldr	x8, [x20]
100848048:     	subs	x8, x8, #0x1
10084804c:     	str	x8, [x20]
100848050:     	b.ne	0x100848064 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2ff0>
100848054:     	ldr	x8, [x20, #0x8]
100848058:     	ldr	x8, [x8, #0x30]
10084805c:     	mov	x0, x20
100848060:     	blr	x8
100848064:     	mov	w8, #0x57               ; =87
100848068:     	str	w8, [sp, #0x94]
10084806c:     	b	0x1008480a8 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3034>
100848070:     	ldr	x8, [sp, #0x118]
100848074:     	ldur	x8, [x8, #0x60]
100848078:     	stur	x8, [x29, #-0xa0]
10084807c:     	mov	w8, #0x57               ; =87
100848080:     	b	0x100848100 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x308c>
100848084:     	ldr	x9, [sp, #0x118]
100848088:     	ldr	q0, [x9, #0x60]
10084808c:     	stur	q0, [x29, #-0xa0]
100848090:     	ldr	x8, [x9, #0x70]
100848094:     	stur	x8, [x29, #-0x90]
100848098:     	stp	xzr, xzr, [x9, #0x68]
10084809c:     	mov	w8, #0x57               ; =87
1008480a0:     	str	w8, [sp, #0x94]
1008480a4:     	stur	xzr, [x9, #0x60]
1008480a8:     	ldr	x8, [sp, #0xa0]
1008480ac:     	str	x8, [sp, #0x108]
1008480b0:     	str	x27, [sp, #0xd0]
1008480b4:     	b	0x100848004 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f90>
1008480b8:     	ldr	x8, [sp, #0x118]
1008480bc:     	ldur	x8, [x8, #0x60]
1008480c0:     	stur	x8, [x29, #-0xa0]
1008480c4:     	mov	w8, #0x59               ; =89
1008480c8:     	b	0x100848100 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x308c>
1008480cc:     	ldr	x9, [sp, #0x118]
1008480d0:     	ldr	q0, [x9, #0x60]
1008480d4:     	stur	q0, [x29, #-0xa0]
1008480d8:     	ldr	x8, [x9, #0x70]
1008480dc:     	stur	x8, [x29, #-0x90]
1008480e0:     	stp	xzr, xzr, [x9, #0x68]
1008480e4:     	stur	xzr, [x9, #0x60]
1008480e8:     	mov	w8, #0x55               ; =85
1008480ec:     	b	0x100848000 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f8c>
1008480f0:     	ldr	x8, [sp, #0x118]
1008480f4:     	ldur	x8, [x8, #0x60]
1008480f8:     	stur	x8, [x29, #-0xa0]
1008480fc:     	mov	w8, #0x5a               ; =90
100848100:     	str	w8, [sp, #0x94]
100848104:     	str	x21, [sp, #0x98]
100848108:     	ldr	x10, [sp, #0x118]
10084810c:     	ldp	x8, x9, [x10, #0x68]
100848110:     	stp	xzr, xzr, [x10, #0x68]
100848114:     	stur	xzr, [x10, #0x60]
100848118:     	stur	x9, [x29, #-0x70]
10084811c:     	stp	x8, xzr, [x29, #-0x98]
100848120:     	ldur	q0, [x29, #-0xa0]
100848124:     	stur	q0, [x29, #-0x80]
100848128:     	stp	xzr, xzr, [x29, #-0xa0]
10084812c:     	mov	x21, x20
100848130:     	ldr	x8, [x21]
100848134:     	subs	x8, x8, #0x1
100848138:     	str	x8, [x21]
10084813c:     	b.ne	0x100848150 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x30dc>
100848140:     	ldr	x8, [x21, #0x8]
100848144:     	ldr	x8, [x8, #0x30]
100848148:     	mov	x0, x21
10084814c:     	blr	x8
100848150:     	str	x20, [sp, #0x110]
100848154:     	ldr	x9, [sp, #0x148]
100848158:     	ldr	x8, [x9]
10084815c:     	subs	x8, x8, #0x1
100848160:     	str	x8, [x9]
100848164:     	b.ne	0x100848178 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3104>
100848168:     	ldr	x0, [sp, #0x148]
10084816c:     	ldr	x8, [x0, #0x8]
100848170:     	ldr	x8, [x8, #0x30]
100848174:     	blr	x8
100848178:     	ldur	q0, [x29, #-0x80]
10084817c:     	stur	q0, [x29, #-0xa0]
100848180:     	ldur	x8, [x29, #-0x70]
100848184:     	stur	x8, [x29, #-0x90]
100848188:     	b	0x100847c6c <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2bf8>
10084818c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848190:     	ldr	x2, [x8, #0x348]
100848194:     	sub	x1, x29, #0xa0
100848198:     	ldr	x0, [sp, #0x118]
10084819c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008481a0:     	ldur	x8, [x29, #-0xa0]
1008481a4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008481a8:     	ldr	x9, [x9, #0x388]
1008481ac:     	cmp	x8, x9
1008481b0:     	b.eq	0x1008481d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x315c>
1008481b4:     	cbz	x8, 0x1008481d0 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x315c>
1008481b8:     	sub	x8, x29, #0xa0
1008481bc:     	sub	x1, x29, #0xa0
1008481c0:     	orr	x2, x8, #0x8
1008481c4:     	add	x3, x8, #0x10
1008481c8:     	ldr	x0, [sp, #0x118]
1008481cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008481d0:     	ldur	x1, [x29, #-0x98]
1008481d4:     	ldr	x8, [sp, #0x118]
1008481d8:     	ldr	x0, [x8, #0x140]
1008481dc:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008481e0:     	str	xzr, [sp, #0x98]
1008481e4:     	stp	xzr, xzr, [sp, #0x108]
1008481e8:     	b	0x100848208 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x3194>
1008481ec:     	ldr	x9, [sp, #0x118]
1008481f0:     	ldr	q0, [x9, #0x60]
1008481f4:     	stur	q0, [x29, #-0xa0]
1008481f8:     	ldr	x8, [x9, #0x70]
1008481fc:     	stur	x8, [x29, #-0x90]
100848200:     	stp	xzr, xzr, [x9, #0x68]
100848204:     	stur	xzr, [x9, #0x60]
100848208:     	mov	w8, #0x56               ; =86
10084820c:     	str	w8, [sp, #0x94]
100848210:     	str	x27, [sp, #0xd0]
100848214:     	b	0x100848004 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x2f90>
100848218:     	ldp	x20, x9, [sp, #0x110]
10084821c:     	ldr	q0, [x9, #0x60]
100848220:     	stur	q0, [x29, #-0xa0]
100848224:     	ldr	x8, [x9, #0x70]
100848228:     	stp	xzr, xzr, [x9, #0x68]
10084822c:     	stur	xzr, [x9, #0x60]
100848230:     	stur	x8, [x29, #-0x70]
100848234:     	ldur	q0, [x29, #-0xa0]
100848238:     	stur	q0, [x29, #-0x80]
10084823c:     	stp	xzr, xzr, [x29, #-0x98]
100848240:     	stur	xzr, [x29, #-0xa0]
100848244:     	mov	w8, #0x57               ; =87
100848248:     	str	w8, [sp, #0x94]
10084824c:     	cbnz	x21, 0x100848130 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x30bc>
100848250:     	b	0x100848154 <_impl_backend$services$custom_provider_agent_review$$$function__5__agent_documented_dimensions+0x30e0>

0000000100848254 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values>:
100848254:     	sub	sp, sp, #0x140
100848258:     	stp	x28, x27, [sp, #0xe0]
10084825c:     	stp	x26, x25, [sp, #0xf0]
100848260:     	stp	x24, x23, [sp, #0x100]
100848264:     	stp	x22, x21, [sp, #0x110]
100848268:     	stp	x20, x19, [sp, #0x120]
10084826c:     	stp	x29, x30, [sp, #0x130]
100848270:     	add	x29, sp, #0x130
100848274:     	mov	x20, x0
100848278:     	ldr	x19, [x2]
10084827c:     	stp	xzr, xzr, [x29, #-0x70]
100848280:     	stur	xzr, [x29, #-0x60]
100848284:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848288:     	ldr	x21, [x8, #0x210]
10084828c:     	cbz	x21, 0x1008482cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x78>
100848290:     	ldr	x8, [x21]
100848294:     	cmp	x8, #0x2
100848298:     	b.lt	0x1008482a8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x54>
10084829c:     	sub	x8, x8, #0x1
1008482a0:     	str	x8, [x21]
1008482a4:     	b	0x1008482cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x78>
1008482a8:     	ldr	x9, [x21, #0x10]
1008482ac:     	cbz	x9, 0x1008482f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa0>
1008482b0:     	subs	x8, x8, #0x1
1008482b4:     	str	x8, [x21]
1008482b8:     	b.ne	0x1008482cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x78>
1008482bc:     	ldr	x8, [x21, #0x8]
1008482c0:     	ldr	x8, [x8, #0x30]
1008482c4:     	mov	x0, x21
1008482c8:     	blr	x8
1008482cc:     	adrp	x22, 0x102606000 <__MergedGlobals.82+0x288>
1008482d0:     	add	x22, x22, #0x1b0
1008482d4:     	ldr	x1, [x22]
1008482d8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008482dc:     	ldr	x2, [x8, #0xb20]
1008482e0:     	mov	x0, x20
1008482e4:     	mov	w3, #0x38               ; =56
1008482e8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008482ec:     	mov	x21, x0
1008482f0:     	str	x0, [x22, #0x60]
1008482f4:     	ldr	x9, [x20, #0x38]
1008482f8:     	add	x10, x21, #0x58
1008482fc:     	ldr	x8, [x9, #0x8]
100848300:     	str	x8, [x21, #0x88]
100848304:     	str	x10, [x9, #0x8]
100848308:     	cbz	x8, 0x100848354 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x100>
10084830c:     	ldrb	w9, [x8, #0x45]
100848310:     	cmp	w9, #0x1
100848314:     	b.eq	0x100848334 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe0>
100848318:     	ldr	x9, [x8, #0x38]
10084831c:     	ldr	x10, [x8, #0x20]
100848320:     	ldrsw	x11, [x10, #0xa8]
100848324:     	add	x10, x10, x11, lsl #1
100848328:     	add	x10, x10, #0xb8
10084832c:     	cmp	x9, x10
100848330:     	b.lo	0x100848354 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x100>
100848334:     	ldr	x9, [x21, #0x80]
100848338:     	cbz	x9, 0x100848354 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x100>
10084833c:     	ldr	x8, [x8, #0x28]
100848340:     	str	x8, [x9, #0x10]
100848344:     	cbz	x8, 0x100848354 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x100>
100848348:     	ldr	x9, [x8]
10084834c:     	add	x9, x9, #0x1
100848350:     	str	x9, [x8]
100848354:     	str	wzr, [x21, #0x40]
100848358:     	ldr	x8, [x21]
10084835c:     	add	x8, x8, #0x1
100848360:     	str	x8, [x21]
100848364:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100848368:     	add	x28, x28, #0xf78
10084836c:     	ldr	x2, [x28, #0x160]
100848370:     	mov	x0, x20
100848374:     	mov	x1, x19
100848378:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084837c:     	mov	x23, x0
100848380:     	cbz	x0, 0x1008483bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x168>
100848384:     	mov	w8, #0x61               ; =97
100848388:     	str	w8, [x21, #0x28]
10084838c:     	adrp	x24, 0x102606000 <__MergedGlobals.82+0x288>
100848390:     	ldr	x2, [x24, #0x360]
100848394:     	mov	x0, x20
100848398:     	mov	x1, x23
10084839c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008483a0:     	mov	x22, x0
1008483a4:     	ldr	x8, [x23]
1008483a8:     	subs	x8, x8, #0x1
1008483ac:     	str	x8, [x23]
1008483b0:     	b.eq	0x1008483d0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x17c>
1008483b4:     	cbnz	x22, 0x1008483e4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x190>
1008483b8:     	b	0x100848414 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1c0>
1008483bc:     	str	xzr, [sp, #0x58]
1008483c0:     	mov	x25, #0x0               ; =0
1008483c4:     	mov	x27, #0x0               ; =0
1008483c8:     	mov	x26, #0x0               ; =0
1008483cc:     	b	0x100848428 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1d4>
1008483d0:     	ldr	x8, [x23, #0x8]
1008483d4:     	ldr	x8, [x8, #0x30]
1008483d8:     	mov	x0, x23
1008483dc:     	blr	x8
1008483e0:     	cbz	x22, 0x100848414 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1c0>
1008483e4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008483e8:     	ldr	x1, [x1, #0x98]
1008483ec:     	mov	x0, x22
1008483f0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008483f4:     	mov	x23, x0
1008483f8:     	ldr	x8, [x22]
1008483fc:     	subs	x8, x8, #0x1
100848400:     	str	x8, [x22]
100848404:     	b.eq	0x100848758 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x504>
100848408:     	cbz	w23, 0x10084876c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x518>
10084840c:     	cmn	w23, #0x1
100848410:     	b.ne	0x10084877c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x528>
100848414:     	str	xzr, [sp, #0x58]
100848418:     	mov	x25, #0x0               ; =0
10084841c:     	mov	x27, #0x0               ; =0
100848420:     	mov	x26, #0x0               ; =0
100848424:     	mov	x23, #0x0               ; =0
100848428:     	mov	x24, #0x0               ; =0
10084842c:     	ldr	q0, [x20, #0x60]
100848430:     	stur	q0, [x29, #-0x70]
100848434:     	ldr	x8, [x20, #0x70]
100848438:     	stur	x8, [x29, #-0x60]
10084843c:     	stp	xzr, xzr, [x20, #0x68]
100848440:     	str	xzr, [x20, #0x60]
100848444:     	mov	w28, #0x61              ; =97
100848448:     	ldur	x22, [x29, #-0x60]
10084844c:     	cbz	x22, 0x100848484 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x230>
100848450:     	ldr	x8, [x22, #0x18]
100848454:     	cmp	x8, x21
100848458:     	b.eq	0x1008484c4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x270>
10084845c:     	mov	x0, x21
100848460:     	mov	x1, x28
100848464:     	bl	0x102443930 <_MAKE_TRACEBACK>
100848468:     	str	x22, [x0, #0x10]
10084846c:     	ldr	x8, [x22]
100848470:     	add	x8, x8, #0x1
100848474:     	str	x8, [x22]
100848478:     	ldur	x8, [x29, #-0x60]
10084847c:     	cbnz	x8, 0x100848498 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x244>
100848480:     	b	0x1008484c0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x26c>
100848484:     	mov	x0, x21
100848488:     	mov	x1, x28
10084848c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100848490:     	ldur	x8, [x29, #-0x60]
100848494:     	cbz	x8, 0x1008484c0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x26c>
100848498:     	ldr	x9, [x8]
10084849c:     	subs	x9, x9, #0x1
1008484a0:     	str	x9, [x8]
1008484a4:     	b.ne	0x1008484c0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x26c>
1008484a8:     	ldr	x9, [x8, #0x8]
1008484ac:     	ldr	x9, [x9, #0x30]
1008484b0:     	mov	x22, x0
1008484b4:     	mov	x0, x8
1008484b8:     	blr	x9
1008484bc:     	mov	x0, x22
1008484c0:     	stur	x0, [x29, #-0x60]
1008484c4:     	stp	x27, x25, [sp, #0x28]
1008484c8:     	stp	x23, x26, [sp, #0x18]
1008484cc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008484d0:     	add	x1, x1, #0xbb8
1008484d4:     	ldr	x28, [sp, #0x58]
1008484d8:     	stp	x28, x24, [sp, #0x8]
1008484dc:     	str	x19, [sp]
1008484e0:     	mov	x0, x21
1008484e4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008484e8:     	adrp	x22, 0x102606000 <__MergedGlobals.82+0x288>
1008484ec:     	ldr	x0, [x22, #0x210]
1008484f0:     	cmp	x21, x0
1008484f4:     	b.ne	0x100848518 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x2c4>
1008484f8:     	ldr	x8, [x0]
1008484fc:     	subs	x8, x8, #0x1
100848500:     	str	x8, [x0]
100848504:     	b.ne	0x100848514 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x2c0>
100848508:     	ldr	x8, [x0, #0x8]
10084850c:     	ldr	x8, [x8, #0x30]
100848510:     	blr	x8
100848514:     	str	xzr, [x22, #0x210]
100848518:     	ldr	x8, [x20, #0x38]
10084851c:     	ldr	x9, [x8, #0x8]
100848520:     	ldp	x21, x9, [x9, #0x28]
100848524:     	str	x9, [x8, #0x8]
100848528:     	mov	w8, #-0x1               ; =-1
10084852c:     	str	w8, [x21, #0x40]
100848530:     	ldr	x0, [x21, #0x10]
100848534:     	cbz	x0, 0x10084854c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x2f8>
100848538:     	str	xzr, [x21, #0x10]
10084853c:     	ldr	x8, [x0]
100848540:     	subs	x8, x8, #0x1
100848544:     	str	x8, [x0]
100848548:     	b.eq	0x100848738 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x4e4>
10084854c:     	ldr	x8, [x21]
100848550:     	subs	x8, x8, #0x1
100848554:     	str	x8, [x21]
100848558:     	b.ne	0x10084856c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x318>
10084855c:     	ldr	x8, [x21, #0x8]
100848560:     	ldr	x8, [x8, #0x30]
100848564:     	mov	x0, x21
100848568:     	blr	x8
10084856c:     	str	xzr, [x21, #0x88]
100848570:     	ldur	q0, [x29, #-0x70]
100848574:     	str	q0, [sp, #0x60]
100848578:     	ldur	x8, [x29, #-0x60]
10084857c:     	str	x8, [sp, #0x70]
100848580:     	stp	xzr, xzr, [x29, #-0x70]
100848584:     	stur	xzr, [x29, #-0x60]
100848588:     	cbz	x28, 0x1008485ac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x358>
10084858c:     	ldr	x8, [x28]
100848590:     	subs	x8, x8, #0x1
100848594:     	str	x8, [x28]
100848598:     	b.ne	0x1008485ac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x358>
10084859c:     	ldr	x8, [x28, #0x8]
1008485a0:     	ldr	x8, [x8, #0x30]
1008485a4:     	mov	x0, x28
1008485a8:     	blr	x8
1008485ac:     	cbz	x24, 0x1008485d0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x37c>
1008485b0:     	ldr	x8, [x24]
1008485b4:     	subs	x8, x8, #0x1
1008485b8:     	str	x8, [x24]
1008485bc:     	b.ne	0x1008485d0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x37c>
1008485c0:     	ldr	x8, [x24, #0x8]
1008485c4:     	ldr	x8, [x8, #0x30]
1008485c8:     	mov	x0, x24
1008485cc:     	blr	x8
1008485d0:     	cbz	x23, 0x1008485f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3a0>
1008485d4:     	ldr	x8, [x23]
1008485d8:     	subs	x8, x8, #0x1
1008485dc:     	str	x8, [x23]
1008485e0:     	b.ne	0x1008485f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3a0>
1008485e4:     	ldr	x8, [x23, #0x8]
1008485e8:     	ldr	x8, [x8, #0x30]
1008485ec:     	mov	x0, x23
1008485f0:     	blr	x8
1008485f4:     	cbz	x26, 0x100848618 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3c4>
1008485f8:     	ldr	x8, [x26]
1008485fc:     	subs	x8, x8, #0x1
100848600:     	str	x8, [x26]
100848604:     	b.ne	0x100848618 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3c4>
100848608:     	ldr	x8, [x26, #0x8]
10084860c:     	ldr	x8, [x8, #0x30]
100848610:     	mov	x0, x26
100848614:     	blr	x8
100848618:     	cbz	x27, 0x10084863c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3e8>
10084861c:     	ldr	x8, [x27]
100848620:     	subs	x8, x8, #0x1
100848624:     	str	x8, [x27]
100848628:     	b.ne	0x10084863c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x3e8>
10084862c:     	ldr	x8, [x27, #0x8]
100848630:     	ldr	x8, [x8, #0x30]
100848634:     	mov	x0, x27
100848638:     	blr	x8
10084863c:     	cbz	x25, 0x100848660 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x40c>
100848640:     	ldr	x8, [x25]
100848644:     	subs	x8, x8, #0x1
100848648:     	str	x8, [x25]
10084864c:     	b.ne	0x100848660 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x40c>
100848650:     	ldr	x8, [x25, #0x8]
100848654:     	ldr	x8, [x8, #0x30]
100848658:     	mov	x0, x25
10084865c:     	blr	x8
100848660:     	ldr	q0, [sp, #0x60]
100848664:     	stur	q0, [x29, #-0x70]
100848668:     	ldr	x8, [sp, #0x70]
10084866c:     	stur	x8, [x29, #-0x60]
100848670:     	ldr	x8, [x19]
100848674:     	subs	x8, x8, #0x1
100848678:     	str	x8, [x19]
10084867c:     	b.ne	0x100848690 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x43c>
100848680:     	ldr	x8, [x19, #0x8]
100848684:     	ldr	x8, [x8, #0x30]
100848688:     	mov	x0, x19
10084868c:     	blr	x8
100848690:     	ldur	x8, [x29, #-0x60]
100848694:     	ldp	x0, x21, [x20, #0x60]
100848698:     	ldr	x19, [x20, #0x70]
10084869c:     	ldur	q0, [x29, #-0x70]
1008486a0:     	str	q0, [x20, #0x60]
1008486a4:     	str	x8, [x20, #0x70]
1008486a8:     	cbz	x0, 0x1008486c8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x474>
1008486ac:     	ldr	x8, [x0]
1008486b0:     	subs	x8, x8, #0x1
1008486b4:     	str	x8, [x0]
1008486b8:     	b.ne	0x1008486c8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x474>
1008486bc:     	ldr	x8, [x0, #0x8]
1008486c0:     	ldr	x8, [x8, #0x30]
1008486c4:     	blr	x8
1008486c8:     	cbz	x21, 0x1008486ec <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x498>
1008486cc:     	ldr	x8, [x21]
1008486d0:     	subs	x8, x8, #0x1
1008486d4:     	str	x8, [x21]
1008486d8:     	b.ne	0x1008486ec <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x498>
1008486dc:     	ldr	x8, [x21, #0x8]
1008486e0:     	ldr	x8, [x8, #0x30]
1008486e4:     	mov	x0, x21
1008486e8:     	blr	x8
1008486ec:     	cbz	x19, 0x100848710 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x4bc>
1008486f0:     	ldr	x8, [x19]
1008486f4:     	subs	x8, x8, #0x1
1008486f8:     	str	x8, [x19]
1008486fc:     	b.ne	0x100848710 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x4bc>
100848700:     	ldr	x8, [x19, #0x8]
100848704:     	ldr	x8, [x8, #0x30]
100848708:     	mov	x0, x19
10084870c:     	blr	x8
100848710:     	mov	x23, #0x0               ; =0
100848714:     	mov	x0, x23
100848718:     	ldp	x29, x30, [sp, #0x130]
10084871c:     	ldp	x20, x19, [sp, #0x120]
100848720:     	ldp	x22, x21, [sp, #0x110]
100848724:     	ldp	x24, x23, [sp, #0x100]
100848728:     	ldp	x26, x25, [sp, #0xf0]
10084872c:     	ldp	x28, x27, [sp, #0xe0]
100848730:     	add	sp, sp, #0x140
100848734:     	ret
100848738:     	ldr	x8, [x0, #0x8]
10084873c:     	ldr	x8, [x8, #0x30]
100848740:     	blr	x8
100848744:     	ldr	x8, [x21]
100848748:     	subs	x8, x8, #0x1
10084874c:     	str	x8, [x21]
100848750:     	b.ne	0x10084856c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x318>
100848754:     	b	0x10084855c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x308>
100848758:     	ldr	x8, [x22, #0x8]
10084875c:     	ldr	x8, [x8, #0x30]
100848760:     	mov	x0, x22
100848764:     	blr	x8
100848768:     	cbnz	w23, 0x10084840c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1b8>
10084876c:     	mov	x0, x20
100848770:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100848774:     	mov	x22, x0
100848778:     	b	0x1008487d4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x580>
10084877c:     	ldr	x2, [x28, #0x160]
100848780:     	mov	x0, x20
100848784:     	mov	x1, x19
100848788:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084878c:     	mov	x23, x0
100848790:     	cbz	x0, 0x10084889c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x648>
100848794:     	mov	w8, #0x60               ; =96
100848798:     	str	w8, [x21, #0x28]
10084879c:     	ldr	x2, [x24, #0x360]
1008487a0:     	mov	x0, x20
1008487a4:     	mov	x1, x23
1008487a8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008487ac:     	mov	x22, x0
1008487b0:     	ldr	x8, [x23]
1008487b4:     	subs	x8, x8, #0x1
1008487b8:     	str	x8, [x23]
1008487bc:     	b.ne	0x1008487d0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x57c>
1008487c0:     	ldr	x8, [x23, #0x8]
1008487c4:     	ldr	x8, [x8, #0x30]
1008487c8:     	mov	x0, x23
1008487cc:     	blr	x8
1008487d0:     	cbz	x22, 0x1008488e0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x68c>
1008487d4:     	ldr	x2, [x28, #0x160]
1008487d8:     	mov	x0, x20
1008487dc:     	str	x22, [sp, #0x58]
1008487e0:     	mov	x1, x22
1008487e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008487e8:     	mov	x24, x0
1008487ec:     	cbz	x0, 0x100848888 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x634>
1008487f0:     	mov	w8, #0x66               ; =102
1008487f4:     	str	w8, [x21, #0x28]
1008487f8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
1008487fc:     	ldr	x2, [x25, #0x368]
100848800:     	mov	x0, x20
100848804:     	mov	x1, x24
100848808:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084880c:     	mov	x23, x0
100848810:     	ldr	x8, [x24]
100848814:     	subs	x8, x8, #0x1
100848818:     	str	x8, [x24]
10084881c:     	b.ne	0x100848830 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x5dc>
100848820:     	ldr	x8, [x24, #0x8]
100848824:     	ldr	x8, [x8, #0x30]
100848828:     	mov	x0, x24
10084882c:     	blr	x8
100848830:     	cbz	x23, 0x1008488b0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x65c>
100848834:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848838:     	ldr	x1, [x1, #0x98]
10084883c:     	mov	x0, x23
100848840:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100848844:     	mov	x24, x0
100848848:     	ldr	x8, [x23]
10084884c:     	subs	x8, x8, #0x1
100848850:     	str	x8, [x23]
100848854:     	b.ne	0x100848868 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x614>
100848858:     	ldr	x8, [x23, #0x8]
10084885c:     	ldr	x8, [x8, #0x30]
100848860:     	mov	x0, x23
100848864:     	blr	x8
100848868:     	cbz	w24, 0x100848918 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x6c4>
10084886c:     	cmn	w24, #0x1
100848870:     	b.ne	0x100848928 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x6d4>
100848874:     	mov	x25, #0x0               ; =0
100848878:     	mov	x27, #0x0               ; =0
10084887c:     	mov	x26, #0x0               ; =0
100848880:     	mov	x23, #0x0               ; =0
100848884:     	b	0x1008488bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x668>
100848888:     	mov	x25, #0x0               ; =0
10084888c:     	mov	x27, #0x0               ; =0
100848890:     	mov	x26, #0x0               ; =0
100848894:     	mov	x23, #0x0               ; =0
100848898:     	b	0x1008488c0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x66c>
10084889c:     	str	xzr, [sp, #0x58]
1008488a0:     	mov	x25, #0x0               ; =0
1008488a4:     	mov	x27, #0x0               ; =0
1008488a8:     	mov	x26, #0x0               ; =0
1008488ac:     	b	0x1008488f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x6a0>
1008488b0:     	mov	x25, #0x0               ; =0
1008488b4:     	mov	x27, #0x0               ; =0
1008488b8:     	mov	x26, #0x0               ; =0
1008488bc:     	mov	x24, #0x0               ; =0
1008488c0:     	ldr	q0, [x20, #0x60]
1008488c4:     	stur	q0, [x29, #-0x70]
1008488c8:     	ldr	x8, [x20, #0x70]
1008488cc:     	stur	x8, [x29, #-0x60]
1008488d0:     	stp	xzr, xzr, [x20, #0x68]
1008488d4:     	str	xzr, [x20, #0x60]
1008488d8:     	mov	w28, #0x66              ; =102
1008488dc:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
1008488e0:     	str	xzr, [sp, #0x58]
1008488e4:     	mov	x25, #0x0               ; =0
1008488e8:     	mov	x27, #0x0               ; =0
1008488ec:     	mov	x26, #0x0               ; =0
1008488f0:     	mov	x23, #0x0               ; =0
1008488f4:     	mov	x24, #0x0               ; =0
1008488f8:     	ldr	q0, [x20, #0x60]
1008488fc:     	stur	q0, [x29, #-0x70]
100848900:     	ldr	x8, [x20, #0x70]
100848904:     	stur	x8, [x29, #-0x60]
100848908:     	stp	xzr, xzr, [x20, #0x68]
10084890c:     	str	xzr, [x20, #0x60]
100848910:     	mov	w28, #0x60              ; =96
100848914:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
100848918:     	mov	x0, x20
10084891c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100848920:     	mov	x24, x0
100848924:     	b	0x100848980 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x72c>
100848928:     	ldr	x2, [x28, #0x160]
10084892c:     	mov	x0, x20
100848930:     	ldr	x1, [sp, #0x58]
100848934:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100848938:     	mov	x23, x0
10084893c:     	cbz	x0, 0x100848a1c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x7c8>
100848940:     	mov	w8, #0x65               ; =101
100848944:     	str	w8, [x21, #0x28]
100848948:     	ldr	x2, [x25, #0x368]
10084894c:     	mov	x0, x20
100848950:     	mov	x1, x23
100848954:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100848958:     	mov	x24, x0
10084895c:     	ldr	x8, [x23]
100848960:     	subs	x8, x8, #0x1
100848964:     	str	x8, [x23]
100848968:     	b.ne	0x10084897c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x728>
10084896c:     	ldr	x8, [x23, #0x8]
100848970:     	ldr	x8, [x8, #0x30]
100848974:     	mov	x0, x23
100848978:     	blr	x8
10084897c:     	cbz	x24, 0x100848a30 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x7dc>
100848980:     	mov	x0, x20
100848984:     	mov	x1, #0x0                ; =0
100848988:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084898c:     	mov	x23, x0
100848990:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848994:     	ldr	x2, [x8, #0x358]
100848998:     	mov	x0, x20
10084899c:     	mov	x1, x24
1008489a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008489a4:     	mov	x26, x0
1008489a8:     	cbz	x0, 0x1008489f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x7a0>
1008489ac:     	mov	w8, #0x6a               ; =106
1008489b0:     	str	w8, [x21, #0x28]
1008489b4:     	mov	x0, x20
1008489b8:     	mov	x1, x26
1008489bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008489c0:     	mov	x25, x0
1008489c4:     	ldr	x8, [x26]
1008489c8:     	subs	x8, x8, #0x1
1008489cc:     	str	x8, [x26]
1008489d0:     	b.ne	0x1008489e4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x790>
1008489d4:     	ldr	x8, [x26, #0x8]
1008489d8:     	ldr	x8, [x8, #0x30]
1008489dc:     	mov	x0, x26
1008489e0:     	blr	x8
1008489e4:     	cbnz	x25, 0x100848a60 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x80c>
1008489e8:     	mov	x27, #0x0               ; =0
1008489ec:     	mov	x26, #0x0               ; =0
1008489f0:     	b	0x1008489fc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x7a8>
1008489f4:     	mov	x25, #0x0               ; =0
1008489f8:     	mov	x27, #0x0               ; =0
1008489fc:     	ldr	q0, [x20, #0x60]
100848a00:     	stur	q0, [x29, #-0x70]
100848a04:     	ldr	x8, [x20, #0x70]
100848a08:     	stur	x8, [x29, #-0x60]
100848a0c:     	stp	xzr, xzr, [x20, #0x68]
100848a10:     	str	xzr, [x20, #0x60]
100848a14:     	mov	w28, #0x6a              ; =106
100848a18:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
100848a1c:     	mov	x25, #0x0               ; =0
100848a20:     	mov	x27, #0x0               ; =0
100848a24:     	mov	x26, #0x0               ; =0
100848a28:     	mov	x24, #0x0               ; =0
100848a2c:     	b	0x100848a40 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x7ec>
100848a30:     	mov	x25, #0x0               ; =0
100848a34:     	mov	x27, #0x0               ; =0
100848a38:     	mov	x26, #0x0               ; =0
100848a3c:     	mov	x23, #0x0               ; =0
100848a40:     	ldr	q0, [x20, #0x60]
100848a44:     	stur	q0, [x29, #-0x70]
100848a48:     	ldr	x8, [x20, #0x70]
100848a4c:     	stur	x8, [x29, #-0x60]
100848a50:     	stp	xzr, xzr, [x20, #0x68]
100848a54:     	str	xzr, [x20, #0x60]
100848a58:     	mov	w28, #0x65              ; =101
100848a5c:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
100848a60:     	mov	x0, x25
100848a64:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100848a68:     	mov	x9, x0
100848a6c:     	ldr	x8, [x25]
100848a70:     	subs	x8, x8, #0x1
100848a74:     	str	x8, [x25]
100848a78:     	str	x0, [sp, #0x50]
100848a7c:     	b.ne	0x100848a94 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x840>
100848a80:     	ldr	x8, [x25, #0x8]
100848a84:     	ldr	x8, [x8, #0x30]
100848a88:     	mov	x0, x25
100848a8c:     	blr	x8
100848a90:     	ldr	x9, [sp, #0x50]
100848a94:     	mov	x25, #0x0               ; =0
100848a98:     	cbz	x9, 0x1008489e8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x794>
100848a9c:     	mov	x27, #0x0               ; =0
100848aa0:     	mov	x26, #0x0               ; =0
100848aa4:     	b	0x100848ad0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x87c>
100848aa8:     	ldr	x8, [x22]
100848aac:     	add	x8, x8, #0x1
100848ab0:     	str	x8, [x22]
100848ab4:     	mov	x0, x22
100848ab8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848abc:     	ldr	x1, [x1, #0x98]
100848ac0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100848ac4:     	mov	x26, x22
100848ac8:     	ldr	x9, [sp, #0x50]
100848acc:     	cbnz	w0, 0x100848b40 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x8ec>
100848ad0:     	ldr	x8, [x9, #0x8]
100848ad4:     	ldr	x8, [x8, #0xe0]
100848ad8:     	cbz	x8, 0x1008492e0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x108c>
100848adc:     	mov	x0, x9
100848ae0:     	blr	x8
100848ae4:     	cbz	x0, 0x1008492f0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x109c>
100848ae8:     	mov	x22, x0
100848aec:     	cbz	x26, 0x100848aa8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x854>
100848af0:     	ldr	x8, [x26]
100848af4:     	subs	x8, x8, #0x1
100848af8:     	str	x8, [x26]
100848afc:     	b.ne	0x100848b10 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x8bc>
100848b00:     	ldr	x8, [x26, #0x8]
100848b04:     	ldr	x8, [x8, #0x30]
100848b08:     	mov	x0, x26
100848b0c:     	blr	x8
100848b10:     	ldr	x8, [x22]
100848b14:     	add	x8, x8, #0x1
100848b18:     	str	x8, [x22]
100848b1c:     	ldr	x8, [x26]
100848b20:     	subs	x8, x8, #0x1
100848b24:     	str	x8, [x26]
100848b28:     	b.ne	0x100848ab4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x860>
100848b2c:     	ldr	x8, [x26, #0x8]
100848b30:     	ldr	x8, [x8, #0x30]
100848b34:     	mov	x0, x26
100848b38:     	blr	x8
100848b3c:     	b	0x100848ab4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x860>
100848b40:     	cmn	w0, #0x1
100848b44:     	b.eq	0x100849190 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf3c>
100848b48:     	ldr	x2, [x28, #0x160]
100848b4c:     	mov	x0, x20
100848b50:     	mov	x1, x26
100848b54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100848b58:     	cbz	x0, 0x10084927c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1028>
100848b5c:     	mov	x26, x0
100848b60:     	mov	w8, #0x6d               ; =109
100848b64:     	str	w8, [x21, #0x28]
100848b68:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848b6c:     	ldr	x2, [x8, #0x370]
100848b70:     	mov	x0, x20
100848b74:     	mov	x1, x26
100848b78:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100848b7c:     	ldr	x8, [x26]
100848b80:     	subs	x8, x8, #0x1
100848b84:     	str	x8, [x26]
100848b88:     	b.ne	0x100848ba4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x950>
100848b8c:     	ldr	x8, [x26, #0x8]
100848b90:     	ldr	x8, [x8, #0x30]
100848b94:     	str	x0, [sp, #0x48]
100848b98:     	mov	x0, x26
100848b9c:     	blr	x8
100848ba0:     	ldr	x0, [sp, #0x48]
100848ba4:     	cbz	x0, 0x10084927c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1028>
100848ba8:     	mov	x26, x0
100848bac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848bb0:     	ldr	x8, [x8, #0x3a0]
100848bb4:     	cmp	x0, x8
100848bb8:     	b.eq	0x1008490ec <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe98>
100848bbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848bc0:     	ldr	x8, [x8, #0x380]
100848bc4:     	cmp	x26, x8
100848bc8:     	b.eq	0x100848c40 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9ec>
100848bcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848bd0:     	ldr	x8, [x8, #0x388]
100848bd4:     	cmp	x26, x8
100848bd8:     	b.eq	0x100848c40 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9ec>
100848bdc:     	ldr	x8, [x26, #0x8]
100848be0:     	ldr	x9, [x8, #0x60]
100848be4:     	cbz	x9, 0x100848c00 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9ac>
100848be8:     	ldr	x9, [x9, #0x48]
100848bec:     	cbz	x9, 0x100848c00 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9ac>
100848bf0:     	mov	x0, x26
100848bf4:     	blr	x9
100848bf8:     	sxtw	x0, w0
100848bfc:     	b	0x100848c34 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9e0>
100848c00:     	ldr	x9, [x8, #0x70]
100848c04:     	cbz	x9, 0x100848c1c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9c8>
100848c08:     	ldr	x9, [x9]
100848c0c:     	cbz	x9, 0x100848c1c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9c8>
100848c10:     	mov	x0, x26
100848c14:     	blr	x9
100848c18:     	b	0x100848c34 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x9e0>
100848c1c:     	ldr	x8, [x8, #0x68]
100848c20:     	cbz	x8, 0x100848c70 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa1c>
100848c24:     	ldr	x8, [x8]
100848c28:     	cbz	x8, 0x100848c70 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa1c>
100848c2c:     	mov	x0, x26
100848c30:     	blr	x8
100848c34:     	cmp	x0, #0x0
100848c38:     	b.gt	0x100848c70 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa1c>
100848c3c:     	cbnz	x0, 0x100849240 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xfec>
100848c40:     	ldr	x8, [x26]
100848c44:     	subs	x8, x8, #0x1
100848c48:     	str	x8, [x26]
100848c4c:     	b.ne	0x100848c60 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa0c>
100848c50:     	ldr	x8, [x26, #0x8]
100848c54:     	ldr	x8, [x8, #0x30]
100848c58:     	mov	x0, x26
100848c5c:     	blr	x8
100848c60:     	mov	x0, x20
100848c64:     	mov	x1, #0x0                ; =0
100848c68:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100848c6c:     	mov	x26, x0
100848c70:     	mov	x0, x26
100848c74:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100848c78:     	mov	x9, x0
100848c7c:     	ldr	x8, [x26]
100848c80:     	subs	x8, x8, #0x1
100848c84:     	str	x8, [x26]
100848c88:     	str	x0, [sp, #0x40]
100848c8c:     	b.ne	0x100848ca4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa50>
100848c90:     	ldr	x8, [x26, #0x8]
100848c94:     	ldr	x8, [x8, #0x30]
100848c98:     	mov	x0, x26
100848c9c:     	blr	x8
100848ca0:     	ldr	x9, [sp, #0x40]
100848ca4:     	cbz	x9, 0x10084927c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1028>
100848ca8:     	mov	x26, #0x0               ; =0
100848cac:     	b	0x100848ccc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa78>
100848cb0:     	mov	x0, x26
100848cb4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848cb8:     	ldr	x1, [x1, #0x98]
100848cbc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100848cc0:     	mov	x27, x26
100848cc4:     	ldr	x9, [sp, #0x40]
100848cc8:     	cbnz	w0, 0x100848d44 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xaf0>
100848ccc:     	ldr	x8, [x9, #0x8]
100848cd0:     	ldr	x8, [x8, #0xe0]
100848cd4:     	cbz	x8, 0x1008490f8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xea4>
100848cd8:     	mov	x0, x9
100848cdc:     	blr	x8
100848ce0:     	str	x0, [sp, #0x48]
100848ce4:     	cbz	x0, 0x100849108 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xeb4>
100848ce8:     	cbz	x26, 0x100848d0c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xab8>
100848cec:     	ldr	x8, [x26]
100848cf0:     	subs	x8, x8, #0x1
100848cf4:     	str	x8, [x26]
100848cf8:     	b.ne	0x100848d0c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xab8>
100848cfc:     	ldr	x8, [x26, #0x8]
100848d00:     	ldr	x8, [x8, #0x30]
100848d04:     	mov	x0, x26
100848d08:     	blr	x8
100848d0c:     	ldr	x26, [sp, #0x48]
100848d10:     	ldr	x8, [x26]
100848d14:     	add	x8, x8, #0x1
100848d18:     	str	x8, [x26]
100848d1c:     	cbz	x27, 0x100848cb0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa5c>
100848d20:     	ldr	x8, [x27]
100848d24:     	subs	x8, x8, #0x1
100848d28:     	str	x8, [x27]
100848d2c:     	b.ne	0x100848cb0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa5c>
100848d30:     	ldr	x8, [x27, #0x8]
100848d34:     	ldr	x8, [x8, #0x30]
100848d38:     	mov	x0, x27
100848d3c:     	blr	x8
100848d40:     	b	0x100848cb0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa5c>
100848d44:     	cmn	w0, #0x1
100848d48:     	b.eq	0x1008491b0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf5c>
100848d4c:     	ldr	x2, [x28, #0x160]
100848d50:     	mov	x0, x20
100848d54:     	mov	x1, x26
100848d58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100848d5c:     	cbz	x0, 0x1008492bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1068>
100848d60:     	mov	x26, x0
100848d64:     	mov	w8, #0x70               ; =112
100848d68:     	str	w8, [x21, #0x28]
100848d6c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848d70:     	ldr	x2, [x8, #0x378]
100848d74:     	mov	x0, x20
100848d78:     	mov	x1, x26
100848d7c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100848d80:     	mov	x27, x0
100848d84:     	ldr	x8, [x26]
100848d88:     	subs	x8, x8, #0x1
100848d8c:     	str	x8, [x26]
100848d90:     	b.ne	0x100848da4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xb50>
100848d94:     	ldr	x8, [x26, #0x8]
100848d98:     	ldr	x8, [x8, #0x30]
100848d9c:     	mov	x0, x26
100848da0:     	blr	x8
100848da4:     	cbz	x27, 0x1008492bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1068>
100848da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848dac:     	ldr	x8, [x8, #0x3a0]
100848db0:     	cmp	x27, x8
100848db4:     	b.eq	0x100848dfc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xba8>
100848db8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848dbc:     	ldr	x8, [x8, #0x380]
100848dc0:     	cmp	x27, x8
100848dc4:     	b.eq	0x100848e48 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbf4>
100848dc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848dcc:     	ldr	x8, [x8, #0x388]
100848dd0:     	cmp	x27, x8
100848dd4:     	b.eq	0x100848e48 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbf4>
100848dd8:     	ldr	x8, [x27, #0x8]
100848ddc:     	ldr	x9, [x8, #0x60]
100848de0:     	cbz	x9, 0x100848e08 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbb4>
100848de4:     	ldr	x9, [x9, #0x48]
100848de8:     	cbz	x9, 0x100848e08 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbb4>
100848dec:     	mov	x0, x27
100848df0:     	blr	x9
100848df4:     	sxtw	x0, w0
100848df8:     	b	0x100848e3c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbe8>
100848dfc:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848e00:     	ldr	x27, [x27, #0x3a0]
100848e04:     	b	0x100848e78 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc24>
100848e08:     	ldr	x9, [x8, #0x70]
100848e0c:     	cbz	x9, 0x100848e24 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbd0>
100848e10:     	ldr	x9, [x9]
100848e14:     	cbz	x9, 0x100848e24 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbd0>
100848e18:     	mov	x0, x27
100848e1c:     	blr	x9
100848e20:     	b	0x100848e3c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xbe8>
100848e24:     	ldr	x8, [x8, #0x68]
100848e28:     	cbz	x8, 0x100848e78 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc24>
100848e2c:     	ldr	x8, [x8]
100848e30:     	cbz	x8, 0x100848e78 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc24>
100848e34:     	mov	x0, x27
100848e38:     	blr	x8
100848e3c:     	cmp	x0, #0x0
100848e40:     	b.gt	0x100848e78 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc24>
100848e44:     	cbnz	x0, 0x1008496cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1478>
100848e48:     	ldr	x8, [x27]
100848e4c:     	subs	x8, x8, #0x1
100848e50:     	str	x8, [x27]
100848e54:     	b.ne	0x100848e68 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc14>
100848e58:     	ldr	x8, [x27, #0x8]
100848e5c:     	ldr	x8, [x8, #0x30]
100848e60:     	mov	x0, x27
100848e64:     	blr	x8
100848e68:     	ldr	x27, [x28, #0x48]
100848e6c:     	ldr	x8, [x27]
100848e70:     	add	x8, x8, #0x1
100848e74:     	str	x8, [x27]
100848e78:     	mov	x0, x27
100848e7c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100848e80:     	mov	x26, x0
100848e84:     	ldr	x8, [x27]
100848e88:     	subs	x8, x8, #0x1
100848e8c:     	str	x8, [x27]
100848e90:     	b.ne	0x100848ea4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc50>
100848e94:     	ldr	x8, [x27, #0x8]
100848e98:     	ldr	x8, [x8, #0x30]
100848e9c:     	mov	x0, x27
100848ea0:     	blr	x8
100848ea4:     	cbz	x26, 0x1008492bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1068>
100848ea8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100848eac:     	ldr	x2, [x8, #0x240]
100848eb0:     	mov	x0, x20
100848eb4:     	mov	x1, x26
100848eb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100848ebc:     	mov	x27, x0
100848ec0:     	ldr	x8, [x26]
100848ec4:     	subs	x8, x8, #0x1
100848ec8:     	str	x8, [x26]
100848ecc:     	b.ne	0x100848ee0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xc8c>
100848ed0:     	ldr	x8, [x26, #0x8]
100848ed4:     	ldr	x8, [x8, #0x30]
100848ed8:     	mov	x0, x26
100848edc:     	blr	x8
100848ee0:     	cbz	x27, 0x1008492bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1068>
100848ee4:     	mov	w8, #0x70               ; =112
100848ee8:     	str	w8, [x21, #0x28]
100848eec:     	mov	x0, x20
100848ef0:     	mov	x1, x27
100848ef4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100848ef8:     	str	x0, [sp, #0x38]
100848efc:     	ldr	x8, [x27]
100848f00:     	subs	x8, x8, #0x1
100848f04:     	str	x8, [x27]
100848f08:     	b.ne	0x100848f1c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xcc8>
100848f0c:     	ldr	x8, [x27, #0x8]
100848f10:     	ldr	x8, [x8, #0x30]
100848f14:     	mov	x0, x27
100848f18:     	blr	x8
100848f1c:     	ldr	x8, [sp, #0x38]
100848f20:     	cbz	x8, 0x1008492bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1068>
100848f24:     	cbz	x25, 0x100848f48 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xcf4>
100848f28:     	ldr	x8, [x25]
100848f2c:     	subs	x8, x8, #0x1
100848f30:     	str	x8, [x25]
100848f34:     	b.ne	0x100848f48 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xcf4>
100848f38:     	ldr	x8, [x25, #0x8]
100848f3c:     	ldr	x8, [x8, #0x30]
100848f40:     	mov	x0, x25
100848f44:     	blr	x8
100848f48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848f4c:     	ldr	x8, [x8, #0x3a0]
100848f50:     	ldr	x9, [sp, #0x38]
100848f54:     	cmp	x9, x8
100848f58:     	b.eq	0x100848fe8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd94>
100848f5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848f60:     	ldr	x8, [x8, #0x380]
100848f64:     	ldr	x9, [sp, #0x38]
100848f68:     	cmp	x9, x8
100848f6c:     	b.eq	0x10084908c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe38>
100848f70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100848f74:     	ldr	x8, [x8, #0x388]
100848f78:     	ldr	x9, [sp, #0x38]
100848f7c:     	cmp	x9, x8
100848f80:     	b.eq	0x10084908c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe38>
100848f84:     	ldr	x8, [sp, #0x38]
100848f88:     	ldr	x8, [x8, #0x8]
100848f8c:     	ldr	x9, [x8, #0x60]
100848f90:     	cbz	x9, 0x100848fac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd58>
100848f94:     	ldr	x9, [x9, #0x48]
100848f98:     	cbz	x9, 0x100848fac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd58>
100848f9c:     	ldr	x0, [sp, #0x38]
100848fa0:     	blr	x9
100848fa4:     	sxtw	x0, w0
100848fa8:     	b	0x100848fe0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd8c>
100848fac:     	ldr	x9, [x8, #0x70]
100848fb0:     	cbz	x9, 0x100848fc8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd74>
100848fb4:     	ldr	x9, [x9]
100848fb8:     	cbz	x9, 0x100848fc8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd74>
100848fbc:     	ldr	x0, [sp, #0x38]
100848fc0:     	blr	x9
100848fc4:     	b	0x100848fe0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd8c>
100848fc8:     	ldr	x8, [x8, #0x68]
100848fcc:     	cbz	x8, 0x100848fe8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd94>
100848fd0:     	ldr	x8, [x8]
100848fd4:     	cbz	x8, 0x100848fe8 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xd94>
100848fd8:     	ldr	x0, [sp, #0x38]
100848fdc:     	blr	x8
100848fe0:     	cmp	x0, #0x0
100848fe4:     	b.le	0x100849088 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe34>
100848fe8:     	cbz	x23, 0x1008495a0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x134c>
100848fec:     	mov	x0, x23
100848ff0:     	ldr	x1, [sp, #0x38]
100848ff4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100848ff8:     	cbz	w0, 0x100849008 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xdb4>
100848ffc:     	cmn	w0, #0x1
100849000:     	b.ne	0x10084908c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe38>
100849004:     	b	0x1008496ac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1458>
100849008:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084900c:     	ldr	x2, [x8, #0x330]
100849010:     	mov	x0, x20
100849014:     	mov	x1, x23
100849018:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084901c:     	cbz	x0, 0x10084968c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1438>
100849020:     	mov	x26, x0
100849024:     	mov	w8, #0x72               ; =114
100849028:     	str	w8, [x21, #0x28]
10084902c:     	mov	x0, x20
100849030:     	mov	x1, x26
100849034:     	ldr	x2, [sp, #0x38]
100849038:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10084903c:     	mov	x25, x0
100849040:     	ldr	x8, [x26]
100849044:     	subs	x8, x8, #0x1
100849048:     	str	x8, [x26]
10084904c:     	b.ne	0x100849060 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe0c>
100849050:     	ldr	x8, [x26, #0x8]
100849054:     	ldr	x8, [x8, #0x30]
100849058:     	mov	x0, x26
10084905c:     	blr	x8
100849060:     	cbz	x25, 0x10084968c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1438>
100849064:     	ldr	x8, [x25]
100849068:     	subs	x8, x8, #0x1
10084906c:     	str	x8, [x25]
100849070:     	b.ne	0x10084908c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe38>
100849074:     	ldr	x8, [x25, #0x8]
100849078:     	ldr	x8, [x8, #0x30]
10084907c:     	mov	x0, x25
100849080:     	blr	x8
100849084:     	b	0x10084908c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe38>
100849088:     	cbnz	x0, 0x1008496ac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1458>
10084908c:     	ldr	x25, [x20, #0x10]
100849090:     	ldr	x8, [x25, #0x28]
100849094:     	add	x8, x8, #0x160
100849098:     	ldar	w8, [x8]
10084909c:     	cbnz	w8, 0x1008490ac <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe58>
1008490a0:     	add	x8, x25, #0x78
1008490a4:     	ldar	w8, [x8]
1008490a8:     	cbz	w8, 0x1008490bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe68>
1008490ac:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1008490b0:     	tbz	w0, #0x1f, 0x1008490bc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe68>
1008490b4:     	ldur	x8, [x20, #0x60]
1008490b8:     	cbnz	x8, 0x100849718 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14c4>
1008490bc:     	add	x8, x25, #0x68
1008490c0:     	ldar	w8, [x8]
1008490c4:     	cbz	w8, 0x1008490d4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xe80>
1008490c8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1008490cc:     	mov	x0, x20
1008490d0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1008490d4:     	ldr	x1, [x20, #0x90]
1008490d8:     	ldp	x9, x26, [sp, #0x40]
1008490dc:     	mov	x27, x26
1008490e0:     	ldr	x25, [sp, #0x38]
1008490e4:     	cbz	x1, 0x100848ccc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa78>
1008490e8:     	b	0x100849708 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14b4>
1008490ec:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008490f0:     	ldr	x26, [x26, #0x3a0]
1008490f4:     	b	0x100848c70 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xa1c>
1008490f8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008490fc:     	add	x0, x0, #0x9c7
100849100:     	mov	x1, x9
100849104:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100849108:     	mov	x0, x20
10084910c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100849110:     	tbz	w0, #0x0, 0x100849560 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x130c>
100849114:     	cbz	x26, 0x100849138 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xee4>
100849118:     	ldr	x8, [x26]
10084911c:     	subs	x8, x8, #0x1
100849120:     	str	x8, [x26]
100849124:     	b.ne	0x100849138 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xee4>
100849128:     	ldr	x8, [x26, #0x8]
10084912c:     	ldr	x8, [x8, #0x30]
100849130:     	mov	x0, x26
100849134:     	blr	x8
100849138:     	ldr	x9, [sp, #0x40]
10084913c:     	ldr	x8, [x9]
100849140:     	subs	x8, x8, #0x1
100849144:     	str	x8, [x9]
100849148:     	b.ne	0x10084915c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf08>
10084914c:     	ldr	x0, [sp, #0x40]
100849150:     	ldr	x8, [x0, #0x8]
100849154:     	ldr	x8, [x8, #0x30]
100849158:     	blr	x8
10084915c:     	mov	x0, x20
100849160:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
100849164:     	mov	x26, x22
100849168:     	ldr	x9, [sp, #0x50]
10084916c:     	cbnz	w0, 0x100848ad0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x87c>
100849170:     	ldr	q0, [x20, #0x60]
100849174:     	stur	q0, [x29, #-0x70]
100849178:     	ldr	x8, [x20, #0x70]
10084917c:     	stur	x8, [x29, #-0x60]
100849180:     	stp	xzr, xzr, [x20, #0x68]
100849184:     	stur	xzr, [x20, #0x60]
100849188:     	mov	w28, #0x6a              ; =106
10084918c:     	b	0x1008493b4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1160>
100849190:     	ldr	q0, [x20, #0x60]
100849194:     	stur	q0, [x29, #-0x70]
100849198:     	ldr	x8, [x20, #0x70]
10084919c:     	stur	x8, [x29, #-0x60]
1008491a0:     	stp	xzr, xzr, [x20, #0x68]
1008491a4:     	stur	xzr, [x20, #0x60]
1008491a8:     	mov	w28, #0x6b              ; =107
1008491ac:     	b	0x1008492a0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x104c>
1008491b0:     	ldr	q0, [x20, #0x60]
1008491b4:     	stur	q0, [x29, #-0x70]
1008491b8:     	ldr	x8, [x20, #0x70]
1008491bc:     	stur	x8, [x29, #-0x60]
1008491c0:     	stp	xzr, xzr, [x20, #0x68]
1008491c4:     	stur	xzr, [x20, #0x60]
1008491c8:     	mov	w28, #0x6e              ; =110
1008491cc:     	ldur	q0, [x29, #-0x70]
1008491d0:     	stur	q0, [x29, #-0x90]
1008491d4:     	ldur	x8, [x29, #-0x60]
1008491d8:     	stur	x8, [x29, #-0x80]
1008491dc:     	stp	xzr, xzr, [x29, #-0x68]
1008491e0:     	stur	xzr, [x29, #-0x70]
1008491e4:     	ldr	x8, [x26]
1008491e8:     	subs	x8, x8, #0x1
1008491ec:     	str	x8, [x26]
1008491f0:     	b.ne	0x100849204 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xfb0>
1008491f4:     	ldr	x8, [x26, #0x8]
1008491f8:     	ldr	x8, [x8, #0x30]
1008491fc:     	mov	x0, x26
100849200:     	blr	x8
100849204:     	ldr	x27, [sp, #0x48]
100849208:     	ldr	x0, [sp, #0x40]
10084920c:     	ldr	x8, [x0]
100849210:     	subs	x8, x8, #0x1
100849214:     	str	x8, [x0]
100849218:     	b.ne	0x100849228 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xfd4>
10084921c:     	ldr	x8, [x0, #0x8]
100849220:     	ldr	x8, [x8, #0x30]
100849224:     	blr	x8
100849228:     	ldur	q0, [x29, #-0x90]
10084922c:     	stur	q0, [x29, #-0x70]
100849230:     	ldur	x8, [x29, #-0x80]
100849234:     	stur	x8, [x29, #-0x60]
100849238:     	mov	x26, x22
10084923c:     	b	0x1008493b0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x115c>
100849240:     	ldr	q0, [x20, #0x60]
100849244:     	stur	q0, [x29, #-0x70]
100849248:     	ldr	x8, [x20, #0x70]
10084924c:     	stur	x8, [x29, #-0x60]
100849250:     	stp	xzr, xzr, [x20, #0x68]
100849254:     	stur	xzr, [x20, #0x60]
100849258:     	ldr	x8, [x26]
10084925c:     	subs	x8, x8, #0x1
100849260:     	str	x8, [x26]
100849264:     	b.ne	0x100849294 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1040>
100849268:     	mov	x0, x26
10084926c:     	ldr	x8, [x26, #0x8]
100849270:     	ldr	x8, [x8, #0x30]
100849274:     	blr	x8
100849278:     	b	0x100849294 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1040>
10084927c:     	ldr	q0, [x20, #0x60]
100849280:     	stur	q0, [x29, #-0x70]
100849284:     	ldr	x8, [x20, #0x70]
100849288:     	stur	x8, [x29, #-0x60]
10084928c:     	stp	xzr, xzr, [x20, #0x68]
100849290:     	stur	xzr, [x20, #0x60]
100849294:     	mov	w28, #0x6d              ; =109
100849298:     	mov	x26, x22
10084929c:     	ldr	x9, [sp, #0x50]
1008492a0:     	ldur	q0, [x29, #-0x70]
1008492a4:     	str	q0, [sp, #0x80]
1008492a8:     	ldur	x8, [x29, #-0x60]
1008492ac:     	str	x8, [sp, #0x90]
1008492b0:     	stp	xzr, xzr, [x29, #-0x68]
1008492b4:     	stur	xzr, [x29, #-0x70]
1008492b8:     	b	0x1008493d0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x117c>
1008492bc:     	ldr	q0, [x20, #0x60]
1008492c0:     	stur	q0, [x29, #-0x70]
1008492c4:     	ldr	x8, [x20, #0x70]
1008492c8:     	stur	x8, [x29, #-0x60]
1008492cc:     	stp	xzr, xzr, [x20, #0x68]
1008492d0:     	stur	xzr, [x20, #0x60]
1008492d4:     	mov	w28, #0x70              ; =112
1008492d8:     	ldr	x26, [sp, #0x48]
1008492dc:     	b	0x1008491cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf78>
1008492e0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008492e4:     	add	x0, x0, #0x9c7
1008492e8:     	mov	x1, x9
1008492ec:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1008492f0:     	mov	x0, x20
1008492f4:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008492f8:     	tbz	w0, #0x0, 0x100849394 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1140>
1008492fc:     	cbz	x26, 0x100849320 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x10cc>
100849300:     	ldr	x8, [x26]
100849304:     	subs	x8, x8, #0x1
100849308:     	str	x8, [x26]
10084930c:     	b.ne	0x100849320 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x10cc>
100849310:     	ldr	x8, [x26, #0x8]
100849314:     	ldr	x8, [x8, #0x30]
100849318:     	mov	x0, x26
10084931c:     	blr	x8
100849320:     	ldr	x0, [sp, #0x50]
100849324:     	ldr	x8, [x0]
100849328:     	subs	x8, x8, #0x1
10084932c:     	str	x8, [x0]
100849330:     	b.ne	0x100849340 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x10ec>
100849334:     	ldr	x8, [x0, #0x8]
100849338:     	ldr	x8, [x8, #0x30]
10084933c:     	blr	x8
100849340:     	cbz	x23, 0x100849428 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x11d4>
100849344:     	ldr	x8, [x23]
100849348:     	add	x8, x8, #0x1
10084934c:     	str	x8, [x23]
100849350:     	ldr	x0, [x20, #0x38]
100849354:     	bl	0x10083ebbc <_popFrameStack>
100849358:     	ldr	x0, [sp, #0x58]
10084935c:     	ldr	x8, [x0]
100849360:     	subs	x8, x8, #0x1
100849364:     	str	x8, [x0]
100849368:     	b.eq	0x100849484 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1230>
10084936c:     	ldr	x8, [x24]
100849370:     	subs	x8, x8, #0x1
100849374:     	str	x8, [x24]
100849378:     	b.eq	0x1008494a0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x124c>
10084937c:     	ldr	x8, [x23]
100849380:     	subs	x8, x8, #0x1
100849384:     	str	x8, [x23]
100849388:     	b.eq	0x1008494c0 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x126c>
10084938c:     	cbnz	x26, 0x1008494d4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1280>
100849390:     	b	0x1008494f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12a0>
100849394:     	ldr	q0, [x20, #0x60]
100849398:     	stur	q0, [x29, #-0x70]
10084939c:     	ldr	x8, [x20, #0x70]
1008493a0:     	stur	x8, [x29, #-0x60]
1008493a4:     	stp	xzr, xzr, [x20, #0x68]
1008493a8:     	stur	xzr, [x20, #0x60]
1008493ac:     	mov	w28, #0x6a              ; =106
1008493b0:     	ldr	x9, [sp, #0x50]
1008493b4:     	ldur	q0, [x29, #-0x70]
1008493b8:     	str	q0, [sp, #0x80]
1008493bc:     	ldur	x8, [x29, #-0x60]
1008493c0:     	str	x8, [sp, #0x90]
1008493c4:     	stp	xzr, xzr, [x29, #-0x68]
1008493c8:     	stur	xzr, [x29, #-0x70]
1008493cc:     	cbz	x26, 0x1008493f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x11a0>
1008493d0:     	ldr	x8, [x26]
1008493d4:     	subs	x8, x8, #0x1
1008493d8:     	str	x8, [x26]
1008493dc:     	b.ne	0x1008493f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x11a0>
1008493e0:     	ldr	x8, [x26, #0x8]
1008493e4:     	ldr	x8, [x8, #0x30]
1008493e8:     	mov	x0, x26
1008493ec:     	blr	x8
1008493f0:     	ldr	x9, [sp, #0x50]
1008493f4:     	ldr	x8, [x9]
1008493f8:     	subs	x8, x8, #0x1
1008493fc:     	str	x8, [x9]
100849400:     	b.ne	0x100849414 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x11c0>
100849404:     	ldr	x8, [x9, #0x8]
100849408:     	ldr	x8, [x8, #0x30]
10084940c:     	mov	x0, x9
100849410:     	blr	x8
100849414:     	ldr	q0, [sp, #0x80]
100849418:     	stur	q0, [x29, #-0x70]
10084941c:     	ldr	x8, [sp, #0x90]
100849420:     	stur	x8, [x29, #-0x60]
100849424:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
100849428:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084942c:     	ldr	x2, [x8, #0x358]
100849430:     	sub	x1, x29, #0x70
100849434:     	mov	x0, x20
100849438:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084943c:     	ldur	x8, [x29, #-0x70]
100849440:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849444:     	ldr	x9, [x9, #0x388]
100849448:     	cmp	x8, x9
10084944c:     	b.eq	0x10084946c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1218>
100849450:     	cbz	x8, 0x10084946c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1218>
100849454:     	sub	x8, x29, #0x70
100849458:     	sub	x1, x29, #0x70
10084945c:     	orr	x2, x8, #0x8
100849460:     	add	x3, x8, #0x10
100849464:     	mov	x0, x20
100849468:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084946c:     	ldur	x1, [x29, #-0x68]
100849470:     	ldr	x0, [x20, #0x140]
100849474:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100849478:     	mov	x23, #0x0               ; =0
10084947c:     	mov	w28, #0x73              ; =115
100849480:     	b	0x100848448 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1f4>
100849484:     	ldr	x8, [x0, #0x8]
100849488:     	ldr	x8, [x8, #0x30]
10084948c:     	blr	x8
100849490:     	ldr	x8, [x24]
100849494:     	subs	x8, x8, #0x1
100849498:     	str	x8, [x24]
10084949c:     	b.ne	0x10084937c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1128>
1008494a0:     	ldr	x8, [x24, #0x8]
1008494a4:     	ldr	x8, [x8, #0x30]
1008494a8:     	mov	x0, x24
1008494ac:     	blr	x8
1008494b0:     	ldr	x8, [x23]
1008494b4:     	subs	x8, x8, #0x1
1008494b8:     	str	x8, [x23]
1008494bc:     	b.ne	0x10084938c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1138>
1008494c0:     	ldr	x8, [x23, #0x8]
1008494c4:     	ldr	x8, [x8, #0x30]
1008494c8:     	mov	x0, x23
1008494cc:     	blr	x8
1008494d0:     	cbz	x26, 0x1008494f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12a0>
1008494d4:     	ldr	x8, [x26]
1008494d8:     	subs	x8, x8, #0x1
1008494dc:     	str	x8, [x26]
1008494e0:     	b.ne	0x1008494f4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12a0>
1008494e4:     	ldr	x8, [x26, #0x8]
1008494e8:     	ldr	x8, [x8, #0x30]
1008494ec:     	mov	x0, x26
1008494f0:     	blr	x8
1008494f4:     	cbz	x27, 0x100849518 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12c4>
1008494f8:     	ldr	x8, [x27]
1008494fc:     	subs	x8, x8, #0x1
100849500:     	str	x8, [x27]
100849504:     	b.ne	0x100849518 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12c4>
100849508:     	ldr	x8, [x27, #0x8]
10084950c:     	ldr	x8, [x8, #0x30]
100849510:     	mov	x0, x27
100849514:     	blr	x8
100849518:     	cbz	x25, 0x10084953c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12e8>
10084951c:     	ldr	x8, [x25]
100849520:     	subs	x8, x8, #0x1
100849524:     	str	x8, [x25]
100849528:     	b.ne	0x10084953c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x12e8>
10084952c:     	ldr	x8, [x25, #0x8]
100849530:     	ldr	x8, [x8, #0x30]
100849534:     	mov	x0, x25
100849538:     	blr	x8
10084953c:     	ldr	x8, [x19]
100849540:     	subs	x8, x8, #0x1
100849544:     	str	x8, [x19]
100849548:     	b.ne	0x100848714 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x4c0>
10084954c:     	ldr	x8, [x19, #0x8]
100849550:     	ldr	x8, [x8, #0x30]
100849554:     	mov	x0, x19
100849558:     	blr	x8
10084955c:     	b	0x100848714 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x4c0>
100849560:     	ldr	q0, [x20, #0x60]
100849564:     	stur	q0, [x29, #-0x70]
100849568:     	ldr	x8, [x20, #0x70]
10084956c:     	stur	x8, [x29, #-0x60]
100849570:     	stp	xzr, xzr, [x20, #0x68]
100849574:     	stur	xzr, [x20, #0x60]
100849578:     	mov	w28, #0x6d              ; =109
10084957c:     	ldur	q0, [x29, #-0x70]
100849580:     	stur	q0, [x29, #-0x90]
100849584:     	ldur	x8, [x29, #-0x60]
100849588:     	stur	x8, [x29, #-0x80]
10084958c:     	stp	xzr, xzr, [x29, #-0x68]
100849590:     	stur	xzr, [x29, #-0x70]
100849594:     	str	x27, [sp, #0x48]
100849598:     	cbnz	x26, 0x1008491e4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf90>
10084959c:     	b	0x100849208 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xfb4>
1008495a0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008495a4:     	ldr	x2, [x8, #0x358]
1008495a8:     	sub	x1, x29, #0x70
1008495ac:     	mov	x0, x20
1008495b0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008495b4:     	ldur	x8, [x29, #-0x70]
1008495b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008495bc:     	ldr	x9, [x9, #0x388]
1008495c0:     	cmp	x8, x9
1008495c4:     	b.eq	0x1008495e4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1390>
1008495c8:     	cbz	x8, 0x1008495e4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1390>
1008495cc:     	sub	x8, x29, #0x70
1008495d0:     	sub	x1, x29, #0x70
1008495d4:     	orr	x2, x8, #0x8
1008495d8:     	add	x3, x8, #0x10
1008495dc:     	mov	x0, x20
1008495e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008495e4:     	ldur	x25, [x29, #-0x68]
1008495e8:     	ldr	x26, [x20, #0x140]
1008495ec:     	mov	w28, #0x71              ; =113
1008495f0:     	cmp	x26, x25
1008495f4:     	b.eq	0x100849730 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14dc>
1008495f8:     	cbz	x26, 0x100849730 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14dc>
1008495fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849600:     	ldr	x8, [x8, #0x388]
100849604:     	cmp	x26, x8
100849608:     	b.eq	0x100849730 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14dc>
10084960c:     	mov	x0, x26
100849610:     	mov	x8, x0
100849614:     	ldr	x0, [x0, #0x30]
100849618:     	cbz	x0, 0x100849644 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x13f0>
10084961c:     	cmp	x0, x25
100849620:     	b.ne	0x100849610 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x13bc>
100849624:     	str	xzr, [x8, #0x30]
100849628:     	ldr	x8, [x0]
10084962c:     	subs	x8, x8, #0x1
100849630:     	str	x8, [x0]
100849634:     	b.ne	0x100849644 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x13f0>
100849638:     	ldr	x8, [x0, #0x8]
10084963c:     	ldr	x8, [x8, #0x30]
100849640:     	blr	x8
100849644:     	ldr	x8, [x26]
100849648:     	add	x8, x8, #0x1
10084964c:     	str	x8, [x26]
100849650:     	ldr	x0, [x25, #0x30]
100849654:     	str	x26, [x25, #0x30]
100849658:     	cbz	x0, 0x100849678 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1424>
10084965c:     	ldr	x8, [x0]
100849660:     	subs	x8, x8, #0x1
100849664:     	str	x8, [x0]
100849668:     	b.ne	0x100849678 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1424>
10084966c:     	ldr	x8, [x0, #0x8]
100849670:     	ldr	x8, [x8, #0x30]
100849674:     	blr	x8
100849678:     	mov	w28, #0x71              ; =113
10084967c:     	ldr	x27, [sp, #0x48]
100849680:     	mov	x26, x27
100849684:     	ldr	x25, [sp, #0x38]
100849688:     	b	0x10084957c <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1328>
10084968c:     	ldr	q0, [x20, #0x60]
100849690:     	stur	q0, [x29, #-0x70]
100849694:     	ldr	x8, [x20, #0x70]
100849698:     	stur	x8, [x29, #-0x60]
10084969c:     	stp	xzr, xzr, [x20, #0x68]
1008496a0:     	stur	xzr, [x20, #0x60]
1008496a4:     	mov	w28, #0x72              ; =114
1008496a8:     	b	0x100849730 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14dc>
1008496ac:     	ldr	q0, [x20, #0x60]
1008496b0:     	stur	q0, [x29, #-0x70]
1008496b4:     	ldr	x8, [x20, #0x70]
1008496b8:     	stur	x8, [x29, #-0x60]
1008496bc:     	stp	xzr, xzr, [x20, #0x68]
1008496c0:     	stur	xzr, [x20, #0x60]
1008496c4:     	mov	w28, #0x71              ; =113
1008496c8:     	b	0x100849730 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x14dc>
1008496cc:     	ldr	q0, [x20, #0x60]
1008496d0:     	stur	q0, [x29, #-0x70]
1008496d4:     	ldr	x8, [x20, #0x70]
1008496d8:     	stur	x8, [x29, #-0x60]
1008496dc:     	stp	xzr, xzr, [x20, #0x68]
1008496e0:     	stur	xzr, [x20, #0x60]
1008496e4:     	ldr	x8, [x27]
1008496e8:     	subs	x8, x8, #0x1
1008496ec:     	str	x8, [x27]
1008496f0:     	b.ne	0x1008492d4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1080>
1008496f4:     	ldr	x8, [x27, #0x8]
1008496f8:     	ldr	x8, [x8, #0x30]
1008496fc:     	mov	x0, x27
100849700:     	blr	x8
100849704:     	b	0x1008492d4 <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0x1080>
100849708:     	str	xzr, [x20, #0x90]
10084970c:     	mov	x0, x20
100849710:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
100849714:     	ldr	x8, [x20, #0x60]
100849718:     	stur	x8, [x29, #-0x70]
10084971c:     	ldur	q0, [x20, #0x68]
100849720:     	stur	q0, [x29, #-0x68]
100849724:     	stp	xzr, xzr, [x20, #0x60]
100849728:     	stur	xzr, [x20, #0x70]
10084972c:     	mov	w28, #0x6d              ; =109
100849730:     	ldr	x26, [sp, #0x48]
100849734:     	ldr	x25, [sp, #0x38]
100849738:     	b	0x1008491cc <_impl_backend$services$custom_provider_agent_review$$$function__6__agent_profile_dimension_values+0xf78>

000000010084973c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis>:
10084973c:     	stp	x28, x27, [sp, #-0x60]!
100849740:     	stp	x26, x25, [sp, #0x10]
100849744:     	stp	x24, x23, [sp, #0x20]
100849748:     	stp	x22, x21, [sp, #0x30]
10084974c:     	stp	x20, x19, [sp, #0x40]
100849750:     	stp	x29, x30, [sp, #0x50]
100849754:     	add	x29, sp, #0x50
100849758:     	sub	sp, sp, #0x350
10084975c:     	mov	x19, x2
100849760:     	mov	x24, x0
100849764:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849768:     	ldr	x8, [x8, #0x10]
10084976c:     	ldr	x8, [x8]
100849770:     	stur	x8, [x29, #-0x68]
100849774:     	ldr	x0, [x2]
100849778:     	bl	0x102408a88 <_Nuitka_Cell_New1>
10084977c:     	str	x0, [sp, #0x220]
100849780:     	ldp	x26, x25, [x19, #0x8]
100849784:     	ldp	x22, x21, [x19, #0x18]
100849788:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10084978c:     	str	x0, [sp, #0x218]
100849790:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100849794:     	mov	x28, x0
100849798:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10084979c:     	mov	x27, x0
1008497a0:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
1008497a4:     	mov	x20, x0
1008497a8:     	stp	xzr, xzr, [x29, #-0xb0]
1008497ac:     	stur	xzr, [x29, #-0xa0]
1008497b0:     	mov	x0, x24
1008497b4:     	mov	x1, #0x0                ; =0
1008497b8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1008497bc:     	str	x0, [sp, #0x228]
1008497c0:     	mov	x0, x24
1008497c4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008497c8:     	str	x0, [sp, #0x208]
1008497cc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008497d0:     	ldr	x23, [x8, #0x218]
1008497d4:     	cbz	x23, 0x100849814 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd8>
1008497d8:     	ldr	x8, [x23]
1008497dc:     	cmp	x8, #0x2
1008497e0:     	b.lt	0x1008497f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb4>
1008497e4:     	sub	x8, x8, #0x1
1008497e8:     	str	x8, [x23]
1008497ec:     	b	0x100849814 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd8>
1008497f0:     	ldr	x9, [x23, #0x10]
1008497f4:     	cbz	x9, 0x10084983c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x100>
1008497f8:     	subs	x8, x8, #0x1
1008497fc:     	str	x8, [x23]
100849800:     	b.ne	0x100849814 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd8>
100849804:     	ldr	x8, [x23, #0x8]
100849808:     	ldr	x8, [x8, #0x30]
10084980c:     	mov	x0, x23
100849810:     	blr	x8
100849814:     	adrp	x19, 0x102606000 <__MergedGlobals.82+0x288>
100849818:     	add	x19, x19, #0x1c8
10084981c:     	ldr	x1, [x19]
100849820:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100849824:     	ldr	x2, [x8, #0xb20]
100849828:     	mov	x0, x24
10084982c:     	mov	w3, #0xf0               ; =240
100849830:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100849834:     	mov	x23, x0
100849838:     	str	x0, [x19, #0x50]
10084983c:     	ldr	x9, [x24, #0x38]
100849840:     	add	x10, x23, #0x58
100849844:     	ldr	x8, [x9, #0x8]
100849848:     	str	x8, [x23, #0x88]
10084984c:     	str	x10, [x9, #0x8]
100849850:     	cbz	x8, 0x10084989c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x160>
100849854:     	ldrb	w9, [x8, #0x45]
100849858:     	cmp	w9, #0x1
10084985c:     	b.eq	0x10084987c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x140>
100849860:     	ldr	x9, [x8, #0x38]
100849864:     	ldr	x10, [x8, #0x20]
100849868:     	ldrsw	x11, [x10, #0xa8]
10084986c:     	add	x10, x10, x11, lsl #1
100849870:     	add	x10, x10, #0xb8
100849874:     	cmp	x9, x10
100849878:     	b.lo	0x10084989c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x160>
10084987c:     	ldr	x9, [x23, #0x80]
100849880:     	cbz	x9, 0x10084989c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x160>
100849884:     	ldr	x8, [x8, #0x28]
100849888:     	str	x8, [x9, #0x10]
10084988c:     	cbz	x8, 0x10084989c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x160>
100849890:     	ldr	x9, [x8]
100849894:     	add	x9, x9, #0x1
100849898:     	str	x9, [x8]
10084989c:     	str	wzr, [x23, #0x40]
1008498a0:     	ldr	x8, [x23]
1008498a4:     	add	x8, x8, #0x1
1008498a8:     	str	x8, [x23]
1008498ac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008498b0:     	add	x8, x8, #0xf78
1008498b4:     	ldr	x2, [x8, #0x160]
1008498b8:     	mov	x0, x24
1008498bc:     	mov	x1, x26
1008498c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008498c4:     	stp	x27, x20, [sp, #0x1e0]
1008498c8:     	str	x28, [sp, #0x1d8]
1008498cc:     	stp	x26, x24, [sp, #0x1f8]
1008498d0:     	str	x21, [sp, #0x180]
1008498d4:     	str	x22, [sp, #0x210]
1008498d8:     	str	x25, [sp, #0x1f0]
1008498dc:     	cbz	x0, 0x10084991c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e0>
1008498e0:     	mov	x19, x0
1008498e4:     	mov	w8, #0x7f               ; =127
1008498e8:     	str	w8, [x23, #0x28]
1008498ec:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008498f0:     	ldr	x2, [x8, #0x380]
1008498f4:     	mov	x0, x24
1008498f8:     	mov	x1, x19
1008498fc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100849900:     	mov	x20, x0
100849904:     	ldr	x8, [x19]
100849908:     	subs	x8, x8, #0x1
10084990c:     	str	x8, [x19]
100849910:     	b.eq	0x100849934 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f8>
100849914:     	cbnz	x20, 0x100849948 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x20c>
100849918:     	b	0x10084a3f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xcb4>
10084991c:     	mov	x12, #0x0               ; =0
100849920:     	mov	x13, #0x0               ; =0
100849924:     	mov	x15, #0x0               ; =0
100849928:     	mov	x16, #0x0               ; =0
10084992c:     	mov	x17, #0x0               ; =0
100849930:     	b	0x10084a408 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xccc>
100849934:     	ldr	x8, [x19, #0x8]
100849938:     	ldr	x8, [x8, #0x30]
10084993c:     	mov	x0, x19
100849940:     	blr	x8
100849944:     	cbz	x20, 0x10084a3f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xcb4>
100849948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084994c:     	ldr	x8, [x8, #0x3a0]
100849950:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849954:     	ldr	x9, [x9, #0x380]
100849958:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084995c:     	ldr	x27, [x27, #0x388]
100849960:     	cmp	x20, x8
100849964:     	b.eq	0x100849a94 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x358>
100849968:     	cmp	x20, x9
10084996c:     	b.eq	0x100849a60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x324>
100849970:     	cmp	x20, x27
100849974:     	b.eq	0x100849a60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x324>
100849978:     	ldr	x8, [x20, #0x8]
10084997c:     	ldr	x9, [x8, #0x60]
100849980:     	cbz	x9, 0x10084999c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x260>
100849984:     	ldr	x9, [x9, #0x48]
100849988:     	cbz	x9, 0x10084999c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x260>
10084998c:     	mov	x0, x20
100849990:     	blr	x9
100849994:     	sxtw	x0, w0
100849998:     	b	0x1008499d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x294>
10084999c:     	ldr	x9, [x8, #0x70]
1008499a0:     	cbz	x9, 0x1008499b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27c>
1008499a4:     	ldr	x9, [x9]
1008499a8:     	cbz	x9, 0x1008499b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27c>
1008499ac:     	mov	x0, x20
1008499b0:     	blr	x9
1008499b4:     	b	0x1008499d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x294>
1008499b8:     	ldr	x8, [x8, #0x68]
1008499bc:     	cbz	x8, 0x100849a98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35c>
1008499c0:     	ldr	x8, [x8]
1008499c4:     	cbz	x8, 0x100849a98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35c>
1008499c8:     	mov	x0, x20
1008499cc:     	blr	x8
1008499d0:     	cmp	x0, #0x0
1008499d4:     	b.gt	0x100849a98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35c>
1008499d8:     	cbz	x0, 0x100849a60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x324>
1008499dc:     	ldr	q0, [x24, #0x60]
1008499e0:     	stur	q0, [x29, #-0xb0]
1008499e4:     	ldr	x8, [x24, #0x70]
1008499e8:     	stur	x8, [x29, #-0xa0]
1008499ec:     	stp	xzr, xzr, [x24, #0x68]
1008499f0:     	str	xzr, [x24, #0x60]
1008499f4:     	ldr	x8, [x20]
1008499f8:     	subs	x8, x8, #0x1
1008499fc:     	str	x8, [x20]
100849a00:     	b.ne	0x100849a14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2d8>
100849a04:     	ldr	x8, [x20, #0x8]
100849a08:     	ldr	x8, [x8, #0x30]
100849a0c:     	mov	x0, x20
100849a10:     	blr	x8
100849a14:     	mov	x12, #0x0               ; =0
100849a18:     	mov	x13, #0x0               ; =0
100849a1c:     	mov	x15, #0x0               ; =0
100849a20:     	mov	x16, #0x0               ; =0
100849a24:     	mov	x17, #0x0               ; =0
100849a28:     	mov	x0, #0x0                ; =0
100849a2c:     	mov	x2, #0x0                ; =0
100849a30:     	stp	xzr, xzr, [sp, #0x1c8]
100849a34:     	str	xzr, [sp, #0x1c0]
100849a38:     	mov	x27, #0x0               ; =0
100849a3c:     	mov	x14, #0x0               ; =0
100849a40:     	mov	x10, #0x0               ; =0
100849a44:     	mov	x11, #0x0               ; =0
100849a48:     	mov	x26, #0x0               ; =0
100849a4c:     	mov	x25, #0x0               ; =0
100849a50:     	mov	x9, #0x0                ; =0
100849a54:     	str	xzr, [sp, #0x188]
100849a58:     	mov	x28, #0x0               ; =0
100849a5c:     	b	0x10084a450 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd14>
100849a60:     	ldr	x8, [x20]
100849a64:     	subs	x8, x8, #0x1
100849a68:     	str	x8, [x20]
100849a6c:     	b.ne	0x100849a80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x344>
100849a70:     	ldr	x8, [x20, #0x8]
100849a74:     	ldr	x8, [x8, #0x30]
100849a78:     	mov	x0, x20
100849a7c:     	blr	x8
100849a80:     	mov	x0, x24
100849a84:     	mov	x1, #0x0                ; =0
100849a88:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100849a8c:     	mov	x20, x0
100849a90:     	b	0x100849a98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35c>
100849a94:     	mov	x20, x8
100849a98:     	mov	x0, x20
100849a9c:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
100849aa0:     	mov	x19, x0
100849aa4:     	ldr	x8, [x20]
100849aa8:     	subs	x8, x8, #0x1
100849aac:     	str	x8, [x20]
100849ab0:     	b.ne	0x100849ac4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x388>
100849ab4:     	ldr	x8, [x20, #0x8]
100849ab8:     	ldr	x8, [x8, #0x30]
100849abc:     	mov	x0, x20
100849ac0:     	blr	x8
100849ac4:     	cbz	x19, 0x10084a3f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xcb4>
100849ac8:     	mov	x21, #0x0               ; =0
100849acc:     	mov	x20, #0x0               ; =0
100849ad0:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849ad4:     	ldr	x22, [x22, #0x98]
100849ad8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
100849adc:     	adrp	x26, 0x102606000 <__MergedGlobals.82+0x288>
100849ae0:     	str	x21, [sp, #0x188]
100849ae4:     	b	0x100849b04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c8>
100849ae8:     	ldr	x8, [x20]
100849aec:     	add	x8, x8, #0x1
100849af0:     	str	x8, [x20]
100849af4:     	mov	x0, x20
100849af8:     	mov	x1, x22
100849afc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100849b00:     	cbnz	w0, 0x100849b78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x43c>
100849b04:     	mov	x28, x20
100849b08:     	ldr	x8, [x19, #0x8]
100849b0c:     	ldr	x8, [x8, #0xe0]
100849b10:     	cbz	x8, 0x10084adc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1688>
100849b14:     	mov	x0, x19
100849b18:     	blr	x8
100849b1c:     	cbz	x0, 0x10084add4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1698>
100849b20:     	mov	x20, x0
100849b24:     	cbz	x28, 0x100849ae8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3ac>
100849b28:     	ldr	x8, [x28]
100849b2c:     	subs	x8, x8, #0x1
100849b30:     	str	x8, [x28]
100849b34:     	b.ne	0x100849b48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x40c>
100849b38:     	ldr	x8, [x28, #0x8]
100849b3c:     	ldr	x8, [x8, #0x30]
100849b40:     	mov	x0, x28
100849b44:     	blr	x8
100849b48:     	ldr	x8, [x20]
100849b4c:     	add	x8, x8, #0x1
100849b50:     	str	x8, [x20]
100849b54:     	ldr	x8, [x28]
100849b58:     	subs	x8, x8, #0x1
100849b5c:     	str	x8, [x28]
100849b60:     	b.ne	0x100849af4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3b8>
100849b64:     	ldr	x8, [x28, #0x8]
100849b68:     	ldr	x8, [x8, #0x30]
100849b6c:     	mov	x0, x28
100849b70:     	blr	x8
100849b74:     	b	0x100849af4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3b8>
100849b78:     	cmn	w0, #0x1
100849b7c:     	b.eq	0x10084ac80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1544>
100849b80:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100849b84:     	add	x8, x8, #0xf78
100849b88:     	ldr	x2, [x8, #0x160]
100849b8c:     	mov	x0, x24
100849b90:     	mov	x1, x20
100849b94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100849b98:     	cbz	x0, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849b9c:     	mov	x26, x0
100849ba0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100849ba4:     	ldr	x21, [x8, #0x388]
100849ba8:     	mov	x0, x24
100849bac:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100849bb0:     	mov	x25, x0
100849bb4:     	mov	w8, #0x83               ; =131
100849bb8:     	str	w8, [x23, #0x28]
100849bbc:     	stp	x21, x0, [x29, #-0x90]
100849bc0:     	sub	x2, x29, #0x90
100849bc4:     	mov	x0, x24
100849bc8:     	mov	x1, x26
100849bcc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100849bd0:     	mov	x21, x0
100849bd4:     	ldr	x8, [x26]
100849bd8:     	subs	x8, x8, #0x1
100849bdc:     	str	x8, [x26]
100849be0:     	b.eq	0x100849c04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4c8>
100849be4:     	ldr	x8, [x25]
100849be8:     	subs	x8, x8, #0x1
100849bec:     	str	x8, [x25]
100849bf0:     	b.eq	0x100849c24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e8>
100849bf4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849bf8:     	ldr	x28, [x28, #0x3a0]
100849bfc:     	cbnz	x21, 0x100849c40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x504>
100849c00:     	b	0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849c04:     	ldr	x8, [x26, #0x8]
100849c08:     	ldr	x8, [x8, #0x30]
100849c0c:     	mov	x0, x26
100849c10:     	blr	x8
100849c14:     	ldr	x8, [x25]
100849c18:     	subs	x8, x8, #0x1
100849c1c:     	str	x8, [x25]
100849c20:     	b.ne	0x100849bf4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4b8>
100849c24:     	ldr	x8, [x25, #0x8]
100849c28:     	ldr	x8, [x8, #0x30]
100849c2c:     	mov	x0, x25
100849c30:     	blr	x8
100849c34:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849c38:     	ldr	x28, [x28, #0x3a0]
100849c3c:     	cbz	x21, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849c40:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100849c44:     	add	x8, x8, #0xf78
100849c48:     	ldr	x2, [x8, #0x160]
100849c4c:     	mov	x0, x24
100849c50:     	mov	x1, x21
100849c54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100849c58:     	mov	x25, x0
100849c5c:     	ldr	x8, [x21]
100849c60:     	subs	x8, x8, #0x1
100849c64:     	str	x8, [x21]
100849c68:     	b.ne	0x100849c7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x540>
100849c6c:     	ldr	x8, [x21, #0x8]
100849c70:     	ldr	x8, [x8, #0x30]
100849c74:     	mov	x0, x21
100849c78:     	blr	x8
100849c7c:     	cbz	x25, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849c80:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100849c84:     	ldr	x21, [x8, #0x390]
100849c88:     	mov	x0, x24
100849c8c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100849c90:     	mov	x26, x0
100849c94:     	mov	w8, #0x83               ; =131
100849c98:     	str	w8, [x23, #0x28]
100849c9c:     	stp	x21, x0, [x29, #-0x90]
100849ca0:     	sub	x2, x29, #0x90
100849ca4:     	mov	x0, x24
100849ca8:     	mov	x1, x25
100849cac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100849cb0:     	mov	x21, x0
100849cb4:     	ldr	x8, [x25]
100849cb8:     	subs	x8, x8, #0x1
100849cbc:     	str	x8, [x25]
100849cc0:     	b.eq	0x100849cdc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5a0>
100849cc4:     	ldr	x8, [x26]
100849cc8:     	subs	x8, x8, #0x1
100849ccc:     	str	x8, [x26]
100849cd0:     	b.eq	0x100849cfc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0>
100849cd4:     	cbnz	x21, 0x100849d10 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d4>
100849cd8:     	b	0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849cdc:     	ldr	x8, [x25, #0x8]
100849ce0:     	ldr	x8, [x8, #0x30]
100849ce4:     	mov	x0, x25
100849ce8:     	blr	x8
100849cec:     	ldr	x8, [x26]
100849cf0:     	subs	x8, x8, #0x1
100849cf4:     	str	x8, [x26]
100849cf8:     	b.ne	0x100849cd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x598>
100849cfc:     	ldr	x8, [x26, #0x8]
100849d00:     	ldr	x8, [x8, #0x30]
100849d04:     	mov	x0, x26
100849d08:     	blr	x8
100849d0c:     	cbz	x21, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849d10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100849d14:     	add	x8, x8, #0xf78
100849d18:     	ldr	x2, [x8, #0x160]
100849d1c:     	mov	x0, x24
100849d20:     	mov	x1, x21
100849d24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100849d28:     	mov	x25, x0
100849d2c:     	ldr	x8, [x21]
100849d30:     	subs	x8, x8, #0x1
100849d34:     	str	x8, [x21]
100849d38:     	b.ne	0x100849d4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x610>
100849d3c:     	ldr	x8, [x21, #0x8]
100849d40:     	ldr	x8, [x8, #0x30]
100849d44:     	mov	x0, x21
100849d48:     	blr	x8
100849d4c:     	cbz	x25, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849d50:     	mov	w8, #0x83               ; =131
100849d54:     	str	w8, [x23, #0x28]
100849d58:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100849d5c:     	ldr	x2, [x8, #0x2e8]
100849d60:     	mov	x0, x24
100849d64:     	mov	x1, x25
100849d68:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100849d6c:     	mov	x21, x0
100849d70:     	ldr	x8, [x25]
100849d74:     	subs	x8, x8, #0x1
100849d78:     	str	x8, [x25]
100849d7c:     	b.ne	0x100849d90 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x654>
100849d80:     	ldr	x8, [x25, #0x8]
100849d84:     	ldr	x8, [x8, #0x30]
100849d88:     	mov	x0, x25
100849d8c:     	blr	x8
100849d90:     	cbz	x21, 0x10084ad64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1628>
100849d94:     	cmp	x21, x28
100849d98:     	b.eq	0x100849dd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69c>
100849d9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849da0:     	ldr	x8, [x8, #0x380]
100849da4:     	cmp	x21, x8
100849da8:     	b.eq	0x100849e20 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e4>
100849dac:     	cmp	x21, x27
100849db0:     	b.eq	0x100849e20 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e4>
100849db4:     	ldr	x8, [x21, #0x8]
100849db8:     	ldr	x9, [x8, #0x60]
100849dbc:     	cbz	x9, 0x100849de0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a4>
100849dc0:     	ldr	x9, [x9, #0x48]
100849dc4:     	cbz	x9, 0x100849de0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a4>
100849dc8:     	mov	x0, x21
100849dcc:     	blr	x9
100849dd0:     	sxtw	x0, w0
100849dd4:     	b	0x100849e14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d8>
100849dd8:     	mov	x21, x28
100849ddc:     	b	0x100849e58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x71c>
100849de0:     	ldr	x9, [x8, #0x70]
100849de4:     	cbz	x9, 0x100849dfc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c0>
100849de8:     	ldr	x9, [x9]
100849dec:     	cbz	x9, 0x100849dfc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c0>
100849df0:     	mov	x0, x21
100849df4:     	blr	x9
100849df8:     	b	0x100849e14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d8>
100849dfc:     	ldr	x8, [x8, #0x68]
100849e00:     	cbz	x8, 0x100849e58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x71c>
100849e04:     	ldr	x8, [x8]
100849e08:     	cbz	x8, 0x100849e58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x71c>
100849e0c:     	mov	x0, x21
100849e10:     	blr	x8
100849e14:     	cmp	x0, #0x0
100849e18:     	b.gt	0x100849e58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x71c>
100849e1c:     	cbnz	x0, 0x10084b7e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x20a8>
100849e20:     	ldr	x8, [x21]
100849e24:     	subs	x8, x8, #0x1
100849e28:     	str	x8, [x21]
100849e2c:     	b.ne	0x100849e40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x704>
100849e30:     	ldr	x8, [x21, #0x8]
100849e34:     	ldr	x8, [x8, #0x30]
100849e38:     	mov	x0, x21
100849e3c:     	blr	x8
100849e40:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100849e44:     	add	x8, x8, #0xf78
100849e48:     	ldr	x21, [x8, #0x48]
100849e4c:     	ldr	x8, [x21]
100849e50:     	add	x8, x8, #0x1
100849e54:     	str	x8, [x21]
100849e58:     	mov	x0, x21
100849e5c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100849e60:     	mov	x25, x0
100849e64:     	ldr	x8, [x21]
100849e68:     	subs	x8, x8, #0x1
100849e6c:     	str	x8, [x21]
100849e70:     	b.ne	0x100849e84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x748>
100849e74:     	ldr	x8, [x21, #0x8]
100849e78:     	ldr	x8, [x8, #0x30]
100849e7c:     	mov	x0, x21
100849e80:     	blr	x8
100849e84:     	cbz	x25, 0x10084ada4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1668>
100849e88:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100849e8c:     	ldr	x2, [x8, #0x240]
100849e90:     	mov	x0, x24
100849e94:     	mov	x1, x25
100849e98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100849e9c:     	mov	x26, x0
100849ea0:     	ldr	x8, [x25]
100849ea4:     	subs	x8, x8, #0x1
100849ea8:     	str	x8, [x25]
100849eac:     	b.ne	0x100849ec0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x784>
100849eb0:     	ldr	x8, [x25, #0x8]
100849eb4:     	ldr	x8, [x8, #0x30]
100849eb8:     	mov	x0, x25
100849ebc:     	blr	x8
100849ec0:     	cbz	x26, 0x10084ada4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1668>
100849ec4:     	mov	w8, #0x82               ; =130
100849ec8:     	str	w8, [x23, #0x28]
100849ecc:     	mov	x0, x24
100849ed0:     	mov	x1, x26
100849ed4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100849ed8:     	mov	x21, x0
100849edc:     	ldr	x8, [x26]
100849ee0:     	subs	x8, x8, #0x1
100849ee4:     	str	x8, [x26]
100849ee8:     	b.ne	0x100849efc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x7c0>
100849eec:     	ldr	x8, [x26, #0x8]
100849ef0:     	ldr	x8, [x8, #0x30]
100849ef4:     	mov	x0, x26
100849ef8:     	blr	x8
100849efc:     	cbz	x21, 0x10084ada4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1668>
100849f00:     	ldr	x0, [sp, #0x188]
100849f04:     	cbz	x0, 0x100849f24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x7e8>
100849f08:     	ldr	x8, [x0]
100849f0c:     	subs	x8, x8, #0x1
100849f10:     	str	x8, [x0]
100849f14:     	b.ne	0x100849f24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x7e8>
100849f18:     	ldr	x8, [x0, #0x8]
100849f1c:     	ldr	x8, [x8, #0x30]
100849f20:     	blr	x8
100849f24:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100849f28:     	add	x8, x8, #0xf78
100849f2c:     	ldr	x2, [x8, #0x160]
100849f30:     	mov	x0, x24
100849f34:     	mov	x1, x20
100849f38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100849f3c:     	cbz	x0, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
100849f40:     	mov	x26, x0
100849f44:     	mov	w8, #0x88               ; =136
100849f48:     	str	w8, [x23, #0x28]
100849f4c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100849f50:     	ldr	x2, [x8, #0x398]
100849f54:     	mov	x0, x24
100849f58:     	mov	x1, x26
100849f5c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100849f60:     	mov	x25, x0
100849f64:     	ldr	x8, [x26]
100849f68:     	subs	x8, x8, #0x1
100849f6c:     	str	x8, [x26]
100849f70:     	b.ne	0x100849f84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x848>
100849f74:     	ldr	x8, [x26, #0x8]
100849f78:     	ldr	x8, [x8, #0x30]
100849f7c:     	mov	x0, x26
100849f80:     	blr	x8
100849f84:     	cbz	x25, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
100849f88:     	cmp	x25, x28
100849f8c:     	b.eq	0x100849fcc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x890>
100849f90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100849f94:     	ldr	x8, [x8, #0x380]
100849f98:     	cmp	x25, x8
100849f9c:     	b.eq	0x10084a014 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8d8>
100849fa0:     	cmp	x25, x27
100849fa4:     	b.eq	0x10084a014 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8d8>
100849fa8:     	ldr	x8, [x25, #0x8]
100849fac:     	ldr	x9, [x8, #0x60]
100849fb0:     	cbz	x9, 0x100849fd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x898>
100849fb4:     	ldr	x9, [x9, #0x48]
100849fb8:     	cbz	x9, 0x100849fd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x898>
100849fbc:     	mov	x0, x25
100849fc0:     	blr	x9
100849fc4:     	sxtw	x0, w0
100849fc8:     	b	0x10084a008 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8cc>
100849fcc:     	mov	x25, x28
100849fd0:     	b	0x10084a04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x910>
100849fd4:     	ldr	x9, [x8, #0x70]
100849fd8:     	cbz	x9, 0x100849ff0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8b4>
100849fdc:     	ldr	x9, [x9]
100849fe0:     	cbz	x9, 0x100849ff0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8b4>
100849fe4:     	mov	x0, x25
100849fe8:     	blr	x9
100849fec:     	b	0x10084a008 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8cc>
100849ff0:     	ldr	x8, [x8, #0x68]
100849ff4:     	cbz	x8, 0x10084a04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x910>
100849ff8:     	ldr	x8, [x8]
100849ffc:     	cbz	x8, 0x10084a04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x910>
10084a000:     	mov	x0, x25
10084a004:     	blr	x8
10084a008:     	cmp	x0, #0x0
10084a00c:     	b.gt	0x10084a04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x910>
10084a010:     	cbnz	x0, 0x10084b820 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x20e4>
10084a014:     	ldr	x8, [x25]
10084a018:     	subs	x8, x8, #0x1
10084a01c:     	str	x8, [x25]
10084a020:     	b.ne	0x10084a034 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x8f8>
10084a024:     	ldr	x8, [x25, #0x8]
10084a028:     	ldr	x8, [x8, #0x30]
10084a02c:     	mov	x0, x25
10084a030:     	blr	x8
10084a034:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084a038:     	add	x8, x8, #0xf78
10084a03c:     	ldr	x25, [x8, #0x48]
10084a040:     	ldr	x8, [x25]
10084a044:     	add	x8, x8, #0x1
10084a048:     	str	x8, [x25]
10084a04c:     	mov	x0, x25
10084a050:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084a054:     	mov	x26, x0
10084a058:     	ldr	x8, [x25]
10084a05c:     	subs	x8, x8, #0x1
10084a060:     	str	x8, [x25]
10084a064:     	b.ne	0x10084a078 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x93c>
10084a068:     	ldr	x8, [x25, #0x8]
10084a06c:     	ldr	x8, [x8, #0x30]
10084a070:     	mov	x0, x25
10084a074:     	blr	x8
10084a078:     	cbz	x26, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
10084a07c:     	mov	x28, x27
10084a080:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084a084:     	ldr	x2, [x8, #0x240]
10084a088:     	mov	x0, x24
10084a08c:     	mov	x1, x26
10084a090:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084a094:     	mov	x27, x0
10084a098:     	ldr	x8, [x26]
10084a09c:     	subs	x8, x8, #0x1
10084a0a0:     	str	x8, [x26]
10084a0a4:     	b.ne	0x10084a0b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x97c>
10084a0a8:     	ldr	x8, [x26, #0x8]
10084a0ac:     	ldr	x8, [x8, #0x30]
10084a0b0:     	mov	x0, x26
10084a0b4:     	blr	x8
10084a0b8:     	cbz	x27, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
10084a0bc:     	mov	w8, #0x88               ; =136
10084a0c0:     	str	w8, [x23, #0x28]
10084a0c4:     	mov	x0, x24
10084a0c8:     	mov	x1, x27
10084a0cc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084a0d0:     	mov	x25, x0
10084a0d4:     	ldr	x8, [x27]
10084a0d8:     	subs	x8, x8, #0x1
10084a0dc:     	str	x8, [x27]
10084a0e0:     	b.ne	0x10084a0f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x9b8>
10084a0e4:     	ldr	x8, [x27, #0x8]
10084a0e8:     	ldr	x8, [x8, #0x30]
10084a0ec:     	mov	x0, x27
10084a0f0:     	blr	x8
10084a0f4:     	cbz	x25, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
10084a0f8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084a0fc:     	ldr	x2, [x8, #0x248]
10084a100:     	mov	x0, x24
10084a104:     	mov	x1, x25
10084a108:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084a10c:     	mov	x26, x0
10084a110:     	ldr	x8, [x25]
10084a114:     	subs	x8, x8, #0x1
10084a118:     	str	x8, [x25]
10084a11c:     	b.ne	0x10084a130 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x9f4>
10084a120:     	ldr	x8, [x25, #0x8]
10084a124:     	ldr	x8, [x8, #0x30]
10084a128:     	mov	x0, x25
10084a12c:     	blr	x8
10084a130:     	ldr	x27, [sp, #0x218]
10084a134:     	cbz	x26, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
10084a138:     	mov	w8, #0x88               ; =136
10084a13c:     	str	w8, [x23, #0x28]
10084a140:     	mov	x0, x24
10084a144:     	mov	x1, x26
10084a148:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084a14c:     	mov	x25, x0
10084a150:     	ldr	x8, [x26]
10084a154:     	subs	x8, x8, #0x1
10084a158:     	str	x8, [x26]
10084a15c:     	b.ne	0x10084a170 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xa34>
10084a160:     	ldr	x8, [x26, #0x8]
10084a164:     	ldr	x8, [x8, #0x30]
10084a168:     	mov	x0, x26
10084a16c:     	blr	x8
10084a170:     	cbz	x25, 0x10084ad84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1648>
10084a174:     	ldr	x0, [x27, #0x10]
10084a178:     	str	x25, [x27, #0x10]
10084a17c:     	cbz	x0, 0x10084a19c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xa60>
10084a180:     	ldr	x8, [x0]
10084a184:     	subs	x8, x8, #0x1
10084a188:     	str	x8, [x0]
10084a18c:     	b.ne	0x10084a19c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xa60>
10084a190:     	ldr	x8, [x0, #0x8]
10084a194:     	ldr	x8, [x8, #0x30]
10084a198:     	blr	x8
10084a19c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084a1a0:     	ldr	x8, [x8, #0x3a0]
10084a1a4:     	cmp	x21, x8
10084a1a8:     	b.eq	0x10084a224 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xae8>
10084a1ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084a1b0:     	ldr	x8, [x8, #0x380]
10084a1b4:     	cmp	x21, x8
10084a1b8:     	b.eq	0x10084a364 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc28>
10084a1bc:     	cmp	x21, x28
10084a1c0:     	b.eq	0x10084a364 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc28>
10084a1c4:     	ldr	x8, [x21, #0x8]
10084a1c8:     	ldr	x9, [x8, #0x60]
10084a1cc:     	cbz	x9, 0x10084a1e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xaac>
10084a1d0:     	ldr	x9, [x9, #0x48]
10084a1d4:     	cbz	x9, 0x10084a1e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xaac>
10084a1d8:     	mov	x0, x21
10084a1dc:     	blr	x9
10084a1e0:     	sxtw	x0, w0
10084a1e4:     	b	0x10084a21c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xae0>
10084a1e8:     	ldr	x9, [x8, #0x70]
10084a1ec:     	cbz	x9, 0x10084a204 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xac8>
10084a1f0:     	ldr	x9, [x9]
10084a1f4:     	cbz	x9, 0x10084a204 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xac8>
10084a1f8:     	mov	x0, x21
10084a1fc:     	blr	x9
10084a200:     	b	0x10084a21c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xae0>
10084a204:     	ldr	x8, [x8, #0x68]
10084a208:     	cbz	x8, 0x10084a224 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xae8>
10084a20c:     	ldr	x8, [x8]
10084a210:     	cbz	x8, 0x10084a224 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xae8>
10084a214:     	mov	x0, x21
10084a218:     	blr	x8
10084a21c:     	cmp	x0, #0x0
10084a220:     	b.le	0x10084a360 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc24>
10084a224:     	ldr	x0, [x27, #0x10]
10084a228:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084a22c:     	ldr	x8, [x8, #0x3a0]
10084a230:     	cmp	x0, x8
10084a234:     	b.eq	0x10084a2a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb68>
10084a238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084a23c:     	ldr	x8, [x8, #0x380]
10084a240:     	cmp	x0, x8
10084a244:     	b.eq	0x10084a364 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc28>
10084a248:     	cmp	x0, x28
10084a24c:     	b.eq	0x10084a364 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc28>
10084a250:     	ldr	x8, [x0, #0x8]
10084a254:     	ldr	x9, [x8, #0x60]
10084a258:     	cbz	x9, 0x10084a270 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb34>
10084a25c:     	ldr	x9, [x9, #0x48]
10084a260:     	cbz	x9, 0x10084a270 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb34>
10084a264:     	blr	x9
10084a268:     	sxtw	x0, w0
10084a26c:     	b	0x10084a29c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb60>
10084a270:     	ldr	x9, [x8, #0x70]
10084a274:     	cbz	x9, 0x10084a288 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb4c>
10084a278:     	ldr	x9, [x9]
10084a27c:     	cbz	x9, 0x10084a288 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb4c>
10084a280:     	blr	x9
10084a284:     	b	0x10084a29c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb60>
10084a288:     	ldr	x8, [x8, #0x68]
10084a28c:     	cbz	x8, 0x10084a2a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb68>
10084a290:     	ldr	x8, [x8]
10084a294:     	cbz	x8, 0x10084a2a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xb68>
10084a298:     	blr	x8
10084a29c:     	cmp	x0, #0x0
10084a2a0:     	b.le	0x10084a360 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc24>
10084a2a4:     	ldr	x25, [sp, #0x228]
10084a2a8:     	cbz	x25, 0x10084b5fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ec0>
10084a2ac:     	mov	x0, x24
10084a2b0:     	mov	w1, #0x2                ; =2
10084a2b4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084a2b8:     	mov	x1, x0
10084a2bc:     	ldr	x8, [x21]
10084a2c0:     	add	x8, x8, #0x1
10084a2c4:     	str	x8, [x21]
10084a2c8:     	str	x21, [x0, #0x18]
10084a2cc:     	ldr	x8, [x27, #0x10]
10084a2d0:     	ldr	x9, [x8]
10084a2d4:     	add	x9, x9, #0x1
10084a2d8:     	str	x9, [x8]
10084a2dc:     	str	x8, [x0, #0x20]
10084a2e0:     	mov	x0, x25
10084a2e4:     	bl	0x10241197c <_LIST_APPEND1>
10084a2e8:     	ldr	x25, [sp, #0x208]
10084a2ec:     	cbz	x25, 0x10084b6d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f94>
10084a2f0:     	mov	x0, x24
10084a2f4:     	mov	w1, #0x2                ; =2
10084a2f8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084a2fc:     	mov	x26, x0
10084a300:     	ldr	x8, [x21]
10084a304:     	add	x8, x8, #0x1
10084a308:     	str	x8, [x21]
10084a30c:     	str	x21, [x0, #0x18]
10084a310:     	ldr	x8, [x27, #0x10]
10084a314:     	ldr	x9, [x8]
10084a318:     	add	x9, x9, #0x1
10084a31c:     	str	x9, [x8]
10084a320:     	str	x8, [x0, #0x20]
10084a324:     	mov	x0, x25
10084a328:     	mov	x1, x26
10084a32c:     	mov	x2, x20
10084a330:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10084a334:     	mov	x25, x0
10084a338:     	ldr	x8, [x26]
10084a33c:     	subs	x8, x8, #0x1
10084a340:     	str	x8, [x26]
10084a344:     	b.ne	0x10084a358 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc1c>
10084a348:     	ldr	x8, [x26, #0x8]
10084a34c:     	ldr	x8, [x8, #0x30]
10084a350:     	mov	x0, x26
10084a354:     	blr	x8
10084a358:     	cbz	w25, 0x10084a364 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc28>
10084a35c:     	b	0x10084b7a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2068>
10084a360:     	cbnz	x0, 0x10084b7c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2088>
10084a364:     	ldr	x25, [x24, #0x10]
10084a368:     	ldr	x8, [x25, #0x28]
10084a36c:     	add	x8, x8, #0x160
10084a370:     	ldar	w8, [x8]
10084a374:     	cbnz	w8, 0x10084a384 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc48>
10084a378:     	add	x8, x25, #0x78
10084a37c:     	ldar	w8, [x8]
10084a380:     	cbz	w8, 0x10084a394 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc58>
10084a384:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10084a388:     	tbz	w0, #0x1f, 0x10084a394 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc58>
10084a38c:     	ldur	x8, [x24, #0x60]
10084a390:     	cbnz	x8, 0x10084a3d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc94>
10084a394:     	add	x8, x25, #0x68
10084a398:     	ldar	w8, [x8]
10084a39c:     	cbz	w8, 0x10084a3ac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xc70>
10084a3a0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10084a3a4:     	mov	x0, x24
10084a3a8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10084a3ac:     	ldr	x1, [x24, #0x90]
10084a3b0:     	mov	x27, x28
10084a3b4:     	adrp	x26, 0x102606000 <__MergedGlobals.82+0x288>
10084a3b8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
10084a3bc:     	cbz	x1, 0x100849ae0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3a4>
10084a3c0:     	str	xzr, [x24, #0x90]
10084a3c4:     	mov	x0, x24
10084a3c8:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
10084a3cc:     	ldr	x8, [x24, #0x60]
10084a3d0:     	stur	x8, [x29, #-0xb0]
10084a3d4:     	ldur	q0, [x24, #0x68]
10084a3d8:     	sub	x8, x29, #0xb0
10084a3dc:     	stur	q0, [x8, #0x8]
10084a3e0:     	stp	xzr, xzr, [x24, #0x60]
10084a3e4:     	stur	xzr, [x24, #0x70]
10084a3e8:     	mov	w1, #0x7f               ; =127
10084a3ec:     	b	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084a3f0:     	mov	x12, #0x0               ; =0
10084a3f4:     	mov	x13, #0x0               ; =0
10084a3f8:     	mov	x15, #0x0               ; =0
10084a3fc:     	mov	x16, #0x0               ; =0
10084a400:     	mov	x17, #0x0               ; =0
10084a404:     	mov	x0, #0x0                ; =0
10084a408:     	mov	x2, #0x0                ; =0
10084a40c:     	stp	xzr, xzr, [sp, #0x1c8]
10084a410:     	str	xzr, [sp, #0x1c0]
10084a414:     	mov	x27, #0x0               ; =0
10084a418:     	mov	x14, #0x0               ; =0
10084a41c:     	mov	x10, #0x0               ; =0
10084a420:     	mov	x11, #0x0               ; =0
10084a424:     	mov	x26, #0x0               ; =0
10084a428:     	mov	x25, #0x0               ; =0
10084a42c:     	mov	x9, #0x0                ; =0
10084a430:     	str	xzr, [sp, #0x188]
10084a434:     	mov	x28, #0x0               ; =0
10084a438:     	ldr	q0, [x24, #0x60]
10084a43c:     	stur	q0, [x29, #-0xb0]
10084a440:     	ldr	x8, [x24, #0x70]
10084a444:     	stur	x8, [x29, #-0xa0]
10084a448:     	stp	xzr, xzr, [x24, #0x68]
10084a44c:     	str	xzr, [x24, #0x60]
10084a450:     	mov	w1, #0x7f               ; =127
10084a454:     	ldur	x22, [x29, #-0xa0]
10084a458:     	stp	x15, x14, [sp, #0x1b0]
10084a45c:     	stp	x16, x27, [sp, #0x1a0]
10084a460:     	stp	x0, x17, [sp, #0x190]
10084a464:     	cbz	x22, 0x10084a4c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd84>
10084a468:     	ldr	x8, [x22, #0x18]
10084a46c:     	cmp	x8, x23
10084a470:     	b.eq	0x10084a548 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xe0c>
10084a474:     	str	x2, [sp, #0x160]
10084a478:     	str	x28, [sp, #0x178]
10084a47c:     	mov	x27, x13
10084a480:     	mov	x0, x23
10084a484:     	mov	x28, x12
10084a488:     	mov	x24, x11
10084a48c:     	mov	x20, x10
10084a490:     	mov	x19, x26
10084a494:     	mov	x26, x25
10084a498:     	mov	x25, x9
10084a49c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10084a4a0:     	mov	x21, x0
10084a4a4:     	str	x22, [x0, #0x10]
10084a4a8:     	ldr	x8, [x22]
10084a4ac:     	add	x8, x8, #0x1
10084a4b0:     	str	x8, [x22]
10084a4b4:     	ldur	x0, [x29, #-0xa0]
10084a4b8:     	cbnz	x0, 0x10084a4f8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xdbc>
10084a4bc:     	b	0x10084a514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xdd8>
10084a4c0:     	str	x2, [sp, #0x160]
10084a4c4:     	str	x28, [sp, #0x178]
10084a4c8:     	mov	x27, x13
10084a4cc:     	mov	x0, x23
10084a4d0:     	mov	x28, x12
10084a4d4:     	mov	x24, x11
10084a4d8:     	mov	x20, x10
10084a4dc:     	mov	x19, x26
10084a4e0:     	mov	x26, x25
10084a4e4:     	mov	x25, x9
10084a4e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10084a4ec:     	mov	x21, x0
10084a4f0:     	ldur	x0, [x29, #-0xa0]
10084a4f4:     	cbz	x0, 0x10084a514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xdd8>
10084a4f8:     	ldr	x8, [x0]
10084a4fc:     	subs	x8, x8, #0x1
10084a500:     	str	x8, [x0]
10084a504:     	b.ne	0x10084a514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xdd8>
10084a508:     	ldr	x8, [x0, #0x8]
10084a50c:     	ldr	x8, [x8, #0x30]
10084a510:     	blr	x8
10084a514:     	stur	x21, [x29, #-0xa0]
10084a518:     	mov	x9, x25
10084a51c:     	mov	x25, x26
10084a520:     	mov	x26, x19
10084a524:     	mov	x10, x20
10084a528:     	mov	x11, x24
10084a52c:     	mov	x12, x28
10084a530:     	mov	x13, x27
10084a534:     	ldp	x15, x14, [sp, #0x1b0]
10084a538:     	ldp	x16, x27, [sp, #0x1a0]
10084a53c:     	ldr	x28, [sp, #0x178]
10084a540:     	ldp	x0, x17, [sp, #0x190]
10084a544:     	ldr	x2, [sp, #0x160]
10084a548:     	stp	x13, x12, [sp, #0x168]
10084a54c:     	stp	x13, x12, [sp, #0xe0]
10084a550:     	stp	x16, x15, [sp, #0xd0]
10084a554:     	stp	x0, x17, [sp, #0xc0]
10084a558:     	mov	x20, x2
10084a55c:     	ldr	x8, [sp, #0x1d0]
10084a560:     	stp	x8, x2, [sp, #0xb0]
10084a564:     	ldr	x8, [sp, #0x1e8]
10084a568:     	str	x8, [sp, #0xa8]
10084a56c:     	ldr	x8, [sp, #0x1c8]
10084a570:     	str	x8, [sp, #0xa0]
10084a574:     	ldr	x8, [sp, #0x1c0]
10084a578:     	stp	x27, x8, [sp, #0x90]
10084a57c:     	stp	x10, x14, [sp, #0x80]
10084a580:     	str	x10, [sp, #0x178]
10084a584:     	ldr	x8, [sp, #0x1e0]
10084a588:     	str	x8, [sp, #0x78]
10084a58c:     	ldr	x8, [sp, #0x1d8]
10084a590:     	stp	x11, x8, [sp, #0x68]
10084a594:     	mov	x24, x11
10084a598:     	mov	x19, x26
10084a59c:     	stp	x25, x26, [sp, #0x58]
10084a5a0:     	mov	x26, x25
10084a5a4:     	mov	x25, x9
10084a5a8:     	ldr	x8, [sp, #0x218]
10084a5ac:     	stp	x8, x9, [sp, #0x48]
10084a5b0:     	ldp	x22, x27, [sp, #0x180]
10084a5b4:     	stp	x28, x27, [sp, #0x38]
10084a5b8:     	ldr	x9, [sp, #0x208]
10084a5bc:     	ldr	x8, [sp, #0x228]
10084a5c0:     	stp	x8, x9, [sp, #0x28]
10084a5c4:     	ldr	x8, [sp, #0x210]
10084a5c8:     	stp	x8, x22, [sp, #0x18]
10084a5cc:     	ldp	x9, x8, [sp, #0x1f0]
10084a5d0:     	stp	x8, x9, [sp, #0x8]
10084a5d4:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10084a5d8:     	add	x1, x1, #0x43d
10084a5dc:     	ldr	x8, [sp, #0x220]
10084a5e0:     	str	x8, [sp]
10084a5e4:     	mov	x0, x23
10084a5e8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10084a5ec:     	adrp	x9, 0x102606000 <__MergedGlobals.82+0x288>
10084a5f0:     	ldr	x0, [x9, #0x218]
10084a5f4:     	cmp	x23, x0
10084a5f8:     	b.ne	0x10084a620 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xee4>
10084a5fc:     	ldr	x8, [x0]
10084a600:     	subs	x8, x8, #0x1
10084a604:     	str	x8, [x0]
10084a608:     	b.ne	0x10084a61c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xee0>
10084a60c:     	ldr	x8, [x0, #0x8]
10084a610:     	ldr	x8, [x8, #0x30]
10084a614:     	blr	x8
10084a618:     	adrp	x9, 0x102606000 <__MergedGlobals.82+0x288>
10084a61c:     	str	xzr, [x9, #0x218]
10084a620:     	ldr	x8, [sp, #0x200]
10084a624:     	ldr	x8, [x8, #0x38]
10084a628:     	ldr	x9, [x8, #0x8]
10084a62c:     	ldp	x21, x9, [x9, #0x28]
10084a630:     	str	x9, [x8, #0x8]
10084a634:     	mov	w8, #-0x1               ; =-1
10084a638:     	str	w8, [x21, #0x40]
10084a63c:     	ldr	x0, [x21, #0x10]
10084a640:     	ldr	x9, [sp, #0x220]
10084a644:     	cbz	x0, 0x10084a65c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xf20>
10084a648:     	str	xzr, [x21, #0x10]
10084a64c:     	ldr	x8, [x0]
10084a650:     	subs	x8, x8, #0x1
10084a654:     	str	x8, [x0]
10084a658:     	b.eq	0x10084a810 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x10d4>
10084a65c:     	ldr	x8, [x21]
10084a660:     	subs	x8, x8, #0x1
10084a664:     	str	x8, [x21]
10084a668:     	ldr	x23, [sp, #0x208]
10084a66c:     	b.ne	0x10084a684 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xf48>
10084a670:     	ldr	x8, [x21, #0x8]
10084a674:     	ldr	x8, [x8, #0x30]
10084a678:     	mov	x0, x21
10084a67c:     	blr	x8
10084a680:     	ldr	x9, [sp, #0x220]
10084a684:     	str	xzr, [x21, #0x88]
10084a688:     	ldur	q0, [x29, #-0xb0]
10084a68c:     	str	q0, [sp, #0x230]
10084a690:     	ldur	x8, [x29, #-0xa0]
10084a694:     	str	x8, [sp, #0x240]
10084a698:     	stp	xzr, xzr, [x29, #-0xb0]
10084a69c:     	stur	xzr, [x29, #-0xa0]
10084a6a0:     	ldr	x8, [x9]
10084a6a4:     	subs	x8, x8, #0x1
10084a6a8:     	str	x8, [x9]
10084a6ac:     	b.ne	0x10084a6c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xf84>
10084a6b0:     	ldr	x8, [x9, #0x8]
10084a6b4:     	ldr	x8, [x8, #0x30]
10084a6b8:     	mov	x0, x9
10084a6bc:     	blr	x8
10084a6c0:     	ldr	x8, [sp, #0x228]
10084a6c4:     	cbz	x8, 0x10084a6f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xfb4>
10084a6c8:     	ldr	x8, [sp, #0x228]
10084a6cc:     	ldr	x8, [x8]
10084a6d0:     	subs	x8, x8, #0x1
10084a6d4:     	ldr	x9, [sp, #0x228]
10084a6d8:     	str	x8, [x9]
10084a6dc:     	ldr	x0, [sp, #0x228]
10084a6e0:     	b.ne	0x10084a6f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xfb4>
10084a6e4:     	ldr	x8, [x0, #0x8]
10084a6e8:     	ldr	x8, [x8, #0x30]
10084a6ec:     	blr	x8
10084a6f0:     	cbz	x23, 0x10084a714 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xfd8>
10084a6f4:     	ldr	x8, [x23]
10084a6f8:     	subs	x8, x8, #0x1
10084a6fc:     	str	x8, [x23]
10084a700:     	b.ne	0x10084a714 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xfd8>
10084a704:     	ldr	x8, [x23, #0x8]
10084a708:     	ldr	x8, [x8, #0x30]
10084a70c:     	mov	x0, x23
10084a710:     	blr	x8
10084a714:     	cbz	x28, 0x10084a728 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xfec>
10084a718:     	ldr	x8, [x28]
10084a71c:     	subs	x8, x8, #0x1
10084a720:     	str	x8, [x28]
10084a724:     	b.eq	0x10084a838 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x10fc>
10084a728:     	cbz	x27, 0x10084a73c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1000>
10084a72c:     	ldr	x8, [x27]
10084a730:     	subs	x8, x8, #0x1
10084a734:     	str	x8, [x27]
10084a738:     	b.eq	0x10084a850 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1114>
10084a73c:     	ldr	x0, [sp, #0x218]
10084a740:     	ldr	x8, [x0]
10084a744:     	subs	x8, x8, #0x1
10084a748:     	str	x8, [x0]
10084a74c:     	b.ne	0x10084a75c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1020>
10084a750:     	ldr	x8, [x0, #0x8]
10084a754:     	ldr	x8, [x8, #0x30]
10084a758:     	blr	x8
10084a75c:     	ldr	x21, [sp, #0x210]
10084a760:     	ldp	x23, x27, [sp, #0x1f0]
10084a764:     	ldr	x28, [sp, #0x1e8]
10084a768:     	cbz	x25, 0x10084a78c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1050>
10084a76c:     	ldr	x8, [x25]
10084a770:     	subs	x8, x8, #0x1
10084a774:     	str	x8, [x25]
10084a778:     	b.ne	0x10084a78c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1050>
10084a77c:     	ldr	x8, [x25, #0x8]
10084a780:     	ldr	x8, [x8, #0x30]
10084a784:     	mov	x0, x25
10084a788:     	blr	x8
10084a78c:     	cbz	x26, 0x10084a7b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1074>
10084a790:     	ldr	x8, [x26]
10084a794:     	subs	x8, x8, #0x1
10084a798:     	str	x8, [x26]
10084a79c:     	b.ne	0x10084a7b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1074>
10084a7a0:     	ldr	x8, [x26, #0x8]
10084a7a4:     	ldr	x8, [x8, #0x30]
10084a7a8:     	mov	x0, x26
10084a7ac:     	blr	x8
10084a7b0:     	cbz	x19, 0x10084a7c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1088>
10084a7b4:     	ldr	x8, [x19]
10084a7b8:     	subs	x8, x8, #0x1
10084a7bc:     	str	x8, [x19]
10084a7c0:     	b.eq	0x10084a878 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x113c>
10084a7c4:     	cbz	x24, 0x10084a7d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x109c>
10084a7c8:     	ldr	x8, [x24]
10084a7cc:     	subs	x8, x8, #0x1
10084a7d0:     	str	x8, [x24]
10084a7d4:     	b.eq	0x10084a890 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1154>
10084a7d8:     	ldr	x0, [sp, #0x1d8]
10084a7dc:     	ldr	x8, [x0]
10084a7e0:     	subs	x8, x8, #0x1
10084a7e4:     	str	x8, [x0]
10084a7e8:     	ldr	x24, [sp, #0x200]
10084a7ec:     	b.eq	0x10084a8b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x117c>
10084a7f0:     	ldr	x0, [sp, #0x1e0]
10084a7f4:     	ldr	x8, [x0]
10084a7f8:     	subs	x8, x8, #0x1
10084a7fc:     	str	x8, [x0]
10084a800:     	b.eq	0x10084a8d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x119c>
10084a804:     	ldr	x0, [sp, #0x178]
10084a808:     	cbnz	x0, 0x10084a8ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11b0>
10084a80c:     	b	0x10084a908 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11cc>
10084a810:     	ldr	x8, [x0, #0x8]
10084a814:     	ldr	x8, [x8, #0x30]
10084a818:     	blr	x8
10084a81c:     	ldr	x9, [sp, #0x220]
10084a820:     	ldr	x8, [x21]
10084a824:     	subs	x8, x8, #0x1
10084a828:     	str	x8, [x21]
10084a82c:     	ldr	x23, [sp, #0x208]
10084a830:     	b.ne	0x10084a684 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xf48>
10084a834:     	b	0x10084a670 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xf34>
10084a838:     	ldr	x8, [x28, #0x8]
10084a83c:     	ldr	x8, [x8, #0x30]
10084a840:     	mov	x0, x28
10084a844:     	blr	x8
10084a848:     	cbnz	x27, 0x10084a72c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xff0>
10084a84c:     	b	0x10084a73c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1000>
10084a850:     	ldr	x8, [x27, #0x8]
10084a854:     	ldr	x8, [x8, #0x30]
10084a858:     	mov	x0, x27
10084a85c:     	blr	x8
10084a860:     	ldr	x0, [sp, #0x218]
10084a864:     	ldr	x8, [x0]
10084a868:     	subs	x8, x8, #0x1
10084a86c:     	str	x8, [x0]
10084a870:     	b.ne	0x10084a75c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1020>
10084a874:     	b	0x10084a750 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1014>
10084a878:     	ldr	x8, [x19, #0x8]
10084a87c:     	ldr	x8, [x8, #0x30]
10084a880:     	mov	x0, x19
10084a884:     	blr	x8
10084a888:     	cbnz	x24, 0x10084a7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x108c>
10084a88c:     	b	0x10084a7d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x109c>
10084a890:     	ldr	x8, [x24, #0x8]
10084a894:     	ldr	x8, [x8, #0x30]
10084a898:     	mov	x0, x24
10084a89c:     	blr	x8
10084a8a0:     	ldr	x0, [sp, #0x1d8]
10084a8a4:     	ldr	x8, [x0]
10084a8a8:     	subs	x8, x8, #0x1
10084a8ac:     	str	x8, [x0]
10084a8b0:     	ldr	x24, [sp, #0x200]
10084a8b4:     	b.ne	0x10084a7f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x10b4>
10084a8b8:     	ldr	x8, [x0, #0x8]
10084a8bc:     	ldr	x8, [x8, #0x30]
10084a8c0:     	blr	x8
10084a8c4:     	ldr	x0, [sp, #0x1e0]
10084a8c8:     	ldr	x8, [x0]
10084a8cc:     	subs	x8, x8, #0x1
10084a8d0:     	str	x8, [x0]
10084a8d4:     	b.ne	0x10084a804 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x10c8>
10084a8d8:     	ldr	x8, [x0, #0x8]
10084a8dc:     	ldr	x8, [x8, #0x30]
10084a8e0:     	blr	x8
10084a8e4:     	ldr	x0, [sp, #0x178]
10084a8e8:     	cbz	x0, 0x10084a908 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11cc>
10084a8ec:     	ldr	x8, [x0]
10084a8f0:     	subs	x8, x8, #0x1
10084a8f4:     	str	x8, [x0]
10084a8f8:     	b.ne	0x10084a908 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11cc>
10084a8fc:     	ldr	x8, [x0, #0x8]
10084a900:     	ldr	x8, [x8, #0x30]
10084a904:     	blr	x8
10084a908:     	ldr	x0, [sp, #0x1b8]
10084a90c:     	cbz	x0, 0x10084a92c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11f0>
10084a910:     	ldr	x8, [x0]
10084a914:     	subs	x8, x8, #0x1
10084a918:     	str	x8, [x0]
10084a91c:     	b.ne	0x10084a92c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x11f0>
10084a920:     	ldr	x8, [x0, #0x8]
10084a924:     	ldr	x8, [x8, #0x30]
10084a928:     	blr	x8
10084a92c:     	ldr	x0, [sp, #0x1a8]
10084a930:     	cbz	x0, 0x10084a950 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1214>
10084a934:     	ldr	x8, [x0]
10084a938:     	subs	x8, x8, #0x1
10084a93c:     	str	x8, [x0]
10084a940:     	b.ne	0x10084a950 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1214>
10084a944:     	ldr	x8, [x0, #0x8]
10084a948:     	ldr	x8, [x8, #0x30]
10084a94c:     	blr	x8
10084a950:     	ldr	x0, [sp, #0x1c0]
10084a954:     	cbz	x0, 0x10084a968 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x122c>
10084a958:     	ldr	x8, [x0]
10084a95c:     	subs	x8, x8, #0x1
10084a960:     	str	x8, [x0]
10084a964:     	b.eq	0x10084ac48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x150c>
10084a968:     	ldr	x0, [sp, #0x1c8]
10084a96c:     	cbz	x0, 0x10084a980 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1244>
10084a970:     	ldr	x8, [x0]
10084a974:     	subs	x8, x8, #0x1
10084a978:     	str	x8, [x0]
10084a97c:     	b.eq	0x10084ac60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1524>
10084a980:     	ldr	x8, [x28]
10084a984:     	subs	x8, x8, #0x1
10084a988:     	str	x8, [x28]
10084a98c:     	b.ne	0x10084a9a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1264>
10084a990:     	ldr	x8, [x28, #0x8]
10084a994:     	ldr	x8, [x8, #0x30]
10084a998:     	mov	x0, x28
10084a99c:     	blr	x8
10084a9a0:     	ldr	x0, [sp, #0x1d0]
10084a9a4:     	cbz	x0, 0x10084a9c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1288>
10084a9a8:     	ldr	x8, [x0]
10084a9ac:     	subs	x8, x8, #0x1
10084a9b0:     	str	x8, [x0]
10084a9b4:     	b.ne	0x10084a9c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1288>
10084a9b8:     	ldr	x8, [x0, #0x8]
10084a9bc:     	ldr	x8, [x8, #0x30]
10084a9c0:     	blr	x8
10084a9c4:     	cbz	x20, 0x10084a9e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12ac>
10084a9c8:     	ldr	x8, [x20]
10084a9cc:     	subs	x8, x8, #0x1
10084a9d0:     	str	x8, [x20]
10084a9d4:     	b.ne	0x10084a9e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12ac>
10084a9d8:     	ldr	x8, [x20, #0x8]
10084a9dc:     	ldr	x8, [x8, #0x30]
10084a9e0:     	mov	x0, x20
10084a9e4:     	blr	x8
10084a9e8:     	ldr	x0, [sp, #0x190]
10084a9ec:     	cbz	x0, 0x10084aa0c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12d0>
10084a9f0:     	ldr	x8, [x0]
10084a9f4:     	subs	x8, x8, #0x1
10084a9f8:     	str	x8, [x0]
10084a9fc:     	b.ne	0x10084aa0c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12d0>
10084aa00:     	ldr	x8, [x0, #0x8]
10084aa04:     	ldr	x8, [x8, #0x30]
10084aa08:     	blr	x8
10084aa0c:     	ldr	x0, [sp, #0x198]
10084aa10:     	cbz	x0, 0x10084aa30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12f4>
10084aa14:     	ldr	x8, [x0]
10084aa18:     	subs	x8, x8, #0x1
10084aa1c:     	str	x8, [x0]
10084aa20:     	b.ne	0x10084aa30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x12f4>
10084aa24:     	ldr	x8, [x0, #0x8]
10084aa28:     	ldr	x8, [x8, #0x30]
10084aa2c:     	blr	x8
10084aa30:     	ldr	x0, [sp, #0x1a0]
10084aa34:     	cbz	x0, 0x10084aa54 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1318>
10084aa38:     	ldr	x8, [x0]
10084aa3c:     	subs	x8, x8, #0x1
10084aa40:     	str	x8, [x0]
10084aa44:     	b.ne	0x10084aa54 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1318>
10084aa48:     	ldr	x8, [x0, #0x8]
10084aa4c:     	ldr	x8, [x8, #0x30]
10084aa50:     	blr	x8
10084aa54:     	ldr	x0, [sp, #0x1b0]
10084aa58:     	cbz	x0, 0x10084aa78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x133c>
10084aa5c:     	ldr	x8, [x0]
10084aa60:     	subs	x8, x8, #0x1
10084aa64:     	str	x8, [x0]
10084aa68:     	b.ne	0x10084aa78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x133c>
10084aa6c:     	ldr	x8, [x0, #0x8]
10084aa70:     	ldr	x8, [x8, #0x30]
10084aa74:     	blr	x8
10084aa78:     	ldr	x0, [sp, #0x168]
10084aa7c:     	cbz	x0, 0x10084aa9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1360>
10084aa80:     	ldr	x8, [x0]
10084aa84:     	subs	x8, x8, #0x1
10084aa88:     	str	x8, [x0]
10084aa8c:     	b.ne	0x10084aa9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1360>
10084aa90:     	ldr	x8, [x0, #0x8]
10084aa94:     	ldr	x8, [x8, #0x30]
10084aa98:     	blr	x8
10084aa9c:     	ldr	x0, [sp, #0x170]
10084aaa0:     	cbz	x0, 0x10084aac0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1384>
10084aaa4:     	ldr	x8, [x0]
10084aaa8:     	subs	x8, x8, #0x1
10084aaac:     	str	x8, [x0]
10084aab0:     	b.ne	0x10084aac0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1384>
10084aab4:     	ldr	x8, [x0, #0x8]
10084aab8:     	ldr	x8, [x8, #0x30]
10084aabc:     	blr	x8
10084aac0:     	ldr	q0, [sp, #0x230]
10084aac4:     	stur	q0, [x29, #-0xb0]
10084aac8:     	ldr	x8, [sp, #0x240]
10084aacc:     	stur	x8, [x29, #-0xa0]
10084aad0:     	ldr	x8, [x27]
10084aad4:     	subs	x8, x8, #0x1
10084aad8:     	str	x8, [x27]
10084aadc:     	b.eq	0x10084abd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1498>
10084aae0:     	ldr	x8, [x23]
10084aae4:     	subs	x8, x8, #0x1
10084aae8:     	str	x8, [x23]
10084aaec:     	b.eq	0x10084abf4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x14b8>
10084aaf0:     	ldr	x8, [x21]
10084aaf4:     	subs	x8, x8, #0x1
10084aaf8:     	str	x8, [x21]
10084aafc:     	b.eq	0x10084ac14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x14d8>
10084ab00:     	ldr	x8, [x22]
10084ab04:     	subs	x8, x8, #0x1
10084ab08:     	str	x8, [x22]
10084ab0c:     	b.eq	0x10084ac34 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x14f8>
10084ab10:     	ldur	x8, [x29, #-0xa0]
10084ab14:     	ldp	x0, x19, [x24, #0x60]
10084ab18:     	ldr	x20, [x24, #0x70]
10084ab1c:     	ldur	q0, [x29, #-0xb0]
10084ab20:     	str	q0, [x24, #0x60]
10084ab24:     	str	x8, [x24, #0x70]
10084ab28:     	cbz	x0, 0x10084ab48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x140c>
10084ab2c:     	ldr	x8, [x0]
10084ab30:     	subs	x8, x8, #0x1
10084ab34:     	str	x8, [x0]
10084ab38:     	b.ne	0x10084ab48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x140c>
10084ab3c:     	ldr	x8, [x0, #0x8]
10084ab40:     	ldr	x8, [x8, #0x30]
10084ab44:     	blr	x8
10084ab48:     	cbz	x19, 0x10084ab6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1430>
10084ab4c:     	ldr	x8, [x19]
10084ab50:     	subs	x8, x8, #0x1
10084ab54:     	str	x8, [x19]
10084ab58:     	b.ne	0x10084ab6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1430>
10084ab5c:     	ldr	x8, [x19, #0x8]
10084ab60:     	ldr	x8, [x8, #0x30]
10084ab64:     	mov	x0, x19
10084ab68:     	blr	x8
10084ab6c:     	mov	x0, #0x0                ; =0
10084ab70:     	cbz	x20, 0x10084ab9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1460>
10084ab74:     	ldr	x8, [x20]
10084ab78:     	subs	x8, x8, #0x1
10084ab7c:     	str	x8, [x20]
10084ab80:     	b.ne	0x10084ab9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1460>
10084ab84:     	ldr	x8, [x20, #0x8]
10084ab88:     	ldr	x8, [x8, #0x30]
10084ab8c:     	mov	x19, x0
10084ab90:     	mov	x0, x20
10084ab94:     	blr	x8
10084ab98:     	mov	x0, x19
10084ab9c:     	ldur	x8, [x29, #-0x68]
10084aba0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084aba4:     	ldr	x9, [x9, #0x10]
10084aba8:     	ldr	x9, [x9]
10084abac:     	cmp	x9, x8
10084abb0:     	b.ne	0x10084bf7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2840>
10084abb4:     	add	sp, sp, #0x350
10084abb8:     	ldp	x29, x30, [sp, #0x50]
10084abbc:     	ldp	x20, x19, [sp, #0x40]
10084abc0:     	ldp	x22, x21, [sp, #0x30]
10084abc4:     	ldp	x24, x23, [sp, #0x20]
10084abc8:     	ldp	x26, x25, [sp, #0x10]
10084abcc:     	ldp	x28, x27, [sp], #0x60
10084abd0:     	ret
10084abd4:     	ldr	x8, [x27, #0x8]
10084abd8:     	ldr	x8, [x8, #0x30]
10084abdc:     	mov	x0, x27
10084abe0:     	blr	x8
10084abe4:     	ldr	x8, [x23]
10084abe8:     	subs	x8, x8, #0x1
10084abec:     	str	x8, [x23]
10084abf0:     	b.ne	0x10084aaf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x13b4>
10084abf4:     	ldr	x8, [x23, #0x8]
10084abf8:     	ldr	x8, [x8, #0x30]
10084abfc:     	mov	x0, x23
10084ac00:     	blr	x8
10084ac04:     	ldr	x8, [x21]
10084ac08:     	subs	x8, x8, #0x1
10084ac0c:     	str	x8, [x21]
10084ac10:     	b.ne	0x10084ab00 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x13c4>
10084ac14:     	ldr	x8, [x21, #0x8]
10084ac18:     	ldr	x8, [x8, #0x30]
10084ac1c:     	mov	x0, x21
10084ac20:     	blr	x8
10084ac24:     	ldr	x8, [x22]
10084ac28:     	subs	x8, x8, #0x1
10084ac2c:     	str	x8, [x22]
10084ac30:     	b.ne	0x10084ab10 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x13d4>
10084ac34:     	ldr	x8, [x22, #0x8]
10084ac38:     	ldr	x8, [x8, #0x30]
10084ac3c:     	mov	x0, x22
10084ac40:     	blr	x8
10084ac44:     	b	0x10084ab10 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x13d4>
10084ac48:     	ldr	x8, [x0, #0x8]
10084ac4c:     	ldr	x8, [x8, #0x30]
10084ac50:     	blr	x8
10084ac54:     	ldr	x0, [sp, #0x1c8]
10084ac58:     	cbnz	x0, 0x10084a970 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1234>
10084ac5c:     	b	0x10084a980 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1244>
10084ac60:     	ldr	x8, [x0, #0x8]
10084ac64:     	ldr	x8, [x8, #0x30]
10084ac68:     	blr	x8
10084ac6c:     	ldr	x8, [x28]
10084ac70:     	subs	x8, x8, #0x1
10084ac74:     	str	x8, [x28]
10084ac78:     	b.ne	0x10084a9a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1264>
10084ac7c:     	b	0x10084a990 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1254>
10084ac80:     	ldr	q0, [x24, #0x60]
10084ac84:     	stur	q0, [x29, #-0xb0]
10084ac88:     	ldr	x8, [x24, #0x70]
10084ac8c:     	stur	x8, [x29, #-0xa0]
10084ac90:     	stp	xzr, xzr, [x24, #0x68]
10084ac94:     	stur	xzr, [x24, #0x60]
10084ac98:     	mov	w1, #0x80               ; =128
10084ac9c:     	ldr	x21, [sp, #0x188]
10084aca0:     	ldur	q0, [x29, #-0xb0]
10084aca4:     	stur	q0, [x29, #-0x90]
10084aca8:     	ldur	x8, [x29, #-0xa0]
10084acac:     	stur	x8, [x29, #-0x80]
10084acb0:     	stp	xzr, xzr, [x29, #-0xa8]
10084acb4:     	stur	xzr, [x29, #-0xb0]
10084acb8:     	ldr	x8, [x20]
10084acbc:     	subs	x8, x8, #0x1
10084acc0:     	str	x8, [x20]
10084acc4:     	b.ne	0x10084ace0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x15a4>
10084acc8:     	ldr	x8, [x20, #0x8]
10084accc:     	ldr	x8, [x8, #0x30]
10084acd0:     	mov	x0, x20
10084acd4:     	mov	x22, x1
10084acd8:     	blr	x8
10084acdc:     	mov	x1, x22
10084ace0:     	mov	x28, x20
10084ace4:     	str	x21, [sp, #0x188]
10084ace8:     	ldr	x8, [x19]
10084acec:     	subs	x8, x8, #0x1
10084acf0:     	str	x8, [x19]
10084acf4:     	b.ne	0x10084ad10 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x15d4>
10084acf8:     	ldr	x8, [x19, #0x8]
10084acfc:     	ldr	x8, [x8, #0x30]
10084ad00:     	mov	x0, x19
10084ad04:     	mov	x19, x1
10084ad08:     	blr	x8
10084ad0c:     	mov	x1, x19
10084ad10:     	mov	x12, #0x0               ; =0
10084ad14:     	mov	x13, #0x0               ; =0
10084ad18:     	mov	x15, #0x0               ; =0
10084ad1c:     	mov	x16, #0x0               ; =0
10084ad20:     	mov	x17, #0x0               ; =0
10084ad24:     	mov	x0, #0x0                ; =0
10084ad28:     	mov	x2, #0x0                ; =0
10084ad2c:     	stp	xzr, xzr, [sp, #0x1c8]
10084ad30:     	str	xzr, [sp, #0x1c0]
10084ad34:     	mov	x27, #0x0               ; =0
10084ad38:     	mov	x14, #0x0               ; =0
10084ad3c:     	mov	x10, #0x0               ; =0
10084ad40:     	mov	x11, #0x0               ; =0
10084ad44:     	mov	x26, #0x0               ; =0
10084ad48:     	mov	x25, #0x0               ; =0
10084ad4c:     	mov	x9, #0x0                ; =0
10084ad50:     	ldur	x8, [x29, #-0x80]
10084ad54:     	stur	x8, [x29, #-0xa0]
10084ad58:     	ldur	q0, [x29, #-0x90]
10084ad5c:     	stur	q0, [x29, #-0xb0]
10084ad60:     	b	0x10084a454 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd18>
10084ad64:     	ldr	q0, [x24, #0x60]
10084ad68:     	stur	q0, [x29, #-0xb0]
10084ad6c:     	ldr	x8, [x24, #0x70]
10084ad70:     	stur	x8, [x29, #-0xa0]
10084ad74:     	stp	xzr, xzr, [x24, #0x68]
10084ad78:     	stur	xzr, [x24, #0x60]
10084ad7c:     	mov	w1, #0x83               ; =131
10084ad80:     	b	0x10084ac9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1560>
10084ad84:     	ldr	q0, [x24, #0x60]
10084ad88:     	stur	q0, [x29, #-0xb0]
10084ad8c:     	ldr	x8, [x24, #0x70]
10084ad90:     	stur	x8, [x29, #-0xa0]
10084ad94:     	stp	xzr, xzr, [x24, #0x68]
10084ad98:     	stur	xzr, [x24, #0x60]
10084ad9c:     	mov	w1, #0x88               ; =136
10084ada0:     	b	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084ada4:     	ldr	q0, [x24, #0x60]
10084ada8:     	stur	q0, [x29, #-0xb0]
10084adac:     	ldr	x8, [x24, #0x70]
10084adb0:     	stur	x8, [x29, #-0xa0]
10084adb4:     	stp	xzr, xzr, [x24, #0x68]
10084adb8:     	stur	xzr, [x24, #0x60]
10084adbc:     	mov	w1, #0x82               ; =130
10084adc0:     	b	0x10084ac9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1560>
10084adc4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084adc8:     	add	x0, x0, #0x9c7
10084adcc:     	mov	x1, x19
10084add0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084add4:     	mov	x0, x24
10084add8:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084addc:     	tbz	w0, #0x0, 0x10084aed4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1798>
10084ade0:     	cbz	x28, 0x10084ae04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x16c8>
10084ade4:     	ldr	x8, [x28]
10084ade8:     	subs	x8, x8, #0x1
10084adec:     	str	x8, [x28]
10084adf0:     	b.ne	0x10084ae04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x16c8>
10084adf4:     	ldr	x8, [x28, #0x8]
10084adf8:     	ldr	x8, [x8, #0x30]
10084adfc:     	mov	x0, x28
10084ae00:     	blr	x8
10084ae04:     	ldr	x8, [x19]
10084ae08:     	subs	x8, x8, #0x1
10084ae0c:     	str	x8, [x19]
10084ae10:     	b.ne	0x10084ae24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x16e8>
10084ae14:     	ldr	x8, [x19, #0x8]
10084ae18:     	ldr	x8, [x8, #0x30]
10084ae1c:     	mov	x0, x19
10084ae20:     	blr	x8
10084ae24:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084ae28:     	add	x8, x8, #0xf78
10084ae2c:     	ldr	x2, [x8, #0x160]
10084ae30:     	mov	x0, x24
10084ae34:     	ldr	x1, [sp, #0x210]
10084ae38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084ae3c:     	cbz	x0, 0x10084b024 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18e8>
10084ae40:     	mov	x19, x0
10084ae44:     	mov	w8, #0x92               ; =146
10084ae48:     	str	w8, [x23, #0x28]
10084ae4c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ae50:     	ldr	x2, [x8, #0x3b0]
10084ae54:     	mov	x0, x24
10084ae58:     	mov	x1, x19
10084ae5c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084ae60:     	mov	x20, x0
10084ae64:     	ldr	x8, [x19]
10084ae68:     	subs	x8, x8, #0x1
10084ae6c:     	str	x8, [x19]
10084ae70:     	b.ne	0x10084ae84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1748>
10084ae74:     	ldr	x8, [x19, #0x8]
10084ae78:     	ldr	x8, [x8, #0x30]
10084ae7c:     	mov	x0, x19
10084ae80:     	blr	x8
10084ae84:     	cbz	x20, 0x10084b024 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18e8>
10084ae88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084ae8c:     	ldr	x8, [x8, #0x3a0]
10084ae90:     	cmp	x20, x8
10084ae94:     	b.eq	0x10084afd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x189c>
10084ae98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084ae9c:     	ldr	x8, [x8, #0x380]
10084aea0:     	cmp	x20, x8
10084aea4:     	b.eq	0x10084afa4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1868>
10084aea8:     	cmp	x20, x27
10084aeac:     	b.eq	0x10084afa4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1868>
10084aeb0:     	ldr	x8, [x20, #0x8]
10084aeb4:     	ldr	x9, [x8, #0x60]
10084aeb8:     	cbz	x9, 0x10084af28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x17ec>
10084aebc:     	ldr	x9, [x9, #0x48]
10084aec0:     	cbz	x9, 0x10084af28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x17ec>
10084aec4:     	mov	x0, x20
10084aec8:     	blr	x9
10084aecc:     	sxtw	x0, w0
10084aed0:     	b	0x10084af5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1820>
10084aed4:     	ldr	q0, [x24, #0x60]
10084aed8:     	stur	q0, [x29, #-0xb0]
10084aedc:     	ldr	x8, [x24, #0x70]
10084aee0:     	stur	x8, [x29, #-0xa0]
10084aee4:     	stp	xzr, xzr, [x24, #0x68]
10084aee8:     	stur	xzr, [x24, #0x60]
10084aeec:     	mov	w1, #0x7f               ; =127
10084aef0:     	ldr	x21, [sp, #0x188]
10084aef4:     	ldur	q0, [x29, #-0xb0]
10084aef8:     	stur	q0, [x29, #-0x90]
10084aefc:     	ldur	x8, [x29, #-0xa0]
10084af00:     	stur	x8, [x29, #-0x80]
10084af04:     	stp	xzr, xzr, [x29, #-0xa8]
10084af08:     	stur	xzr, [x29, #-0xb0]
10084af0c:     	cbz	x28, 0x10084ace4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x15a8>
10084af10:     	mov	x20, x28
10084af14:     	ldr	x8, [x28]
10084af18:     	subs	x8, x8, #0x1
10084af1c:     	str	x8, [x28]
10084af20:     	b.ne	0x10084ace0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x15a4>
10084af24:     	b	0x10084acc8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x158c>
10084af28:     	ldr	x9, [x8, #0x70]
10084af2c:     	cbz	x9, 0x10084af44 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1808>
10084af30:     	ldr	x9, [x9]
10084af34:     	cbz	x9, 0x10084af44 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1808>
10084af38:     	mov	x0, x20
10084af3c:     	blr	x9
10084af40:     	b	0x10084af5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1820>
10084af44:     	ldr	x8, [x8, #0x68]
10084af48:     	cbz	x8, 0x10084afe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18a4>
10084af4c:     	ldr	x8, [x8]
10084af50:     	cbz	x8, 0x10084afe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18a4>
10084af54:     	mov	x0, x20
10084af58:     	blr	x8
10084af5c:     	cmp	x0, #0x0
10084af60:     	b.gt	0x10084afe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18a4>
10084af64:     	cbz	x0, 0x10084afa4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1868>
10084af68:     	ldr	q0, [x24, #0x60]
10084af6c:     	stur	q0, [x29, #-0xb0]
10084af70:     	ldr	x8, [x24, #0x70]
10084af74:     	stur	x8, [x29, #-0xa0]
10084af78:     	stp	xzr, xzr, [x24, #0x68]
10084af7c:     	stur	xzr, [x24, #0x60]
10084af80:     	ldr	x8, [x20]
10084af84:     	subs	x8, x8, #0x1
10084af88:     	str	x8, [x20]
10084af8c:     	b.ne	0x10084b03c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1900>
10084af90:     	ldr	x8, [x20, #0x8]
10084af94:     	ldr	x8, [x8, #0x30]
10084af98:     	mov	x0, x20
10084af9c:     	blr	x8
10084afa0:     	b	0x10084b03c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1900>
10084afa4:     	ldr	x8, [x20]
10084afa8:     	subs	x8, x8, #0x1
10084afac:     	str	x8, [x20]
10084afb0:     	b.ne	0x10084afc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1888>
10084afb4:     	ldr	x8, [x20, #0x8]
10084afb8:     	ldr	x8, [x8, #0x30]
10084afbc:     	mov	x0, x20
10084afc0:     	blr	x8
10084afc4:     	mov	x0, x24
10084afc8:     	mov	x1, #0x0                ; =0
10084afcc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084afd0:     	mov	x20, x0
10084afd4:     	b	0x10084afe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18a4>
10084afd8:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084afdc:     	ldr	x20, [x20, #0x3a0]
10084afe0:     	mov	x0, x20
10084afe4:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084afe8:     	mov	x19, x0
10084afec:     	ldr	x8, [x20]
10084aff0:     	subs	x8, x8, #0x1
10084aff4:     	str	x8, [x20]
10084aff8:     	b.ne	0x10084b00c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18d0>
10084affc:     	ldr	x8, [x20, #0x8]
10084b000:     	ldr	x8, [x8, #0x30]
10084b004:     	mov	x0, x20
10084b008:     	blr	x8
10084b00c:     	cbz	x19, 0x10084b024 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x18e8>
10084b010:     	mov	x0, x24
10084b014:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10084b018:     	str	x0, [sp, #0x158]
10084b01c:     	mov	x22, #0x0               ; =0
10084b020:     	b	0x10084b0b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1974>
10084b024:     	ldr	q0, [x24, #0x60]
10084b028:     	stur	q0, [x29, #-0xb0]
10084b02c:     	ldr	x8, [x24, #0x70]
10084b030:     	stur	x8, [x29, #-0xa0]
10084b034:     	stp	xzr, xzr, [x24, #0x68]
10084b038:     	stur	xzr, [x24, #0x60]
10084b03c:     	ldur	q0, [x29, #-0xb0]
10084b040:     	stur	q0, [x29, #-0xd0]
10084b044:     	ldur	x8, [x29, #-0xa0]
10084b048:     	stur	x8, [x29, #-0xc0]
10084b04c:     	mov	x12, #0x0               ; =0
10084b050:     	mov	x13, #0x0               ; =0
10084b054:     	mov	x15, #0x0               ; =0
10084b058:     	mov	x16, #0x0               ; =0
10084b05c:     	mov	x17, #0x0               ; =0
10084b060:     	mov	x0, #0x0                ; =0
10084b064:     	mov	x2, #0x0                ; =0
10084b068:     	stp	xzr, xzr, [sp, #0x1c8]
10084b06c:     	str	xzr, [sp, #0x1c0]
10084b070:     	mov	x27, #0x0               ; =0
10084b074:     	mov	x14, #0x0               ; =0
10084b078:     	mov	x10, #0x0               ; =0
10084b07c:     	mov	x11, #0x0               ; =0
10084b080:     	mov	x26, #0x0               ; =0
10084b084:     	mov	x25, #0x0               ; =0
10084b088:     	mov	x9, #0x0                ; =0
10084b08c:     	ldur	q0, [x29, #-0xd0]
10084b090:     	stur	q0, [x29, #-0xb0]
10084b094:     	ldur	x8, [x29, #-0xc0]
10084b098:     	stur	x8, [x29, #-0xa0]
10084b09c:     	mov	w1, #0x8d               ; =141
10084b0a0:     	b	0x10084a454 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd18>
10084b0a4:     	ldr	x1, [x24, #0x90]
10084b0a8:     	mov	x22, x20
10084b0ac:     	cbnz	x1, 0x10084bf64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2828>
10084b0b0:     	ldr	x8, [x19, #0x8]
10084b0b4:     	ldr	x8, [x8, #0xe0]
10084b0b8:     	cbz	x8, 0x10084b8bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2180>
10084b0bc:     	mov	x0, x19
10084b0c0:     	blr	x8
10084b0c4:     	cbz	x0, 0x10084b8cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2190>
10084b0c8:     	mov	x20, x0
10084b0cc:     	cbz	x22, 0x10084b120 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x19e4>
10084b0d0:     	ldr	x8, [x22]
10084b0d4:     	subs	x8, x8, #0x1
10084b0d8:     	str	x8, [x22]
10084b0dc:     	b.ne	0x10084b0f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x19b4>
10084b0e0:     	ldr	x8, [x22, #0x8]
10084b0e4:     	ldr	x8, [x8, #0x30]
10084b0e8:     	mov	x0, x22
10084b0ec:     	blr	x8
10084b0f0:     	ldr	x8, [x20]
10084b0f4:     	add	x8, x8, #0x1
10084b0f8:     	str	x8, [x20]
10084b0fc:     	ldr	x8, [x22]
10084b100:     	subs	x8, x8, #0x1
10084b104:     	str	x8, [x22]
10084b108:     	b.ne	0x10084b12c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x19f0>
10084b10c:     	ldr	x8, [x22, #0x8]
10084b110:     	ldr	x8, [x8, #0x30]
10084b114:     	mov	x0, x22
10084b118:     	blr	x8
10084b11c:     	b	0x10084b12c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x19f0>
10084b120:     	ldr	x8, [x20]
10084b124:     	add	x8, x8, #0x1
10084b128:     	str	x8, [x20]
10084b12c:     	mov	x0, x20
10084b130:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084b134:     	ldr	x1, [x1, #0x98]
10084b138:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10084b13c:     	cbz	w0, 0x10084b558 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e1c>
10084b140:     	cmn	w0, #0x1
10084b144:     	b.eq	0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b148:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084b14c:     	add	x8, x8, #0xf78
10084b150:     	ldr	x2, [x8, #0x160]
10084b154:     	mov	x0, x24
10084b158:     	mov	x1, x20
10084b15c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084b160:     	mov	w26, #0x8f              ; =143
10084b164:     	cbz	x0, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b168:     	mov	x21, x0
10084b16c:     	str	w26, [x23, #0x28]
10084b170:     	ldr	x2, [x25, #0x2e8]
10084b174:     	mov	x0, x24
10084b178:     	mov	x1, x21
10084b17c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084b180:     	mov	x22, x0
10084b184:     	ldr	x8, [x21]
10084b188:     	subs	x8, x8, #0x1
10084b18c:     	str	x8, [x21]
10084b190:     	b.ne	0x10084b1a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1a68>
10084b194:     	ldr	x8, [x21, #0x8]
10084b198:     	ldr	x8, [x8, #0x30]
10084b19c:     	mov	x0, x21
10084b1a0:     	blr	x8
10084b1a4:     	cbz	x22, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b1a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084b1ac:     	ldr	x8, [x8, #0x3a0]
10084b1b0:     	cmp	x22, x8
10084b1b4:     	b.eq	0x10084b1f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ab8>
10084b1b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084b1bc:     	ldr	x8, [x8, #0x380]
10084b1c0:     	cmp	x22, x8
10084b1c4:     	b.eq	0x10084b23c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b00>
10084b1c8:     	cmp	x22, x27
10084b1cc:     	b.eq	0x10084b23c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b00>
10084b1d0:     	ldr	x8, [x22, #0x8]
10084b1d4:     	ldr	x9, [x8, #0x60]
10084b1d8:     	cbz	x9, 0x10084b1fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ac0>
10084b1dc:     	ldr	x9, [x9, #0x48]
10084b1e0:     	cbz	x9, 0x10084b1fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ac0>
10084b1e4:     	mov	x0, x22
10084b1e8:     	blr	x9
10084b1ec:     	sxtw	x0, w0
10084b1f0:     	b	0x10084b230 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1af4>
10084b1f4:     	mov	x22, x8
10084b1f8:     	b	0x10084b274 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b38>
10084b1fc:     	ldr	x9, [x8, #0x70]
10084b200:     	cbz	x9, 0x10084b218 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1adc>
10084b204:     	ldr	x9, [x9]
10084b208:     	cbz	x9, 0x10084b218 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1adc>
10084b20c:     	mov	x0, x22
10084b210:     	blr	x9
10084b214:     	b	0x10084b230 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1af4>
10084b218:     	ldr	x8, [x8, #0x68]
10084b21c:     	cbz	x8, 0x10084b274 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b38>
10084b220:     	ldr	x8, [x8]
10084b224:     	cbz	x8, 0x10084b274 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b38>
10084b228:     	mov	x0, x22
10084b22c:     	blr	x8
10084b230:     	cmp	x0, #0x0
10084b234:     	b.gt	0x10084b274 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b38>
10084b238:     	cbnz	x0, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b23c:     	ldr	x8, [x22]
10084b240:     	subs	x8, x8, #0x1
10084b244:     	str	x8, [x22]
10084b248:     	b.ne	0x10084b25c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b20>
10084b24c:     	ldr	x8, [x22, #0x8]
10084b250:     	ldr	x8, [x8, #0x30]
10084b254:     	mov	x0, x22
10084b258:     	blr	x8
10084b25c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084b260:     	add	x8, x8, #0xf78
10084b264:     	ldr	x22, [x8, #0x48]
10084b268:     	ldr	x8, [x22]
10084b26c:     	add	x8, x8, #0x1
10084b270:     	str	x8, [x22]
10084b274:     	mov	x0, x22
10084b278:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084b27c:     	mov	x25, x0
10084b280:     	ldr	x8, [x22]
10084b284:     	subs	x8, x8, #0x1
10084b288:     	str	x8, [x22]
10084b28c:     	b.ne	0x10084b2a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1b64>
10084b290:     	ldr	x8, [x22, #0x8]
10084b294:     	ldr	x8, [x8, #0x30]
10084b298:     	mov	x0, x22
10084b29c:     	blr	x8
10084b2a0:     	cbz	x25, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b2a4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b2a8:     	ldr	x2, [x8, #0x240]
10084b2ac:     	mov	x0, x24
10084b2b0:     	mov	x1, x25
10084b2b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084b2b8:     	mov	x22, x0
10084b2bc:     	ldr	x8, [x25]
10084b2c0:     	subs	x8, x8, #0x1
10084b2c4:     	str	x8, [x25]
10084b2c8:     	b.ne	0x10084b2dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ba0>
10084b2cc:     	ldr	x8, [x25, #0x8]
10084b2d0:     	ldr	x8, [x8, #0x30]
10084b2d4:     	mov	x0, x25
10084b2d8:     	blr	x8
10084b2dc:     	cbz	x22, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b2e0:     	str	w26, [x23, #0x28]
10084b2e4:     	mov	x0, x24
10084b2e8:     	mov	x1, x22
10084b2ec:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084b2f0:     	mov	x21, x0
10084b2f4:     	ldr	x8, [x22]
10084b2f8:     	subs	x8, x8, #0x1
10084b2fc:     	str	x8, [x22]
10084b300:     	b.ne	0x10084b314 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1bd8>
10084b304:     	ldr	x8, [x22, #0x8]
10084b308:     	ldr	x8, [x8, #0x30]
10084b30c:     	mov	x0, x22
10084b310:     	blr	x8
10084b314:     	cbz	x21, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b318:     	mov	x0, x24
10084b31c:     	mov	w1, #0x2                ; =2
10084b320:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084b324:     	mov	x22, x0
10084b328:     	str	x21, [x0, #0x18]
10084b32c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084b330:     	add	x8, x8, #0xf78
10084b334:     	ldr	x2, [x8, #0x160]
10084b338:     	mov	x0, x24
10084b33c:     	mov	x1, x20
10084b340:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084b344:     	cbz	x0, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b348:     	mov	x21, x0
10084b34c:     	mov	w8, #0x90               ; =144
10084b350:     	str	w8, [x23, #0x28]
10084b354:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b358:     	ldr	x2, [x8, #0x398]
10084b35c:     	mov	x0, x24
10084b360:     	mov	x1, x21
10084b364:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084b368:     	mov	x25, x0
10084b36c:     	ldr	x8, [x21]
10084b370:     	subs	x8, x8, #0x1
10084b374:     	str	x8, [x21]
10084b378:     	b.ne	0x10084b38c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1c50>
10084b37c:     	ldr	x8, [x21, #0x8]
10084b380:     	ldr	x8, [x8, #0x30]
10084b384:     	mov	x0, x21
10084b388:     	blr	x8
10084b38c:     	cbz	x25, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b390:     	mov	x0, x25
10084b394:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084b398:     	cmp	w0, #0x1
10084b39c:     	b.eq	0x10084b3e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ca4>
10084b3a0:     	cmn	w0, #0x1
10084b3a4:     	b.eq	0x10084b880 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2144>
10084b3a8:     	ldr	x8, [x25]
10084b3ac:     	subs	x8, x8, #0x1
10084b3b0:     	str	x8, [x25]
10084b3b4:     	b.ne	0x10084b3c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1c8c>
10084b3b8:     	ldr	x8, [x25, #0x8]
10084b3bc:     	ldr	x8, [x8, #0x30]
10084b3c0:     	mov	x0, x25
10084b3c4:     	blr	x8
10084b3c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084b3cc:     	add	x8, x8, #0xf78
10084b3d0:     	ldr	x25, [x8, #0x48]
10084b3d4:     	ldr	x8, [x25]
10084b3d8:     	add	x8, x8, #0x1
10084b3dc:     	str	x8, [x25]
10084b3e0:     	mov	x0, x25
10084b3e4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084b3e8:     	mov	x26, x0
10084b3ec:     	ldr	x8, [x25]
10084b3f0:     	subs	x8, x8, #0x1
10084b3f4:     	str	x8, [x25]
10084b3f8:     	b.ne	0x10084b40c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1cd0>
10084b3fc:     	ldr	x8, [x25, #0x8]
10084b400:     	ldr	x8, [x8, #0x30]
10084b404:     	mov	x0, x25
10084b408:     	blr	x8
10084b40c:     	cbz	x26, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b410:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b414:     	ldr	x2, [x8, #0x240]
10084b418:     	mov	x0, x24
10084b41c:     	mov	x1, x26
10084b420:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084b424:     	mov	x21, x0
10084b428:     	ldr	x8, [x26]
10084b42c:     	subs	x8, x8, #0x1
10084b430:     	str	x8, [x26]
10084b434:     	b.ne	0x10084b448 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1d0c>
10084b438:     	ldr	x8, [x26, #0x8]
10084b43c:     	ldr	x8, [x8, #0x30]
10084b440:     	mov	x0, x26
10084b444:     	blr	x8
10084b448:     	cbz	x21, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b44c:     	mov	w8, #0x90               ; =144
10084b450:     	str	w8, [x23, #0x28]
10084b454:     	mov	x0, x24
10084b458:     	mov	x1, x21
10084b45c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084b460:     	mov	x25, x0
10084b464:     	ldr	x8, [x21]
10084b468:     	subs	x8, x8, #0x1
10084b46c:     	str	x8, [x21]
10084b470:     	b.ne	0x10084b484 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1d48>
10084b474:     	ldr	x8, [x21, #0x8]
10084b478:     	ldr	x8, [x8, #0x30]
10084b47c:     	mov	x0, x21
10084b480:     	blr	x8
10084b484:     	cbz	x25, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b488:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b48c:     	ldr	x2, [x8, #0x248]
10084b490:     	mov	x0, x24
10084b494:     	mov	x1, x25
10084b498:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084b49c:     	mov	x21, x0
10084b4a0:     	ldr	x8, [x25]
10084b4a4:     	subs	x8, x8, #0x1
10084b4a8:     	str	x8, [x25]
10084b4ac:     	b.ne	0x10084b4c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1d84>
10084b4b0:     	ldr	x8, [x25, #0x8]
10084b4b4:     	ldr	x8, [x8, #0x30]
10084b4b8:     	mov	x0, x25
10084b4bc:     	blr	x8
10084b4c0:     	cbz	x21, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b4c4:     	mov	w8, #0x90               ; =144
10084b4c8:     	str	w8, [x23, #0x28]
10084b4cc:     	mov	x0, x24
10084b4d0:     	mov	x1, x21
10084b4d4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084b4d8:     	ldr	x8, [x21]
10084b4dc:     	subs	x8, x8, #0x1
10084b4e0:     	str	x8, [x21]
10084b4e4:     	adrp	x26, 0x102606000 <__MergedGlobals.82+0x288>
10084b4e8:     	adrp	x25, 0x102606000 <__MergedGlobals.82+0x288>
10084b4ec:     	b.ne	0x10084b518 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ddc>
10084b4f0:     	ldr	x8, [x21, #0x8]
10084b4f4:     	ldr	x8, [x8, #0x30]
10084b4f8:     	str	x19, [sp, #0x1d0]
10084b4fc:     	mov	x19, x25
10084b500:     	mov	x25, x0
10084b504:     	mov	x0, x21
10084b508:     	blr	x8
10084b50c:     	mov	x0, x25
10084b510:     	mov	x25, x19
10084b514:     	ldr	x19, [sp, #0x1d0]
10084b518:     	cbz	x0, 0x10084b5c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e84>
10084b51c:     	str	x0, [x22, #0x20]
10084b520:     	ldr	x0, [sp, #0x158]
10084b524:     	mov	x1, x22
10084b528:     	mov	x2, x20
10084b52c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10084b530:     	mov	x21, x0
10084b534:     	ldr	x8, [x22]
10084b538:     	subs	x8, x8, #0x1
10084b53c:     	str	x8, [x22]
10084b540:     	b.ne	0x10084b554 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e18>
10084b544:     	ldr	x8, [x22, #0x8]
10084b548:     	ldr	x8, [x8, #0x30]
10084b54c:     	mov	x0, x22
10084b550:     	blr	x8
10084b554:     	cbnz	w21, 0x10084b5a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e68>
10084b558:     	ldr	x21, [x24, #0x10]
10084b55c:     	ldr	x8, [x21, #0x28]
10084b560:     	add	x8, x8, #0x160
10084b564:     	ldar	w8, [x8]
10084b568:     	cbnz	w8, 0x10084b578 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e3c>
10084b56c:     	add	x8, x21, #0x78
10084b570:     	ldar	w8, [x8]
10084b574:     	cbz	w8, 0x10084b588 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e4c>
10084b578:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10084b57c:     	tbz	w0, #0x1f, 0x10084b588 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e4c>
10084b580:     	ldur	x8, [x24, #0x60]
10084b584:     	cbnz	x8, 0x10084b860 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2124>
10084b588:     	add	x8, x21, #0x68
10084b58c:     	ldar	w8, [x8]
10084b590:     	cbz	w8, 0x10084b0a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1968>
10084b594:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10084b598:     	mov	x0, x24
10084b59c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10084b5a0:     	b	0x10084b0a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1968>
10084b5a4:     	ldr	q0, [x24, #0x60]
10084b5a8:     	stur	q0, [x29, #-0xb0]
10084b5ac:     	ldr	x8, [x24, #0x70]
10084b5b0:     	stur	x8, [x29, #-0xa0]
10084b5b4:     	stp	xzr, xzr, [x24, #0x68]
10084b5b8:     	stur	xzr, [x24, #0x60]
10084b5bc:     	b	0x10084b934 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21f8>
10084b5c0:     	ldr	q0, [x24, #0x60]
10084b5c4:     	stur	q0, [x29, #-0xb0]
10084b5c8:     	ldr	x8, [x24, #0x70]
10084b5cc:     	stur	x8, [x29, #-0xa0]
10084b5d0:     	stp	xzr, xzr, [x24, #0x68]
10084b5d4:     	stur	xzr, [x24, #0x60]
10084b5d8:     	ldr	x8, [x22]
10084b5dc:     	subs	x8, x8, #0x1
10084b5e0:     	str	x8, [x22]
10084b5e4:     	b.ne	0x10084b934 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21f8>
10084b5e8:     	ldr	x8, [x22, #0x8]
10084b5ec:     	ldr	x8, [x8, #0x30]
10084b5f0:     	mov	x0, x22
10084b5f4:     	blr	x8
10084b5f8:     	b	0x10084b934 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21f8>
10084b5fc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b600:     	ldr	x2, [x8, #0x3a0]
10084b604:     	sub	x1, x29, #0xb0
10084b608:     	mov	x0, x24
10084b60c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084b610:     	ldur	x8, [x29, #-0xb0]
10084b614:     	cmp	x8, x28
10084b618:     	b.eq	0x10084b638 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1efc>
10084b61c:     	cbz	x8, 0x10084b638 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1efc>
10084b620:     	sub	x8, x29, #0xb0
10084b624:     	sub	x1, x29, #0xb0
10084b628:     	orr	x2, x8, #0x8
10084b62c:     	add	x3, x8, #0x10
10084b630:     	mov	x0, x24
10084b634:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084b638:     	ldur	x22, [x29, #-0xa8]
10084b63c:     	ldr	x25, [x24, #0x140]
10084b640:     	mov	w1, #0x8a               ; =138
10084b644:     	cmp	x25, x22
10084b648:     	b.eq	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b64c:     	cbz	x25, 0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b650:     	cmp	x25, x28
10084b654:     	b.eq	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b658:     	mov	x0, x25
10084b65c:     	mov	x8, x0
10084b660:     	ldr	x0, [x0, #0x30]
10084b664:     	cbz	x0, 0x10084b690 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f54>
10084b668:     	cmp	x0, x22
10084b66c:     	b.ne	0x10084b65c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f20>
10084b670:     	str	xzr, [x8, #0x30]
10084b674:     	ldr	x8, [x0]
10084b678:     	subs	x8, x8, #0x1
10084b67c:     	str	x8, [x0]
10084b680:     	b.ne	0x10084b690 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f54>
10084b684:     	ldr	x8, [x0, #0x8]
10084b688:     	ldr	x8, [x8, #0x30]
10084b68c:     	blr	x8
10084b690:     	ldr	x8, [x25]
10084b694:     	add	x8, x8, #0x1
10084b698:     	str	x8, [x25]
10084b69c:     	ldr	x0, [x22, #0x30]
10084b6a0:     	str	x25, [x22, #0x30]
10084b6a4:     	cbz	x0, 0x10084b6c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f88>
10084b6a8:     	ldr	x8, [x0]
10084b6ac:     	subs	x8, x8, #0x1
10084b6b0:     	str	x8, [x0]
10084b6b4:     	b.ne	0x10084b6c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1f88>
10084b6b8:     	ldr	x8, [x0, #0x8]
10084b6bc:     	ldr	x8, [x8, #0x30]
10084b6c0:     	blr	x8
10084b6c4:     	mov	w1, #0x8a               ; =138
10084b6c8:     	mov	x28, x20
10084b6cc:     	b	0x10084aef4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x17b8>
10084b6d0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084b6d4:     	ldr	x2, [x8, #0x3a8]
10084b6d8:     	sub	x1, x29, #0xb0
10084b6dc:     	mov	x0, x24
10084b6e0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084b6e4:     	ldur	x8, [x29, #-0xb0]
10084b6e8:     	cmp	x8, x28
10084b6ec:     	b.eq	0x10084b70c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1fd0>
10084b6f0:     	cbz	x8, 0x10084b70c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1fd0>
10084b6f4:     	sub	x8, x29, #0xb0
10084b6f8:     	sub	x1, x29, #0xb0
10084b6fc:     	orr	x2, x8, #0x8
10084b700:     	add	x3, x8, #0x10
10084b704:     	mov	x0, x24
10084b708:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084b70c:     	ldur	x22, [x29, #-0xa8]
10084b710:     	ldr	x25, [x24, #0x140]
10084b714:     	mov	w1, #0x8b               ; =139
10084b718:     	cmp	x25, x22
10084b71c:     	b.eq	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b720:     	cbz	x25, 0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b724:     	cmp	x25, x28
10084b728:     	b.eq	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b72c:     	mov	x0, x25
10084b730:     	mov	x8, x0
10084b734:     	ldr	x0, [x0, #0x30]
10084b738:     	cbz	x0, 0x10084b764 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2028>
10084b73c:     	cmp	x0, x22
10084b740:     	b.ne	0x10084b730 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1ff4>
10084b744:     	str	xzr, [x8, #0x30]
10084b748:     	ldr	x8, [x0]
10084b74c:     	subs	x8, x8, #0x1
10084b750:     	str	x8, [x0]
10084b754:     	b.ne	0x10084b764 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2028>
10084b758:     	ldr	x8, [x0, #0x8]
10084b75c:     	ldr	x8, [x8, #0x30]
10084b760:     	blr	x8
10084b764:     	ldr	x8, [x25]
10084b768:     	add	x8, x8, #0x1
10084b76c:     	str	x8, [x25]
10084b770:     	ldr	x0, [x22, #0x30]
10084b774:     	str	x25, [x22, #0x30]
10084b778:     	cbz	x0, 0x10084b798 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x205c>
10084b77c:     	ldr	x8, [x0]
10084b780:     	subs	x8, x8, #0x1
10084b784:     	str	x8, [x0]
10084b788:     	b.ne	0x10084b798 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x205c>
10084b78c:     	ldr	x8, [x0, #0x8]
10084b790:     	ldr	x8, [x8, #0x30]
10084b794:     	blr	x8
10084b798:     	mov	w1, #0x8b               ; =139
10084b79c:     	mov	x28, x20
10084b7a0:     	b	0x10084aef4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x17b8>
10084b7a4:     	ldr	q0, [x24, #0x60]
10084b7a8:     	stur	q0, [x29, #-0xb0]
10084b7ac:     	ldr	x8, [x24, #0x70]
10084b7b0:     	stur	x8, [x29, #-0xa0]
10084b7b4:     	stp	xzr, xzr, [x24, #0x68]
10084b7b8:     	stur	xzr, [x24, #0x60]
10084b7bc:     	mov	w1, #0x8b               ; =139
10084b7c0:     	b	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b7c4:     	ldr	q0, [x24, #0x60]
10084b7c8:     	stur	q0, [x29, #-0xb0]
10084b7cc:     	ldr	x8, [x24, #0x70]
10084b7d0:     	stur	x8, [x29, #-0xa0]
10084b7d4:     	stp	xzr, xzr, [x24, #0x68]
10084b7d8:     	stur	xzr, [x24, #0x60]
10084b7dc:     	mov	w1, #0x89               ; =137
10084b7e0:     	b	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b7e4:     	ldr	q0, [x24, #0x60]
10084b7e8:     	stur	q0, [x29, #-0xb0]
10084b7ec:     	ldr	x8, [x24, #0x70]
10084b7f0:     	stur	x8, [x29, #-0xa0]
10084b7f4:     	stp	xzr, xzr, [x24, #0x68]
10084b7f8:     	stur	xzr, [x24, #0x60]
10084b7fc:     	ldr	x8, [x21]
10084b800:     	subs	x8, x8, #0x1
10084b804:     	str	x8, [x21]
10084b808:     	b.ne	0x10084ad7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1640>
10084b80c:     	ldr	x8, [x21, #0x8]
10084b810:     	ldr	x8, [x8, #0x30]
10084b814:     	mov	x0, x21
10084b818:     	blr	x8
10084b81c:     	b	0x10084ad7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1640>
10084b820:     	ldr	q0, [x24, #0x60]
10084b824:     	stur	q0, [x29, #-0xb0]
10084b828:     	ldr	x8, [x24, #0x70]
10084b82c:     	stur	x8, [x29, #-0xa0]
10084b830:     	stp	xzr, xzr, [x24, #0x68]
10084b834:     	stur	xzr, [x24, #0x60]
10084b838:     	ldr	x8, [x25]
10084b83c:     	subs	x8, x8, #0x1
10084b840:     	str	x8, [x25]
10084b844:     	b.ne	0x10084b858 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x211c>
10084b848:     	ldr	x8, [x25, #0x8]
10084b84c:     	ldr	x8, [x8, #0x30]
10084b850:     	mov	x0, x25
10084b854:     	blr	x8
10084b858:     	mov	w1, #0x88               ; =136
10084b85c:     	b	0x10084aca0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1564>
10084b860:     	sub	x21, x29, #0xb0
10084b864:     	stur	x8, [x29, #-0xb0]
10084b868:     	ldr	x8, [sp, #0x200]
10084b86c:     	ldur	q0, [x8, #0x68]
10084b870:     	stur	q0, [x21, #0x8]
10084b874:     	stp	xzr, xzr, [x8, #0x60]
10084b878:     	stur	xzr, [x8, #0x70]
10084b87c:     	b	0x10084b934 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21f8>
10084b880:     	ldr	q0, [x24, #0x60]
10084b884:     	stur	q0, [x29, #-0xb0]
10084b888:     	ldr	x8, [x24, #0x70]
10084b88c:     	stur	x8, [x29, #-0xa0]
10084b890:     	stp	xzr, xzr, [x24, #0x68]
10084b894:     	stur	xzr, [x24, #0x60]
10084b898:     	ldr	x8, [x25]
10084b89c:     	subs	x8, x8, #0x1
10084b8a0:     	str	x8, [x25]
10084b8a4:     	b.ne	0x10084b5d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e9c>
10084b8a8:     	ldr	x8, [x25, #0x8]
10084b8ac:     	ldr	x8, [x8, #0x30]
10084b8b0:     	mov	x0, x25
10084b8b4:     	blr	x8
10084b8b8:     	b	0x10084b5d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1e9c>
10084b8bc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084b8c0:     	add	x0, x0, #0x9c7
10084b8c4:     	mov	x1, x19
10084b8c8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084b8cc:     	mov	x0, x24
10084b8d0:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084b8d4:     	tbz	w0, #0x0, 0x10084b918 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21dc>
10084b8d8:     	mov	x24, x28
10084b8dc:     	ldr	x9, [sp, #0x158]
10084b8e0:     	ldr	x8, [x9]
10084b8e4:     	add	x8, x8, #0x1
10084b8e8:     	str	x8, [x9]
10084b8ec:     	ldr	x8, [x19]
10084b8f0:     	subs	x8, x8, #0x1
10084b8f4:     	str	x8, [x19]
10084b8f8:     	b.eq	0x10084ba14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x22d8>
10084b8fc:     	ldr	x9, [sp, #0x158]
10084b900:     	ldr	x8, [x9]
10084b904:     	subs	x8, x8, #0x1
10084b908:     	str	x8, [x9]
10084b90c:     	b.eq	0x10084ba38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x22fc>
10084b910:     	cbnz	x22, 0x10084ba4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2310>
10084b914:     	b	0x10084ba8c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2350>
10084b918:     	ldr	q0, [x24, #0x60]
10084b91c:     	stur	q0, [x29, #-0xb0]
10084b920:     	ldr	x8, [x24, #0x70]
10084b924:     	stur	x8, [x29, #-0xa0]
10084b928:     	stp	xzr, xzr, [x24, #0x68]
10084b92c:     	stur	xzr, [x24, #0x60]
10084b930:     	mov	x20, x22
10084b934:     	ldr	x0, [sp, #0x158]
10084b938:     	ldur	q0, [x29, #-0xb0]
10084b93c:     	stur	q0, [x29, #-0x90]
10084b940:     	ldur	x8, [x29, #-0xa0]
10084b944:     	stur	x8, [x29, #-0x80]
10084b948:     	stp	xzr, xzr, [x29, #-0xa8]
10084b94c:     	stur	xzr, [x29, #-0xb0]
10084b950:     	ldr	x8, [x19]
10084b954:     	subs	x8, x8, #0x1
10084b958:     	str	x8, [x19]
10084b95c:     	b.eq	0x10084b9d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2294>
10084b960:     	ldr	x8, [x0]
10084b964:     	subs	x8, x8, #0x1
10084b968:     	str	x8, [x0]
10084b96c:     	b.eq	0x10084b9f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x22b8>
10084b970:     	cbz	x20, 0x10084ba04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x22c8>
10084b974:     	ldr	x8, [x20]
10084b978:     	subs	x8, x8, #0x1
10084b97c:     	str	x8, [x20]
10084b980:     	b.ne	0x10084b994 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2258>
10084b984:     	ldr	x8, [x20, #0x8]
10084b988:     	ldr	x8, [x8, #0x30]
10084b98c:     	mov	x0, x20
10084b990:     	blr	x8
10084b994:     	ldur	q0, [x29, #-0x90]
10084b998:     	stur	q0, [x29, #-0xd0]
10084b99c:     	ldur	x8, [x29, #-0x80]
10084b9a0:     	stur	x8, [x29, #-0xc0]
10084b9a4:     	stp	xzr, xzr, [x29, #-0xa8]
10084b9a8:     	stur	xzr, [x29, #-0xb0]
10084b9ac:     	ldr	x8, [x20]
10084b9b0:     	subs	x8, x8, #0x1
10084b9b4:     	str	x8, [x20]
10084b9b8:     	b.ne	0x10084b04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1910>
10084b9bc:     	ldr	x8, [x20, #0x8]
10084b9c0:     	ldr	x8, [x8, #0x30]
10084b9c4:     	mov	x0, x20
10084b9c8:     	blr	x8
10084b9cc:     	b	0x10084b04c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1910>
10084b9d0:     	ldr	x8, [x19, #0x8]
10084b9d4:     	ldr	x8, [x8, #0x30]
10084b9d8:     	mov	x0, x19
10084b9dc:     	blr	x8
10084b9e0:     	ldr	x0, [sp, #0x158]
10084b9e4:     	ldr	x8, [x0]
10084b9e8:     	subs	x8, x8, #0x1
10084b9ec:     	str	x8, [x0]
10084b9f0:     	b.ne	0x10084b970 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2234>
10084b9f4:     	ldr	x8, [x0, #0x8]
10084b9f8:     	ldr	x8, [x8, #0x30]
10084b9fc:     	blr	x8
10084ba00:     	cbnz	x20, 0x10084b974 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2238>
10084ba04:     	ldur	q0, [x29, #-0x90]
10084ba08:     	stur	q0, [x29, #-0xd0]
10084ba0c:     	ldur	x8, [x29, #-0x80]
10084ba10:     	b	0x10084b048 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x190c>
10084ba14:     	mov	x0, x19
10084ba18:     	ldr	x8, [x19, #0x8]
10084ba1c:     	ldr	x8, [x8, #0x30]
10084ba20:     	blr	x8
10084ba24:     	ldr	x9, [sp, #0x158]
10084ba28:     	ldr	x8, [x9]
10084ba2c:     	subs	x8, x8, #0x1
10084ba30:     	str	x8, [x9]
10084ba34:     	b.ne	0x10084b910 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x21d4>
10084ba38:     	ldr	x0, [sp, #0x158]
10084ba3c:     	ldr	x8, [x0, #0x8]
10084ba40:     	ldr	x8, [x8, #0x30]
10084ba44:     	blr	x8
10084ba48:     	cbz	x22, 0x10084ba8c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2350>
10084ba4c:     	ldr	x8, [x22]
10084ba50:     	subs	x8, x8, #0x1
10084ba54:     	str	x8, [x22]
10084ba58:     	b.ne	0x10084ba70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2334>
10084ba5c:     	ldr	x8, [x22, #0x8]
10084ba60:     	ldr	x8, [x8, #0x30]
10084ba64:     	mov	x0, x22
10084ba68:     	blr	x8
10084ba6c:     	ldr	x8, [x22]
10084ba70:     	subs	x8, x8, #0x1
10084ba74:     	str	x8, [x22]
10084ba78:     	b.ne	0x10084ba8c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2350>
10084ba7c:     	ldr	x8, [x22, #0x8]
10084ba80:     	ldr	x8, [x8, #0x30]
10084ba84:     	mov	x0, x22
10084ba88:     	blr	x8
10084ba8c:     	ldr	x8, [sp, #0x220]
10084ba90:     	ldr	x1, [x8, #0x10]
10084ba94:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ba98:     	ldr	x2, [x8, #0x3b8]
10084ba9c:     	ldr	x0, [sp, #0x200]
10084baa0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084baa4:     	cbz	x0, 0x10084bd24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x25e8>
10084baa8:     	mov	x19, x0
10084baac:     	ldr	x8, [sp, #0x228]
10084bab0:     	cbz	x8, 0x10084bd60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2624>
10084bab4:     	mov	w8, #0x95               ; =149
10084bab8:     	str	w8, [x23, #0x28]
10084babc:     	ldr	x9, [sp, #0x180]
10084bac0:     	ldr	x8, [sp, #0x228]
10084bac4:     	stp	x9, x8, [x29, #-0x90]
10084bac8:     	sub	x2, x29, #0x90
10084bacc:     	ldr	x0, [sp, #0x200]
10084bad0:     	mov	x1, x19
10084bad4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084bad8:     	mov	x25, x0
10084badc:     	ldr	x8, [x19]
10084bae0:     	subs	x8, x8, #0x1
10084bae4:     	str	x8, [x19]
10084bae8:     	b.ne	0x10084bafc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x23c0>
10084baec:     	ldr	x8, [x19, #0x8]
10084baf0:     	ldr	x8, [x8, #0x30]
10084baf4:     	mov	x0, x19
10084baf8:     	blr	x8
10084bafc:     	cbz	x25, 0x10084be14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x26d8>
10084bb00:     	ldr	x8, [sp, #0x220]
10084bb04:     	ldr	x1, [x8, #0x10]
10084bb08:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084bb0c:     	ldr	x2, [x8, #0x3c0]
10084bb10:     	ldr	x0, [sp, #0x200]
10084bb14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084bb18:     	cbz	x0, 0x10084be74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2738>
10084bb1c:     	mov	x19, x0
10084bb20:     	mov	w8, #0x99               ; =153
10084bb24:     	str	w8, [x23, #0x28]
10084bb28:     	ldr	x9, [sp, #0x180]
10084bb2c:     	ldr	x8, [sp, #0x228]
10084bb30:     	stp	x9, x8, [x29, #-0x90]
10084bb34:     	sub	x2, x29, #0x90
10084bb38:     	ldr	x0, [sp, #0x200]
10084bb3c:     	mov	x1, x19
10084bb40:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084bb44:     	str	x0, [sp, #0x150]
10084bb48:     	ldr	x8, [x19]
10084bb4c:     	subs	x8, x8, #0x1
10084bb50:     	str	x8, [x19]
10084bb54:     	b.ne	0x10084bb68 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x242c>
10084bb58:     	ldr	x8, [x19, #0x8]
10084bb5c:     	ldr	x8, [x8, #0x30]
10084bb60:     	mov	x0, x19
10084bb64:     	blr	x8
10084bb68:     	ldr	x8, [sp, #0x150]
10084bb6c:     	cbz	x8, 0x10084be8c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2750>
10084bb70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084bb74:     	add	x8, x8, #0xf78
10084bb78:     	ldr	x2, [x8, #0x160]
10084bb7c:     	ldp	x1, x0, [sp, #0x1f8]
10084bb80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084bb84:     	cbz	x0, 0x10084bf08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27cc>
10084bb88:     	mov	x20, x0
10084bb8c:     	mov	w8, #0x9e               ; =158
10084bb90:     	str	w8, [x23, #0x28]
10084bb94:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084bb98:     	ldr	x2, [x8, #0x3c8]
10084bb9c:     	ldr	x0, [sp, #0x200]
10084bba0:     	mov	x1, x20
10084bba4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084bba8:     	mov	x19, x0
10084bbac:     	ldr	x8, [x20]
10084bbb0:     	subs	x8, x8, #0x1
10084bbb4:     	str	x8, [x20]
10084bbb8:     	b.ne	0x10084bbcc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2490>
10084bbbc:     	ldr	x8, [x20, #0x8]
10084bbc0:     	ldr	x8, [x8, #0x30]
10084bbc4:     	mov	x0, x20
10084bbc8:     	blr	x8
10084bbcc:     	cbz	x19, 0x10084beec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27b0>
10084bbd0:     	mov	x0, x19
10084bbd4:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084bbd8:     	cmp	w0, #0x1
10084bbdc:     	b.eq	0x10084bc14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x24d8>
10084bbe0:     	cmn	w0, #0x1
10084bbe4:     	b.eq	0x10084bcb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2574>
10084bbe8:     	ldr	x8, [x19]
10084bbec:     	subs	x8, x8, #0x1
10084bbf0:     	str	x8, [x19]
10084bbf4:     	b.ne	0x10084bc08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x24cc>
10084bbf8:     	ldr	x8, [x19, #0x8]
10084bbfc:     	ldr	x8, [x8, #0x30]
10084bc00:     	mov	x0, x19
10084bc04:     	blr	x8
10084bc08:     	ldr	x0, [sp, #0x200]
10084bc0c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10084bc10:     	mov	x19, x0
10084bc14:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084bc18:     	add	x8, x8, #0xf78
10084bc1c:     	ldr	x2, [x8, #0x160]
10084bc20:     	ldr	x0, [sp, #0x200]
10084bc24:     	mov	x1, x19
10084bc28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084bc2c:     	mov	x20, x0
10084bc30:     	ldr	x8, [x19]
10084bc34:     	subs	x8, x8, #0x1
10084bc38:     	str	x8, [x19]
10084bc3c:     	b.ne	0x10084bc50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2514>
10084bc40:     	ldr	x8, [x19, #0x8]
10084bc44:     	ldr	x8, [x8, #0x30]
10084bc48:     	mov	x0, x19
10084bc4c:     	blr	x8
10084bc50:     	cbz	x20, 0x10084beec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27b0>
10084bc54:     	mov	w8, #0x9e               ; =158
10084bc58:     	str	w8, [x23, #0x28]
10084bc5c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084bc60:     	ldr	x2, [x8, #0x3d0]
10084bc64:     	ldr	x0, [sp, #0x200]
10084bc68:     	mov	x1, x20
10084bc6c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084bc70:     	mov	x19, x0
10084bc74:     	ldr	x8, [x20]
10084bc78:     	subs	x8, x8, #0x1
10084bc7c:     	str	x8, [x20]
10084bc80:     	b.ne	0x10084bc94 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2558>
10084bc84:     	ldr	x8, [x20, #0x8]
10084bc88:     	ldr	x8, [x8, #0x30]
10084bc8c:     	mov	x0, x20
10084bc90:     	blr	x8
10084bc94:     	cbz	x19, 0x10084beec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27b0>
10084bc98:     	mov	x0, x19
10084bc9c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084bca0:     	cmp	w0, #0x1
10084bca4:     	b.eq	0x10084bfb8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x287c>
10084bca8:     	cmn	w0, #0x1
10084bcac:     	b.ne	0x10084bf80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2844>
10084bcb0:     	ldr	x9, [sp, #0x200]
10084bcb4:     	ldr	q0, [x9, #0x60]
10084bcb8:     	stur	q0, [x29, #-0xb0]
10084bcbc:     	ldr	x8, [x9, #0x70]
10084bcc0:     	stur	x8, [x29, #-0xa0]
10084bcc4:     	stp	xzr, xzr, [x9, #0x68]
10084bcc8:     	stur	xzr, [x9, #0x60]
10084bccc:     	ldr	x8, [x19]
10084bcd0:     	subs	x8, x8, #0x1
10084bcd4:     	str	x8, [x19]
10084bcd8:     	b.ne	0x10084bcec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x25b0>
10084bcdc:     	ldr	x8, [x19, #0x8]
10084bce0:     	ldr	x8, [x8, #0x30]
10084bce4:     	mov	x0, x19
10084bce8:     	blr	x8
10084bcec:     	mov	x12, #0x0               ; =0
10084bcf0:     	mov	x13, #0x0               ; =0
10084bcf4:     	mov	x15, #0x0               ; =0
10084bcf8:     	mov	x16, #0x0               ; =0
10084bcfc:     	mov	x17, #0x0               ; =0
10084bd00:     	mov	x0, #0x0                ; =0
10084bd04:     	mov	x2, #0x0                ; =0
10084bd08:     	stp	xzr, xzr, [sp, #0x1c8]
10084bd0c:     	str	xzr, [sp, #0x1c0]
10084bd10:     	mov	x27, #0x0               ; =0
10084bd14:     	mov	x14, #0x0               ; =0
10084bd18:     	mov	x10, #0x0               ; =0
10084bd1c:     	mov	x11, #0x0               ; =0
10084bd20:     	b	0x10084bf54 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2818>
10084bd24:     	mov	x12, #0x0               ; =0
10084bd28:     	mov	x13, #0x0               ; =0
10084bd2c:     	mov	x15, #0x0               ; =0
10084bd30:     	mov	x16, #0x0               ; =0
10084bd34:     	mov	x17, #0x0               ; =0
10084bd38:     	mov	x2, #0x0                ; =0
10084bd3c:     	stp	xzr, xzr, [sp, #0x1c8]
10084bd40:     	str	xzr, [sp, #0x1c0]
10084bd44:     	mov	x27, #0x0               ; =0
10084bd48:     	mov	x14, #0x0               ; =0
10084bd4c:     	mov	x10, #0x0               ; =0
10084bd50:     	mov	x11, #0x0               ; =0
10084bd54:     	mov	x26, #0x0               ; =0
10084bd58:     	mov	x25, #0x0               ; =0
10084bd5c:     	b	0x10084be4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2710>
10084bd60:     	ldr	x8, [x19]
10084bd64:     	subs	x8, x8, #0x1
10084bd68:     	str	x8, [x19]
10084bd6c:     	b.ne	0x10084bd80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2644>
10084bd70:     	ldr	x8, [x19, #0x8]
10084bd74:     	ldr	x8, [x8, #0x30]
10084bd78:     	mov	x0, x19
10084bd7c:     	blr	x8
10084bd80:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084bd84:     	ldr	x2, [x8, #0x3a0]
10084bd88:     	sub	x1, x29, #0xb0
10084bd8c:     	ldr	x0, [sp, #0x200]
10084bd90:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084bd94:     	ldur	x8, [x29, #-0xb0]
10084bd98:     	cmp	x8, x27
10084bd9c:     	b.eq	0x10084bdbc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2680>
10084bda0:     	cbz	x8, 0x10084bdbc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2680>
10084bda4:     	sub	x8, x29, #0xb0
10084bda8:     	sub	x1, x29, #0xb0
10084bdac:     	orr	x2, x8, #0x8
10084bdb0:     	add	x3, x8, #0x10
10084bdb4:     	ldr	x0, [sp, #0x200]
10084bdb8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084bdbc:     	ldur	x1, [x29, #-0xa8]
10084bdc0:     	ldr	x8, [sp, #0x200]
10084bdc4:     	ldr	x0, [x8, #0x140]
10084bdc8:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084bdcc:     	mov	x12, #0x0               ; =0
10084bdd0:     	mov	x13, #0x0               ; =0
10084bdd4:     	mov	x15, #0x0               ; =0
10084bdd8:     	mov	x16, #0x0               ; =0
10084bddc:     	mov	x17, #0x0               ; =0
10084bde0:     	mov	x0, #0x0                ; =0
10084bde4:     	mov	x2, #0x0                ; =0
10084bde8:     	stp	xzr, xzr, [sp, #0x1c8]
10084bdec:     	str	xzr, [sp, #0x1c0]
10084bdf0:     	mov	x27, #0x0               ; =0
10084bdf4:     	mov	x14, #0x0               ; =0
10084bdf8:     	mov	x10, #0x0               ; =0
10084bdfc:     	mov	x11, #0x0               ; =0
10084be00:     	mov	x26, #0x0               ; =0
10084be04:     	mov	x25, #0x0               ; =0
10084be08:     	mov	w1, #0x97               ; =151
10084be0c:     	ldr	x9, [sp, #0x158]
10084be10:     	b	0x10084bf5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2820>
10084be14:     	mov	x12, #0x0               ; =0
10084be18:     	mov	x13, #0x0               ; =0
10084be1c:     	mov	x15, #0x0               ; =0
10084be20:     	mov	x16, #0x0               ; =0
10084be24:     	mov	x17, #0x0               ; =0
10084be28:     	mov	x0, #0x0                ; =0
10084be2c:     	mov	x2, #0x0                ; =0
10084be30:     	stp	xzr, xzr, [sp, #0x1c8]
10084be34:     	str	xzr, [sp, #0x1c0]
10084be38:     	mov	x27, #0x0               ; =0
10084be3c:     	mov	x14, #0x0               ; =0
10084be40:     	mov	x10, #0x0               ; =0
10084be44:     	mov	x11, #0x0               ; =0
10084be48:     	mov	x26, #0x0               ; =0
10084be4c:     	ldr	x9, [sp, #0x200]
10084be50:     	ldr	q0, [x9, #0x60]
10084be54:     	stur	q0, [x29, #-0xb0]
10084be58:     	ldr	x8, [x9, #0x70]
10084be5c:     	stur	x8, [x29, #-0xa0]
10084be60:     	stp	xzr, xzr, [x9, #0x68]
10084be64:     	stur	xzr, [x9, #0x60]
10084be68:     	mov	w1, #0x95               ; =149
10084be6c:     	ldr	x9, [sp, #0x158]
10084be70:     	b	0x10084bf5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2820>
10084be74:     	mov	x12, #0x0               ; =0
10084be78:     	mov	x13, #0x0               ; =0
10084be7c:     	mov	x15, #0x0               ; =0
10084be80:     	mov	x16, #0x0               ; =0
10084be84:     	mov	x17, #0x0               ; =0
10084be88:     	b	0x10084bea4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2768>
10084be8c:     	mov	x12, #0x0               ; =0
10084be90:     	mov	x13, #0x0               ; =0
10084be94:     	mov	x15, #0x0               ; =0
10084be98:     	mov	x16, #0x0               ; =0
10084be9c:     	mov	x17, #0x0               ; =0
10084bea0:     	mov	x0, #0x0                ; =0
10084bea4:     	mov	x2, #0x0                ; =0
10084bea8:     	stp	xzr, xzr, [sp, #0x1c8]
10084beac:     	str	xzr, [sp, #0x1c0]
10084beb0:     	mov	x27, #0x0               ; =0
10084beb4:     	mov	x14, #0x0               ; =0
10084beb8:     	mov	x10, #0x0               ; =0
10084bebc:     	mov	x11, #0x0               ; =0
10084bec0:     	mov	x26, #0x0               ; =0
10084bec4:     	ldr	x9, [sp, #0x200]
10084bec8:     	ldr	q0, [x9, #0x60]
10084becc:     	stur	q0, [x29, #-0xb0]
10084bed0:     	ldr	x8, [x9, #0x70]
10084bed4:     	stur	x8, [x29, #-0xa0]
10084bed8:     	stp	xzr, xzr, [x9, #0x68]
10084bedc:     	stur	xzr, [x9, #0x60]
10084bee0:     	mov	w1, #0x99               ; =153
10084bee4:     	ldr	x9, [sp, #0x158]
10084bee8:     	b	0x10084bf5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2820>
10084beec:     	mov	x12, #0x0               ; =0
10084bef0:     	mov	x13, #0x0               ; =0
10084bef4:     	mov	x15, #0x0               ; =0
10084bef8:     	mov	x16, #0x0               ; =0
10084befc:     	mov	x17, #0x0               ; =0
10084bf00:     	mov	x0, #0x0                ; =0
10084bf04:     	b	0x10084bf1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x27e0>
10084bf08:     	mov	x12, #0x0               ; =0
10084bf0c:     	mov	x13, #0x0               ; =0
10084bf10:     	mov	x15, #0x0               ; =0
10084bf14:     	mov	x16, #0x0               ; =0
10084bf18:     	mov	x17, #0x0               ; =0
10084bf1c:     	mov	x2, #0x0                ; =0
10084bf20:     	stp	xzr, xzr, [sp, #0x1c8]
10084bf24:     	str	xzr, [sp, #0x1c0]
10084bf28:     	mov	x27, #0x0               ; =0
10084bf2c:     	mov	x14, #0x0               ; =0
10084bf30:     	mov	x10, #0x0               ; =0
10084bf34:     	mov	x11, #0x0               ; =0
10084bf38:     	ldr	x9, [sp, #0x200]
10084bf3c:     	ldr	q0, [x9, #0x60]
10084bf40:     	stur	q0, [x29, #-0xb0]
10084bf44:     	ldr	x8, [x9, #0x70]
10084bf48:     	stur	x8, [x29, #-0xa0]
10084bf4c:     	stp	xzr, xzr, [x9, #0x68]
10084bf50:     	stur	xzr, [x9, #0x60]
10084bf54:     	mov	w1, #0x9e               ; =158
10084bf58:     	ldp	x26, x9, [sp, #0x150]
10084bf5c:     	mov	x28, x24
10084bf60:     	b	0x10084a454 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd18>
10084bf64:     	sub	x21, x29, #0xb0
10084bf68:     	str	xzr, [x24, #0x90]
10084bf6c:     	mov	x0, x24
10084bf70:     	bl	0x100840258 <_SET_CURRENT_EXCEPTION_TYPE0>
10084bf74:     	ldr	x8, [x24, #0x60]
10084bf78:     	b	0x10084b864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2128>
10084bf7c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10084bf80:     	ldr	x8, [x19]
10084bf84:     	subs	x8, x8, #0x1
10084bf88:     	str	x8, [x19]
10084bf8c:     	b.ne	0x10084bfa0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2864>
10084bf90:     	ldr	x8, [x19, #0x8]
10084bf94:     	ldr	x8, [x8, #0x30]
10084bf98:     	mov	x0, x19
10084bf9c:     	blr	x8
10084bfa0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084bfa4:     	add	x8, x8, #0xf78
10084bfa8:     	ldr	x19, [x8, #0x48]
10084bfac:     	ldr	x8, [x19]
10084bfb0:     	add	x8, x8, #0x1
10084bfb4:     	str	x8, [x19]
10084bfb8:     	mov	x0, x19
10084bfbc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084bfc0:     	mov	x20, x0
10084bfc4:     	ldr	x8, [x19]
10084bfc8:     	subs	x8, x8, #0x1
10084bfcc:     	str	x8, [x19]
10084bfd0:     	b.ne	0x10084bfe4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x28a8>
10084bfd4:     	ldr	x8, [x19, #0x8]
10084bfd8:     	ldr	x8, [x8, #0x30]
10084bfdc:     	mov	x0, x19
10084bfe0:     	blr	x8
10084bfe4:     	cbz	x20, 0x10084c064 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2928>
10084bfe8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084bfec:     	ldr	x2, [x8, #0x240]
10084bff0:     	ldr	x0, [sp, #0x200]
10084bff4:     	mov	x1, x20
10084bff8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084bffc:     	mov	x19, x0
10084c000:     	ldr	x8, [x20]
10084c004:     	subs	x8, x8, #0x1
10084c008:     	str	x8, [x20]
10084c00c:     	b.ne	0x10084c020 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x28e4>
10084c010:     	ldr	x8, [x20, #0x8]
10084c014:     	ldr	x8, [x8, #0x30]
10084c018:     	mov	x0, x20
10084c01c:     	blr	x8
10084c020:     	cbz	x19, 0x10084c064 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2928>
10084c024:     	mov	w8, #0x9d               ; =157
10084c028:     	str	w8, [x23, #0x28]
10084c02c:     	ldr	x0, [sp, #0x200]
10084c030:     	mov	x1, x19
10084c034:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084c038:     	str	x0, [sp, #0x148]
10084c03c:     	ldr	x8, [x19]
10084c040:     	subs	x8, x8, #0x1
10084c044:     	str	x8, [x19]
10084c048:     	b.ne	0x10084c05c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2920>
10084c04c:     	ldr	x8, [x19, #0x8]
10084c050:     	ldr	x8, [x8, #0x30]
10084c054:     	mov	x0, x19
10084c058:     	blr	x8
10084c05c:     	ldr	x8, [sp, #0x148]
10084c060:     	cbnz	x8, 0x10084c0bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2980>
10084c064:     	mov	x12, #0x0               ; =0
10084c068:     	mov	x13, #0x0               ; =0
10084c06c:     	mov	x15, #0x0               ; =0
10084c070:     	mov	x16, #0x0               ; =0
10084c074:     	mov	x17, #0x0               ; =0
10084c078:     	mov	x0, #0x0                ; =0
10084c07c:     	mov	x2, #0x0                ; =0
10084c080:     	stp	xzr, xzr, [sp, #0x1c8]
10084c084:     	str	xzr, [sp, #0x1c0]
10084c088:     	mov	x27, #0x0               ; =0
10084c08c:     	mov	x14, #0x0               ; =0
10084c090:     	mov	x10, #0x0               ; =0
10084c094:     	mov	x11, #0x0               ; =0
10084c098:     	ldr	x9, [sp, #0x200]
10084c09c:     	ldr	q0, [x9, #0x60]
10084c0a0:     	stur	q0, [x29, #-0xb0]
10084c0a4:     	ldr	x8, [x9, #0x70]
10084c0a8:     	stur	x8, [x29, #-0xa0]
10084c0ac:     	stp	xzr, xzr, [x9, #0x68]
10084c0b0:     	stur	xzr, [x9, #0x60]
10084c0b4:     	mov	w1, #0x9d               ; =157
10084c0b8:     	b	0x10084bf58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x281c>
10084c0bc:     	ldr	x0, [sp, #0x200]
10084c0c0:     	mov	x1, #0x0                ; =0
10084c0c4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084c0c8:     	mov	x8, x0
10084c0cc:     	ldr	x9, [sp, #0x1d8]
10084c0d0:     	ldr	x0, [x9, #0x10]
10084c0d4:     	str	x8, [x9, #0x10]
10084c0d8:     	cbz	x0, 0x10084c0f8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x29bc>
10084c0dc:     	ldr	x8, [x0]
10084c0e0:     	subs	x8, x8, #0x1
10084c0e4:     	str	x8, [x0]
10084c0e8:     	b.ne	0x10084c0f8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x29bc>
10084c0ec:     	ldr	x8, [x0, #0x8]
10084c0f0:     	ldr	x8, [x8, #0x30]
10084c0f4:     	blr	x8
10084c0f8:     	mov	x0, #0x0                ; =0
10084c0fc:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10084c100:     	mov	x8, x0
10084c104:     	ldr	x9, [sp, #0x1e0]
10084c108:     	ldr	x0, [x9, #0x10]
10084c10c:     	str	x8, [x9, #0x10]
10084c110:     	cbz	x0, 0x10084c130 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x29f4>
10084c114:     	ldr	x8, [x0]
10084c118:     	subs	x8, x8, #0x1
10084c11c:     	str	x8, [x0]
10084c120:     	b.ne	0x10084c130 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x29f4>
10084c124:     	ldr	x8, [x0, #0x8]
10084c128:     	ldr	x8, [x8, #0x30]
10084c12c:     	blr	x8
10084c130:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084c134:     	ldr	x0, [x8, #0x3d8]
10084c138:     	ldr	x8, [x0]
10084c13c:     	add	x8, x8, #0x1
10084c140:     	str	x8, [x0]
10084c144:     	ldr	x9, [sp, #0x220]
10084c148:     	stur	x9, [x29, #-0x90]
10084c14c:     	ldr	x8, [x9]
10084c150:     	add	x8, x8, #0x1
10084c154:     	str	x8, [x9]
10084c158:     	ldp	x10, x9, [sp, #0x1d8]
10084c15c:     	stur	x10, [x29, #-0x88]
10084c160:     	ldr	x8, [x10]
10084c164:     	add	x8, x8, #0x1
10084c168:     	str	x8, [x10]
10084c16c:     	stur	x9, [x29, #-0x80]
10084c170:     	ldr	x8, [x9]
10084c174:     	add	x8, x8, #0x1
10084c178:     	str	x8, [x9]
10084c17c:     	sub	x1, x29, #0x90
10084c180:     	bl	0x100850634 <_MAKE_FUNCTION_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue>
10084c184:     	str	x0, [sp, #0x178]
10084c188:     	ldr	x0, [sp, #0x228]
10084c18c:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084c190:     	str	x0, [sp, #0x138]
10084c194:     	cbz	x0, 0x10084e680 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4f44>
10084c198:     	mov	x19, #0x0               ; =0
10084c19c:     	stp	xzr, xzr, [sp, #0x168]
10084c1a0:     	str	xzr, [sp, #0x1b0]
10084c1a4:     	stp	xzr, xzr, [sp, #0x198]
10084c1a8:     	str	xzr, [sp, #0x190]
10084c1ac:     	str	xzr, [sp, #0x160]
10084c1b0:     	stp	xzr, xzr, [sp, #0x1c8]
10084c1b4:     	str	xzr, [sp, #0x1c0]
10084c1b8:     	str	xzr, [sp, #0x120]
10084c1bc:     	mov	x20, #0x0               ; =0
10084c1c0:     	mov	x28, x24
10084c1c4:     	ldr	x0, [sp, #0x138]
10084c1c8:     	ldr	x8, [x0, #0x8]
10084c1cc:     	ldr	x8, [x8, #0xe0]
10084c1d0:     	blr	x8
10084c1d4:     	str	x0, [sp, #0x130]
10084c1d8:     	cbz	x0, 0x10084e6d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4f9c>
10084c1dc:     	cbz	x19, 0x10084c200 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ac4>
10084c1e0:     	ldr	x8, [x19]
10084c1e4:     	subs	x8, x8, #0x1
10084c1e8:     	str	x8, [x19]
10084c1ec:     	b.ne	0x10084c200 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ac4>
10084c1f0:     	ldr	x8, [x19, #0x8]
10084c1f4:     	ldr	x8, [x8, #0x30]
10084c1f8:     	mov	x0, x19
10084c1fc:     	blr	x8
10084c200:     	ldr	x0, [sp, #0x130]
10084c204:     	bl	0x1024a0f78 <_MAKE_UNPACK_ITERATOR>
10084c208:     	cbz	x0, 0x10084efbc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5880>
10084c20c:     	mov	x21, x0
10084c210:     	sub	x1, x29, #0xb0
10084c214:     	ldr	x0, [sp, #0x200]
10084c218:     	mov	x2, x21
10084c21c:     	mov	w3, #0x0                ; =0
10084c220:     	bl	0x100841c80 <_UNPACK_NEXT>
10084c224:     	str	x0, [sp, #0x140]
10084c228:     	cbz	x0, 0x10084efe8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x58ac>
10084c22c:     	sub	x1, x29, #0xb0
10084c230:     	ldr	x0, [sp, #0x200]
10084c234:     	mov	x2, x21
10084c238:     	mov	w3, #0x1                ; =1
10084c23c:     	bl	0x100841c80 <_UNPACK_NEXT>
10084c240:     	mov	x19, x0
10084c244:     	cbz	x0, 0x10084efec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x58b0>
10084c248:     	sub	x1, x29, #0xb0
10084c24c:     	ldr	x0, [sp, #0x200]
10084c250:     	mov	x2, x21
10084c254:     	bl	0x100841ce8 <_UNPACK_ITERATOR_CHECK>
10084c258:     	tbz	w0, #0x0, 0x10084efec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x58b0>
10084c25c:     	ldr	x8, [x21]
10084c260:     	subs	x8, x8, #0x1
10084c264:     	str	x8, [x21]
10084c268:     	b.ne	0x10084c27c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2b40>
10084c26c:     	ldr	x8, [x21, #0x8]
10084c270:     	ldr	x8, [x8, #0x30]
10084c274:     	mov	x0, x21
10084c278:     	blr	x8
10084c27c:     	ldr	x9, [sp, #0x140]
10084c280:     	ldr	x8, [x9]
10084c284:     	add	x8, x8, #0x1
10084c288:     	str	x8, [x9]
10084c28c:     	ldr	x8, [sp, #0x188]
10084c290:     	cbz	x8, 0x10084c2b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2b7c>
10084c294:     	ldr	x9, [sp, #0x188]
10084c298:     	ldr	x8, [x9]
10084c29c:     	subs	x8, x8, #0x1
10084c2a0:     	str	x8, [x9]
10084c2a4:     	b.ne	0x10084c2b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2b7c>
10084c2a8:     	ldr	x0, [sp, #0x188]
10084c2ac:     	ldr	x8, [x0, #0x8]
10084c2b0:     	ldr	x8, [x8, #0x30]
10084c2b4:     	blr	x8
10084c2b8:     	ldr	x9, [sp, #0x140]
10084c2bc:     	ldr	x8, [x9]
10084c2c0:     	subs	x8, x8, #0x1
10084c2c4:     	str	x8, [x9]
10084c2c8:     	b.ne	0x10084c2dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ba0>
10084c2cc:     	ldr	x0, [sp, #0x140]
10084c2d0:     	ldr	x8, [x0, #0x8]
10084c2d4:     	ldr	x8, [x8, #0x30]
10084c2d8:     	blr	x8
10084c2dc:     	ldr	x8, [sp, #0x218]
10084c2e0:     	ldr	x0, [x8, #0x10]
10084c2e4:     	str	x19, [x8, #0x10]
10084c2e8:     	ldr	x8, [x19]
10084c2ec:     	add	x8, x8, #0x1
10084c2f0:     	str	x8, [x19]
10084c2f4:     	cbz	x0, 0x10084c314 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2bd8>
10084c2f8:     	ldr	x8, [x0]
10084c2fc:     	subs	x8, x8, #0x1
10084c300:     	str	x8, [x0]
10084c304:     	b.ne	0x10084c314 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2bd8>
10084c308:     	ldr	x8, [x0, #0x8]
10084c30c:     	ldr	x8, [x8, #0x30]
10084c310:     	blr	x8
10084c314:     	ldr	x8, [x19]
10084c318:     	subs	x8, x8, #0x1
10084c31c:     	str	x8, [x19]
10084c320:     	b.ne	0x10084c334 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2bf8>
10084c324:     	ldr	x8, [x19, #0x8]
10084c328:     	ldr	x8, [x8, #0x30]
10084c32c:     	mov	x0, x19
10084c330:     	blr	x8
10084c334:     	ldr	x8, [sp, #0x208]
10084c338:     	cbz	x8, 0x10084f140 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5a04>
10084c33c:     	ldr	x19, [sp, #0x200]
10084c340:     	mov	x0, x19
10084c344:     	mov	w1, #0x2                ; =2
10084c348:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084c34c:     	mov	x21, x0
10084c350:     	ldr	x9, [sp, #0x140]
10084c354:     	ldr	x8, [x9]
10084c358:     	add	x8, x8, #0x1
10084c35c:     	str	x8, [x9]
10084c360:     	str	x9, [x0, #0x18]
10084c364:     	ldr	x8, [sp, #0x218]
10084c368:     	ldr	x8, [x8, #0x10]
10084c36c:     	ldr	x9, [x8]
10084c370:     	add	x9, x9, #0x1
10084c374:     	str	x9, [x8]
10084c378:     	str	x8, [x0, #0x20]
10084c37c:     	mov	x0, x19
10084c380:     	ldr	x1, [sp, #0x208]
10084c384:     	mov	x2, x21
10084c388:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
10084c38c:     	str	x0, [sp, #0x128]
10084c390:     	ldr	x8, [x21]
10084c394:     	subs	x8, x8, #0x1
10084c398:     	str	x8, [x21]
10084c39c:     	b.ne	0x10084c3b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2c74>
10084c3a0:     	ldr	x8, [x21, #0x8]
10084c3a4:     	ldr	x8, [x8, #0x30]
10084c3a8:     	mov	x0, x21
10084c3ac:     	blr	x8
10084c3b0:     	ldr	x8, [sp, #0x128]
10084c3b4:     	cbz	x8, 0x10084f1c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5a84>
10084c3b8:     	cbz	x28, 0x10084c3dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ca0>
10084c3bc:     	ldr	x8, [x28]
10084c3c0:     	subs	x8, x8, #0x1
10084c3c4:     	str	x8, [x28]
10084c3c8:     	b.ne	0x10084c3dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ca0>
10084c3cc:     	ldr	x8, [x28, #0x8]
10084c3d0:     	ldr	x8, [x8, #0x30]
10084c3d4:     	mov	x0, x28
10084c3d8:     	blr	x8
10084c3dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084c3e0:     	add	x8, x8, #0xf78
10084c3e4:     	ldr	x2, [x8, #0x160]
10084c3e8:     	ldr	x0, [sp, #0x200]
10084c3ec:     	ldr	x1, [sp, #0x158]
10084c3f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084c3f4:     	cbz	x0, 0x10084ef4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5810>
10084c3f8:     	mov	x28, x0
10084c3fc:     	ldr	x19, [sp, #0x200]
10084c400:     	mov	x0, x19
10084c404:     	mov	w1, #0x2                ; =2
10084c408:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084c40c:     	mov	x21, x0
10084c410:     	ldr	x9, [sp, #0x140]
10084c414:     	ldr	x8, [x9]
10084c418:     	add	x8, x8, #0x1
10084c41c:     	str	x8, [x9]
10084c420:     	str	x9, [x0, #0x18]
10084c424:     	ldr	x8, [sp, #0x218]
10084c428:     	ldr	x8, [x8, #0x10]
10084c42c:     	ldr	x9, [x8]
10084c430:     	add	x9, x9, #0x1
10084c434:     	str	x9, [x8]
10084c438:     	str	x8, [x0, #0x20]
10084c43c:     	mov	w8, #0xb4               ; =180
10084c440:     	str	w8, [x23, #0x28]
10084c444:     	mov	x0, x19
10084c448:     	mov	x1, x28
10084c44c:     	mov	x2, x21
10084c450:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10084c454:     	str	x0, [sp, #0x1b8]
10084c458:     	ldr	x8, [x28]
10084c45c:     	subs	x8, x8, #0x1
10084c460:     	str	x8, [x28]
10084c464:     	b.eq	0x10084c484 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2d48>
10084c468:     	ldr	x8, [x21]
10084c46c:     	subs	x8, x8, #0x1
10084c470:     	str	x8, [x21]
10084c474:     	b.eq	0x10084c4a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2d68>
10084c478:     	ldr	x8, [sp, #0x1b8]
10084c47c:     	cbnz	x8, 0x10084c4bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2d80>
10084c480:     	b	0x10084ef4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5810>
10084c484:     	ldr	x8, [x28, #0x8]
10084c488:     	ldr	x8, [x8, #0x30]
10084c48c:     	mov	x0, x28
10084c490:     	blr	x8
10084c494:     	ldr	x8, [x21]
10084c498:     	subs	x8, x8, #0x1
10084c49c:     	str	x8, [x21]
10084c4a0:     	b.ne	0x10084c478 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2d3c>
10084c4a4:     	ldr	x8, [x21, #0x8]
10084c4a8:     	ldr	x8, [x8, #0x30]
10084c4ac:     	mov	x0, x21
10084c4b0:     	blr	x8
10084c4b4:     	ldr	x8, [sp, #0x1b8]
10084c4b8:     	cbz	x8, 0x10084ef4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5810>
10084c4bc:     	cbz	x20, 0x10084c4e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2da4>
10084c4c0:     	ldr	x8, [x20]
10084c4c4:     	subs	x8, x8, #0x1
10084c4c8:     	str	x8, [x20]
10084c4cc:     	b.ne	0x10084c4e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2da4>
10084c4d0:     	ldr	x8, [x20, #0x8]
10084c4d4:     	ldr	x8, [x8, #0x30]
10084c4d8:     	mov	x0, x20
10084c4dc:     	blr	x8
10084c4e0:     	ldr	x8, [sp, #0x1f0]
10084c4e4:     	cbz	x8, 0x10084e880 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5144>
10084c4e8:     	ldr	x0, [sp, #0x1f0]
10084c4ec:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084c4f0:     	cbz	x0, 0x10084f234 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5af8>
10084c4f4:     	mov	x19, x0
10084c4f8:     	ldr	x0, [sp, #0x200]
10084c4fc:     	mov	x1, #0x0                ; =0
10084c500:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084c504:     	str	x0, [sp, #0x1a8]
10084c508:     	mov	x20, #0x0               ; =0
10084c50c:     	b	0x10084c51c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2de0>
10084c510:     	ldr	x0, [sp, #0x200]
10084c514:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084c518:     	tbz	w0, #0x0, 0x10084e7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x508c>
10084c51c:     	mov	x28, x20
10084c520:     	ldr	x8, [x19, #0x8]
10084c524:     	ldr	x8, [x8, #0xe0]
10084c528:     	cbz	x8, 0x10084c670 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2f34>
10084c52c:     	mov	x0, x19
10084c530:     	blr	x8
10084c534:     	cbz	x0, 0x10084c680 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2f44>
10084c538:     	mov	x20, x0
10084c53c:     	cbz	x28, 0x10084c590 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2e54>
10084c540:     	ldr	x8, [x28]
10084c544:     	subs	x8, x8, #0x1
10084c548:     	str	x8, [x28]
10084c54c:     	b.ne	0x10084c560 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2e24>
10084c550:     	ldr	x8, [x28, #0x8]
10084c554:     	ldr	x8, [x8, #0x30]
10084c558:     	mov	x0, x28
10084c55c:     	blr	x8
10084c560:     	ldr	x8, [x20]
10084c564:     	add	x8, x8, #0x1
10084c568:     	str	x8, [x20]
10084c56c:     	ldr	x8, [x28]
10084c570:     	subs	x8, x8, #0x1
10084c574:     	str	x8, [x28]
10084c578:     	b.ne	0x10084c59c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2e60>
10084c57c:     	ldr	x8, [x28, #0x8]
10084c580:     	ldr	x8, [x8, #0x30]
10084c584:     	mov	x0, x28
10084c588:     	blr	x8
10084c58c:     	b	0x10084c59c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2e60>
10084c590:     	ldr	x8, [x20]
10084c594:     	add	x8, x8, #0x1
10084c598:     	str	x8, [x20]
10084c59c:     	mov	x0, x20
10084c5a0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084c5a4:     	ldr	x1, [x1, #0x98]
10084c5a8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10084c5ac:     	cbz	w0, 0x10084c510 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2dd4>
10084c5b0:     	cmn	w0, #0x1
10084c5b4:     	b.eq	0x10084e7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x508c>
10084c5b8:     	ldr	x8, [sp, #0x220]
10084c5bc:     	ldr	x1, [x8, #0x10]
10084c5c0:     	cbz	x1, 0x10084eefc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x57c0>
10084c5c4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084c5c8:     	ldr	x2, [x8, #0x400]
10084c5cc:     	ldr	x0, [sp, #0x200]
10084c5d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084c5d4:     	cbz	x0, 0x10084e7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x508c>
10084c5d8:     	mov	x21, x0
10084c5dc:     	mov	w8, #0xb8               ; =184
10084c5e0:     	str	w8, [x23, #0x28]
10084c5e4:     	ldr	x8, [sp, #0x128]
10084c5e8:     	stp	x20, x8, [x29, #-0x90]
10084c5ec:     	sub	x2, x29, #0x90
10084c5f0:     	ldr	x0, [sp, #0x200]
10084c5f4:     	mov	x1, x21
10084c5f8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084c5fc:     	mov	x28, x0
10084c600:     	ldr	x8, [x21]
10084c604:     	subs	x8, x8, #0x1
10084c608:     	str	x8, [x21]
10084c60c:     	b.ne	0x10084c620 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2ee4>
10084c610:     	ldr	x8, [x21, #0x8]
10084c614:     	ldr	x8, [x8, #0x30]
10084c618:     	mov	x0, x21
10084c61c:     	blr	x8
10084c620:     	cbz	x28, 0x10084e7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x508c>
10084c624:     	mov	x0, x28
10084c628:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084c62c:     	cmn	w0, #0x1
10084c630:     	b.eq	0x10084ef7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5840>
10084c634:     	mov	x21, x0
10084c638:     	ldr	x8, [x28]
10084c63c:     	subs	x8, x8, #0x1
10084c640:     	str	x8, [x28]
10084c644:     	b.ne	0x10084c658 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2f1c>
10084c648:     	ldr	x8, [x28, #0x8]
10084c64c:     	ldr	x8, [x8, #0x30]
10084c650:     	mov	x0, x28
10084c654:     	blr	x8
10084c658:     	cbz	w21, 0x10084c510 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2dd4>
10084c65c:     	ldr	x0, [sp, #0x1a8]
10084c660:     	mov	x1, x20
10084c664:     	bl	0x102411a30 <_LIST_APPEND0>
10084c668:     	tbnz	w0, #0x0, 0x10084c510 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2dd4>
10084c66c:     	b	0x10084e7c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x508c>
10084c670:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084c674:     	add	x0, x0, #0x9c7
10084c678:     	mov	x1, x19
10084c67c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084c680:     	ldr	x0, [sp, #0x200]
10084c684:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084c688:     	tbz	w0, #0x0, 0x10084f3d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c9c>
10084c68c:     	ldr	x9, [sp, #0x1a8]
10084c690:     	ldr	x8, [x9]
10084c694:     	add	x8, x8, #0x1
10084c698:     	str	x8, [x9]
10084c69c:     	ldr	x8, [x19]
10084c6a0:     	subs	x8, x8, #0x1
10084c6a4:     	str	x8, [x19]
10084c6a8:     	b.eq	0x10084c6c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2f8c>
10084c6ac:     	ldr	x9, [sp, #0x1a8]
10084c6b0:     	ldr	x8, [x9]
10084c6b4:     	subs	x8, x8, #0x1
10084c6b8:     	str	x8, [x9]
10084c6bc:     	b.eq	0x10084c6ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2fb0>
10084c6c0:     	cbnz	x28, 0x10084c700 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2fc4>
10084c6c4:     	b	0x10084c740 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3004>
10084c6c8:     	ldr	x8, [x19, #0x8]
10084c6cc:     	ldr	x8, [x8, #0x30]
10084c6d0:     	mov	x0, x19
10084c6d4:     	blr	x8
10084c6d8:     	ldr	x9, [sp, #0x1a8]
10084c6dc:     	ldr	x8, [x9]
10084c6e0:     	subs	x8, x8, #0x1
10084c6e4:     	str	x8, [x9]
10084c6e8:     	b.ne	0x10084c6c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2f84>
10084c6ec:     	ldr	x0, [sp, #0x1a8]
10084c6f0:     	ldr	x8, [x0, #0x8]
10084c6f4:     	ldr	x8, [x8, #0x30]
10084c6f8:     	blr	x8
10084c6fc:     	cbz	x28, 0x10084c740 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3004>
10084c700:     	ldr	x8, [x28]
10084c704:     	subs	x8, x8, #0x1
10084c708:     	str	x8, [x28]
10084c70c:     	b.ne	0x10084c724 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2fe8>
10084c710:     	ldr	x8, [x28, #0x8]
10084c714:     	ldr	x8, [x8, #0x30]
10084c718:     	mov	x0, x28
10084c71c:     	blr	x8
10084c720:     	ldr	x8, [x28]
10084c724:     	subs	x8, x8, #0x1
10084c728:     	str	x8, [x28]
10084c72c:     	b.ne	0x10084c740 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3004>
10084c730:     	ldr	x8, [x28, #0x8]
10084c734:     	ldr	x8, [x8, #0x30]
10084c738:     	mov	x0, x28
10084c73c:     	blr	x8
10084c740:     	ldr	x8, [sp, #0x120]
10084c744:     	cbz	x8, 0x10084c76c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3030>
10084c748:     	ldr	x9, [sp, #0x120]
10084c74c:     	ldr	x8, [x9]
10084c750:     	subs	x8, x8, #0x1
10084c754:     	str	x8, [x9]
10084c758:     	b.ne	0x10084c76c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3030>
10084c75c:     	ldr	x0, [sp, #0x120]
10084c760:     	ldr	x8, [x0, #0x8]
10084c764:     	ldr	x8, [x8, #0x30]
10084c768:     	blr	x8
10084c76c:     	ldr	x0, [sp, #0x1b8]
10084c770:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084c774:     	cbz	w0, 0x10084c784 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3048>
10084c778:     	cmn	w0, #0x1
10084c77c:     	b.ne	0x10084c7e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x30ac>
10084c780:     	b	0x10084f47c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d40>
10084c784:     	ldr	x8, [sp, #0x178]
10084c788:     	cbz	x8, 0x10084f4c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d88>
10084c78c:     	ldr	x8, [sp, #0x218]
10084c790:     	ldr	x8, [x8, #0x10]
10084c794:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084c798:     	add	x10, x10, #0x410
10084c79c:     	ldp	x9, x10, [x10]
10084c7a0:     	mov	w11, #0xbb              ; =187
10084c7a4:     	str	w11, [x23, #0x28]
10084c7a8:     	stur	x9, [x29, #-0x90]
10084c7ac:     	ldr	x9, [sp, #0x140]
10084c7b0:     	stp	x9, x8, [x29, #-0x88]
10084c7b4:     	stur	x10, [x29, #-0x78]
10084c7b8:     	sub	x2, x29, #0x90
10084c7bc:     	ldr	x0, [sp, #0x200]
10084c7c0:     	ldr	x1, [sp, #0x178]
10084c7c4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10084c7c8:     	cbz	x0, 0x10084f514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5dd8>
10084c7cc:     	ldr	x8, [x0]
10084c7d0:     	subs	x8, x8, #0x1
10084c7d4:     	str	x8, [x0]
10084c7d8:     	b.ne	0x10084c7e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x30ac>
10084c7dc:     	ldr	x8, [x0, #0x8]
10084c7e0:     	ldr	x8, [x8, #0x30]
10084c7e4:     	blr	x8
10084c7e8:     	ldr	x0, [sp, #0x1b8]
10084c7ec:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084c7f0:     	cmp	w0, #0x1
10084c7f4:     	b.eq	0x10084c810 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x30d4>
10084c7f8:     	cmn	w0, #0x1
10084c7fc:     	b.eq	0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c800:     	ldr	x0, [sp, #0x200]
10084c804:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10084c808:     	mov	x28, x0
10084c80c:     	b	0x10084c820 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x30e4>
10084c810:     	ldr	x28, [sp, #0x1b8]
10084c814:     	ldr	x8, [x28]
10084c818:     	add	x8, x8, #0x1
10084c81c:     	str	x8, [x28]
10084c820:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084c824:     	add	x8, x8, #0xf78
10084c828:     	ldr	x2, [x8, #0x160]
10084c82c:     	ldr	x0, [sp, #0x200]
10084c830:     	mov	x1, x28
10084c834:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084c838:     	mov	x21, x0
10084c83c:     	ldr	x8, [x28]
10084c840:     	subs	x8, x8, #0x1
10084c844:     	str	x8, [x28]
10084c848:     	b.ne	0x10084c85c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3120>
10084c84c:     	ldr	x8, [x28, #0x8]
10084c850:     	ldr	x8, [x8, #0x30]
10084c854:     	mov	x0, x28
10084c858:     	blr	x8
10084c85c:     	cbz	x21, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c860:     	mov	w8, #0xc1               ; =193
10084c864:     	str	w8, [x23, #0x28]
10084c868:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084c86c:     	ldr	x2, [x8, #0x420]
10084c870:     	ldr	x0, [sp, #0x200]
10084c874:     	mov	x1, x21
10084c878:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084c87c:     	mov	x28, x0
10084c880:     	ldr	x8, [x21]
10084c884:     	subs	x8, x8, #0x1
10084c888:     	str	x8, [x21]
10084c88c:     	b.ne	0x10084c8a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3164>
10084c890:     	ldr	x8, [x21, #0x8]
10084c894:     	ldr	x8, [x8, #0x30]
10084c898:     	mov	x0, x21
10084c89c:     	blr	x8
10084c8a0:     	cbz	x28, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c8a4:     	mov	x0, x28
10084c8a8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084c8ac:     	cmp	w0, #0x1
10084c8b0:     	b.eq	0x10084c8f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x31b8>
10084c8b4:     	cmn	w0, #0x1
10084c8b8:     	b.eq	0x10084f538 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5dfc>
10084c8bc:     	ldr	x8, [x28]
10084c8c0:     	subs	x8, x8, #0x1
10084c8c4:     	str	x8, [x28]
10084c8c8:     	b.ne	0x10084c8dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x31a0>
10084c8cc:     	ldr	x8, [x28, #0x8]
10084c8d0:     	ldr	x8, [x8, #0x30]
10084c8d4:     	mov	x0, x28
10084c8d8:     	blr	x8
10084c8dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084c8e0:     	add	x8, x8, #0xf78
10084c8e4:     	ldr	x28, [x8, #0x48]
10084c8e8:     	ldr	x8, [x28]
10084c8ec:     	add	x8, x8, #0x1
10084c8f0:     	str	x8, [x28]
10084c8f4:     	mov	x0, x28
10084c8f8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084c8fc:     	mov	x21, x0
10084c900:     	ldr	x8, [x28]
10084c904:     	subs	x8, x8, #0x1
10084c908:     	str	x8, [x28]
10084c90c:     	b.ne	0x10084c920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x31e4>
10084c910:     	ldr	x8, [x28, #0x8]
10084c914:     	ldr	x8, [x8, #0x30]
10084c918:     	mov	x0, x28
10084c91c:     	blr	x8
10084c920:     	cbz	x21, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c924:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084c928:     	ldr	x2, [x8, #0x240]
10084c92c:     	ldr	x0, [sp, #0x200]
10084c930:     	mov	x1, x21
10084c934:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084c938:     	mov	x28, x0
10084c93c:     	ldr	x8, [x21]
10084c940:     	subs	x8, x8, #0x1
10084c944:     	str	x8, [x21]
10084c948:     	b.ne	0x10084c95c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3220>
10084c94c:     	ldr	x8, [x21, #0x8]
10084c950:     	ldr	x8, [x8, #0x30]
10084c954:     	mov	x0, x21
10084c958:     	blr	x8
10084c95c:     	cbz	x28, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c960:     	mov	w8, #0xc1               ; =193
10084c964:     	str	w8, [x23, #0x28]
10084c968:     	ldr	x0, [sp, #0x200]
10084c96c:     	mov	x1, x28
10084c970:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084c974:     	mov	x21, x0
10084c978:     	ldr	x8, [x28]
10084c97c:     	subs	x8, x8, #0x1
10084c980:     	str	x8, [x28]
10084c984:     	b.ne	0x10084c998 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x325c>
10084c988:     	ldr	x8, [x28, #0x8]
10084c98c:     	ldr	x8, [x8, #0x30]
10084c990:     	mov	x0, x28
10084c994:     	blr	x8
10084c998:     	cbz	x21, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c99c:     	ldr	x2, [x26, #0x248]
10084c9a0:     	ldr	x0, [sp, #0x200]
10084c9a4:     	mov	x1, x21
10084c9a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084c9ac:     	mov	x28, x0
10084c9b0:     	ldr	x8, [x21]
10084c9b4:     	subs	x8, x8, #0x1
10084c9b8:     	str	x8, [x21]
10084c9bc:     	b.ne	0x10084c9d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3294>
10084c9c0:     	ldr	x8, [x21, #0x8]
10084c9c4:     	ldr	x8, [x8, #0x30]
10084c9c8:     	mov	x0, x21
10084c9cc:     	blr	x8
10084c9d0:     	cbz	x28, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084c9d4:     	mov	w8, #0xc1               ; =193
10084c9d8:     	str	w8, [x23, #0x28]
10084c9dc:     	ldr	x0, [sp, #0x200]
10084c9e0:     	mov	x1, x28
10084c9e4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084c9e8:     	str	x0, [sp, #0x118]
10084c9ec:     	ldr	x8, [x28]
10084c9f0:     	subs	x8, x8, #0x1
10084c9f4:     	str	x8, [x28]
10084c9f8:     	b.ne	0x10084ca0c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x32d0>
10084c9fc:     	ldr	x8, [x28, #0x8]
10084ca00:     	ldr	x8, [x8, #0x30]
10084ca04:     	mov	x0, x28
10084ca08:     	blr	x8
10084ca0c:     	ldr	x8, [sp, #0x118]
10084ca10:     	cbz	x8, 0x10084f1ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ab0>
10084ca14:     	ldr	x8, [sp, #0x1c0]
10084ca18:     	cbz	x8, 0x10084ca40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3304>
10084ca1c:     	ldr	x9, [sp, #0x1c0]
10084ca20:     	ldr	x8, [x9]
10084ca24:     	subs	x8, x8, #0x1
10084ca28:     	str	x8, [x9]
10084ca2c:     	b.ne	0x10084ca40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3304>
10084ca30:     	ldr	x0, [sp, #0x1c0]
10084ca34:     	ldr	x8, [x0, #0x8]
10084ca38:     	ldr	x8, [x8, #0x30]
10084ca3c:     	blr	x8
10084ca40:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084ca44:     	add	x8, x8, #0xf78
10084ca48:     	ldr	x2, [x8, #0x160]
10084ca4c:     	ldr	x0, [sp, #0x200]
10084ca50:     	mov	x1, x25
10084ca54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084ca58:     	cbz	x0, 0x10084f2c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b84>
10084ca5c:     	mov	x20, x0
10084ca60:     	ldr	x2, [x26, #0x248]
10084ca64:     	ldr	x0, [sp, #0x200]
10084ca68:     	ldr	x1, [sp, #0x140]
10084ca6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084ca70:     	cbz	x0, 0x10084f2e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ba8>
10084ca74:     	mov	x21, x0
10084ca78:     	mov	w8, #0xc3               ; =195
10084ca7c:     	str	w8, [x23, #0x28]
10084ca80:     	ldr	x0, [sp, #0x200]
10084ca84:     	mov	x1, x21
10084ca88:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084ca8c:     	mov	x28, x0
10084ca90:     	ldr	x8, [x21]
10084ca94:     	subs	x8, x8, #0x1
10084ca98:     	str	x8, [x21]
10084ca9c:     	b.ne	0x10084cab0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3374>
10084caa0:     	ldr	x8, [x21, #0x8]
10084caa4:     	ldr	x8, [x8, #0x30]
10084caa8:     	mov	x0, x21
10084caac:     	blr	x8
10084cab0:     	cbz	x28, 0x10084f2e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ba8>
10084cab4:     	ldr	x19, [sp, #0x200]
10084cab8:     	mov	x0, x19
10084cabc:     	mov	w1, #0x2                ; =2
10084cac0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084cac4:     	mov	x21, x0
10084cac8:     	str	x28, [x0, #0x18]
10084cacc:     	ldr	x8, [sp, #0x218]
10084cad0:     	ldr	x8, [x8, #0x10]
10084cad4:     	ldr	x9, [x8]
10084cad8:     	add	x9, x9, #0x1
10084cadc:     	str	x9, [x8]
10084cae0:     	str	x8, [x0, #0x20]
10084cae4:     	mov	x0, x19
10084cae8:     	mov	x1, #0x0                ; =0
10084caec:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084caf0:     	mov	x28, x0
10084caf4:     	mov	w8, #0xc2               ; =194
10084caf8:     	str	w8, [x23, #0x28]
10084cafc:     	stp	x21, x0, [x29, #-0x90]
10084cb00:     	sub	x2, x29, #0x90
10084cb04:     	mov	x0, x19
10084cb08:     	mov	x1, x20
10084cb0c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084cb10:     	str	x0, [sp, #0x110]
10084cb14:     	ldr	x8, [x20]
10084cb18:     	subs	x8, x8, #0x1
10084cb1c:     	str	x8, [x20]
10084cb20:     	b.eq	0x10084cb50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3414>
10084cb24:     	ldr	x8, [x21]
10084cb28:     	subs	x8, x8, #0x1
10084cb2c:     	str	x8, [x21]
10084cb30:     	b.eq	0x10084cb70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3434>
10084cb34:     	ldr	x8, [x28]
10084cb38:     	subs	x8, x8, #0x1
10084cb3c:     	str	x8, [x28]
10084cb40:     	b.eq	0x10084cb90 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3454>
10084cb44:     	ldr	x8, [sp, #0x110]
10084cb48:     	cbnz	x8, 0x10084cba8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x346c>
10084cb4c:     	b	0x10084f2c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b84>
10084cb50:     	ldr	x8, [x20, #0x8]
10084cb54:     	ldr	x8, [x8, #0x30]
10084cb58:     	mov	x0, x20
10084cb5c:     	blr	x8
10084cb60:     	ldr	x8, [x21]
10084cb64:     	subs	x8, x8, #0x1
10084cb68:     	str	x8, [x21]
10084cb6c:     	b.ne	0x10084cb34 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x33f8>
10084cb70:     	ldr	x8, [x21, #0x8]
10084cb74:     	ldr	x8, [x8, #0x30]
10084cb78:     	mov	x0, x21
10084cb7c:     	blr	x8
10084cb80:     	ldr	x8, [x28]
10084cb84:     	subs	x8, x8, #0x1
10084cb88:     	str	x8, [x28]
10084cb8c:     	b.ne	0x10084cb44 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3408>
10084cb90:     	ldr	x8, [x28, #0x8]
10084cb94:     	ldr	x8, [x8, #0x30]
10084cb98:     	mov	x0, x28
10084cb9c:     	blr	x8
10084cba0:     	ldr	x8, [sp, #0x110]
10084cba4:     	cbz	x8, 0x10084f2c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b84>
10084cba8:     	ldr	x8, [sp, #0x1c8]
10084cbac:     	cbz	x8, 0x10084cbd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3498>
10084cbb0:     	ldr	x9, [sp, #0x1c8]
10084cbb4:     	ldr	x8, [x9]
10084cbb8:     	subs	x8, x8, #0x1
10084cbbc:     	str	x8, [x9]
10084cbc0:     	b.ne	0x10084cbd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3498>
10084cbc4:     	ldr	x0, [sp, #0x1c8]
10084cbc8:     	ldr	x8, [x0, #0x8]
10084cbcc:     	ldr	x8, [x8, #0x30]
10084cbd0:     	blr	x8
10084cbd4:     	ldr	x0, [sp, #0x110]
10084cbd8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084cbdc:     	cbz	w0, 0x10084cc70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3534>
10084cbe0:     	cmn	w0, #0x1
10084cbe4:     	b.eq	0x10084f4a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d64>
10084cbe8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084cbec:     	ldr	x0, [x8, #0x430]
10084cbf0:     	ldr	x1, [sp, #0x118]
10084cbf4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10084cbf8:     	cmp	w0, #0x1
10084cbfc:     	b.eq	0x10084cc0c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x34d0>
10084cc00:     	cmn	w0, #0x1
10084cc04:     	b.ne	0x10084cc70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3534>
10084cc08:     	b	0x10084f4a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d64>
10084cc0c:     	ldr	x8, [sp, #0x178]
10084cc10:     	cbz	x8, 0x10084f8d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6194>
10084cc14:     	ldr	x8, [sp, #0x218]
10084cc18:     	ldr	x8, [x8, #0x10]
10084cc1c:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084cc20:     	add	x10, x10, #0x438
10084cc24:     	ldp	x9, x10, [x10]
10084cc28:     	mov	w11, #0xc7              ; =199
10084cc2c:     	str	w11, [x23, #0x28]
10084cc30:     	stur	x9, [x29, #-0x90]
10084cc34:     	ldr	x9, [sp, #0x140]
10084cc38:     	stp	x9, x8, [x29, #-0x88]
10084cc3c:     	stur	x10, [x29, #-0x78]
10084cc40:     	sub	x2, x29, #0x90
10084cc44:     	ldr	x0, [sp, #0x200]
10084cc48:     	ldr	x1, [sp, #0x178]
10084cc4c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10084cc50:     	cbz	x0, 0x10084f994 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6258>
10084cc54:     	ldr	x8, [x0]
10084cc58:     	subs	x8, x8, #0x1
10084cc5c:     	str	x8, [x0]
10084cc60:     	b.ne	0x10084cc70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3534>
10084cc64:     	ldr	x8, [x0, #0x8]
10084cc68:     	ldr	x8, [x8, #0x30]
10084cc6c:     	blr	x8
10084cc70:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084cc74:     	ldr	x0, [x8, #0x448]
10084cc78:     	ldr	x1, [sp, #0x118]
10084cc7c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10084cc80:     	cmp	w0, #0x1
10084cc84:     	b.ne	0x10084cfb8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x387c>
10084cc88:     	ldr	x0, [sp, #0x1a8]
10084cc8c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084cc90:     	cbnz	w0, 0x10084cfb8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x387c>
10084cc94:     	ldr	x8, [sp, #0x178]
10084cc98:     	cbz	x8, 0x10084f428 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cec>
10084cc9c:     	ldr	x8, [sp, #0x218]
10084cca0:     	ldr	x8, [x8, #0x10]
10084cca4:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084cca8:     	add	x10, x10, #0x450
10084ccac:     	ldp	x9, x10, [x10]
10084ccb0:     	mov	w11, #0xce              ; =206
10084ccb4:     	str	w11, [x23, #0x28]
10084ccb8:     	stur	x9, [x29, #-0x90]
10084ccbc:     	ldr	x9, [sp, #0x140]
10084ccc0:     	stp	x9, x8, [x29, #-0x88]
10084ccc4:     	stur	x10, [x29, #-0x78]
10084ccc8:     	sub	x2, x29, #0x90
10084cccc:     	ldr	x0, [sp, #0x200]
10084ccd0:     	ldr	x1, [sp, #0x178]
10084ccd4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10084ccd8:     	cbz	x0, 0x10084f210 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ad4>
10084ccdc:     	bl	0x1024a16c0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis.cold.1>
10084cce0:     	ldr	x0, [sp, #0x110]
10084cce4:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084cce8:     	str	x0, [sp, #0x1c8]
10084ccec:     	cbz	x0, 0x10084f57c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e40>
10084ccf0:     	ldr	x8, [sp, #0x1c8]
10084ccf4:     	ldr	x8, [x8, #0x8]
10084ccf8:     	ldr	x8, [x8, #0xe0]
10084ccfc:     	cbz	x8, 0x10084cfc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3888>
10084cd00:     	mov	x28, #0x0               ; =0
10084cd04:     	b	0x10084cd28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35ec>
10084cd08:     	ldr	x0, [sp, #0x200]
10084cd0c:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084cd10:     	cbz	w0, 0x10084f7e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x60a4>
10084cd14:     	ldr	x8, [sp, #0x1c8]
10084cd18:     	ldr	x8, [x8, #0x8]
10084cd1c:     	ldr	x8, [x8, #0xe0]
10084cd20:     	mov	x28, x20
10084cd24:     	cbz	x8, 0x10084cfc8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x388c>
10084cd28:     	ldr	x0, [sp, #0x1c8]
10084cd2c:     	blr	x8
10084cd30:     	cbz	x0, 0x10084cfdc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x38a0>
10084cd34:     	mov	x20, x0
10084cd38:     	cbz	x28, 0x10084cd5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3620>
10084cd3c:     	ldr	x8, [x28]
10084cd40:     	subs	x8, x8, #0x1
10084cd44:     	str	x8, [x28]
10084cd48:     	b.ne	0x10084cd5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3620>
10084cd4c:     	ldr	x8, [x28, #0x8]
10084cd50:     	ldr	x8, [x8, #0x30]
10084cd54:     	mov	x0, x28
10084cd58:     	blr	x8
10084cd5c:     	ldr	x8, [sp, #0x1e8]
10084cd60:     	ldr	x0, [x8, #0x10]
10084cd64:     	str	x20, [x8, #0x10]
10084cd68:     	ldr	x8, [x20]
10084cd6c:     	add	x8, x8, #0x1
10084cd70:     	str	x8, [x20]
10084cd74:     	cbz	x0, 0x10084cd94 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3658>
10084cd78:     	ldr	x8, [x0]
10084cd7c:     	subs	x8, x8, #0x1
10084cd80:     	str	x8, [x0]
10084cd84:     	b.ne	0x10084cd94 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3658>
10084cd88:     	ldr	x8, [x0, #0x8]
10084cd8c:     	ldr	x8, [x8, #0x30]
10084cd90:     	blr	x8
10084cd94:     	ldr	x0, [sp, #0x1a8]
10084cd98:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084cd9c:     	cbz	x0, 0x10084f328 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5bec>
10084cda0:     	mov	x21, x0
10084cda4:     	ldr	x9, [sp, #0x220]
10084cda8:     	stur	x9, [x29, #-0x90]
10084cdac:     	ldr	x8, [x9]
10084cdb0:     	add	x8, x8, #0x1
10084cdb4:     	str	x8, [x9]
10084cdb8:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10084cdbc:     	ldr	x9, [sp, #0x218]
10084cdc0:     	stp	x0, x9, [x29, #-0x88]
10084cdc4:     	ldr	x8, [x9]
10084cdc8:     	add	x8, x8, #0x1
10084cdcc:     	str	x8, [x9]
10084cdd0:     	ldr	x9, [sp, #0x1e8]
10084cdd4:     	stur	x9, [x29, #-0x78]
10084cdd8:     	ldr	x8, [x9]
10084cddc:     	add	x8, x8, #0x1
10084cde0:     	str	x8, [x9]
10084cde4:     	sub	x0, x29, #0x90
10084cde8:     	bl	0x100850690 <_MAKE_GENERATOR_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$genexpr__1_genexpr>
10084cdec:     	mov	x28, x0
10084cdf0:     	ldr	x8, [x21]
10084cdf4:     	subs	x8, x8, #0x1
10084cdf8:     	str	x8, [x21]
10084cdfc:     	b.ne	0x10084ce10 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x36d4>
10084ce00:     	ldr	x8, [x21, #0x8]
10084ce04:     	ldr	x8, [x8, #0x30]
10084ce08:     	mov	x0, x21
10084ce0c:     	blr	x8
10084ce10:     	ldr	x0, [sp, #0x200]
10084ce14:     	mov	x1, x28
10084ce18:     	bl	0x10256facc <_BUILTIN_ANY>
10084ce1c:     	mov	x21, x0
10084ce20:     	ldr	x8, [x28]
10084ce24:     	subs	x8, x8, #0x1
10084ce28:     	str	x8, [x28]
10084ce2c:     	b.ne	0x10084ce40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3704>
10084ce30:     	ldr	x8, [x28, #0x8]
10084ce34:     	ldr	x8, [x8, #0x30]
10084ce38:     	mov	x0, x28
10084ce3c:     	blr	x8
10084ce40:     	cbz	x21, 0x10084f328 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5bec>
10084ce44:     	mov	x0, x21
10084ce48:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084ce4c:     	mov	x28, x0
10084ce50:     	ldr	x8, [x21]
10084ce54:     	subs	x8, x8, #0x1
10084ce58:     	str	x8, [x21]
10084ce5c:     	b.ne	0x10084ce70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3734>
10084ce60:     	ldr	x8, [x21, #0x8]
10084ce64:     	ldr	x8, [x8, #0x30]
10084ce68:     	mov	x0, x21
10084ce6c:     	blr	x8
10084ce70:     	cmp	w28, #0x1
10084ce74:     	b.eq	0x10084cd14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35d8>
10084ce78:     	ldr	x8, [sp, #0x178]
10084ce7c:     	cbz	x8, 0x10084f6e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5fa4>
10084ce80:     	ldr	x8, [sp, #0x218]
10084ce84:     	ldr	x19, [x8, #0x10]
10084ce88:     	cbz	x19, 0x10084f734 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ff8>
10084ce8c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ce90:     	ldr	x8, [x8, #0x468]
10084ce94:     	str	x8, [sp, #0x1c0]
10084ce98:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ce9c:     	ldr	x21, [x8, #0x480]
10084cea0:     	ldr	x22, [sp, #0x200]
10084cea4:     	mov	x0, x22
10084cea8:     	mov	w1, #0x3                ; =3
10084ceac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084ceb0:     	mov	x28, x0
10084ceb4:     	ldr	x8, [x21]
10084ceb8:     	add	x8, x8, #0x1
10084cebc:     	str	x8, [x21]
10084cec0:     	str	x21, [x0, #0x18]
10084cec4:     	ldr	x8, [sp, #0x1e8]
10084cec8:     	ldr	x1, [x8, #0x10]
10084cecc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084ced0:     	add	x8, x8, #0xf78
10084ced4:     	ldr	x2, [x8, #0x48]
10084ced8:     	mov	x0, x22
10084cedc:     	bl	0x10241882c <_BUILTIN_FORMAT>
10084cee0:     	cbz	x0, 0x10084f788 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x604c>
10084cee4:     	str	x0, [x28, #0x20]
10084cee8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ceec:     	ldr	x8, [x8, #0x488]
10084cef0:     	ldr	x9, [x8]
10084cef4:     	add	x9, x9, #0x1
10084cef8:     	str	x9, [x8]
10084cefc:     	str	x8, [x28, #0x28]
10084cf00:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084cf04:     	add	x8, x8, #0xf78
10084cf08:     	ldr	x0, [x8, #0x48]
10084cf0c:     	mov	x1, x28
10084cf10:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10084cf14:     	mov	x21, x0
10084cf18:     	ldr	x8, [x28]
10084cf1c:     	subs	x8, x8, #0x1
10084cf20:     	str	x8, [x28]
10084cf24:     	b.ne	0x10084cf38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x37fc>
10084cf28:     	ldr	x8, [x28, #0x8]
10084cf2c:     	ldr	x8, [x8, #0x30]
10084cf30:     	mov	x0, x28
10084cf34:     	blr	x8
10084cf38:     	ldr	x8, [sp, #0x1e8]
10084cf3c:     	ldr	x8, [x8, #0x10]
10084cf40:     	mov	w9, #0xda               ; =218
10084cf44:     	str	w9, [x23, #0x28]
10084cf48:     	ldr	x10, [sp, #0x1c0]
10084cf4c:     	ldr	x9, [sp, #0x140]
10084cf50:     	stp	x10, x9, [x29, #-0x90]
10084cf54:     	stp	x19, x21, [x29, #-0x80]
10084cf58:     	stur	x8, [x29, #-0x70]
10084cf5c:     	sub	x2, x29, #0x90
10084cf60:     	ldr	x0, [sp, #0x200]
10084cf64:     	ldr	x1, [sp, #0x178]
10084cf68:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084cf6c:     	mov	x28, x0
10084cf70:     	ldr	x8, [x21]
10084cf74:     	subs	x8, x8, #0x1
10084cf78:     	str	x8, [x21]
10084cf7c:     	b.ne	0x10084cf90 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3854>
10084cf80:     	ldr	x8, [x21, #0x8]
10084cf84:     	ldr	x8, [x8, #0x30]
10084cf88:     	mov	x0, x21
10084cf8c:     	blr	x8
10084cf90:     	cbz	x28, 0x10084f7bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6080>
10084cf94:     	ldr	x8, [x28]
10084cf98:     	subs	x8, x8, #0x1
10084cf9c:     	str	x8, [x28]
10084cfa0:     	b.ne	0x10084cd08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35cc>
10084cfa4:     	ldr	x8, [x28, #0x8]
10084cfa8:     	ldr	x8, [x8, #0x30]
10084cfac:     	mov	x0, x28
10084cfb0:     	blr	x8
10084cfb4:     	b	0x10084cd08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35cc>
10084cfb8:     	cmn	w0, #0x1
10084cfbc:     	b.ne	0x10084cce0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x35a4>
10084cfc0:     	b	0x10084f3b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c78>
10084cfc4:     	mov	x20, #0x0               ; =0
10084cfc8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084cfcc:     	add	x0, x0, #0x9c7
10084cfd0:     	ldr	x1, [sp, #0x1c8]
10084cfd4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084cfd8:     	mov	x28, x20
10084cfdc:     	ldr	x0, [sp, #0x200]
10084cfe0:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084cfe4:     	tbz	w0, #0x0, 0x10084f254 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b18>
10084cfe8:     	cbz	x28, 0x10084d00c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x38d0>
10084cfec:     	ldr	x8, [x28]
10084cff0:     	subs	x8, x8, #0x1
10084cff4:     	str	x8, [x28]
10084cff8:     	b.ne	0x10084d00c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x38d0>
10084cffc:     	ldr	x8, [x28, #0x8]
10084d000:     	ldr	x8, [x8, #0x30]
10084d004:     	mov	x0, x28
10084d008:     	blr	x8
10084d00c:     	ldr	x9, [sp, #0x1c8]
10084d010:     	ldr	x8, [x9]
10084d014:     	subs	x8, x8, #0x1
10084d018:     	str	x8, [x9]
10084d01c:     	b.ne	0x10084d030 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x38f4>
10084d020:     	ldr	x0, [sp, #0x1c8]
10084d024:     	ldr	x8, [x0, #0x8]
10084d028:     	ldr	x8, [x8, #0x30]
10084d02c:     	blr	x8
10084d030:     	ldr	x0, [sp, #0x1a8]
10084d034:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084d038:     	str	x0, [sp, #0x120]
10084d03c:     	cbz	x0, 0x10084f840 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6104>
10084d040:     	ldp	x28, x20, [sp, #0x168]
10084d044:     	ldr	x9, [sp, #0x1b0]
10084d048:     	ldp	x8, x10, [sp, #0x198]
10084d04c:     	stp	x9, x10, [sp, #0xf8]
10084d050:     	str	x8, [sp, #0x108]
10084d054:     	ldr	x8, [sp, #0x190]
10084d058:     	str	x8, [sp, #0x188]
10084d05c:     	ldr	x8, [sp, #0x160]
10084d060:     	stp	x8, xzr, [sp, #0x1c0]
10084d064:     	ldp	x8, x19, [sp, #0x1c0]
10084d068:     	stp	x8, x28, [sp, #0x160]
10084d06c:     	ldr	x9, [sp, #0x188]
10084d070:     	ldp	x8, x10, [sp, #0x100]
10084d074:     	stp	x9, x10, [sp, #0x190]
10084d078:     	str	x8, [sp, #0x1a0]
10084d07c:     	ldr	x8, [sp, #0xf8]
10084d080:     	str	x8, [sp, #0x1b0]
10084d084:     	str	x20, [sp, #0x170]
10084d088:     	ldr	x8, [sp, #0x120]
10084d08c:     	ldr	x8, [x8, #0x8]
10084d090:     	ldr	x8, [x8, #0xe0]
10084d094:     	cbz	x8, 0x10084e5cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e90>
10084d098:     	ldr	x0, [sp, #0x120]
10084d09c:     	blr	x8
10084d0a0:     	str	x0, [sp, #0x1c8]
10084d0a4:     	cbz	x0, 0x10084e5dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ea0>
10084d0a8:     	cbz	x19, 0x10084d0cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3990>
10084d0ac:     	ldr	x8, [x19]
10084d0b0:     	subs	x8, x8, #0x1
10084d0b4:     	str	x8, [x19]
10084d0b8:     	b.ne	0x10084d0cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3990>
10084d0bc:     	ldr	x8, [x19, #0x8]
10084d0c0:     	ldr	x8, [x8, #0x30]
10084d0c4:     	mov	x0, x19
10084d0c8:     	blr	x8
10084d0cc:     	ldr	x9, [sp, #0x1c8]
10084d0d0:     	ldr	x8, [x9]
10084d0d4:     	add	x8, x8, #0x1
10084d0d8:     	str	x8, [x9]
10084d0dc:     	ldr	x8, [sp, #0x1d0]
10084d0e0:     	cbz	x8, 0x10084d108 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x39cc>
10084d0e4:     	ldr	x9, [sp, #0x1d0]
10084d0e8:     	ldr	x8, [x9]
10084d0ec:     	subs	x8, x8, #0x1
10084d0f0:     	str	x8, [x9]
10084d0f4:     	b.ne	0x10084d108 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x39cc>
10084d0f8:     	ldr	x0, [sp, #0x1d0]
10084d0fc:     	ldr	x8, [x0, #0x8]
10084d100:     	ldr	x8, [x8, #0x30]
10084d104:     	blr	x8
10084d108:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d10c:     	add	x8, x8, #0xf78
10084d110:     	ldr	x2, [x8, #0x160]
10084d114:     	ldr	x0, [sp, #0x200]
10084d118:     	ldr	x1, [sp, #0x1c8]
10084d11c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d120:     	cbz	x0, 0x10084f3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cc0>
10084d124:     	mov	x20, x0
10084d128:     	mov	w8, #0xe2               ; =226
10084d12c:     	str	w8, [x23, #0x28]
10084d130:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d134:     	ldr	x2, [x8, #0x490]
10084d138:     	ldr	x0, [sp, #0x200]
10084d13c:     	mov	x1, x20
10084d140:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084d144:     	mov	x19, x0
10084d148:     	ldr	x8, [x20]
10084d14c:     	subs	x8, x8, #0x1
10084d150:     	str	x8, [x20]
10084d154:     	b.ne	0x10084d168 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3a2c>
10084d158:     	ldr	x8, [x20, #0x8]
10084d15c:     	ldr	x8, [x8, #0x30]
10084d160:     	mov	x0, x20
10084d164:     	blr	x8
10084d168:     	cbz	x19, 0x10084f3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cc0>
10084d16c:     	mov	x0, x19
10084d170:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084d174:     	cmp	w0, #0x1
10084d178:     	b.eq	0x10084d1bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3a80>
10084d17c:     	cmn	w0, #0x1
10084d180:     	b.eq	0x10084fa48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x630c>
10084d184:     	ldr	x8, [x19]
10084d188:     	subs	x8, x8, #0x1
10084d18c:     	str	x8, [x19]
10084d190:     	b.ne	0x10084d1a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3a68>
10084d194:     	ldr	x8, [x19, #0x8]
10084d198:     	ldr	x8, [x8, #0x30]
10084d19c:     	mov	x0, x19
10084d1a0:     	blr	x8
10084d1a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d1a8:     	add	x8, x8, #0xf78
10084d1ac:     	ldr	x19, [x8, #0x48]
10084d1b0:     	ldr	x8, [x19]
10084d1b4:     	add	x8, x8, #0x1
10084d1b8:     	str	x8, [x19]
10084d1bc:     	mov	x0, x19
10084d1c0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084d1c4:     	mov	x20, x0
10084d1c8:     	ldr	x8, [x19]
10084d1cc:     	subs	x8, x8, #0x1
10084d1d0:     	str	x8, [x19]
10084d1d4:     	b.ne	0x10084d1e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3aac>
10084d1d8:     	ldr	x8, [x19, #0x8]
10084d1dc:     	ldr	x8, [x8, #0x30]
10084d1e0:     	mov	x0, x19
10084d1e4:     	blr	x8
10084d1e8:     	cbz	x20, 0x10084f3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cc0>
10084d1ec:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d1f0:     	ldr	x2, [x8, #0x240]
10084d1f4:     	ldr	x0, [sp, #0x200]
10084d1f8:     	mov	x1, x20
10084d1fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d200:     	mov	x19, x0
10084d204:     	ldr	x8, [x20]
10084d208:     	subs	x8, x8, #0x1
10084d20c:     	str	x8, [x20]
10084d210:     	b.ne	0x10084d224 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3ae8>
10084d214:     	ldr	x8, [x20, #0x8]
10084d218:     	ldr	x8, [x8, #0x30]
10084d21c:     	mov	x0, x20
10084d220:     	blr	x8
10084d224:     	cbz	x19, 0x10084f3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cc0>
10084d228:     	mov	w8, #0xe2               ; =226
10084d22c:     	str	w8, [x23, #0x28]
10084d230:     	ldr	x0, [sp, #0x200]
10084d234:     	mov	x1, x19
10084d238:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084d23c:     	str	x0, [sp, #0x1c0]
10084d240:     	ldr	x8, [x19]
10084d244:     	subs	x8, x8, #0x1
10084d248:     	str	x8, [x19]
10084d24c:     	b.ne	0x10084d260 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3b24>
10084d250:     	ldr	x8, [x19, #0x8]
10084d254:     	ldr	x8, [x8, #0x30]
10084d258:     	mov	x0, x19
10084d25c:     	blr	x8
10084d260:     	ldr	x8, [sp, #0x1c0]
10084d264:     	cbz	x8, 0x10084f3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cc0>
10084d268:     	ldr	x8, [sp, #0x160]
10084d26c:     	cbz	x8, 0x10084d294 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3b58>
10084d270:     	ldr	x9, [sp, #0x160]
10084d274:     	ldr	x8, [x9]
10084d278:     	subs	x8, x8, #0x1
10084d27c:     	str	x8, [x9]
10084d280:     	b.ne	0x10084d294 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3b58>
10084d284:     	ldr	x0, [sp, #0x160]
10084d288:     	ldr	x8, [x0, #0x8]
10084d28c:     	ldr	x8, [x8, #0x30]
10084d290:     	blr	x8
10084d294:     	ldr	x8, [sp, #0x220]
10084d298:     	ldr	x1, [x8, #0x10]
10084d29c:     	cbz	x1, 0x10084f888 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x614c>
10084d2a0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d2a4:     	ldr	x2, [x8, #0x318]
10084d2a8:     	ldr	x0, [sp, #0x200]
10084d2ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d2b0:     	cbz	x0, 0x10084f674 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f38>
10084d2b4:     	mov	x19, x0
10084d2b8:     	ldr	x8, [sp, #0x218]
10084d2bc:     	ldr	x8, [x8, #0x10]
10084d2c0:     	cbz	x8, 0x10084f920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x61e4>
10084d2c4:     	mov	w9, #0xe3               ; =227
10084d2c8:     	str	w9, [x23, #0x28]
10084d2cc:     	stur	x8, [x29, #-0x90]
10084d2d0:     	ldr	x8, [sp, #0x1c0]
10084d2d4:     	stur	x8, [x29, #-0x88]
10084d2d8:     	sub	x2, x29, #0x90
10084d2dc:     	ldr	x0, [sp, #0x200]
10084d2e0:     	mov	x1, x19
10084d2e4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084d2e8:     	mov	x20, x0
10084d2ec:     	ldr	x8, [x19]
10084d2f0:     	subs	x8, x8, #0x1
10084d2f4:     	str	x8, [x19]
10084d2f8:     	b.ne	0x10084d30c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3bd0>
10084d2fc:     	ldr	x8, [x19, #0x8]
10084d300:     	ldr	x8, [x8, #0x30]
10084d304:     	mov	x0, x19
10084d308:     	blr	x8
10084d30c:     	cbz	x20, 0x10084f674 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f38>
10084d310:     	ldr	x8, [sp, #0x1e8]
10084d314:     	ldr	x0, [x8, #0x10]
10084d318:     	str	x20, [x8, #0x10]
10084d31c:     	cbz	x0, 0x10084d33c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c00>
10084d320:     	ldr	x8, [x0]
10084d324:     	subs	x8, x8, #0x1
10084d328:     	str	x8, [x0]
10084d32c:     	b.ne	0x10084d33c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c00>
10084d330:     	ldr	x8, [x0, #0x8]
10084d334:     	ldr	x8, [x8, #0x30]
10084d338:     	blr	x8
10084d33c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d340:     	add	x8, x8, #0xf78
10084d344:     	ldr	x2, [x8, #0x160]
10084d348:     	ldr	x0, [sp, #0x200]
10084d34c:     	ldr	x1, [sp, #0x1c8]
10084d350:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d354:     	cbz	x0, 0x10084f6bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f80>
10084d358:     	mov	x19, x0
10084d35c:     	mov	w8, #0xe4               ; =228
10084d360:     	str	w8, [x23, #0x28]
10084d364:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d368:     	ldr	x2, [x8, #0x498]
10084d36c:     	ldr	x0, [sp, #0x200]
10084d370:     	mov	x1, x19
10084d374:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084d378:     	str	x0, [sp, #0x188]
10084d37c:     	ldr	x8, [x19]
10084d380:     	subs	x8, x8, #0x1
10084d384:     	str	x8, [x19]
10084d388:     	b.ne	0x10084d39c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c60>
10084d38c:     	ldr	x8, [x19, #0x8]
10084d390:     	ldr	x8, [x8, #0x30]
10084d394:     	mov	x0, x19
10084d398:     	blr	x8
10084d39c:     	ldr	x8, [sp, #0x188]
10084d3a0:     	cbz	x8, 0x10084f6bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f80>
10084d3a4:     	ldr	x8, [sp, #0x190]
10084d3a8:     	cbz	x8, 0x10084d3d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c94>
10084d3ac:     	ldr	x9, [sp, #0x190]
10084d3b0:     	ldr	x8, [x9]
10084d3b4:     	subs	x8, x8, #0x1
10084d3b8:     	str	x8, [x9]
10084d3bc:     	b.ne	0x10084d3d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3c94>
10084d3c0:     	ldr	x0, [sp, #0x190]
10084d3c4:     	ldr	x8, [x0, #0x8]
10084d3c8:     	ldr	x8, [x8, #0x30]
10084d3cc:     	blr	x8
10084d3d0:     	ldr	x0, [sp, #0x188]
10084d3d4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084d3d8:     	ldr	x1, [x1, #0x98]
10084d3dc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10084d3e0:     	cbz	w0, 0x10084d4fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3dc0>
10084d3e4:     	cmn	w0, #0x1
10084d3e8:     	b.eq	0x10084fbb4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6478>
10084d3ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d3f0:     	add	x8, x8, #0xf78
10084d3f4:     	ldr	x2, [x8, #0x160]
10084d3f8:     	ldr	x0, [sp, #0x200]
10084d3fc:     	ldr	x1, [sp, #0x188]
10084d400:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d404:     	cbz	x0, 0x10084f8ac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6170>
10084d408:     	mov	x20, x0
10084d40c:     	mov	w8, #0xe8               ; =232
10084d410:     	str	w8, [x23, #0x28]
10084d414:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d418:     	ldr	x2, [x8, #0x4a0]
10084d41c:     	ldr	x0, [sp, #0x200]
10084d420:     	mov	x1, x20
10084d424:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084d428:     	mov	x19, x0
10084d42c:     	ldr	x8, [x20]
10084d430:     	subs	x8, x8, #0x1
10084d434:     	str	x8, [x20]
10084d438:     	b.ne	0x10084d44c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3d10>
10084d43c:     	ldr	x8, [x20, #0x8]
10084d440:     	ldr	x8, [x8, #0x30]
10084d444:     	mov	x0, x20
10084d448:     	blr	x8
10084d44c:     	cbz	x19, 0x10084f8ac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6170>
10084d450:     	mov	x0, x19
10084d454:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084d458:     	ldr	x1, [x1, #0x98]
10084d45c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10084d460:     	mov	x20, x0
10084d464:     	ldr	x8, [x19]
10084d468:     	subs	x8, x8, #0x1
10084d46c:     	str	x8, [x19]
10084d470:     	b.ne	0x10084d484 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3d48>
10084d474:     	ldr	x8, [x19, #0x8]
10084d478:     	ldr	x8, [x8, #0x30]
10084d47c:     	mov	x0, x19
10084d480:     	blr	x8
10084d484:     	cbz	w20, 0x10084d4fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3dc0>
10084d488:     	cmn	w20, #0x1
10084d48c:     	b.eq	0x10084f8ac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6170>
10084d490:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d494:     	add	x8, x8, #0xf78
10084d498:     	ldr	x2, [x8, #0x160]
10084d49c:     	ldr	x0, [sp, #0x200]
10084d4a0:     	ldr	x1, [sp, #0x188]
10084d4a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d4a8:     	cbz	x0, 0x10084fc38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x64fc>
10084d4ac:     	mov	x19, x0
10084d4b0:     	mov	w8, #0xe6               ; =230
10084d4b4:     	str	w8, [x23, #0x28]
10084d4b8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d4bc:     	ldr	x2, [x8, #0x4a0]
10084d4c0:     	ldr	x0, [sp, #0x200]
10084d4c4:     	mov	x1, x19
10084d4c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084d4cc:     	str	x0, [sp, #0x108]
10084d4d0:     	ldr	x8, [x19]
10084d4d4:     	subs	x8, x8, #0x1
10084d4d8:     	str	x8, [x19]
10084d4dc:     	b.ne	0x10084d4f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3db4>
10084d4e0:     	ldr	x8, [x19, #0x8]
10084d4e4:     	ldr	x8, [x8, #0x30]
10084d4e8:     	mov	x0, x19
10084d4ec:     	blr	x8
10084d4f0:     	ldr	x8, [sp, #0x108]
10084d4f4:     	cbnz	x8, 0x10084d508 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3dcc>
10084d4f8:     	b	0x10084fc38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x64fc>
10084d4fc:     	ldr	x0, [sp, #0x200]
10084d500:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10084d504:     	str	x0, [sp, #0x108]
10084d508:     	ldr	x8, [sp, #0x198]
10084d50c:     	cbz	x8, 0x10084d534 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3df8>
10084d510:     	ldr	x9, [sp, #0x198]
10084d514:     	ldr	x8, [x9]
10084d518:     	subs	x8, x8, #0x1
10084d51c:     	str	x8, [x9]
10084d520:     	b.ne	0x10084d534 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3df8>
10084d524:     	ldr	x0, [sp, #0x198]
10084d528:     	ldr	x8, [x0, #0x8]
10084d52c:     	ldr	x8, [x8, #0x30]
10084d530:     	blr	x8
10084d534:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d538:     	ldr	x2, [x8, #0x4a8]
10084d53c:     	ldr	x0, [sp, #0x200]
10084d540:     	ldr	x1, [sp, #0x108]
10084d544:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d548:     	cbz	x0, 0x10084f290 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b54>
10084d54c:     	mov	x19, x0
10084d550:     	mov	w8, #0xed               ; =237
10084d554:     	str	w8, [x23, #0x28]
10084d558:     	ldr	x0, [sp, #0x200]
10084d55c:     	mov	x1, x19
10084d560:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084d564:     	mov	x20, x0
10084d568:     	ldr	x8, [x19]
10084d56c:     	subs	x8, x8, #0x1
10084d570:     	str	x8, [x19]
10084d574:     	b.ne	0x10084d588 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3e4c>
10084d578:     	ldr	x8, [x19, #0x8]
10084d57c:     	ldr	x8, [x8, #0x30]
10084d580:     	mov	x0, x19
10084d584:     	blr	x8
10084d588:     	cbz	x20, 0x10084f290 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b54>
10084d58c:     	mov	x0, x20
10084d590:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084d594:     	str	x0, [sp, #0x1d0]
10084d598:     	ldr	x8, [x20]
10084d59c:     	subs	x8, x8, #0x1
10084d5a0:     	str	x8, [x20]
10084d5a4:     	b.ne	0x10084d5b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3e7c>
10084d5a8:     	ldr	x8, [x20, #0x8]
10084d5ac:     	ldr	x8, [x8, #0x30]
10084d5b0:     	mov	x0, x20
10084d5b4:     	blr	x8
10084d5b8:     	ldr	x8, [sp, #0x1d0]
10084d5bc:     	cbz	x8, 0x10084f290 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5b54>
10084d5c0:     	ldr	x0, [sp, #0x200]
10084d5c4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10084d5c8:     	str	x0, [sp, #0x100]
10084d5cc:     	str	xzr, [sp, #0x198]
10084d5d0:     	mov	x19, #0x0               ; =0
10084d5d4:     	mov	x21, #0x0               ; =0
10084d5d8:     	mov	x20, x21
10084d5dc:     	mov	x22, x19
10084d5e0:     	ldr	x21, [sp, #0x198]
10084d5e4:     	ldr	x8, [sp, #0x1d0]
10084d5e8:     	ldr	x8, [x8, #0x8]
10084d5ec:     	ldr	x8, [x8, #0xe0]
10084d5f0:     	cbz	x8, 0x10084da18 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x42dc>
10084d5f4:     	ldr	x0, [sp, #0x1d0]
10084d5f8:     	blr	x8
10084d5fc:     	str	x0, [sp, #0x198]
10084d600:     	cbz	x0, 0x10084da28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x42ec>
10084d604:     	cbz	x21, 0x10084d628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3eec>
10084d608:     	ldr	x8, [x21]
10084d60c:     	subs	x8, x8, #0x1
10084d610:     	str	x8, [x21]
10084d614:     	b.ne	0x10084d628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3eec>
10084d618:     	ldr	x8, [x21, #0x8]
10084d61c:     	ldr	x8, [x8, #0x30]
10084d620:     	mov	x0, x21
10084d624:     	blr	x8
10084d628:     	ldr	x0, [sp, #0x198]
10084d62c:     	bl	0x1024a0f78 <_MAKE_UNPACK_ITERATOR>
10084d630:     	cbz	x0, 0x10084fa88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x634c>
10084d634:     	mov	x28, x0
10084d638:     	sub	x1, x29, #0xb0
10084d63c:     	ldr	x0, [sp, #0x200]
10084d640:     	mov	x2, x28
10084d644:     	mov	w3, #0x0                ; =0
10084d648:     	bl	0x100841c80 <_UNPACK_NEXT>
10084d64c:     	mov	x21, x0
10084d650:     	cbz	x0, 0x10084fab4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6378>
10084d654:     	sub	x1, x29, #0xb0
10084d658:     	ldr	x0, [sp, #0x200]
10084d65c:     	mov	x2, x28
10084d660:     	mov	w3, #0x1                ; =1
10084d664:     	bl	0x100841c80 <_UNPACK_NEXT>
10084d668:     	mov	x19, x0
10084d66c:     	cbz	x0, 0x10084fab8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x637c>
10084d670:     	sub	x1, x29, #0xb0
10084d674:     	ldr	x0, [sp, #0x200]
10084d678:     	mov	x2, x28
10084d67c:     	bl	0x100841ce8 <_UNPACK_ITERATOR_CHECK>
10084d680:     	tbz	w0, #0x0, 0x10084fab8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x637c>
10084d684:     	ldr	x8, [x28]
10084d688:     	subs	x8, x8, #0x1
10084d68c:     	str	x8, [x28]
10084d690:     	b.ne	0x10084d6a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3f68>
10084d694:     	ldr	x8, [x28, #0x8]
10084d698:     	ldr	x8, [x8, #0x30]
10084d69c:     	mov	x0, x28
10084d6a0:     	blr	x8
10084d6a4:     	ldr	x8, [x21]
10084d6a8:     	add	x8, x8, #0x1
10084d6ac:     	str	x8, [x21]
10084d6b0:     	cbz	x20, 0x10084d6d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3f98>
10084d6b4:     	ldr	x8, [x20]
10084d6b8:     	subs	x8, x8, #0x1
10084d6bc:     	str	x8, [x20]
10084d6c0:     	b.ne	0x10084d6d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3f98>
10084d6c4:     	ldr	x8, [x20, #0x8]
10084d6c8:     	ldr	x8, [x8, #0x30]
10084d6cc:     	mov	x0, x20
10084d6d0:     	blr	x8
10084d6d4:     	ldr	x8, [x21]
10084d6d8:     	subs	x8, x8, #0x1
10084d6dc:     	str	x8, [x21]
10084d6e0:     	b.ne	0x10084d6f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3fb8>
10084d6e4:     	ldr	x8, [x21, #0x8]
10084d6e8:     	ldr	x8, [x8, #0x30]
10084d6ec:     	mov	x0, x21
10084d6f0:     	blr	x8
10084d6f4:     	ldr	x8, [x19]
10084d6f8:     	add	x8, x8, #0x1
10084d6fc:     	str	x8, [x19]
10084d700:     	cbz	x22, 0x10084d724 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3fe8>
10084d704:     	ldr	x8, [x22]
10084d708:     	subs	x8, x8, #0x1
10084d70c:     	str	x8, [x22]
10084d710:     	b.ne	0x10084d724 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3fe8>
10084d714:     	ldr	x8, [x22, #0x8]
10084d718:     	ldr	x8, [x8, #0x30]
10084d71c:     	mov	x0, x22
10084d720:     	blr	x8
10084d724:     	ldr	x8, [x19]
10084d728:     	subs	x8, x8, #0x1
10084d72c:     	str	x8, [x19]
10084d730:     	b.ne	0x10084d744 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4008>
10084d734:     	ldr	x8, [x19, #0x8]
10084d738:     	ldr	x8, [x8, #0x30]
10084d73c:     	mov	x0, x19
10084d740:     	blr	x8
10084d744:     	ldr	x8, [sp, #0x220]
10084d748:     	ldr	x1, [x8, #0x10]
10084d74c:     	cbz	x1, 0x10084fb64 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6428>
10084d750:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d754:     	ldr	x2, [x8, #0x4b0]
10084d758:     	ldr	x0, [sp, #0x200]
10084d75c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d760:     	cbz	x0, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d764:     	mov	x20, x0
10084d768:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d76c:     	ldr	x2, [x8, #0x4b8]
10084d770:     	ldr	x0, [sp, #0x200]
10084d774:     	mov	x1, x20
10084d778:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d77c:     	mov	x22, x0
10084d780:     	ldr	x8, [x20]
10084d784:     	subs	x8, x8, #0x1
10084d788:     	str	x8, [x20]
10084d78c:     	b.ne	0x10084d7a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4064>
10084d790:     	ldr	x8, [x20, #0x8]
10084d794:     	ldr	x8, [x8, #0x30]
10084d798:     	mov	x0, x20
10084d79c:     	blr	x8
10084d7a0:     	cbz	x22, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d7a4:     	mov	x0, x21
10084d7a8:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084d7ac:     	mov	x8, x0
10084d7b0:     	mov	x0, x21
10084d7b4:     	cmp	w8, #0x1
10084d7b8:     	b.eq	0x10084d7d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4094>
10084d7bc:     	cmn	w8, #0x1
10084d7c0:     	b.eq	0x10084f804 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x60c8>
10084d7c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d7c8:     	add	x8, x8, #0xf78
10084d7cc:     	ldr	x0, [x8, #0x48]
10084d7d0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084d7d4:     	cbz	x0, 0x10084f804 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x60c8>
10084d7d8:     	mov	x28, x0
10084d7dc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d7e0:     	ldr	x2, [x8, #0x240]
10084d7e4:     	ldr	x0, [sp, #0x200]
10084d7e8:     	mov	x1, x28
10084d7ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d7f0:     	mov	x20, x0
10084d7f4:     	ldr	x8, [x28]
10084d7f8:     	subs	x8, x8, #0x1
10084d7fc:     	str	x8, [x28]
10084d800:     	b.ne	0x10084d814 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x40d8>
10084d804:     	ldr	x8, [x28, #0x8]
10084d808:     	ldr	x8, [x8, #0x30]
10084d80c:     	mov	x0, x28
10084d810:     	blr	x8
10084d814:     	cbz	x20, 0x10084f804 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x60c8>
10084d818:     	mov	w8, #0xee               ; =238
10084d81c:     	str	w8, [x23, #0x28]
10084d820:     	ldr	x0, [sp, #0x200]
10084d824:     	mov	x1, x20
10084d828:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084d82c:     	mov	x28, x0
10084d830:     	ldr	x8, [x20]
10084d834:     	subs	x8, x8, #0x1
10084d838:     	str	x8, [x20]
10084d83c:     	b.ne	0x10084d850 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4114>
10084d840:     	ldr	x8, [x20, #0x8]
10084d844:     	ldr	x8, [x8, #0x30]
10084d848:     	mov	x0, x20
10084d84c:     	blr	x8
10084d850:     	cbz	x28, 0x10084f804 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x60c8>
10084d854:     	mov	w8, #0xee               ; =238
10084d858:     	str	w8, [x23, #0x28]
10084d85c:     	ldr	x0, [sp, #0x200]
10084d860:     	mov	x1, x22
10084d864:     	mov	x2, x28
10084d868:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10084d86c:     	mov	x20, x0
10084d870:     	ldr	x8, [x22]
10084d874:     	subs	x8, x8, #0x1
10084d878:     	str	x8, [x22]
10084d87c:     	b.eq	0x10084d898 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x415c>
10084d880:     	ldr	x8, [x28]
10084d884:     	subs	x8, x8, #0x1
10084d888:     	str	x8, [x28]
10084d88c:     	b.eq	0x10084d8b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x417c>
10084d890:     	cbnz	x20, 0x10084d8cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4190>
10084d894:     	b	0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d898:     	ldr	x8, [x22, #0x8]
10084d89c:     	ldr	x8, [x8, #0x30]
10084d8a0:     	mov	x0, x22
10084d8a4:     	blr	x8
10084d8a8:     	ldr	x8, [x28]
10084d8ac:     	subs	x8, x8, #0x1
10084d8b0:     	str	x8, [x28]
10084d8b4:     	b.ne	0x10084d890 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4154>
10084d8b8:     	ldr	x8, [x28, #0x8]
10084d8bc:     	ldr	x8, [x8, #0x30]
10084d8c0:     	mov	x0, x28
10084d8c4:     	blr	x8
10084d8c8:     	cbz	x20, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d8cc:     	mov	x0, x20
10084d8d0:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084d8d4:     	cmn	w0, #0x1
10084d8d8:     	b.eq	0x10084fc84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6548>
10084d8dc:     	mov	x22, x0
10084d8e0:     	ldr	x8, [x20]
10084d8e4:     	subs	x8, x8, #0x1
10084d8e8:     	str	x8, [x20]
10084d8ec:     	b.ne	0x10084d900 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x41c4>
10084d8f0:     	ldr	x8, [x20, #0x8]
10084d8f4:     	ldr	x8, [x8, #0x30]
10084d8f8:     	mov	x0, x20
10084d8fc:     	blr	x8
10084d900:     	cbz	w22, 0x10084da08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x42cc>
10084d904:     	mov	x0, x19
10084d908:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084d90c:     	ldr	x1, [x1, #0x98]
10084d910:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10084d914:     	cbz	w0, 0x10084da08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x42cc>
10084d918:     	cmn	w0, #0x1
10084d91c:     	b.eq	0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d920:     	mov	x0, x21
10084d924:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084d928:     	mov	x8, x0
10084d92c:     	mov	x0, x21
10084d930:     	cmp	w8, #0x1
10084d934:     	b.eq	0x10084d94c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4210>
10084d938:     	cmn	w8, #0x1
10084d93c:     	b.eq	0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d940:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084d944:     	add	x8, x8, #0xf78
10084d948:     	ldr	x0, [x8, #0x48]
10084d94c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084d950:     	cbz	x0, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d954:     	mov	x20, x0
10084d958:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084d95c:     	ldr	x2, [x8, #0x240]
10084d960:     	ldr	x0, [sp, #0x200]
10084d964:     	mov	x1, x20
10084d968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084d96c:     	mov	x22, x0
10084d970:     	ldr	x8, [x20]
10084d974:     	subs	x8, x8, #0x1
10084d978:     	str	x8, [x20]
10084d97c:     	b.ne	0x10084d990 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4254>
10084d980:     	ldr	x8, [x20, #0x8]
10084d984:     	ldr	x8, [x8, #0x30]
10084d988:     	mov	x0, x20
10084d98c:     	blr	x8
10084d990:     	cbz	x22, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d994:     	mov	w8, #0xec               ; =236
10084d998:     	str	w8, [x23, #0x28]
10084d99c:     	ldr	x0, [sp, #0x200]
10084d9a0:     	mov	x1, x22
10084d9a4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084d9a8:     	mov	x20, x0
10084d9ac:     	ldr	x8, [x22]
10084d9b0:     	subs	x8, x8, #0x1
10084d9b4:     	str	x8, [x22]
10084d9b8:     	b.ne	0x10084d9cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4290>
10084d9bc:     	ldr	x8, [x22, #0x8]
10084d9c0:     	ldr	x8, [x8, #0x30]
10084d9c4:     	mov	x0, x22
10084d9c8:     	blr	x8
10084d9cc:     	cbz	x20, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084d9d0:     	ldr	x0, [sp, #0x100]
10084d9d4:     	mov	x1, x20
10084d9d8:     	mov	x2, x19
10084d9dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10084d9e0:     	mov	x22, x0
10084d9e4:     	ldr	x8, [x20]
10084d9e8:     	subs	x8, x8, #0x1
10084d9ec:     	str	x8, [x20]
10084d9f0:     	b.ne	0x10084da04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x42c8>
10084d9f4:     	ldr	x8, [x20, #0x8]
10084d9f8:     	ldr	x8, [x8, #0x30]
10084d9fc:     	mov	x0, x20
10084da00:     	blr	x8
10084da04:     	cbnz	w22, 0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084da08:     	ldr	x0, [sp, #0x200]
10084da0c:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084da10:     	tbnz	w0, #0x0, 0x10084d5d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3e9c>
10084da14:     	b	0x10084f654 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f18>
10084da18:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084da1c:     	add	x0, x0, #0x9c7
10084da20:     	ldr	x1, [sp, #0x1d0]
10084da24:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084da28:     	ldr	x0, [sp, #0x200]
10084da2c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084da30:     	tbz	w0, #0x0, 0x10084fe94 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6758>
10084da34:     	ldr	x9, [sp, #0x100]
10084da38:     	ldr	x8, [x9]
10084da3c:     	add	x8, x8, #0x1
10084da40:     	str	x8, [x9]
10084da44:     	ldr	x9, [sp, #0x1d0]
10084da48:     	ldr	x8, [x9]
10084da4c:     	subs	x8, x8, #0x1
10084da50:     	str	x8, [x9]
10084da54:     	b.eq	0x10084da74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4338>
10084da58:     	ldr	x9, [sp, #0x100]
10084da5c:     	ldr	x8, [x9]
10084da60:     	subs	x8, x8, #0x1
10084da64:     	str	x8, [x9]
10084da68:     	b.eq	0x10084da98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x435c>
10084da6c:     	cbnz	x21, 0x10084daac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4370>
10084da70:     	b	0x10084dacc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4390>
10084da74:     	ldr	x0, [sp, #0x1d0]
10084da78:     	ldr	x8, [x0, #0x8]
10084da7c:     	ldr	x8, [x8, #0x30]
10084da80:     	blr	x8
10084da84:     	ldr	x9, [sp, #0x100]
10084da88:     	ldr	x8, [x9]
10084da8c:     	subs	x8, x8, #0x1
10084da90:     	str	x8, [x9]
10084da94:     	b.ne	0x10084da6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4330>
10084da98:     	ldr	x0, [sp, #0x100]
10084da9c:     	ldr	x8, [x0, #0x8]
10084daa0:     	ldr	x8, [x8, #0x30]
10084daa4:     	blr	x8
10084daa8:     	cbz	x21, 0x10084dacc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4390>
10084daac:     	ldr	x8, [x21]
10084dab0:     	subs	x8, x8, #0x1
10084dab4:     	str	x8, [x21]
10084dab8:     	b.ne	0x10084dacc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4390>
10084dabc:     	ldr	x8, [x21, #0x8]
10084dac0:     	ldr	x8, [x8, #0x30]
10084dac4:     	mov	x0, x21
10084dac8:     	blr	x8
10084dacc:     	cbz	x20, 0x10084daf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x43b4>
10084dad0:     	ldr	x8, [x20]
10084dad4:     	subs	x8, x8, #0x1
10084dad8:     	str	x8, [x20]
10084dadc:     	b.ne	0x10084daf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x43b4>
10084dae0:     	ldr	x8, [x20, #0x8]
10084dae4:     	ldr	x8, [x8, #0x30]
10084dae8:     	mov	x0, x20
10084daec:     	blr	x8
10084daf0:     	cbz	x22, 0x10084db14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x43d8>
10084daf4:     	ldr	x8, [x22]
10084daf8:     	subs	x8, x8, #0x1
10084dafc:     	str	x8, [x22]
10084db00:     	b.ne	0x10084db14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x43d8>
10084db04:     	ldr	x8, [x22, #0x8]
10084db08:     	ldr	x8, [x8, #0x30]
10084db0c:     	mov	x0, x22
10084db10:     	blr	x8
10084db14:     	ldr	x8, [sp, #0x1a0]
10084db18:     	cbz	x8, 0x10084db40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4404>
10084db1c:     	ldr	x9, [sp, #0x1a0]
10084db20:     	ldr	x8, [x9]
10084db24:     	subs	x8, x8, #0x1
10084db28:     	str	x8, [x9]
10084db2c:     	b.ne	0x10084db40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4404>
10084db30:     	ldr	x0, [sp, #0x1a0]
10084db34:     	ldr	x8, [x0, #0x8]
10084db38:     	ldr	x8, [x8, #0x30]
10084db3c:     	blr	x8
10084db40:     	ldr	x0, [sp, #0x1c0]
10084db44:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084db48:     	cbz	w0, 0x10084dd6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4630>
10084db4c:     	cmn	w0, #0x1
10084db50:     	b.eq	0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084db54:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084db58:     	add	x8, x8, #0xf78
10084db5c:     	ldr	x2, [x8, #0x160]
10084db60:     	ldr	x0, [sp, #0x200]
10084db64:     	ldr	x1, [sp, #0x1c8]
10084db68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084db6c:     	cbz	x0, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084db70:     	mov	x20, x0
10084db74:     	mov	w8, #0xf1               ; =241
10084db78:     	str	w8, [x23, #0x28]
10084db7c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084db80:     	ldr	x2, [x8, #0x2f8]
10084db84:     	ldr	x0, [sp, #0x200]
10084db88:     	mov	x1, x20
10084db8c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10084db90:     	mov	x19, x0
10084db94:     	ldr	x8, [x20]
10084db98:     	subs	x8, x8, #0x1
10084db9c:     	str	x8, [x20]
10084dba0:     	b.ne	0x10084dbb4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4478>
10084dba4:     	ldr	x8, [x20, #0x8]
10084dba8:     	ldr	x8, [x8, #0x30]
10084dbac:     	mov	x0, x20
10084dbb0:     	blr	x8
10084dbb4:     	cbz	x19, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dbb8:     	mov	x0, x19
10084dbbc:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084dbc0:     	cmp	w0, #0x1
10084dbc4:     	b.eq	0x10084dc04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x44c8>
10084dbc8:     	cmn	w0, #0x1
10084dbcc:     	b.eq	0x10085018c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a50>
10084dbd0:     	ldr	x8, [x19]
10084dbd4:     	subs	x8, x8, #0x1
10084dbd8:     	str	x8, [x19]
10084dbdc:     	b.ne	0x10084dbf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x44b4>
10084dbe0:     	ldr	x8, [x19, #0x8]
10084dbe4:     	ldr	x8, [x8, #0x30]
10084dbe8:     	mov	x0, x19
10084dbec:     	blr	x8
10084dbf0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084dbf4:     	ldr	x19, [x8, #0x320]
10084dbf8:     	ldr	x8, [x19]
10084dbfc:     	add	x8, x8, #0x1
10084dc00:     	str	x8, [x19]
10084dc04:     	mov	x0, x19
10084dc08:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10084dc0c:     	mov	x20, x0
10084dc10:     	ldr	x8, [x19]
10084dc14:     	subs	x8, x8, #0x1
10084dc18:     	str	x8, [x19]
10084dc1c:     	b.ne	0x10084dc30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x44f4>
10084dc20:     	ldr	x8, [x19, #0x8]
10084dc24:     	ldr	x8, [x8, #0x30]
10084dc28:     	mov	x0, x19
10084dc2c:     	blr	x8
10084dc30:     	cbz	x20, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dc34:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084dc38:     	ldr	x2, [x8, #0x240]
10084dc3c:     	ldr	x0, [sp, #0x200]
10084dc40:     	mov	x1, x20
10084dc44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084dc48:     	mov	x21, x0
10084dc4c:     	ldr	x8, [x20]
10084dc50:     	subs	x8, x8, #0x1
10084dc54:     	str	x8, [x20]
10084dc58:     	b.ne	0x10084dc6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4530>
10084dc5c:     	ldr	x8, [x20, #0x8]
10084dc60:     	ldr	x8, [x8, #0x30]
10084dc64:     	mov	x0, x20
10084dc68:     	blr	x8
10084dc6c:     	cbz	x21, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dc70:     	mov	w8, #0xf1               ; =241
10084dc74:     	str	w8, [x23, #0x28]
10084dc78:     	ldr	x0, [sp, #0x200]
10084dc7c:     	mov	x1, x21
10084dc80:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084dc84:     	mov	x19, x0
10084dc88:     	ldr	x8, [x21]
10084dc8c:     	subs	x8, x8, #0x1
10084dc90:     	str	x8, [x21]
10084dc94:     	b.ne	0x10084dca8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x456c>
10084dc98:     	ldr	x8, [x21, #0x8]
10084dc9c:     	ldr	x8, [x8, #0x30]
10084dca0:     	mov	x0, x21
10084dca4:     	blr	x8
10084dca8:     	cbz	x19, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dcac:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084dcb0:     	ldr	x2, [x8, #0x300]
10084dcb4:     	ldr	x0, [sp, #0x200]
10084dcb8:     	mov	x1, x19
10084dcbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084dcc0:     	mov	x20, x0
10084dcc4:     	ldr	x8, [x19]
10084dcc8:     	subs	x8, x8, #0x1
10084dccc:     	str	x8, [x19]
10084dcd0:     	b.ne	0x10084dce4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x45a8>
10084dcd4:     	ldr	x8, [x19, #0x8]
10084dcd8:     	ldr	x8, [x8, #0x30]
10084dcdc:     	mov	x0, x19
10084dce0:     	blr	x8
10084dce4:     	cbz	x20, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dce8:     	mov	w8, #0xf1               ; =241
10084dcec:     	str	w8, [x23, #0x28]
10084dcf0:     	ldr	x0, [sp, #0x200]
10084dcf4:     	mov	x1, x20
10084dcf8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084dcfc:     	mov	x19, x0
10084dd00:     	ldr	x8, [x20]
10084dd04:     	subs	x8, x8, #0x1
10084dd08:     	str	x8, [x20]
10084dd0c:     	b.ne	0x10084dd20 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x45e4>
10084dd10:     	ldr	x8, [x20, #0x8]
10084dd14:     	ldr	x8, [x8, #0x30]
10084dd18:     	mov	x0, x20
10084dd1c:     	blr	x8
10084dd20:     	cbz	x19, 0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dd24:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084dd28:     	ldr	x1, [x8, #0x320]
10084dd2c:     	mov	x0, x19
10084dd30:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10084dd34:     	mov	x20, x0
10084dd38:     	ldr	x8, [x19]
10084dd3c:     	subs	x8, x8, #0x1
10084dd40:     	str	x8, [x19]
10084dd44:     	b.ne	0x10084dd58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x461c>
10084dd48:     	ldr	x8, [x19, #0x8]
10084dd4c:     	ldr	x8, [x8, #0x30]
10084dd50:     	mov	x0, x19
10084dd54:     	blr	x8
10084dd58:     	cmp	w20, #0x1
10084dd5c:     	b.eq	0x10084dd6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4630>
10084dd60:     	cmn	w20, #0x1
10084dd64:     	b.ne	0x10084ddd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x469c>
10084dd68:     	b	0x10084f864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6128>
10084dd6c:     	ldr	x8, [sp, #0x178]
10084dd70:     	cbz	x8, 0x10084ff3c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6800>
10084dd74:     	ldr	x8, [sp, #0x218]
10084dd78:     	ldr	x8, [x8, #0x10]
10084dd7c:     	cbz	x8, 0x10084ff90 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6854>
10084dd80:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084dd84:     	add	x10, x10, #0x4c0
10084dd88:     	ldp	x9, x10, [x10]
10084dd8c:     	mov	w11, #0xf2              ; =242
10084dd90:     	str	w11, [x23, #0x28]
10084dd94:     	stur	x9, [x29, #-0x90]
10084dd98:     	ldr	x9, [sp, #0x140]
10084dd9c:     	stp	x9, x8, [x29, #-0x88]
10084dda0:     	ldr	x8, [sp, #0x1c0]
10084dda4:     	stp	x10, x8, [x29, #-0x78]
10084dda8:     	sub	x2, x29, #0x90
10084ddac:     	ldr	x0, [sp, #0x200]
10084ddb0:     	ldr	x1, [sp, #0x178]
10084ddb4:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084ddb8:     	cbz	x0, 0x100850034 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x68f8>
10084ddbc:     	ldr	x8, [x0]
10084ddc0:     	subs	x8, x8, #0x1
10084ddc4:     	str	x8, [x0]
10084ddc8:     	b.ne	0x10084ddd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x469c>
10084ddcc:     	ldr	x8, [x0, #0x8]
10084ddd0:     	ldr	x8, [x8, #0x30]
10084ddd4:     	blr	x8
10084ddd8:     	ldr	x0, [sp, #0x100]
10084dddc:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084dde0:     	cbz	w0, 0x10084ddf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x46b4>
10084dde4:     	cmn	w0, #0x1
10084dde8:     	b.ne	0x10084de5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4720>
10084ddec:     	b	0x100850084 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6948>
10084ddf0:     	ldr	x8, [sp, #0x178]
10084ddf4:     	cbz	x8, 0x1008500a8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x696c>
10084ddf8:     	ldr	x8, [sp, #0x218]
10084ddfc:     	ldr	x8, [x8, #0x10]
10084de00:     	cbz	x8, 0x1008500fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69c0>
10084de04:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084de08:     	add	x10, x10, #0x4d0
10084de0c:     	ldp	x9, x10, [x10]
10084de10:     	mov	w11, #0xfa              ; =250
10084de14:     	str	w11, [x23, #0x28]
10084de18:     	stur	x9, [x29, #-0x90]
10084de1c:     	ldr	x9, [sp, #0x140]
10084de20:     	stp	x9, x8, [x29, #-0x88]
10084de24:     	ldr	x8, [sp, #0x1c0]
10084de28:     	stp	x10, x8, [x29, #-0x78]
10084de2c:     	sub	x2, x29, #0x90
10084de30:     	ldr	x0, [sp, #0x200]
10084de34:     	ldr	x1, [sp, #0x178]
10084de38:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084de3c:     	cbz	x0, 0x100850150 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a14>
10084de40:     	ldr	x8, [x0]
10084de44:     	subs	x8, x8, #0x1
10084de48:     	str	x8, [x0]
10084de4c:     	b.ne	0x10084de5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4720>
10084de50:     	ldr	x8, [x0, #0x8]
10084de54:     	ldr	x8, [x8, #0x30]
10084de58:     	blr	x8
10084de5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10084de60:     	add	x8, x8, #0xf78
10084de64:     	ldr	x2, [x8, #0x160]
10084de68:     	ldr	x0, [sp, #0x200]
10084de6c:     	ldr	x1, [sp, #0x150]
10084de70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084de74:     	cbz	x0, 0x10084fc14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x64d8>
10084de78:     	mov	x20, x0
10084de7c:     	ldr	x2, [x26, #0x248]
10084de80:     	ldr	x0, [sp, #0x200]
10084de84:     	ldr	x1, [sp, #0x140]
10084de88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084de8c:     	cbz	x0, 0x10084fbd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x649c>
10084de90:     	mov	x21, x0
10084de94:     	mov	w8, #0x102              ; =258
10084de98:     	str	w8, [x23, #0x28]
10084de9c:     	ldr	x0, [sp, #0x200]
10084dea0:     	mov	x1, x21
10084dea4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10084dea8:     	mov	x19, x0
10084deac:     	ldr	x8, [x21]
10084deb0:     	subs	x8, x8, #0x1
10084deb4:     	str	x8, [x21]
10084deb8:     	b.ne	0x10084decc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4790>
10084debc:     	ldr	x8, [x21, #0x8]
10084dec0:     	ldr	x8, [x8, #0x30]
10084dec4:     	mov	x0, x21
10084dec8:     	blr	x8
10084decc:     	cbz	x19, 0x10084fbd8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x649c>
10084ded0:     	ldr	x0, [sp, #0x200]
10084ded4:     	mov	w1, #0x3                ; =3
10084ded8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10084dedc:     	mov	x21, x0
10084dee0:     	str	x19, [x0, #0x18]
10084dee4:     	ldr	x8, [sp, #0x218]
10084dee8:     	ldr	x8, [x8, #0x10]
10084deec:     	cbz	x8, 0x10084feb8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x677c>
10084def0:     	ldr	x9, [x8]
10084def4:     	add	x9, x9, #0x1
10084def8:     	str	x9, [x8]
10084defc:     	str	x8, [x21, #0x20]
10084df00:     	ldr	x8, [sp, #0x1e8]
10084df04:     	ldr	x8, [x8, #0x10]
10084df08:     	ldr	x9, [x8]
10084df0c:     	add	x9, x9, #0x1
10084df10:     	str	x9, [x8]
10084df14:     	str	x8, [x21, #0x28]
10084df18:     	ldr	x19, [sp, #0x200]
10084df1c:     	mov	x0, x19
10084df20:     	mov	x1, #0x0                ; =0
10084df24:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084df28:     	mov	x22, x0
10084df2c:     	mov	w8, #0x101              ; =257
10084df30:     	str	w8, [x23, #0x28]
10084df34:     	stp	x21, x0, [x29, #-0x90]
10084df38:     	sub	x2, x29, #0x90
10084df3c:     	mov	x0, x19
10084df40:     	mov	x1, x20
10084df44:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084df48:     	str	x0, [sp, #0xf8]
10084df4c:     	ldr	x8, [x20]
10084df50:     	subs	x8, x8, #0x1
10084df54:     	str	x8, [x20]
10084df58:     	b.eq	0x10084df88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x484c>
10084df5c:     	ldr	x8, [x21]
10084df60:     	subs	x8, x8, #0x1
10084df64:     	str	x8, [x21]
10084df68:     	b.eq	0x10084dfa8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x486c>
10084df6c:     	ldr	x8, [x22]
10084df70:     	subs	x8, x8, #0x1
10084df74:     	str	x8, [x22]
10084df78:     	b.eq	0x10084dfc8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x488c>
10084df7c:     	ldr	x8, [sp, #0xf8]
10084df80:     	cbnz	x8, 0x10084dfe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x48a4>
10084df84:     	b	0x10084fc14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x64d8>
10084df88:     	ldr	x8, [x20, #0x8]
10084df8c:     	ldr	x8, [x8, #0x30]
10084df90:     	mov	x0, x20
10084df94:     	blr	x8
10084df98:     	ldr	x8, [x21]
10084df9c:     	subs	x8, x8, #0x1
10084dfa0:     	str	x8, [x21]
10084dfa4:     	b.ne	0x10084df6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4830>
10084dfa8:     	ldr	x8, [x21, #0x8]
10084dfac:     	ldr	x8, [x8, #0x30]
10084dfb0:     	mov	x0, x21
10084dfb4:     	blr	x8
10084dfb8:     	ldr	x8, [x22]
10084dfbc:     	subs	x8, x8, #0x1
10084dfc0:     	str	x8, [x22]
10084dfc4:     	b.ne	0x10084df7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4840>
10084dfc8:     	ldr	x8, [x22, #0x8]
10084dfcc:     	ldr	x8, [x8, #0x30]
10084dfd0:     	mov	x0, x22
10084dfd4:     	blr	x8
10084dfd8:     	ldr	x8, [sp, #0xf8]
10084dfdc:     	cbz	x8, 0x10084fc14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x64d8>
10084dfe0:     	ldr	x8, [sp, #0x1b0]
10084dfe4:     	cbz	x8, 0x10084e00c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x48d0>
10084dfe8:     	ldr	x9, [sp, #0x1b0]
10084dfec:     	ldr	x8, [x9]
10084dff0:     	subs	x8, x8, #0x1
10084dff4:     	str	x8, [x9]
10084dff8:     	b.ne	0x10084e00c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x48d0>
10084dffc:     	ldr	x0, [sp, #0x1b0]
10084e000:     	ldr	x8, [x0, #0x8]
10084e004:     	ldr	x8, [x8, #0x30]
10084e008:     	blr	x8
10084e00c:     	ldr	x8, [sp, #0x220]
10084e010:     	ldr	x1, [x8, #0x10]
10084e014:     	cbz	x1, 0x10084ffe4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x68a8>
10084e018:     	mov	w8, #0x105              ; =261
10084e01c:     	str	w8, [x23, #0x28]
10084e020:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e024:     	ldr	x2, [x8, #0x4e8]
10084e028:     	ldr	x0, [sp, #0x200]
10084e02c:     	ldr	x3, [sp, #0x1c8]
10084e030:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10084e034:     	cbz	x0, 0x10084f698 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f5c>
10084e038:     	mov	x28, x0
10084e03c:     	ldr	x8, [sp, #0x168]
10084e040:     	cbz	x8, 0x10084e068 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x492c>
10084e044:     	ldr	x9, [sp, #0x168]
10084e048:     	ldr	x8, [x9]
10084e04c:     	subs	x8, x8, #0x1
10084e050:     	str	x8, [x9]
10084e054:     	b.ne	0x10084e068 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x492c>
10084e058:     	ldr	x0, [sp, #0x168]
10084e05c:     	ldr	x8, [x0, #0x8]
10084e060:     	ldr	x8, [x8, #0x30]
10084e064:     	blr	x8
10084e068:     	ldr	x0, [sp, #0xf8]
10084e06c:     	bl	0x1024a0e78 <_MAKE_ITERATOR>
10084e070:     	cbz	x0, 0x100850058 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x691c>
10084e074:     	mov	x22, x0
10084e078:     	ldr	x0, [sp, #0x200]
10084e07c:     	mov	x1, #0x0                ; =0
10084e080:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10084e084:     	mov	x20, x0
10084e088:     	mov	x19, #0x0               ; =0
10084e08c:     	b	0x10084e0b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4974>
10084e090:     	mov	x0, x20
10084e094:     	mov	x1, x21
10084e098:     	bl	0x102411a30 <_LIST_APPEND0>
10084e09c:     	tbz	w0, #0x0, 0x10084f5a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e64>
10084e0a0:     	ldr	x0, [sp, #0x200]
10084e0a4:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084e0a8:     	mov	x19, x21
10084e0ac:     	tbz	w0, #0x0, 0x10084f5a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e64>
10084e0b0:     	ldr	x8, [x22, #0x8]
10084e0b4:     	ldr	x8, [x8, #0xe0]
10084e0b8:     	cbz	x8, 0x10084e148 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a0c>
10084e0bc:     	mov	x0, x22
10084e0c0:     	blr	x8
10084e0c4:     	cbz	x0, 0x10084e158 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a1c>
10084e0c8:     	mov	x21, x0
10084e0cc:     	cbz	x19, 0x10084e120 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x49e4>
10084e0d0:     	ldr	x8, [x19]
10084e0d4:     	subs	x8, x8, #0x1
10084e0d8:     	str	x8, [x19]
10084e0dc:     	b.ne	0x10084e0f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x49b4>
10084e0e0:     	ldr	x8, [x19, #0x8]
10084e0e4:     	ldr	x8, [x8, #0x30]
10084e0e8:     	mov	x0, x19
10084e0ec:     	blr	x8
10084e0f0:     	ldr	x8, [x21]
10084e0f4:     	add	x8, x8, #0x1
10084e0f8:     	str	x8, [x21]
10084e0fc:     	ldr	x8, [x19]
10084e100:     	subs	x8, x8, #0x1
10084e104:     	str	x8, [x19]
10084e108:     	b.ne	0x10084e12c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x49f0>
10084e10c:     	ldr	x8, [x19, #0x8]
10084e110:     	ldr	x8, [x8, #0x30]
10084e114:     	mov	x0, x19
10084e118:     	blr	x8
10084e11c:     	b	0x10084e12c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x49f0>
10084e120:     	ldr	x8, [x21]
10084e124:     	add	x8, x8, #0x1
10084e128:     	str	x8, [x21]
10084e12c:     	mov	x0, x28
10084e130:     	mov	x1, x21
10084e134:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10084e138:     	cbz	w0, 0x10084e090 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4954>
10084e13c:     	cmn	w0, #0x1
10084e140:     	b.ne	0x10084e0a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4964>
10084e144:     	b	0x10084f5a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e64>
10084e148:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084e14c:     	add	x0, x0, #0x9c7
10084e150:     	mov	x1, x22
10084e154:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084e158:     	ldr	x0, [sp, #0x200]
10084e15c:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084e160:     	tbz	w0, #0x0, 0x100850244 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b08>
10084e164:     	ldr	x8, [x20]
10084e168:     	add	x8, x8, #0x1
10084e16c:     	str	x8, [x20]
10084e170:     	ldr	x8, [x22]
10084e174:     	subs	x8, x8, #0x1
10084e178:     	str	x8, [x22]
10084e17c:     	b.eq	0x10084e198 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a5c>
10084e180:     	ldr	x8, [x20]
10084e184:     	subs	x8, x8, #0x1
10084e188:     	str	x8, [x20]
10084e18c:     	b.eq	0x10084e1b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a7c>
10084e190:     	cbnz	x19, 0x10084e1cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a90>
10084e194:     	b	0x10084e20c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ad0>
10084e198:     	ldr	x8, [x22, #0x8]
10084e19c:     	ldr	x8, [x8, #0x30]
10084e1a0:     	mov	x0, x22
10084e1a4:     	blr	x8
10084e1a8:     	ldr	x8, [x20]
10084e1ac:     	subs	x8, x8, #0x1
10084e1b0:     	str	x8, [x20]
10084e1b4:     	b.ne	0x10084e190 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4a54>
10084e1b8:     	ldr	x8, [x20, #0x8]
10084e1bc:     	ldr	x8, [x8, #0x30]
10084e1c0:     	mov	x0, x20
10084e1c4:     	blr	x8
10084e1c8:     	cbz	x19, 0x10084e20c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ad0>
10084e1cc:     	ldr	x8, [x19]
10084e1d0:     	subs	x8, x8, #0x1
10084e1d4:     	str	x8, [x19]
10084e1d8:     	b.ne	0x10084e1f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ab4>
10084e1dc:     	ldr	x8, [x19, #0x8]
10084e1e0:     	ldr	x8, [x8, #0x30]
10084e1e4:     	mov	x0, x19
10084e1e8:     	blr	x8
10084e1ec:     	ldr	x8, [x19]
10084e1f0:     	subs	x8, x8, #0x1
10084e1f4:     	str	x8, [x19]
10084e1f8:     	b.ne	0x10084e20c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ad0>
10084e1fc:     	ldr	x8, [x19, #0x8]
10084e200:     	ldr	x8, [x8, #0x30]
10084e204:     	mov	x0, x19
10084e208:     	blr	x8
10084e20c:     	ldr	x8, [sp, #0x170]
10084e210:     	cbz	x8, 0x10084e238 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4afc>
10084e214:     	ldr	x9, [sp, #0x170]
10084e218:     	ldr	x8, [x9]
10084e21c:     	subs	x8, x8, #0x1
10084e220:     	str	x8, [x9]
10084e224:     	b.ne	0x10084e238 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4afc>
10084e228:     	ldr	x0, [sp, #0x170]
10084e22c:     	ldr	x8, [x0, #0x8]
10084e230:     	ldr	x8, [x8, #0x30]
10084e234:     	blr	x8
10084e238:     	mov	x0, x20
10084e23c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084e240:     	cbz	w0, 0x10084e334 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4bf8>
10084e244:     	cmn	w0, #0x1
10084e248:     	b.eq	0x100850274 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b38>
10084e24c:     	ldr	x8, [sp, #0x178]
10084e250:     	cbz	x8, 0x100850294 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b58>
10084e254:     	ldr	x8, [sp, #0x218]
10084e258:     	ldr	x19, [x8, #0x10]
10084e25c:     	cbz	x19, 0x1008502e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6bac>
10084e260:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e264:     	ldr	x8, [x8, #0x4f0]
10084e268:     	str	x8, [sp, #0x1d0]
10084e26c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e270:     	add	x8, x8, #0x4f8
10084e274:     	ldp	x21, x1, [x8]
10084e278:     	ldr	x0, [sp, #0x200]
10084e27c:     	mov	x2, x20
10084e280:     	bl	0x10241624c <_UNICODE_JOIN>
10084e284:     	cbz	x0, 0x10085033c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c00>
10084e288:     	mov	x22, x0
10084e28c:     	mov	x0, x21
10084e290:     	mov	x1, x22
10084e294:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
10084e298:     	mov	x21, x0
10084e29c:     	ldr	x8, [x22]
10084e2a0:     	subs	x8, x8, #0x1
10084e2a4:     	str	x8, [x22]
10084e2a8:     	b.ne	0x10084e2bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4b80>
10084e2ac:     	ldr	x8, [x22, #0x8]
10084e2b0:     	ldr	x8, [x8, #0x30]
10084e2b4:     	mov	x0, x22
10084e2b8:     	blr	x8
10084e2bc:     	mov	w8, #0x10c              ; =268
10084e2c0:     	str	w8, [x23, #0x28]
10084e2c4:     	ldr	x9, [sp, #0x1d0]
10084e2c8:     	ldr	x8, [sp, #0x140]
10084e2cc:     	stp	x9, x8, [x29, #-0x90]
10084e2d0:     	stp	x19, x21, [x29, #-0x80]
10084e2d4:     	ldr	x8, [sp, #0x1c0]
10084e2d8:     	stur	x8, [x29, #-0x70]
10084e2dc:     	sub	x2, x29, #0x90
10084e2e0:     	ldr	x0, [sp, #0x200]
10084e2e4:     	ldr	x1, [sp, #0x178]
10084e2e8:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084e2ec:     	mov	x22, x0
10084e2f0:     	ldr	x8, [x21]
10084e2f4:     	subs	x8, x8, #0x1
10084e2f8:     	str	x8, [x21]
10084e2fc:     	b.ne	0x10084e310 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4bd4>
10084e300:     	ldr	x8, [x21, #0x8]
10084e304:     	ldr	x8, [x8, #0x30]
10084e308:     	mov	x0, x21
10084e30c:     	blr	x8
10084e310:     	cbz	x22, 0x1008503b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c74>
10084e314:     	ldr	x8, [x22]
10084e318:     	subs	x8, x8, #0x1
10084e31c:     	str	x8, [x22]
10084e320:     	b.ne	0x10084e334 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4bf8>
10084e324:     	ldr	x8, [x22, #0x8]
10084e328:     	ldr	x8, [x8, #0x30]
10084e32c:     	mov	x0, x22
10084e330:     	blr	x8
10084e334:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e338:     	ldr	x1, [x8, #0x508]
10084e33c:     	ldr	x0, [sp, #0x118]
10084e340:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10084e344:     	cmp	w0, #0x1
10084e348:     	b.eq	0x10084e358 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4c1c>
10084e34c:     	cmn	w0, #0x1
10084e350:     	b.ne	0x10084e478 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4d3c>
10084e354:     	b	0x1008501cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a90>
10084e358:     	ldr	x8, [sp, #0x220]
10084e35c:     	ldr	x1, [x8, #0x10]
10084e360:     	cbz	x1, 0x10085035c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c20>
10084e364:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e368:     	ldr	x2, [x8, #0x510]
10084e36c:     	ldr	x0, [sp, #0x200]
10084e370:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084e374:     	cbz	x0, 0x1008501cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a90>
10084e378:     	mov	x21, x0
10084e37c:     	ldr	x8, [sp, #0x218]
10084e380:     	ldr	x8, [x8, #0x10]
10084e384:     	cbz	x8, 0x1008503d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c94>
10084e388:     	mov	w9, #0x114              ; =276
10084e38c:     	str	w9, [x23, #0x28]
10084e390:     	ldr	x9, [sp, #0x1c8]
10084e394:     	stp	x9, x8, [x29, #-0x90]
10084e398:     	sub	x2, x29, #0x90
10084e39c:     	ldr	x0, [sp, #0x200]
10084e3a0:     	mov	x1, x21
10084e3a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084e3a8:     	mov	x22, x0
10084e3ac:     	ldr	x8, [x21]
10084e3b0:     	subs	x8, x8, #0x1
10084e3b4:     	str	x8, [x21]
10084e3b8:     	b.ne	0x10084e3cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4c90>
10084e3bc:     	ldr	x8, [x21, #0x8]
10084e3c0:     	ldr	x8, [x8, #0x30]
10084e3c4:     	mov	x0, x21
10084e3c8:     	blr	x8
10084e3cc:     	cbz	x22, 0x1008501cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a90>
10084e3d0:     	mov	x0, x22
10084e3d4:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084e3d8:     	mov	x21, x0
10084e3dc:     	ldr	x8, [x22]
10084e3e0:     	subs	x8, x8, #0x1
10084e3e4:     	str	x8, [x22]
10084e3e8:     	b.ne	0x10084e3fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4cc0>
10084e3ec:     	ldr	x8, [x22, #0x8]
10084e3f0:     	ldr	x8, [x8, #0x30]
10084e3f4:     	mov	x0, x22
10084e3f8:     	blr	x8
10084e3fc:     	cbz	w21, 0x10084e40c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4cd0>
10084e400:     	cmn	w21, #0x1
10084e404:     	b.ne	0x10084e478 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4d3c>
10084e408:     	b	0x1008501cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a90>
10084e40c:     	ldr	x8, [sp, #0x178]
10084e410:     	cbz	x8, 0x100850498 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d5c>
10084e414:     	ldr	x8, [sp, #0x218]
10084e418:     	ldr	x8, [x8, #0x10]
10084e41c:     	cbz	x8, 0x1008504ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6db0>
10084e420:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084e424:     	add	x10, x10, #0x518
10084e428:     	ldp	x9, x10, [x10]
10084e42c:     	mov	w11, #0x118             ; =280
10084e430:     	str	w11, [x23, #0x28]
10084e434:     	stur	x9, [x29, #-0x90]
10084e438:     	ldr	x9, [sp, #0x140]
10084e43c:     	stp	x9, x8, [x29, #-0x88]
10084e440:     	ldr	x8, [sp, #0x1c0]
10084e444:     	stp	x10, x8, [x29, #-0x78]
10084e448:     	sub	x2, x29, #0x90
10084e44c:     	ldr	x0, [sp, #0x200]
10084e450:     	ldr	x1, [sp, #0x178]
10084e454:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084e458:     	cbz	x0, 0x100850540 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e04>
10084e45c:     	ldr	x8, [x0]
10084e460:     	subs	x8, x8, #0x1
10084e464:     	str	x8, [x0]
10084e468:     	b.ne	0x10084e478 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4d3c>
10084e46c:     	ldr	x8, [x0, #0x8]
10084e470:     	ldr	x8, [x8, #0x30]
10084e474:     	blr	x8
10084e478:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e47c:     	ldr	x1, [x8, #0x528]
10084e480:     	ldr	x0, [sp, #0x118]
10084e484:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10084e488:     	cmp	w0, #0x1
10084e48c:     	b.eq	0x10084e49c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4d60>
10084e490:     	cmn	w0, #0x1
10084e494:     	b.ne	0x10084e5b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e78>
10084e498:     	b	0x1008501ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ab0>
10084e49c:     	ldr	x8, [sp, #0x220]
10084e4a0:     	ldr	x1, [x8, #0x10]
10084e4a4:     	cbz	x1, 0x100850444 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d08>
10084e4a8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e4ac:     	ldr	x2, [x8, #0x530]
10084e4b0:     	ldr	x0, [sp, #0x200]
10084e4b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10084e4b8:     	cbz	x0, 0x1008501ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ab0>
10084e4bc:     	mov	x22, x0
10084e4c0:     	mov	w8, #0x11f              ; =287
10084e4c4:     	str	w8, [x23, #0x28]
10084e4c8:     	ldr	x9, [sp, #0x1c8]
10084e4cc:     	ldr	x8, [sp, #0x148]
10084e4d0:     	stp	x9, x8, [x29, #-0x90]
10084e4d4:     	sub	x2, x29, #0x90
10084e4d8:     	ldr	x0, [sp, #0x200]
10084e4dc:     	mov	x1, x22
10084e4e0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10084e4e4:     	mov	x21, x0
10084e4e8:     	ldr	x8, [x22]
10084e4ec:     	subs	x8, x8, #0x1
10084e4f0:     	str	x8, [x22]
10084e4f4:     	b.ne	0x10084e508 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4dcc>
10084e4f8:     	ldr	x8, [x22, #0x8]
10084e4fc:     	ldr	x8, [x8, #0x30]
10084e500:     	mov	x0, x22
10084e504:     	blr	x8
10084e508:     	cbz	x21, 0x1008501ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ab0>
10084e50c:     	mov	x0, x21
10084e510:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084e514:     	mov	x22, x0
10084e518:     	ldr	x8, [x21]
10084e51c:     	subs	x8, x8, #0x1
10084e520:     	str	x8, [x21]
10084e524:     	b.ne	0x10084e538 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4dfc>
10084e528:     	ldr	x8, [x21, #0x8]
10084e52c:     	ldr	x8, [x8, #0x30]
10084e530:     	mov	x0, x21
10084e534:     	blr	x8
10084e538:     	cbz	w22, 0x10084e548 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e0c>
10084e53c:     	cmn	w22, #0x1
10084e540:     	b.ne	0x10084e5b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e78>
10084e544:     	b	0x1008501ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ab0>
10084e548:     	ldr	x8, [sp, #0x178]
10084e54c:     	cbz	x8, 0x100850560 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e24>
10084e550:     	ldr	x8, [sp, #0x218]
10084e554:     	ldr	x8, [x8, #0x10]
10084e558:     	cbz	x8, 0x1008505b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e78>
10084e55c:     	adrp	x10, 0x102606000 <__MergedGlobals.82+0x288>
10084e560:     	add	x10, x10, #0x540
10084e564:     	ldp	x9, x10, [x10]
10084e568:     	mov	w11, #0x123             ; =291
10084e56c:     	str	w11, [x23, #0x28]
10084e570:     	stur	x9, [x29, #-0x90]
10084e574:     	ldr	x9, [sp, #0x140]
10084e578:     	stp	x9, x8, [x29, #-0x88]
10084e57c:     	ldr	x8, [sp, #0x1c0]
10084e580:     	stp	x10, x8, [x29, #-0x78]
10084e584:     	sub	x2, x29, #0x90
10084e588:     	ldr	x0, [sp, #0x200]
10084e58c:     	ldr	x1, [sp, #0x178]
10084e590:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
10084e594:     	cbz	x0, 0x10085060c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ed0>
10084e598:     	ldr	x8, [x0]
10084e59c:     	subs	x8, x8, #0x1
10084e5a0:     	str	x8, [x0]
10084e5a4:     	b.ne	0x10084e5b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4e78>
10084e5a8:     	ldr	x8, [x0, #0x8]
10084e5ac:     	ldr	x8, [x8, #0x30]
10084e5b0:     	blr	x8
10084e5b4:     	ldr	x0, [sp, #0x200]
10084e5b8:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084e5bc:     	ldr	x8, [sp, #0x1c8]
10084e5c0:     	str	x8, [sp, #0x1d0]
10084e5c4:     	tbnz	w0, #0x0, 0x10084d064 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x3928>
10084e5c8:     	b	0x100850254 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b18>
10084e5cc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10084e5d0:     	add	x0, x0, #0x9c7
10084e5d4:     	ldr	x1, [sp, #0x120]
10084e5d8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10084e5dc:     	ldr	x0, [sp, #0x200]
10084e5e0:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084e5e4:     	tbz	w0, #0x0, 0x10085020c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ad0>
10084e5e8:     	cbz	x19, 0x10084e60c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ed0>
10084e5ec:     	ldr	x8, [x19]
10084e5f0:     	subs	x8, x8, #0x1
10084e5f4:     	str	x8, [x19]
10084e5f8:     	b.ne	0x10084e60c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ed0>
10084e5fc:     	ldr	x8, [x19, #0x8]
10084e600:     	ldr	x8, [x8, #0x30]
10084e604:     	mov	x0, x19
10084e608:     	blr	x8
10084e60c:     	ldr	x9, [sp, #0x120]
10084e610:     	ldr	x8, [x9]
10084e614:     	subs	x8, x8, #0x1
10084e618:     	str	x8, [x9]
10084e61c:     	b.ne	0x10084e630 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ef4>
10084e620:     	ldr	x0, [sp, #0x120]
10084e624:     	ldr	x8, [x0, #0x8]
10084e628:     	ldr	x8, [x8, #0x30]
10084e62c:     	blr	x8
10084e630:     	ldr	x0, [sp, #0x200]
10084e634:     	bl	0x10083ffc8 <_CONSIDER_THREADING>
10084e638:     	ldp	x28, x19, [sp, #0x128]
10084e63c:     	ldp	x9, x8, [sp, #0x110]
10084e640:     	stp	x8, x9, [sp, #0x1c0]
10084e644:     	ldr	x8, [sp, #0x1a8]
10084e648:     	str	x8, [sp, #0x120]
10084e64c:     	ldr	x20, [sp, #0x1b8]
10084e650:     	ldr	x8, [sp, #0x140]
10084e654:     	str	x8, [sp, #0x188]
10084e658:     	tbnz	w0, #0x0, 0x10084c1c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2a88>
10084e65c:     	ldr	x9, [sp, #0x200]
10084e660:     	ldr	q0, [x9, #0x60]
10084e664:     	stur	q0, [x29, #-0xb0]
10084e668:     	ldr	x8, [x9, #0x70]
10084e66c:     	stur	x8, [x29, #-0xa0]
10084e670:     	stp	xzr, xzr, [x9, #0x68]
10084e674:     	stur	xzr, [x9, #0x60]
10084e678:     	mov	w21, #0xb2              ; =178
10084e67c:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084e680:     	mov	x12, #0x0               ; =0
10084e684:     	mov	x13, #0x0               ; =0
10084e688:     	mov	x15, #0x0               ; =0
10084e68c:     	mov	x16, #0x0               ; =0
10084e690:     	mov	x17, #0x0               ; =0
10084e694:     	mov	x2, #0x0                ; =0
10084e698:     	stp	xzr, xzr, [sp, #0x1c8]
10084e69c:     	str	xzr, [sp, #0x1c0]
10084e6a0:     	mov	x27, #0x0               ; =0
10084e6a4:     	mov	x14, #0x0               ; =0
10084e6a8:     	ldr	x9, [sp, #0x200]
10084e6ac:     	ldr	q0, [x9, #0x60]
10084e6b0:     	stur	q0, [x29, #-0xb0]
10084e6b4:     	ldr	x8, [x9, #0x70]
10084e6b8:     	stur	x8, [x29, #-0xa0]
10084e6bc:     	stp	xzr, xzr, [x9, #0x68]
10084e6c0:     	stur	xzr, [x9, #0x60]
10084e6c4:     	mov	w1, #0xb2               ; =178
10084e6c8:     	ldp	x26, x9, [sp, #0x150]
10084e6cc:     	ldr	x10, [sp, #0x178]
10084e6d0:     	ldr	x11, [sp, #0x148]
10084e6d4:     	b	0x10084bf5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x2820>
10084e6d8:     	ldr	x0, [sp, #0x200]
10084e6dc:     	bl	0x10083feb0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10084e6e0:     	tbz	w0, #0x0, 0x10084e8fc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x51c0>
10084e6e4:     	ldr	x8, [sp, #0x200]
10084e6e8:     	ldr	x0, [x8, #0x38]
10084e6ec:     	bl	0x10083ebbc <_popFrameStack>
10084e6f0:     	cbz	x19, 0x10084e714 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4fd8>
10084e6f4:     	ldr	x8, [x19]
10084e6f8:     	subs	x8, x8, #0x1
10084e6fc:     	str	x8, [x19]
10084e700:     	b.ne	0x10084e714 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4fd8>
10084e704:     	ldr	x8, [x19, #0x8]
10084e708:     	ldr	x8, [x8, #0x30]
10084e70c:     	mov	x0, x19
10084e710:     	blr	x8
10084e714:     	ldr	x9, [sp, #0x138]
10084e718:     	ldr	x8, [x9]
10084e71c:     	subs	x8, x8, #0x1
10084e720:     	str	x8, [x9]
10084e724:     	b.ne	0x10084e738 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x4ffc>
10084e728:     	ldr	x0, [sp, #0x138]
10084e72c:     	ldr	x8, [x0, #0x8]
10084e730:     	ldr	x8, [x8, #0x30]
10084e734:     	blr	x8
10084e738:     	adrp	x22, 0x102606000 <__MergedGlobals.82+0x288>
10084e73c:     	add	x22, x22, #0x550
10084e740:     	ldr	x21, [x22]
10084e744:     	ldr	x27, [sp, #0x1d8]
10084e748:     	ldr	x0, [x27, #0x10]
10084e74c:     	bl	0x10083f6c4 <_CHECK_IF_TRUE>
10084e750:     	cmp	w0, #0x0
10084e754:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084e758:     	ldr	x8, [x8, #0x3a0]
10084e75c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10084e760:     	ldr	x9, [x9, #0x380]
10084e764:     	csel	x23, x9, x8, eq
10084e768:     	mov	w0, #0x2                ; =2
10084e76c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10084e770:     	mov	x24, x0
10084e774:     	mov	x1, x21
10084e778:     	mov	x2, x23
10084e77c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10084e780:     	ldr	x1, [x22, #0x8]
10084e784:     	ldr	x2, [x27, #0x10]
10084e788:     	mov	x21, x24
10084e78c:     	mov	x0, x24
10084e790:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10084e794:     	ldr	x9, [sp, #0x220]
10084e798:     	ldr	x8, [x9]
10084e79c:     	subs	x8, x8, #0x1
10084e7a0:     	str	x8, [x9]
10084e7a4:     	b.eq	0x10084e9c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x528c>
10084e7a8:     	ldr	x9, [sp, #0x228]
10084e7ac:     	ldr	x8, [x9]
10084e7b0:     	subs	x8, x8, #0x1
10084e7b4:     	str	x8, [x9]
10084e7b8:     	b.eq	0x10084e9ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x52b0>
10084e7bc:     	ldr	x8, [sp, #0x208]
10084e7c0:     	cbnz	x8, 0x10084ea04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x52c8>
10084e7c4:     	b	0x10084ea28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x52ec>
10084e7c8:     	ldr	x9, [sp, #0x200]
10084e7cc:     	ldr	q0, [x9, #0x60]
10084e7d0:     	stur	q0, [x29, #-0xb0]
10084e7d4:     	ldr	x8, [x9, #0x70]
10084e7d8:     	stur	x8, [x29, #-0xa0]
10084e7dc:     	stp	xzr, xzr, [x9, #0x68]
10084e7e0:     	stur	xzr, [x9, #0x60]
10084e7e4:     	ldur	q0, [x29, #-0xb0]
10084e7e8:     	stur	q0, [x29, #-0x90]
10084e7ec:     	ldur	x8, [x29, #-0xa0]
10084e7f0:     	stur	x8, [x29, #-0x80]
10084e7f4:     	stp	xzr, xzr, [x29, #-0xa8]
10084e7f8:     	stur	xzr, [x29, #-0xb0]
10084e7fc:     	ldr	x8, [x19]
10084e800:     	subs	x8, x8, #0x1
10084e804:     	str	x8, [x19]
10084e808:     	b.eq	0x10084e938 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x51fc>
10084e80c:     	ldr	x9, [sp, #0x1a8]
10084e810:     	ldr	x8, [x9]
10084e814:     	subs	x8, x8, #0x1
10084e818:     	str	x8, [x9]
10084e81c:     	b.eq	0x10084e95c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5220>
10084e820:     	cbz	x20, 0x10084e970 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5234>
10084e824:     	ldr	x8, [x20]
10084e828:     	subs	x8, x8, #0x1
10084e82c:     	str	x8, [x20]
10084e830:     	b.ne	0x10084e844 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5108>
10084e834:     	ldr	x8, [x20, #0x8]
10084e838:     	ldr	x8, [x8, #0x30]
10084e83c:     	mov	x0, x20
10084e840:     	blr	x8
10084e844:     	ldur	q0, [x29, #-0x90]
10084e848:     	stur	q0, [x29, #-0xd0]
10084e84c:     	ldur	x8, [x29, #-0x80]
10084e850:     	stur	x8, [x29, #-0xc0]
10084e854:     	stp	xzr, xzr, [x29, #-0xa8]
10084e858:     	stur	xzr, [x29, #-0xb0]
10084e85c:     	ldr	x8, [x20]
10084e860:     	subs	x8, x8, #0x1
10084e864:     	str	x8, [x20]
10084e868:     	b.ne	0x10084e980 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5244>
10084e86c:     	ldr	x8, [x20, #0x8]
10084e870:     	ldr	x8, [x8, #0x30]
10084e874:     	mov	x0, x20
10084e878:     	blr	x8
10084e87c:     	b	0x10084e980 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5244>
10084e880:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084e884:     	ldr	x2, [x8, #0x3f8]
10084e888:     	sub	x1, x29, #0xb0
10084e88c:     	ldr	x0, [sp, #0x200]
10084e890:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10084e894:     	ldur	x8, [x29, #-0xb0]
10084e898:     	cmp	x8, x27
10084e89c:     	b.eq	0x10084e8bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5180>
10084e8a0:     	cbz	x8, 0x10084e8bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5180>
10084e8a4:     	sub	x8, x29, #0xb0
10084e8a8:     	sub	x1, x29, #0xb0
10084e8ac:     	orr	x2, x8, #0x8
10084e8b0:     	add	x3, x8, #0x10
10084e8b4:     	ldr	x0, [sp, #0x200]
10084e8b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084e8bc:     	ldur	x1, [x29, #-0xa8]
10084e8c0:     	ldr	x8, [sp, #0x200]
10084e8c4:     	ldr	x0, [x8, #0x140]
10084e8c8:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084e8cc:     	stp	xzr, xzr, [sp, #0x168]
10084e8d0:     	str	xzr, [sp, #0x1b0]
10084e8d4:     	stp	xzr, xzr, [sp, #0x198]
10084e8d8:     	str	xzr, [sp, #0x190]
10084e8dc:     	str	xzr, [sp, #0x160]
10084e8e0:     	stp	xzr, xzr, [sp, #0x1c8]
10084e8e4:     	str	xzr, [sp, #0x1c0]
10084e8e8:     	str	xzr, [sp, #0x120]
10084e8ec:     	ldur	q0, [x29, #-0xb0]
10084e8f0:     	stur	q0, [x29, #-0xd0]
10084e8f4:     	ldur	x8, [x29, #-0xa0]
10084e8f8:     	b	0x10084e97c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5240>
10084e8fc:     	ldr	x9, [sp, #0x200]
10084e900:     	ldr	q0, [x9, #0x60]
10084e904:     	stur	q0, [x29, #-0xb0]
10084e908:     	ldr	x8, [x9, #0x70]
10084e90c:     	stur	x8, [x29, #-0xa0]
10084e910:     	stp	xzr, xzr, [x9, #0x68]
10084e914:     	mov	w21, #0xb2              ; =178
10084e918:     	stp	x28, x19, [sp, #0x128]
10084e91c:     	stur	xzr, [x9, #0x60]
10084e920:     	ldr	x8, [sp, #0x120]
10084e924:     	str	x8, [sp, #0x1a8]
10084e928:     	str	x20, [sp, #0x1b8]
10084e92c:     	ldr	x8, [sp, #0x188]
10084e930:     	str	x8, [sp, #0x140]
10084e934:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084e938:     	ldr	x8, [x19, #0x8]
10084e93c:     	ldr	x8, [x8, #0x30]
10084e940:     	mov	x0, x19
10084e944:     	blr	x8
10084e948:     	ldr	x9, [sp, #0x1a8]
10084e94c:     	ldr	x8, [x9]
10084e950:     	subs	x8, x8, #0x1
10084e954:     	str	x8, [x9]
10084e958:     	b.ne	0x10084e820 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50e4>
10084e95c:     	ldr	x0, [sp, #0x1a8]
10084e960:     	ldr	x8, [x0, #0x8]
10084e964:     	ldr	x8, [x8, #0x30]
10084e968:     	blr	x8
10084e96c:     	cbnz	x20, 0x10084e824 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50e8>
10084e970:     	ldur	q0, [x29, #-0x90]
10084e974:     	stur	q0, [x29, #-0xd0]
10084e978:     	ldur	x8, [x29, #-0x80]
10084e97c:     	stur	x8, [x29, #-0xc0]
10084e980:     	ldur	q0, [x29, #-0xd0]
10084e984:     	stur	q0, [x29, #-0xb0]
10084e988:     	ldur	x8, [x29, #-0xc0]
10084e98c:     	stur	x8, [x29, #-0xa0]
10084e990:     	mov	w21, #0xb5              ; =181
10084e994:     	ldr	x8, [sp, #0x120]
10084e998:     	str	x8, [sp, #0x1a8]
10084e99c:     	ldur	q0, [x29, #-0xb0]
10084e9a0:     	str	q0, [sp, #0x250]
10084e9a4:     	ldur	x8, [x29, #-0xa0]
10084e9a8:     	str	x8, [sp, #0x260]
10084e9ac:     	stp	xzr, xzr, [x29, #-0xa8]
10084e9b0:     	stur	xzr, [x29, #-0xb0]
10084e9b4:     	ldr	x8, [sp, #0x140]
10084e9b8:     	str	x8, [sp, #0x188]
10084e9bc:     	ldp	x28, x8, [sp, #0x128]
10084e9c0:     	cbnz	x8, 0x10084f0c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5988>
10084e9c4:     	b	0x10084f0e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x59ac>
10084e9c8:     	ldr	x0, [sp, #0x220]
10084e9cc:     	ldr	x8, [x0, #0x8]
10084e9d0:     	ldr	x8, [x8, #0x30]
10084e9d4:     	blr	x8
10084e9d8:     	ldr	x9, [sp, #0x228]
10084e9dc:     	ldr	x8, [x9]
10084e9e0:     	subs	x8, x8, #0x1
10084e9e4:     	str	x8, [x9]
10084e9e8:     	b.ne	0x10084e7bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5080>
10084e9ec:     	ldr	x0, [sp, #0x228]
10084e9f0:     	ldr	x8, [x0, #0x8]
10084e9f4:     	ldr	x8, [x8, #0x30]
10084e9f8:     	blr	x8
10084e9fc:     	ldr	x8, [sp, #0x208]
10084ea00:     	cbz	x8, 0x10084ea28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x52ec>
10084ea04:     	ldr	x9, [sp, #0x208]
10084ea08:     	ldr	x8, [x9]
10084ea0c:     	subs	x8, x8, #0x1
10084ea10:     	str	x8, [x9]
10084ea14:     	b.ne	0x10084ea28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x52ec>
10084ea18:     	ldr	x0, [sp, #0x208]
10084ea1c:     	ldr	x8, [x0, #0x8]
10084ea20:     	ldr	x8, [x8, #0x30]
10084ea24:     	blr	x8
10084ea28:     	cbz	x28, 0x10084ea4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5310>
10084ea2c:     	ldr	x8, [x28]
10084ea30:     	subs	x8, x8, #0x1
10084ea34:     	str	x8, [x28]
10084ea38:     	b.ne	0x10084ea4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5310>
10084ea3c:     	ldr	x8, [x28, #0x8]
10084ea40:     	ldr	x8, [x8, #0x30]
10084ea44:     	mov	x0, x28
10084ea48:     	blr	x8
10084ea4c:     	ldr	x8, [sp, #0x188]
10084ea50:     	cbz	x8, 0x10084ea78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x533c>
10084ea54:     	ldr	x9, [sp, #0x188]
10084ea58:     	ldr	x8, [x9]
10084ea5c:     	subs	x8, x8, #0x1
10084ea60:     	str	x8, [x9]
10084ea64:     	b.ne	0x10084ea78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x533c>
10084ea68:     	ldr	x0, [sp, #0x188]
10084ea6c:     	ldr	x8, [x0, #0x8]
10084ea70:     	ldr	x8, [x8, #0x30]
10084ea74:     	blr	x8
10084ea78:     	ldr	x9, [sp, #0x218]
10084ea7c:     	ldr	x8, [x9]
10084ea80:     	subs	x8, x8, #0x1
10084ea84:     	str	x8, [x9]
10084ea88:     	b.eq	0x10084eb0c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x53d0>
10084ea8c:     	ldr	x9, [sp, #0x158]
10084ea90:     	ldr	x8, [x9]
10084ea94:     	subs	x8, x8, #0x1
10084ea98:     	str	x8, [x9]
10084ea9c:     	b.eq	0x10084eb30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x53f4>
10084eaa0:     	ldr	x8, [x25]
10084eaa4:     	subs	x8, x8, #0x1
10084eaa8:     	str	x8, [x25]
10084eaac:     	b.eq	0x10084eb50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5414>
10084eab0:     	ldr	x9, [sp, #0x150]
10084eab4:     	ldr	x8, [x9]
10084eab8:     	subs	x8, x8, #0x1
10084eabc:     	str	x8, [x9]
10084eac0:     	b.eq	0x10084eb74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5438>
10084eac4:     	ldr	x9, [sp, #0x148]
10084eac8:     	ldr	x8, [x9]
10084eacc:     	subs	x8, x8, #0x1
10084ead0:     	str	x8, [x9]
10084ead4:     	b.eq	0x10084eb98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x545c>
10084ead8:     	ldr	x9, [sp, #0x1d8]
10084eadc:     	ldr	x8, [x9]
10084eae0:     	subs	x8, x8, #0x1
10084eae4:     	str	x8, [x9]
10084eae8:     	b.eq	0x10084ebbc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5480>
10084eaec:     	ldr	x9, [sp, #0x1e0]
10084eaf0:     	ldr	x8, [x9]
10084eaf4:     	subs	x8, x8, #0x1
10084eaf8:     	str	x8, [x9]
10084eafc:     	b.eq	0x10084ebe0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x54a4>
10084eb00:     	ldr	x8, [sp, #0x178]
10084eb04:     	cbnz	x8, 0x10084ebf8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x54bc>
10084eb08:     	b	0x10084ec1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x54e0>
10084eb0c:     	ldr	x0, [sp, #0x218]
10084eb10:     	ldr	x8, [x0, #0x8]
10084eb14:     	ldr	x8, [x8, #0x30]
10084eb18:     	blr	x8
10084eb1c:     	ldr	x9, [sp, #0x158]
10084eb20:     	ldr	x8, [x9]
10084eb24:     	subs	x8, x8, #0x1
10084eb28:     	str	x8, [x9]
10084eb2c:     	b.ne	0x10084eaa0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5364>
10084eb30:     	ldr	x0, [sp, #0x158]
10084eb34:     	ldr	x8, [x0, #0x8]
10084eb38:     	ldr	x8, [x8, #0x30]
10084eb3c:     	blr	x8
10084eb40:     	ldr	x8, [x25]
10084eb44:     	subs	x8, x8, #0x1
10084eb48:     	str	x8, [x25]
10084eb4c:     	b.ne	0x10084eab0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5374>
10084eb50:     	ldr	x8, [x25, #0x8]
10084eb54:     	ldr	x8, [x8, #0x30]
10084eb58:     	mov	x0, x25
10084eb5c:     	blr	x8
10084eb60:     	ldr	x9, [sp, #0x150]
10084eb64:     	ldr	x8, [x9]
10084eb68:     	subs	x8, x8, #0x1
10084eb6c:     	str	x8, [x9]
10084eb70:     	b.ne	0x10084eac4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5388>
10084eb74:     	ldr	x0, [sp, #0x150]
10084eb78:     	ldr	x8, [x0, #0x8]
10084eb7c:     	ldr	x8, [x8, #0x30]
10084eb80:     	blr	x8
10084eb84:     	ldr	x9, [sp, #0x148]
10084eb88:     	ldr	x8, [x9]
10084eb8c:     	subs	x8, x8, #0x1
10084eb90:     	str	x8, [x9]
10084eb94:     	b.ne	0x10084ead8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x539c>
10084eb98:     	ldr	x0, [sp, #0x148]
10084eb9c:     	ldr	x8, [x0, #0x8]
10084eba0:     	ldr	x8, [x8, #0x30]
10084eba4:     	blr	x8
10084eba8:     	ldr	x9, [sp, #0x1d8]
10084ebac:     	ldr	x8, [x9]
10084ebb0:     	subs	x8, x8, #0x1
10084ebb4:     	str	x8, [x9]
10084ebb8:     	b.ne	0x10084eaec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x53b0>
10084ebbc:     	ldr	x0, [sp, #0x1d8]
10084ebc0:     	ldr	x8, [x0, #0x8]
10084ebc4:     	ldr	x8, [x8, #0x30]
10084ebc8:     	blr	x8
10084ebcc:     	ldr	x9, [sp, #0x1e0]
10084ebd0:     	ldr	x8, [x9]
10084ebd4:     	subs	x8, x8, #0x1
10084ebd8:     	str	x8, [x9]
10084ebdc:     	b.ne	0x10084eb00 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x53c4>
10084ebe0:     	ldr	x0, [sp, #0x1e0]
10084ebe4:     	ldr	x8, [x0, #0x8]
10084ebe8:     	ldr	x8, [x8, #0x30]
10084ebec:     	blr	x8
10084ebf0:     	ldr	x8, [sp, #0x178]
10084ebf4:     	cbz	x8, 0x10084ec1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x54e0>
10084ebf8:     	ldr	x9, [sp, #0x178]
10084ebfc:     	ldr	x8, [x9]
10084ec00:     	subs	x8, x8, #0x1
10084ec04:     	str	x8, [x9]
10084ec08:     	b.ne	0x10084ec1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x54e0>
10084ec0c:     	ldr	x0, [sp, #0x178]
10084ec10:     	ldr	x8, [x0, #0x8]
10084ec14:     	ldr	x8, [x8, #0x30]
10084ec18:     	blr	x8
10084ec1c:     	cbz	x20, 0x10084ec40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5504>
10084ec20:     	ldr	x8, [x20]
10084ec24:     	subs	x8, x8, #0x1
10084ec28:     	str	x8, [x20]
10084ec2c:     	b.ne	0x10084ec40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5504>
10084ec30:     	ldr	x8, [x20, #0x8]
10084ec34:     	ldr	x8, [x8, #0x30]
10084ec38:     	mov	x0, x20
10084ec3c:     	blr	x8
10084ec40:     	ldr	x8, [sp, #0x120]
10084ec44:     	cbz	x8, 0x10084ec6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5530>
10084ec48:     	ldr	x9, [sp, #0x120]
10084ec4c:     	ldr	x8, [x9]
10084ec50:     	subs	x8, x8, #0x1
10084ec54:     	str	x8, [x9]
10084ec58:     	b.ne	0x10084ec6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5530>
10084ec5c:     	ldr	x0, [sp, #0x120]
10084ec60:     	ldr	x8, [x0, #0x8]
10084ec64:     	ldr	x8, [x8, #0x30]
10084ec68:     	blr	x8
10084ec6c:     	ldr	x8, [sp, #0x1c0]
10084ec70:     	cbz	x8, 0x10084ec98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x555c>
10084ec74:     	ldr	x9, [sp, #0x1c0]
10084ec78:     	ldr	x8, [x9]
10084ec7c:     	subs	x8, x8, #0x1
10084ec80:     	str	x8, [x9]
10084ec84:     	b.ne	0x10084ec98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x555c>
10084ec88:     	ldr	x0, [sp, #0x1c0]
10084ec8c:     	ldr	x8, [x0, #0x8]
10084ec90:     	ldr	x8, [x8, #0x30]
10084ec94:     	blr	x8
10084ec98:     	ldr	x8, [sp, #0x1c8]
10084ec9c:     	cbz	x8, 0x10084ecc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5588>
10084eca0:     	ldr	x9, [sp, #0x1c8]
10084eca4:     	ldr	x8, [x9]
10084eca8:     	subs	x8, x8, #0x1
10084ecac:     	str	x8, [x9]
10084ecb0:     	b.ne	0x10084ecc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5588>
10084ecb4:     	ldr	x0, [sp, #0x1c8]
10084ecb8:     	ldr	x8, [x0, #0x8]
10084ecbc:     	ldr	x8, [x8, #0x30]
10084ecc0:     	blr	x8
10084ecc4:     	ldr	x9, [sp, #0x1e8]
10084ecc8:     	ldr	x8, [x9]
10084eccc:     	subs	x8, x8, #0x1
10084ecd0:     	str	x8, [x9]
10084ecd4:     	b.ne	0x10084ece8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x55ac>
10084ecd8:     	ldr	x0, [sp, #0x1e8]
10084ecdc:     	ldr	x8, [x0, #0x8]
10084ece0:     	ldr	x8, [x8, #0x30]
10084ece4:     	blr	x8
10084ece8:     	ldr	x8, [sp, #0x1d0]
10084ecec:     	cbz	x8, 0x10084ed14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x55d8>
10084ecf0:     	ldr	x9, [sp, #0x1d0]
10084ecf4:     	ldr	x8, [x9]
10084ecf8:     	subs	x8, x8, #0x1
10084ecfc:     	str	x8, [x9]
10084ed00:     	b.ne	0x10084ed14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x55d8>
10084ed04:     	ldr	x0, [sp, #0x1d0]
10084ed08:     	ldr	x8, [x0, #0x8]
10084ed0c:     	ldr	x8, [x8, #0x30]
10084ed10:     	blr	x8
10084ed14:     	ldr	x8, [sp, #0x160]
10084ed18:     	cbz	x8, 0x10084ed40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5604>
10084ed1c:     	ldr	x9, [sp, #0x160]
10084ed20:     	ldr	x8, [x9]
10084ed24:     	subs	x8, x8, #0x1
10084ed28:     	str	x8, [x9]
10084ed2c:     	b.ne	0x10084ed40 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5604>
10084ed30:     	ldr	x0, [sp, #0x160]
10084ed34:     	ldr	x8, [x0, #0x8]
10084ed38:     	ldr	x8, [x8, #0x30]
10084ed3c:     	blr	x8
10084ed40:     	ldr	x8, [sp, #0x190]
10084ed44:     	cbz	x8, 0x10084ed6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5630>
10084ed48:     	ldr	x9, [sp, #0x190]
10084ed4c:     	ldr	x8, [x9]
10084ed50:     	subs	x8, x8, #0x1
10084ed54:     	str	x8, [x9]
10084ed58:     	b.ne	0x10084ed6c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5630>
10084ed5c:     	ldr	x0, [sp, #0x190]
10084ed60:     	ldr	x8, [x0, #0x8]
10084ed64:     	ldr	x8, [x8, #0x30]
10084ed68:     	blr	x8
10084ed6c:     	ldr	x8, [sp, #0x198]
10084ed70:     	cbz	x8, 0x10084ed98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x565c>
10084ed74:     	ldr	x9, [sp, #0x198]
10084ed78:     	ldr	x8, [x9]
10084ed7c:     	subs	x8, x8, #0x1
10084ed80:     	str	x8, [x9]
10084ed84:     	b.ne	0x10084ed98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x565c>
10084ed88:     	ldr	x0, [sp, #0x198]
10084ed8c:     	ldr	x8, [x0, #0x8]
10084ed90:     	ldr	x8, [x8, #0x30]
10084ed94:     	blr	x8
10084ed98:     	ldr	x8, [sp, #0x1a0]
10084ed9c:     	cbz	x8, 0x10084edc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5688>
10084eda0:     	ldr	x9, [sp, #0x1a0]
10084eda4:     	ldr	x8, [x9]
10084eda8:     	subs	x8, x8, #0x1
10084edac:     	str	x8, [x9]
10084edb0:     	b.ne	0x10084edc4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5688>
10084edb4:     	ldr	x0, [sp, #0x1a0]
10084edb8:     	ldr	x8, [x0, #0x8]
10084edbc:     	ldr	x8, [x8, #0x30]
10084edc0:     	blr	x8
10084edc4:     	ldr	x8, [sp, #0x1b0]
10084edc8:     	cbz	x8, 0x10084edf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x56b4>
10084edcc:     	ldr	x9, [sp, #0x1b0]
10084edd0:     	ldr	x8, [x9]
10084edd4:     	subs	x8, x8, #0x1
10084edd8:     	str	x8, [x9]
10084eddc:     	b.ne	0x10084edf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x56b4>
10084ede0:     	ldr	x0, [sp, #0x1b0]
10084ede4:     	ldr	x8, [x0, #0x8]
10084ede8:     	ldr	x8, [x8, #0x30]
10084edec:     	blr	x8
10084edf0:     	ldr	x8, [sp, #0x168]
10084edf4:     	cbz	x8, 0x10084ee1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x56e0>
10084edf8:     	ldr	x9, [sp, #0x168]
10084edfc:     	ldr	x8, [x9]
10084ee00:     	subs	x8, x8, #0x1
10084ee04:     	str	x8, [x9]
10084ee08:     	b.ne	0x10084ee1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x56e0>
10084ee0c:     	ldr	x0, [sp, #0x168]
10084ee10:     	ldr	x8, [x0, #0x8]
10084ee14:     	ldr	x8, [x8, #0x30]
10084ee18:     	blr	x8
10084ee1c:     	ldr	x8, [sp, #0x170]
10084ee20:     	cbz	x8, 0x10084ee48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x570c>
10084ee24:     	ldr	x9, [sp, #0x170]
10084ee28:     	ldr	x8, [x9]
10084ee2c:     	subs	x8, x8, #0x1
10084ee30:     	str	x8, [x9]
10084ee34:     	b.ne	0x10084ee48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x570c>
10084ee38:     	ldr	x0, [sp, #0x170]
10084ee3c:     	ldr	x8, [x0, #0x8]
10084ee40:     	ldr	x8, [x8, #0x30]
10084ee44:     	blr	x8
10084ee48:     	ldr	x9, [sp, #0x1f8]
10084ee4c:     	ldr	x8, [x9]
10084ee50:     	subs	x8, x8, #0x1
10084ee54:     	str	x8, [x9]
10084ee58:     	b.eq	0x10084eea0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5764>
10084ee5c:     	ldr	x9, [sp, #0x1f0]
10084ee60:     	ldr	x8, [x9]
10084ee64:     	subs	x8, x8, #0x1
10084ee68:     	str	x8, [x9]
10084ee6c:     	b.eq	0x10084eec4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5788>
10084ee70:     	ldr	x9, [sp, #0x210]
10084ee74:     	ldr	x8, [x9]
10084ee78:     	subs	x8, x8, #0x1
10084ee7c:     	str	x8, [x9]
10084ee80:     	b.eq	0x10084eee8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x57ac>
10084ee84:     	ldr	x20, [sp, #0x180]
10084ee88:     	ldr	x8, [x20]
10084ee8c:     	subs	x8, x8, #0x1
10084ee90:     	str	x8, [x20]
10084ee94:     	mov	x0, x21
10084ee98:     	b.ne	0x10084ab9c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1460>
10084ee9c:     	b	0x10084ab84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x1448>
10084eea0:     	ldr	x0, [sp, #0x1f8]
10084eea4:     	ldr	x8, [x0, #0x8]
10084eea8:     	ldr	x8, [x8, #0x30]
10084eeac:     	blr	x8
10084eeb0:     	ldr	x9, [sp, #0x1f0]
10084eeb4:     	ldr	x8, [x9]
10084eeb8:     	subs	x8, x8, #0x1
10084eebc:     	str	x8, [x9]
10084eec0:     	b.ne	0x10084ee70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5734>
10084eec4:     	ldr	x0, [sp, #0x1f0]
10084eec8:     	ldr	x8, [x0, #0x8]
10084eecc:     	ldr	x8, [x8, #0x30]
10084eed0:     	blr	x8
10084eed4:     	ldr	x9, [sp, #0x210]
10084eed8:     	ldr	x8, [x9]
10084eedc:     	subs	x8, x8, #0x1
10084eee0:     	str	x8, [x9]
10084eee4:     	b.ne	0x10084ee84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5748>
10084eee8:     	ldr	x0, [sp, #0x210]
10084eeec:     	ldr	x8, [x0, #0x8]
10084eef0:     	ldr	x8, [x8, #0x30]
10084eef4:     	blr	x8
10084eef8:     	b	0x10084ee84 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5748>
10084eefc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ef00:     	ldr	x2, [x8, #0x310]
10084ef04:     	sub	x1, x29, #0xb0
10084ef08:     	ldr	x0, [sp, #0x200]
10084ef0c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10084ef10:     	ldur	x8, [x29, #-0xb0]
10084ef14:     	cmp	x8, x27
10084ef18:     	b.eq	0x10084ef38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x57fc>
10084ef1c:     	cbz	x8, 0x10084ef38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x57fc>
10084ef20:     	sub	x8, x29, #0xb0
10084ef24:     	sub	x1, x29, #0xb0
10084ef28:     	orr	x2, x8, #0x8
10084ef2c:     	add	x3, x8, #0x10
10084ef30:     	ldr	x0, [sp, #0x200]
10084ef34:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084ef38:     	ldur	x1, [x29, #-0xa8]
10084ef3c:     	ldr	x8, [sp, #0x200]
10084ef40:     	ldr	x0, [x8, #0x140]
10084ef44:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084ef48:     	b	0x10084e7e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50a8>
10084ef4c:     	ldr	x9, [sp, #0x200]
10084ef50:     	ldr	q0, [x9, #0x60]
10084ef54:     	stur	q0, [x29, #-0xb0]
10084ef58:     	ldr	x8, [x9, #0x70]
10084ef5c:     	stur	x8, [x29, #-0xa0]
10084ef60:     	stp	xzr, xzr, [x9, #0x68]
10084ef64:     	stur	xzr, [x9, #0x60]
10084ef68:     	mov	w21, #0xb4              ; =180
10084ef6c:     	ldr	x8, [sp, #0x140]
10084ef70:     	str	x8, [sp, #0x188]
10084ef74:     	ldr	x28, [sp, #0x128]
10084ef78:     	b	0x10084f0a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5964>
10084ef7c:     	ldr	x9, [sp, #0x200]
10084ef80:     	ldr	q0, [x9, #0x60]
10084ef84:     	stur	q0, [x29, #-0xb0]
10084ef88:     	ldr	x8, [x9, #0x70]
10084ef8c:     	stur	x8, [x29, #-0xa0]
10084ef90:     	stp	xzr, xzr, [x9, #0x68]
10084ef94:     	stur	xzr, [x9, #0x60]
10084ef98:     	ldr	x8, [x28]
10084ef9c:     	subs	x8, x8, #0x1
10084efa0:     	str	x8, [x28]
10084efa4:     	b.ne	0x10084e7e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50a8>
10084efa8:     	ldr	x8, [x28, #0x8]
10084efac:     	ldr	x8, [x8, #0x30]
10084efb0:     	mov	x0, x28
10084efb4:     	blr	x8
10084efb8:     	b	0x10084e7e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50a8>
10084efbc:     	ldr	x9, [sp, #0x200]
10084efc0:     	ldr	q0, [x9, #0x60]
10084efc4:     	stur	q0, [x29, #-0xb0]
10084efc8:     	ldr	x8, [x9, #0x70]
10084efcc:     	stur	x8, [x29, #-0xa0]
10084efd0:     	stp	xzr, xzr, [x9, #0x68]
10084efd4:     	stur	xzr, [x9, #0x60]
10084efd8:     	stur	x8, [x29, #-0xc0]
10084efdc:     	ldur	q0, [x29, #-0xb0]
10084efe0:     	stur	q0, [x29, #-0xd0]
10084efe4:     	b	0x10084f08c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5950>
10084efe8:     	mov	x19, #0x0               ; =0
10084efec:     	ldur	q0, [x29, #-0xb0]
10084eff0:     	stur	q0, [x29, #-0x90]
10084eff4:     	ldur	x8, [x29, #-0xa0]
10084eff8:     	stur	x8, [x29, #-0x80]
10084effc:     	stp	xzr, xzr, [x29, #-0xa8]
10084f000:     	stur	xzr, [x29, #-0xb0]
10084f004:     	ldr	x8, [x21]
10084f008:     	subs	x8, x8, #0x1
10084f00c:     	str	x8, [x21]
10084f010:     	b.ne	0x10084f024 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x58e8>
10084f014:     	ldr	x8, [x21, #0x8]
10084f018:     	ldr	x8, [x8, #0x30]
10084f01c:     	mov	x0, x21
10084f020:     	blr	x8
10084f024:     	ldur	q0, [x29, #-0x90]
10084f028:     	stur	q0, [x29, #-0xd0]
10084f02c:     	ldur	x8, [x29, #-0x80]
10084f030:     	stur	x8, [x29, #-0xc0]
10084f034:     	stp	xzr, xzr, [x29, #-0xa8]
10084f038:     	stur	xzr, [x29, #-0xb0]
10084f03c:     	ldr	x8, [sp, #0x140]
10084f040:     	cbz	x8, 0x10084f068 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x592c>
10084f044:     	ldr	x9, [sp, #0x140]
10084f048:     	ldr	x8, [x9]
10084f04c:     	subs	x8, x8, #0x1
10084f050:     	str	x8, [x9]
10084f054:     	b.ne	0x10084f068 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x592c>
10084f058:     	ldr	x0, [sp, #0x140]
10084f05c:     	ldr	x8, [x0, #0x8]
10084f060:     	ldr	x8, [x8, #0x30]
10084f064:     	blr	x8
10084f068:     	cbz	x19, 0x10084f08c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5950>
10084f06c:     	ldr	x8, [x19]
10084f070:     	subs	x8, x8, #0x1
10084f074:     	str	x8, [x19]
10084f078:     	b.ne	0x10084f08c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5950>
10084f07c:     	ldr	x8, [x19, #0x8]
10084f080:     	ldr	x8, [x8, #0x30]
10084f084:     	mov	x0, x19
10084f088:     	blr	x8
10084f08c:     	ldur	q0, [x29, #-0xd0]
10084f090:     	stur	q0, [x29, #-0xb0]
10084f094:     	ldur	x8, [x29, #-0xc0]
10084f098:     	stur	x8, [x29, #-0xa0]
10084f09c:     	mov	w21, #0xb2              ; =178
10084f0a0:     	ldur	q0, [x29, #-0xb0]
10084f0a4:     	str	q0, [sp, #0x250]
10084f0a8:     	ldur	x8, [x29, #-0xa0]
10084f0ac:     	str	x8, [sp, #0x260]
10084f0b0:     	stp	xzr, xzr, [x29, #-0xa8]
10084f0b4:     	stur	xzr, [x29, #-0xb0]
10084f0b8:     	str	x20, [sp, #0x1b8]
10084f0bc:     	ldr	x8, [sp, #0x120]
10084f0c0:     	str	x8, [sp, #0x1a8]
10084f0c4:     	ldr	x9, [sp, #0x130]
10084f0c8:     	ldr	x8, [x9]
10084f0cc:     	subs	x8, x8, #0x1
10084f0d0:     	str	x8, [x9]
10084f0d4:     	b.ne	0x10084f0e8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x59ac>
10084f0d8:     	ldr	x0, [sp, #0x130]
10084f0dc:     	ldr	x8, [x0, #0x8]
10084f0e0:     	ldr	x8, [x8, #0x30]
10084f0e4:     	blr	x8
10084f0e8:     	ldr	x9, [sp, #0x138]
10084f0ec:     	ldr	x8, [x9]
10084f0f0:     	subs	x8, x8, #0x1
10084f0f4:     	str	x8, [x9]
10084f0f8:     	b.ne	0x10084f10c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x59d0>
10084f0fc:     	ldr	x0, [sp, #0x138]
10084f100:     	ldr	x8, [x0, #0x8]
10084f104:     	ldr	x8, [x8, #0x30]
10084f108:     	blr	x8
10084f10c:     	ldr	q0, [sp, #0x250]
10084f110:     	stur	q0, [x29, #-0xb0]
10084f114:     	ldr	x8, [sp, #0x260]
10084f118:     	stur	x8, [x29, #-0xa0]
10084f11c:     	ldp	x26, x9, [sp, #0x150]
10084f120:     	ldp	x12, x10, [sp, #0x170]
10084f124:     	ldr	x11, [sp, #0x148]
10084f128:     	ldp	x2, x13, [sp, #0x160]
10084f12c:     	ldp	x15, x14, [sp, #0x1b0]
10084f130:     	ldp	x16, x27, [sp, #0x1a0]
10084f134:     	ldp	x0, x17, [sp, #0x190]
10084f138:     	mov	x1, x21
10084f13c:     	b	0x10084a454 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0xd18>
10084f140:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f144:     	ldr	x2, [x8, #0x3a8]
10084f148:     	sub	x1, x29, #0xb0
10084f14c:     	ldr	x0, [sp, #0x200]
10084f150:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f154:     	ldur	x8, [x29, #-0xb0]
10084f158:     	cmp	x8, x27
10084f15c:     	b.eq	0x10084f17c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5a40>
10084f160:     	cbz	x8, 0x10084f17c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5a40>
10084f164:     	sub	x8, x29, #0xb0
10084f168:     	sub	x1, x29, #0xb0
10084f16c:     	orr	x2, x8, #0x8
10084f170:     	add	x3, x8, #0x10
10084f174:     	ldr	x0, [sp, #0x200]
10084f178:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f17c:     	ldur	x1, [x29, #-0xa8]
10084f180:     	ldr	x8, [sp, #0x200]
10084f184:     	ldr	x0, [x8, #0x140]
10084f188:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f18c:     	stp	xzr, xzr, [sp, #0x168]
10084f190:     	str	xzr, [sp, #0x1b0]
10084f194:     	stp	xzr, xzr, [sp, #0x198]
10084f198:     	str	xzr, [sp, #0x160]
10084f19c:     	stp	xzr, xzr, [sp, #0x1c8]
10084f1a0:     	str	xzr, [sp, #0x1c0]
10084f1a4:     	str	xzr, [sp, #0x120]
10084f1a8:     	mov	x20, #0x0               ; =0
10084f1ac:     	mov	w21, #0xb3              ; =179
10084f1b0:     	ldr	x8, [sp, #0x140]
10084f1b4:     	stp	x8, xzr, [sp, #0x188]
10084f1b8:     	mov	x28, x24
10084f1bc:     	b	0x10084f0a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5964>
10084f1c0:     	ldr	x9, [sp, #0x200]
10084f1c4:     	ldr	q0, [x9, #0x60]
10084f1c8:     	stur	q0, [x29, #-0xb0]
10084f1cc:     	ldr	x8, [x9, #0x70]
10084f1d0:     	stur	x8, [x29, #-0xa0]
10084f1d4:     	stp	xzr, xzr, [x9, #0x68]
10084f1d8:     	stur	xzr, [x9, #0x60]
10084f1dc:     	mov	w21, #0xb3              ; =179
10084f1e0:     	ldr	x8, [sp, #0x140]
10084f1e4:     	str	x8, [sp, #0x188]
10084f1e8:     	b	0x10084f0a0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5964>
10084f1ec:     	ldr	x9, [sp, #0x200]
10084f1f0:     	ldr	q0, [x9, #0x60]
10084f1f4:     	stur	q0, [x29, #-0xb0]
10084f1f8:     	ldr	x8, [x9, #0x70]
10084f1fc:     	stur	x8, [x29, #-0xa0]
10084f200:     	stp	xzr, xzr, [x9, #0x68]
10084f204:     	stur	xzr, [x9, #0x60]
10084f208:     	mov	w21, #0xc1              ; =193
10084f20c:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084f210:     	ldr	x9, [sp, #0x200]
10084f214:     	ldr	q0, [x9, #0x60]
10084f218:     	stur	q0, [x29, #-0xb0]
10084f21c:     	ldr	x8, [x9, #0x70]
10084f220:     	stur	x8, [x29, #-0xa0]
10084f224:     	stp	xzr, xzr, [x9, #0x68]
10084f228:     	stur	xzr, [x9, #0x60]
10084f22c:     	mov	w21, #0xce              ; =206
10084f230:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f234:     	ldr	x9, [sp, #0x200]
10084f238:     	ldr	q0, [x9, #0x60]
10084f23c:     	stur	q0, [x29, #-0xb0]
10084f240:     	ldr	x8, [x9, #0x70]
10084f244:     	stur	x8, [x29, #-0xa0]
10084f248:     	stp	xzr, xzr, [x9, #0x68]
10084f24c:     	stur	xzr, [x9, #0x60]
10084f250:     	b	0x10084e8ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x51b0>
10084f254:     	ldr	x9, [sp, #0x200]
10084f258:     	ldr	q0, [x9, #0x60]
10084f25c:     	stur	q0, [x29, #-0xb0]
10084f260:     	ldr	x8, [x9, #0x70]
10084f264:     	stp	xzr, xzr, [x9, #0x68]
10084f268:     	stur	xzr, [x9, #0x60]
10084f26c:     	stur	x8, [x29, #-0x80]
10084f270:     	ldur	q0, [x29, #-0xb0]
10084f274:     	stur	q0, [x29, #-0x90]
10084f278:     	stp	xzr, xzr, [x29, #-0xa8]
10084f27c:     	stur	xzr, [x29, #-0xb0]
10084f280:     	mov	w21, #0xd4              ; =212
10084f284:     	mov	x20, x28
10084f288:     	cbnz	x28, 0x10084f360 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c24>
10084f28c:     	b	0x10084f380 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c44>
10084f290:     	ldr	x8, [sp, #0x200]
10084f294:     	ldur	x11, [x8, #0x60]
10084f298:     	ldr	x10, [sp, #0x200]
10084f29c:     	ldp	x8, x9, [x10, #0x68]
10084f2a0:     	stp	x11, x8, [x29, #-0xb0]
10084f2a4:     	stur	x9, [x29, #-0xa0]
10084f2a8:     	stp	xzr, xzr, [x10, #0x68]
10084f2ac:     	stur	xzr, [x10, #0x60]
10084f2b0:     	str	x9, [sp, #0x2a0]
10084f2b4:     	ldur	q0, [x29, #-0xb0]
10084f2b8:     	str	q0, [sp, #0x290]
10084f2bc:     	b	0x10084fdd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6698>
10084f2c0:     	ldr	x9, [sp, #0x200]
10084f2c4:     	ldr	q0, [x9, #0x60]
10084f2c8:     	stur	q0, [x29, #-0xb0]
10084f2cc:     	ldr	x8, [x9, #0x70]
10084f2d0:     	stur	x8, [x29, #-0xa0]
10084f2d4:     	stp	xzr, xzr, [x9, #0x68]
10084f2d8:     	stur	xzr, [x9, #0x60]
10084f2dc:     	mov	w21, #0xc2              ; =194
10084f2e0:     	b	0x10084fe88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x674c>
10084f2e4:     	ldr	x9, [sp, #0x200]
10084f2e8:     	ldr	q0, [x9, #0x60]
10084f2ec:     	stur	q0, [x29, #-0xb0]
10084f2f0:     	ldr	x8, [x9, #0x70]
10084f2f4:     	stur	x8, [x29, #-0xa0]
10084f2f8:     	stp	xzr, xzr, [x9, #0x68]
10084f2fc:     	stur	xzr, [x9, #0x60]
10084f300:     	ldr	x8, [x20]
10084f304:     	subs	x8, x8, #0x1
10084f308:     	str	x8, [x20]
10084f30c:     	b.ne	0x10084f320 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5be4>
10084f310:     	ldr	x8, [x20, #0x8]
10084f314:     	ldr	x8, [x8, #0x30]
10084f318:     	mov	x0, x20
10084f31c:     	blr	x8
10084f320:     	mov	w21, #0xc3              ; =195
10084f324:     	b	0x10084fe88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x674c>
10084f328:     	ldr	x9, [sp, #0x200]
10084f32c:     	ldr	q0, [x9, #0x60]
10084f330:     	stur	q0, [x29, #-0xb0]
10084f334:     	ldr	x8, [x9, #0x70]
10084f338:     	stur	x8, [x29, #-0xa0]
10084f33c:     	stp	xzr, xzr, [x9, #0x68]
10084f340:     	stur	xzr, [x9, #0x60]
10084f344:     	mov	w21, #0xd5              ; =213
10084f348:     	ldur	q0, [x29, #-0xb0]
10084f34c:     	stur	q0, [x29, #-0x90]
10084f350:     	ldur	x8, [x29, #-0xa0]
10084f354:     	stur	x8, [x29, #-0x80]
10084f358:     	stp	xzr, xzr, [x29, #-0xa8]
10084f35c:     	stur	xzr, [x29, #-0xb0]
10084f360:     	ldr	x8, [x20]
10084f364:     	subs	x8, x8, #0x1
10084f368:     	str	x8, [x20]
10084f36c:     	b.ne	0x10084f380 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c44>
10084f370:     	ldr	x8, [x20, #0x8]
10084f374:     	ldr	x8, [x8, #0x30]
10084f378:     	mov	x0, x20
10084f37c:     	blr	x8
10084f380:     	ldr	x9, [sp, #0x1c8]
10084f384:     	ldr	x8, [x9]
10084f388:     	subs	x8, x8, #0x1
10084f38c:     	str	x8, [x9]
10084f390:     	b.ne	0x10084f3a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c68>
10084f394:     	ldr	x0, [sp, #0x1c8]
10084f398:     	ldr	x8, [x0, #0x8]
10084f39c:     	ldr	x8, [x8, #0x30]
10084f3a0:     	blr	x8
10084f3a4:     	ldur	q0, [x29, #-0x90]
10084f3a8:     	stur	q0, [x29, #-0xb0]
10084f3ac:     	ldur	x8, [x29, #-0x80]
10084f3b0:     	b	0x10084fe7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6740>
10084f3b4:     	ldr	x9, [sp, #0x200]
10084f3b8:     	ldr	q0, [x9, #0x60]
10084f3bc:     	stur	q0, [x29, #-0xb0]
10084f3c0:     	ldr	x8, [x9, #0x70]
10084f3c4:     	stur	x8, [x29, #-0xa0]
10084f3c8:     	stp	xzr, xzr, [x9, #0x68]
10084f3cc:     	stur	xzr, [x9, #0x60]
10084f3d0:     	mov	w21, #0xcd              ; =205
10084f3d4:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f3d8:     	ldr	x9, [sp, #0x200]
10084f3dc:     	ldr	q0, [x9, #0x60]
10084f3e0:     	stur	q0, [x29, #-0xb0]
10084f3e4:     	ldr	x8, [x9, #0x70]
10084f3e8:     	stur	x8, [x29, #-0xa0]
10084f3ec:     	stp	xzr, xzr, [x9, #0x68]
10084f3f0:     	stur	xzr, [x9, #0x60]
10084f3f4:     	mov	x20, x28
10084f3f8:     	b	0x10084e7e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x50a8>
10084f3fc:     	ldr	x9, [sp, #0x200]
10084f400:     	ldr	q0, [x9, #0x60]
10084f404:     	stur	q0, [x29, #-0xb0]
10084f408:     	ldr	x8, [x9, #0x70]
10084f40c:     	stur	x8, [x29, #-0xa0]
10084f410:     	stp	xzr, xzr, [x9, #0x68]
10084f414:     	stur	xzr, [x9, #0x60]
10084f418:     	mov	w21, #0xe2              ; =226
10084f41c:     	ldr	x8, [sp, #0x160]
10084f420:     	str	x8, [sp, #0x1c0]
10084f424:     	b	0x10084fc60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6524>
10084f428:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f42c:     	ldr	x2, [x8, #0x3e0]
10084f430:     	sub	x1, x29, #0xb0
10084f434:     	ldr	x0, [sp, #0x200]
10084f438:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f43c:     	ldur	x8, [x29, #-0xb0]
10084f440:     	cmp	x8, x27
10084f444:     	b.eq	0x10084f464 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d28>
10084f448:     	cbz	x8, 0x10084f464 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5d28>
10084f44c:     	sub	x8, x29, #0xb0
10084f450:     	sub	x1, x29, #0xb0
10084f454:     	orr	x2, x8, #0x8
10084f458:     	add	x3, x8, #0x10
10084f45c:     	ldr	x0, [sp, #0x200]
10084f460:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f464:     	ldur	x1, [x29, #-0xa8]
10084f468:     	ldr	x8, [sp, #0x200]
10084f46c:     	ldr	x0, [x8, #0x140]
10084f470:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f474:     	mov	w21, #0xce              ; =206
10084f478:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f47c:     	ldr	x9, [sp, #0x200]
10084f480:     	ldr	q0, [x9, #0x60]
10084f484:     	stur	q0, [x29, #-0xb0]
10084f488:     	ldr	x8, [x9, #0x70]
10084f48c:     	stur	x8, [x29, #-0xa0]
10084f490:     	stp	xzr, xzr, [x9, #0x68]
10084f494:     	stur	xzr, [x9, #0x60]
10084f498:     	mov	w21, #0xba              ; =186
10084f49c:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084f4a0:     	ldr	x9, [sp, #0x200]
10084f4a4:     	ldr	q0, [x9, #0x60]
10084f4a8:     	stur	q0, [x29, #-0xb0]
10084f4ac:     	ldr	x8, [x9, #0x70]
10084f4b0:     	stur	x8, [x29, #-0xa0]
10084f4b4:     	stp	xzr, xzr, [x9, #0x68]
10084f4b8:     	stur	xzr, [x9, #0x60]
10084f4bc:     	mov	w21, #0xc6              ; =198
10084f4c0:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f4c4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f4c8:     	ldr	x2, [x8, #0x3e0]
10084f4cc:     	sub	x1, x29, #0xb0
10084f4d0:     	ldr	x0, [sp, #0x200]
10084f4d4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f4d8:     	ldur	x8, [x29, #-0xb0]
10084f4dc:     	cmp	x8, x27
10084f4e0:     	b.eq	0x10084f500 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5dc4>
10084f4e4:     	cbz	x8, 0x10084f500 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5dc4>
10084f4e8:     	sub	x8, x29, #0xb0
10084f4ec:     	sub	x1, x29, #0xb0
10084f4f0:     	orr	x2, x8, #0x8
10084f4f4:     	add	x3, x8, #0x10
10084f4f8:     	ldr	x0, [sp, #0x200]
10084f4fc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f500:     	ldur	x1, [x29, #-0xa8]
10084f504:     	ldr	x8, [sp, #0x200]
10084f508:     	ldr	x0, [x8, #0x140]
10084f50c:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f510:     	b	0x10084f530 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5df4>
10084f514:     	ldr	x9, [sp, #0x200]
10084f518:     	ldr	q0, [x9, #0x60]
10084f51c:     	stur	q0, [x29, #-0xb0]
10084f520:     	ldr	x8, [x9, #0x70]
10084f524:     	stur	x8, [x29, #-0xa0]
10084f528:     	stp	xzr, xzr, [x9, #0x68]
10084f52c:     	stur	xzr, [x9, #0x60]
10084f530:     	mov	w21, #0xbb              ; =187
10084f534:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084f538:     	ldr	x9, [sp, #0x200]
10084f53c:     	ldr	q0, [x9, #0x60]
10084f540:     	stur	q0, [x29, #-0xb0]
10084f544:     	ldr	x8, [x9, #0x70]
10084f548:     	stur	x8, [x29, #-0xa0]
10084f54c:     	stp	xzr, xzr, [x9, #0x68]
10084f550:     	stur	xzr, [x9, #0x60]
10084f554:     	ldr	x8, [x28]
10084f558:     	subs	x8, x8, #0x1
10084f55c:     	str	x8, [x28]
10084f560:     	b.ne	0x10084f574 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e38>
10084f564:     	ldr	x8, [x28, #0x8]
10084f568:     	ldr	x8, [x8, #0x30]
10084f56c:     	mov	x0, x28
10084f570:     	blr	x8
10084f574:     	mov	w21, #0xc1              ; =193
10084f578:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084f57c:     	ldr	x9, [sp, #0x200]
10084f580:     	ldr	q0, [x9, #0x60]
10084f584:     	stur	q0, [x29, #-0xb0]
10084f588:     	ldr	x8, [x9, #0x70]
10084f58c:     	stur	x8, [x29, #-0xa0]
10084f590:     	stp	xzr, xzr, [x9, #0x68]
10084f594:     	stur	xzr, [x9, #0x60]
10084f598:     	mov	w21, #0xd4              ; =212
10084f59c:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f5a0:     	ldr	x8, [sp, #0x200]
10084f5a4:     	ldur	x8, [x8, #0x60]
10084f5a8:     	stur	x8, [x29, #-0xb0]
10084f5ac:     	mov	x19, x21
10084f5b0:     	ldr	x10, [sp, #0x200]
10084f5b4:     	ldp	x8, x9, [x10, #0x68]
10084f5b8:     	stur	x9, [x29, #-0x80]
10084f5bc:     	stp	xzr, xzr, [x10, #0x68]
10084f5c0:     	stur	xzr, [x10, #0x60]
10084f5c4:     	stp	x8, xzr, [x29, #-0xa8]
10084f5c8:     	ldur	q0, [x29, #-0xb0]
10084f5cc:     	stur	q0, [x29, #-0x90]
10084f5d0:     	stp	xzr, xzr, [x29, #-0xb0]
10084f5d4:     	ldr	x8, [x22]
10084f5d8:     	subs	x8, x8, #0x1
10084f5dc:     	str	x8, [x22]
10084f5e0:     	b.eq	0x10084f9b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x627c>
10084f5e4:     	ldr	x8, [x20]
10084f5e8:     	subs	x8, x8, #0x1
10084f5ec:     	str	x8, [x20]
10084f5f0:     	b.eq	0x10084f9d8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x629c>
10084f5f4:     	cbz	x19, 0x10084f9ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62b0>
10084f5f8:     	ldr	x8, [x19]
10084f5fc:     	subs	x8, x8, #0x1
10084f600:     	str	x8, [x19]
10084f604:     	b.ne	0x10084f618 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5edc>
10084f608:     	ldr	x8, [x19, #0x8]
10084f60c:     	ldr	x8, [x8, #0x30]
10084f610:     	mov	x0, x19
10084f614:     	blr	x8
10084f618:     	ldur	q0, [x29, #-0x90]
10084f61c:     	stur	q0, [x29, #-0xd0]
10084f620:     	ldur	x8, [x29, #-0x80]
10084f624:     	stur	x8, [x29, #-0xc0]
10084f628:     	stp	xzr, xzr, [x29, #-0xa8]
10084f62c:     	stur	xzr, [x29, #-0xb0]
10084f630:     	ldr	x8, [x19]
10084f634:     	subs	x8, x8, #0x1
10084f638:     	str	x8, [x19]
10084f63c:     	b.ne	0x10084fa04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62c8>
10084f640:     	ldr	x8, [x19, #0x8]
10084f644:     	ldr	x8, [x8, #0x30]
10084f648:     	mov	x0, x19
10084f64c:     	blr	x8
10084f650:     	b	0x10084fa04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62c8>
10084f654:     	ldr	x9, [sp, #0x200]
10084f658:     	ldr	q0, [x9, #0x60]
10084f65c:     	stur	q0, [x29, #-0xb0]
10084f660:     	ldr	x8, [x9, #0x70]
10084f664:     	stur	x8, [x29, #-0xa0]
10084f668:     	stp	xzr, xzr, [x9, #0x68]
10084f66c:     	stur	xzr, [x9, #0x60]
10084f670:     	b	0x10084fcc0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6584>
10084f674:     	ldr	x9, [sp, #0x200]
10084f678:     	ldr	q0, [x9, #0x60]
10084f67c:     	stur	q0, [x29, #-0xb0]
10084f680:     	ldr	x8, [x9, #0x70]
10084f684:     	stur	x8, [x29, #-0xa0]
10084f688:     	stp	xzr, xzr, [x9, #0x68]
10084f68c:     	stur	xzr, [x9, #0x60]
10084f690:     	mov	w21, #0xe3              ; =227
10084f694:     	b	0x10084fc60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6524>
10084f698:     	ldr	x9, [sp, #0x200]
10084f69c:     	ldr	q0, [x9, #0x60]
10084f6a0:     	stur	q0, [x29, #-0xb0]
10084f6a4:     	ldr	x8, [x9, #0x70]
10084f6a8:     	stur	x8, [x29, #-0xa0]
10084f6ac:     	stp	xzr, xzr, [x9, #0x68]
10084f6b0:     	stur	xzr, [x9, #0x60]
10084f6b4:     	mov	w21, #0x105             ; =261
10084f6b8:     	b	0x10084fa1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e0>
10084f6bc:     	ldr	x9, [sp, #0x200]
10084f6c0:     	ldr	q0, [x9, #0x60]
10084f6c4:     	stur	q0, [x29, #-0xb0]
10084f6c8:     	ldr	x8, [x9, #0x70]
10084f6cc:     	stur	x8, [x29, #-0xa0]
10084f6d0:     	stp	xzr, xzr, [x9, #0x68]
10084f6d4:     	stur	xzr, [x9, #0x60]
10084f6d8:     	mov	w21, #0xe4              ; =228
10084f6dc:     	b	0x10084fc60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6524>
10084f6e0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f6e4:     	ldr	x2, [x8, #0x3e0]
10084f6e8:     	sub	x1, x29, #0xb0
10084f6ec:     	ldr	x0, [sp, #0x200]
10084f6f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f6f4:     	ldur	x8, [x29, #-0xb0]
10084f6f8:     	cmp	x8, x27
10084f6fc:     	b.eq	0x10084f71c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5fe0>
10084f700:     	cbz	x8, 0x10084f71c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5fe0>
10084f704:     	sub	x8, x29, #0xb0
10084f708:     	sub	x1, x29, #0xb0
10084f70c:     	orr	x2, x8, #0x8
10084f710:     	add	x3, x8, #0x10
10084f714:     	ldr	x0, [sp, #0x200]
10084f718:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f71c:     	ldur	x1, [x29, #-0xa8]
10084f720:     	ldr	x8, [sp, #0x200]
10084f724:     	ldr	x0, [x8, #0x140]
10084f728:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f72c:     	mov	w21, #0xda              ; =218
10084f730:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084f734:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f738:     	ldr	x2, [x8, #0x478]
10084f73c:     	sub	x1, x29, #0xb0
10084f740:     	ldr	x0, [sp, #0x200]
10084f744:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f748:     	ldur	x8, [x29, #-0xb0]
10084f74c:     	cmp	x8, x27
10084f750:     	b.eq	0x10084f770 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6034>
10084f754:     	cbz	x8, 0x10084f770 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6034>
10084f758:     	sub	x8, x29, #0xb0
10084f75c:     	sub	x1, x29, #0xb0
10084f760:     	orr	x2, x8, #0x8
10084f764:     	add	x3, x8, #0x10
10084f768:     	ldr	x0, [sp, #0x200]
10084f76c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f770:     	ldur	x1, [x29, #-0xa8]
10084f774:     	ldr	x8, [sp, #0x200]
10084f778:     	ldr	x0, [x8, #0x140]
10084f77c:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f780:     	mov	w21, #0xdd              ; =221
10084f784:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084f788:     	ldr	x9, [sp, #0x200]
10084f78c:     	ldr	q0, [x9, #0x60]
10084f790:     	stur	q0, [x29, #-0xb0]
10084f794:     	ldr	x8, [x9, #0x70]
10084f798:     	stur	x8, [x29, #-0xa0]
10084f79c:     	stp	xzr, xzr, [x9, #0x68]
10084f7a0:     	stur	xzr, [x9, #0x60]
10084f7a4:     	ldr	x8, [x28]
10084f7a8:     	subs	x8, x8, #0x1
10084f7ac:     	str	x8, [x28]
10084f7b0:     	b.eq	0x10084fa30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62f4>
10084f7b4:     	mov	w21, #0xde              ; =222
10084f7b8:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084f7bc:     	ldr	x9, [sp, #0x200]
10084f7c0:     	ldr	q0, [x9, #0x60]
10084f7c4:     	stur	q0, [x29, #-0xb0]
10084f7c8:     	ldr	x8, [x9, #0x70]
10084f7cc:     	stur	x8, [x29, #-0xa0]
10084f7d0:     	stp	xzr, xzr, [x9, #0x68]
10084f7d4:     	stur	xzr, [x9, #0x60]
10084f7d8:     	mov	w21, #0xda              ; =218
10084f7dc:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084f7e0:     	ldr	x9, [sp, #0x200]
10084f7e4:     	ldr	q0, [x9, #0x60]
10084f7e8:     	stur	q0, [x29, #-0xb0]
10084f7ec:     	ldr	x8, [x9, #0x70]
10084f7f0:     	stur	x8, [x29, #-0xa0]
10084f7f4:     	stp	xzr, xzr, [x9, #0x68]
10084f7f8:     	stur	xzr, [x9, #0x60]
10084f7fc:     	mov	w21, #0xd4              ; =212
10084f800:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084f804:     	ldr	x9, [sp, #0x200]
10084f808:     	ldr	q0, [x9, #0x60]
10084f80c:     	stur	q0, [x29, #-0xb0]
10084f810:     	ldr	x8, [x9, #0x70]
10084f814:     	stur	x8, [x29, #-0xa0]
10084f818:     	stp	xzr, xzr, [x9, #0x68]
10084f81c:     	stur	xzr, [x9, #0x60]
10084f820:     	ldr	x8, [x22]
10084f824:     	subs	x8, x8, #0x1
10084f828:     	str	x8, [x22]
10084f82c:     	b.ne	0x10084fcc0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6584>
10084f830:     	ldr	x8, [x22, #0x8]
10084f834:     	ldr	x8, [x8, #0x30]
10084f838:     	mov	x0, x22
10084f83c:     	b	0x10084fcbc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6580>
10084f840:     	ldr	x9, [sp, #0x200]
10084f844:     	ldr	q0, [x9, #0x60]
10084f848:     	stur	q0, [x29, #-0xb0]
10084f84c:     	ldr	x8, [x9, #0x70]
10084f850:     	stur	x8, [x29, #-0xa0]
10084f854:     	stp	xzr, xzr, [x9, #0x68]
10084f858:     	stur	xzr, [x9, #0x60]
10084f85c:     	mov	w21, #0xe1              ; =225
10084f860:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f864:     	ldr	x9, [sp, #0x200]
10084f868:     	ldr	q0, [x9, #0x60]
10084f86c:     	stur	q0, [x29, #-0xb0]
10084f870:     	ldr	x8, [x9, #0x70]
10084f874:     	stur	x8, [x29, #-0xa0]
10084f878:     	stp	xzr, xzr, [x9, #0x68]
10084f87c:     	stur	xzr, [x9, #0x60]
10084f880:     	mov	w21, #0xf1              ; =241
10084f884:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10084f888:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f88c:     	ldr	x2, [x8, #0x310]
10084f890:     	sub	x1, x29, #0xb0
10084f894:     	ldr	x0, [sp, #0x200]
10084f898:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f89c:     	ldur	x8, [x29, #-0xb0]
10084f8a0:     	cmp	x8, x27
10084f8a4:     	b.ne	0x10084f960 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6224>
10084f8a8:     	b	0x10084f97c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6240>
10084f8ac:     	ldr	x9, [sp, #0x200]
10084f8b0:     	ldr	q0, [x9, #0x60]
10084f8b4:     	stur	q0, [x29, #-0xb0]
10084f8b8:     	ldr	x8, [x9, #0x70]
10084f8bc:     	stur	x8, [x29, #-0xa0]
10084f8c0:     	stp	xzr, xzr, [x9, #0x68]
10084f8c4:     	stur	xzr, [x9, #0x60]
10084f8c8:     	mov	w21, #0xe8              ; =232
10084f8cc:     	b	0x10084fc58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x651c>
10084f8d0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f8d4:     	ldr	x2, [x8, #0x3e0]
10084f8d8:     	sub	x1, x29, #0xb0
10084f8dc:     	ldr	x0, [sp, #0x200]
10084f8e0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f8e4:     	ldur	x8, [x29, #-0xb0]
10084f8e8:     	cmp	x8, x27
10084f8ec:     	b.eq	0x10084f90c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x61d0>
10084f8f0:     	cbz	x8, 0x10084f90c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x61d0>
10084f8f4:     	sub	x8, x29, #0xb0
10084f8f8:     	sub	x1, x29, #0xb0
10084f8fc:     	orr	x2, x8, #0x8
10084f900:     	add	x3, x8, #0x10
10084f904:     	ldr	x0, [sp, #0x200]
10084f908:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f90c:     	ldur	x1, [x29, #-0xa8]
10084f910:     	ldr	x8, [sp, #0x200]
10084f914:     	ldr	x0, [x8, #0x140]
10084f918:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f91c:     	b	0x10084f9b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6274>
10084f920:     	ldr	x8, [x19]
10084f924:     	subs	x8, x8, #0x1
10084f928:     	str	x8, [x19]
10084f92c:     	b.ne	0x10084f940 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6204>
10084f930:     	ldr	x8, [x19, #0x8]
10084f934:     	ldr	x8, [x8, #0x30]
10084f938:     	mov	x0, x19
10084f93c:     	blr	x8
10084f940:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084f944:     	ldr	x2, [x8, #0x478]
10084f948:     	sub	x1, x29, #0xb0
10084f94c:     	ldr	x0, [sp, #0x200]
10084f950:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084f954:     	ldur	x8, [x29, #-0xb0]
10084f958:     	cmp	x8, x27
10084f95c:     	b.eq	0x10084f97c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6240>
10084f960:     	cbz	x8, 0x10084f97c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6240>
10084f964:     	sub	x8, x29, #0xb0
10084f968:     	sub	x1, x29, #0xb0
10084f96c:     	orr	x2, x8, #0x8
10084f970:     	add	x3, x8, #0x10
10084f974:     	ldr	x0, [sp, #0x200]
10084f978:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084f97c:     	ldur	x1, [x29, #-0xa8]
10084f980:     	ldr	x8, [sp, #0x200]
10084f984:     	ldr	x0, [x8, #0x140]
10084f988:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084f98c:     	mov	w21, #0xe3              ; =227
10084f990:     	b	0x10084fc60 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6524>
10084f994:     	ldr	x9, [sp, #0x200]
10084f998:     	ldr	q0, [x9, #0x60]
10084f99c:     	stur	q0, [x29, #-0xb0]
10084f9a0:     	ldr	x8, [x9, #0x70]
10084f9a4:     	stur	x8, [x29, #-0xa0]
10084f9a8:     	stp	xzr, xzr, [x9, #0x68]
10084f9ac:     	stur	xzr, [x9, #0x60]
10084f9b0:     	mov	w21, #0xc7              ; =199
10084f9b4:     	b	0x10084fe80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6744>
10084f9b8:     	ldr	x8, [x22, #0x8]
10084f9bc:     	ldr	x8, [x8, #0x30]
10084f9c0:     	mov	x0, x22
10084f9c4:     	blr	x8
10084f9c8:     	ldr	x8, [x20]
10084f9cc:     	subs	x8, x8, #0x1
10084f9d0:     	str	x8, [x20]
10084f9d4:     	b.ne	0x10084f5f4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5eb8>
10084f9d8:     	ldr	x8, [x20, #0x8]
10084f9dc:     	ldr	x8, [x8, #0x30]
10084f9e0:     	mov	x0, x20
10084f9e4:     	blr	x8
10084f9e8:     	cbnz	x19, 0x10084f5f8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5ebc>
10084f9ec:     	ldur	q0, [x29, #-0x90]
10084f9f0:     	stur	q0, [x29, #-0xd0]
10084f9f4:     	ldur	x8, [x29, #-0x80]
10084f9f8:     	stur	x8, [x29, #-0xc0]
10084f9fc:     	stp	xzr, xzr, [x29, #-0xa8]
10084fa00:     	stur	xzr, [x29, #-0xb0]
10084fa04:     	ldur	q0, [x29, #-0xd0]
10084fa08:     	stur	q0, [x29, #-0xb0]
10084fa0c:     	mov	w21, #0x106             ; =262
10084fa10:     	ldur	x8, [x29, #-0xc0]
10084fa14:     	stur	x8, [x29, #-0xa0]
10084fa18:     	str	x28, [sp, #0x168]
10084fa1c:     	ldr	x8, [sp, #0xf8]
10084fa20:     	str	x8, [sp, #0x1b0]
10084fa24:     	ldr	x8, [sp, #0x100]
10084fa28:     	str	x8, [sp, #0x1a0]
10084fa2c:     	b	0x10084fde8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x66ac>
10084fa30:     	ldr	x8, [x28, #0x8]
10084fa34:     	ldr	x8, [x8, #0x30]
10084fa38:     	mov	x0, x28
10084fa3c:     	blr	x8
10084fa40:     	mov	w21, #0xde              ; =222
10084fa44:     	b	0x10084f348 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5c0c>
10084fa48:     	ldr	x9, [sp, #0x200]
10084fa4c:     	ldr	q0, [x9, #0x60]
10084fa50:     	stur	q0, [x29, #-0xb0]
10084fa54:     	ldr	x8, [x9, #0x70]
10084fa58:     	stur	x8, [x29, #-0xa0]
10084fa5c:     	stp	xzr, xzr, [x9, #0x68]
10084fa60:     	stur	xzr, [x9, #0x60]
10084fa64:     	ldr	x8, [x19]
10084fa68:     	subs	x8, x8, #0x1
10084fa6c:     	str	x8, [x19]
10084fa70:     	b.ne	0x10084f418 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cdc>
10084fa74:     	ldr	x8, [x19, #0x8]
10084fa78:     	ldr	x8, [x8, #0x30]
10084fa7c:     	mov	x0, x19
10084fa80:     	blr	x8
10084fa84:     	b	0x10084f418 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5cdc>
10084fa88:     	ldr	x9, [sp, #0x200]
10084fa8c:     	ldr	q0, [x9, #0x60]
10084fa90:     	stur	q0, [x29, #-0xb0]
10084fa94:     	ldr	x8, [x9, #0x70]
10084fa98:     	stur	x8, [x29, #-0xa0]
10084fa9c:     	stp	xzr, xzr, [x9, #0x68]
10084faa0:     	stur	xzr, [x9, #0x60]
10084faa4:     	stur	x8, [x29, #-0xc0]
10084faa8:     	ldur	q0, [x29, #-0xb0]
10084faac:     	stur	q0, [x29, #-0xd0]
10084fab0:     	b	0x10084fb50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6414>
10084fab4:     	mov	x19, #0x0               ; =0
10084fab8:     	ldur	q0, [x29, #-0xb0]
10084fabc:     	stur	q0, [x29, #-0x90]
10084fac0:     	ldur	x8, [x29, #-0xa0]
10084fac4:     	stur	x8, [x29, #-0x80]
10084fac8:     	stp	xzr, xzr, [x29, #-0xa8]
10084facc:     	stur	xzr, [x29, #-0xb0]
10084fad0:     	ldr	x8, [x28]
10084fad4:     	subs	x8, x8, #0x1
10084fad8:     	str	x8, [x28]
10084fadc:     	b.ne	0x10084faf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x63b4>
10084fae0:     	ldr	x8, [x28, #0x8]
10084fae4:     	ldr	x8, [x8, #0x30]
10084fae8:     	mov	x0, x28
10084faec:     	blr	x8
10084faf0:     	ldur	q0, [x29, #-0x90]
10084faf4:     	stur	q0, [x29, #-0xd0]
10084faf8:     	ldur	x8, [x29, #-0x80]
10084fafc:     	stur	x8, [x29, #-0xc0]
10084fb00:     	stp	xzr, xzr, [x29, #-0xa8]
10084fb04:     	stur	xzr, [x29, #-0xb0]
10084fb08:     	cbz	x21, 0x10084fb2c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x63f0>
10084fb0c:     	ldr	x8, [x21]
10084fb10:     	subs	x8, x8, #0x1
10084fb14:     	str	x8, [x21]
10084fb18:     	b.ne	0x10084fb2c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x63f0>
10084fb1c:     	ldr	x8, [x21, #0x8]
10084fb20:     	ldr	x8, [x8, #0x30]
10084fb24:     	mov	x0, x21
10084fb28:     	blr	x8
10084fb2c:     	cbz	x19, 0x10084fb50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6414>
10084fb30:     	ldr	x8, [x19]
10084fb34:     	subs	x8, x8, #0x1
10084fb38:     	str	x8, [x19]
10084fb3c:     	b.ne	0x10084fb50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6414>
10084fb40:     	ldr	x8, [x19, #0x8]
10084fb44:     	ldr	x8, [x8, #0x30]
10084fb48:     	mov	x0, x19
10084fb4c:     	blr	x8
10084fb50:     	ldur	q0, [x29, #-0xd0]
10084fb54:     	stur	q0, [x29, #-0xb0]
10084fb58:     	ldur	x8, [x29, #-0xc0]
10084fb5c:     	stur	x8, [x29, #-0xa0]
10084fb60:     	b	0x10084fcc8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x658c>
10084fb64:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084fb68:     	ldr	x2, [x8, #0x310]
10084fb6c:     	sub	x1, x29, #0xb0
10084fb70:     	ldr	x0, [sp, #0x200]
10084fb74:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10084fb78:     	ldur	x8, [x29, #-0xb0]
10084fb7c:     	cmp	x8, x27
10084fb80:     	b.eq	0x10084fba0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6464>
10084fb84:     	cbz	x8, 0x10084fba0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6464>
10084fb88:     	sub	x8, x29, #0xb0
10084fb8c:     	sub	x1, x29, #0xb0
10084fb90:     	orr	x2, x8, #0x8
10084fb94:     	add	x3, x8, #0x10
10084fb98:     	ldr	x0, [sp, #0x200]
10084fb9c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084fba0:     	ldur	x1, [x29, #-0xa8]
10084fba4:     	ldr	x8, [sp, #0x200]
10084fba8:     	ldr	x0, [x8, #0x140]
10084fbac:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084fbb0:     	b	0x10084fcc0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6584>
10084fbb4:     	ldr	x9, [sp, #0x200]
10084fbb8:     	ldr	q0, [x9, #0x60]
10084fbbc:     	stur	q0, [x29, #-0xb0]
10084fbc0:     	ldr	x8, [x9, #0x70]
10084fbc4:     	stur	x8, [x29, #-0xa0]
10084fbc8:     	stp	xzr, xzr, [x9, #0x68]
10084fbcc:     	stur	xzr, [x9, #0x60]
10084fbd0:     	mov	w21, #0xe7              ; =231
10084fbd4:     	b	0x10084fc58 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x651c>
10084fbd8:     	ldr	x9, [sp, #0x200]
10084fbdc:     	ldr	q0, [x9, #0x60]
10084fbe0:     	stur	q0, [x29, #-0xb0]
10084fbe4:     	ldr	x8, [x9, #0x70]
10084fbe8:     	stur	x8, [x29, #-0xa0]
10084fbec:     	stp	xzr, xzr, [x9, #0x68]
10084fbf0:     	stur	xzr, [x9, #0x60]
10084fbf4:     	ldr	x8, [x20]
10084fbf8:     	subs	x8, x8, #0x1
10084fbfc:     	str	x8, [x20]
10084fc00:     	b.ne	0x10084ff34 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x67f8>
10084fc04:     	ldr	x8, [x20, #0x8]
10084fc08:     	ldr	x8, [x8, #0x30]
10084fc0c:     	mov	x0, x20
10084fc10:     	b	0x100850180 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a44>
10084fc14:     	ldr	x9, [sp, #0x200]
10084fc18:     	ldr	q0, [x9, #0x60]
10084fc1c:     	stur	q0, [x29, #-0xb0]
10084fc20:     	ldr	x8, [x9, #0x70]
10084fc24:     	stur	x8, [x29, #-0xa0]
10084fc28:     	stp	xzr, xzr, [x9, #0x68]
10084fc2c:     	stur	xzr, [x9, #0x60]
10084fc30:     	mov	w21, #0x101             ; =257
10084fc34:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10084fc38:     	ldr	x9, [sp, #0x200]
10084fc3c:     	ldr	q0, [x9, #0x60]
10084fc40:     	stur	q0, [x29, #-0xb0]
10084fc44:     	ldr	x8, [x9, #0x70]
10084fc48:     	stur	x8, [x29, #-0xa0]
10084fc4c:     	stp	xzr, xzr, [x9, #0x68]
10084fc50:     	stur	xzr, [x9, #0x60]
10084fc54:     	mov	w21, #0xe6              ; =230
10084fc58:     	ldr	x8, [sp, #0x188]
10084fc5c:     	str	x8, [sp, #0x190]
10084fc60:     	ldur	q0, [x29, #-0xb0]
10084fc64:     	str	q0, [sp, #0x270]
10084fc68:     	ldur	x8, [x29, #-0xa0]
10084fc6c:     	str	x8, [sp, #0x280]
10084fc70:     	stp	xzr, xzr, [x29, #-0xa8]
10084fc74:     	stur	xzr, [x29, #-0xb0]
10084fc78:     	ldp	x8, x0, [sp, #0x1c0]
10084fc7c:     	str	x8, [sp, #0x160]
10084fc80:     	b	0x10084fe28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x66ec>
10084fc84:     	ldr	x9, [sp, #0x200]
10084fc88:     	ldr	q0, [x9, #0x60]
10084fc8c:     	stur	q0, [x29, #-0xb0]
10084fc90:     	ldr	x8, [x9, #0x70]
10084fc94:     	stur	x8, [x29, #-0xa0]
10084fc98:     	stp	xzr, xzr, [x9, #0x68]
10084fc9c:     	stur	xzr, [x9, #0x60]
10084fca0:     	ldr	x8, [x20]
10084fca4:     	subs	x8, x8, #0x1
10084fca8:     	str	x8, [x20]
10084fcac:     	b.ne	0x10084fcc0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6584>
10084fcb0:     	ldr	x8, [x20, #0x8]
10084fcb4:     	ldr	x8, [x8, #0x30]
10084fcb8:     	mov	x0, x20
10084fcbc:     	blr	x8
10084fcc0:     	mov	x22, x19
10084fcc4:     	mov	x20, x21
10084fcc8:     	ldur	q0, [x29, #-0xb0]
10084fccc:     	stur	q0, [x29, #-0xf0]
10084fcd0:     	ldur	x8, [x29, #-0xa0]
10084fcd4:     	stur	x8, [x29, #-0xe0]
10084fcd8:     	stp	xzr, xzr, [x29, #-0xa8]
10084fcdc:     	stur	xzr, [x29, #-0xb0]
10084fce0:     	ldr	x9, [sp, #0x1d0]
10084fce4:     	ldr	x8, [x9]
10084fce8:     	subs	x8, x8, #0x1
10084fcec:     	str	x8, [x9]
10084fcf0:     	b.eq	0x10084fd14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x65d8>
10084fcf4:     	ldr	x9, [sp, #0x100]
10084fcf8:     	ldr	x8, [x9]
10084fcfc:     	subs	x8, x8, #0x1
10084fd00:     	str	x8, [x9]
10084fd04:     	b.eq	0x10084fd38 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x65fc>
10084fd08:     	ldr	x8, [sp, #0x198]
10084fd0c:     	cbnz	x8, 0x10084fd50 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6614>
10084fd10:     	b	0x10084fd74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6638>
10084fd14:     	ldr	x0, [sp, #0x1d0]
10084fd18:     	ldr	x8, [x0, #0x8]
10084fd1c:     	ldr	x8, [x8, #0x30]
10084fd20:     	blr	x8
10084fd24:     	ldr	x9, [sp, #0x100]
10084fd28:     	ldr	x8, [x9]
10084fd2c:     	subs	x8, x8, #0x1
10084fd30:     	str	x8, [x9]
10084fd34:     	b.ne	0x10084fd08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x65cc>
10084fd38:     	ldr	x0, [sp, #0x100]
10084fd3c:     	ldr	x8, [x0, #0x8]
10084fd40:     	ldr	x8, [x8, #0x30]
10084fd44:     	blr	x8
10084fd48:     	ldr	x8, [sp, #0x198]
10084fd4c:     	cbz	x8, 0x10084fd74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6638>
10084fd50:     	ldr	x9, [sp, #0x198]
10084fd54:     	ldr	x8, [x9]
10084fd58:     	subs	x8, x8, #0x1
10084fd5c:     	str	x8, [x9]
10084fd60:     	b.ne	0x10084fd74 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6638>
10084fd64:     	ldr	x0, [sp, #0x198]
10084fd68:     	ldr	x8, [x0, #0x8]
10084fd6c:     	ldr	x8, [x8, #0x30]
10084fd70:     	blr	x8
10084fd74:     	ldur	q0, [x29, #-0xf0]
10084fd78:     	str	q0, [sp, #0x290]
10084fd7c:     	ldur	x8, [x29, #-0xe0]
10084fd80:     	str	x8, [sp, #0x2a0]
10084fd84:     	stp	xzr, xzr, [x29, #-0xa8]
10084fd88:     	stur	xzr, [x29, #-0xb0]
10084fd8c:     	cbz	x20, 0x10084fdb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6674>
10084fd90:     	ldr	x8, [x20]
10084fd94:     	subs	x8, x8, #0x1
10084fd98:     	str	x8, [x20]
10084fd9c:     	b.ne	0x10084fdb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6674>
10084fda0:     	ldr	x8, [x20, #0x8]
10084fda4:     	ldr	x8, [x8, #0x30]
10084fda8:     	mov	x0, x20
10084fdac:     	blr	x8
10084fdb0:     	cbz	x22, 0x10084fdd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6698>
10084fdb4:     	ldr	x8, [x22]
10084fdb8:     	subs	x8, x8, #0x1
10084fdbc:     	str	x8, [x22]
10084fdc0:     	b.ne	0x10084fdd4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6698>
10084fdc4:     	ldr	x8, [x22, #0x8]
10084fdc8:     	ldr	x8, [x8, #0x30]
10084fdcc:     	mov	x0, x22
10084fdd0:     	blr	x8
10084fdd4:     	ldr	q0, [sp, #0x290]
10084fdd8:     	stur	q0, [x29, #-0xb0]
10084fddc:     	ldr	x8, [sp, #0x2a0]
10084fde0:     	stur	x8, [x29, #-0xa0]
10084fde4:     	mov	w21, #0xeb              ; =235
10084fde8:     	ldr	x8, [sp, #0x1c8]
10084fdec:     	str	x8, [sp, #0x1d0]
10084fdf0:     	ldur	q0, [x29, #-0xb0]
10084fdf4:     	str	q0, [sp, #0x270]
10084fdf8:     	ldur	x8, [x29, #-0xa0]
10084fdfc:     	str	x8, [sp, #0x280]
10084fe00:     	stp	xzr, xzr, [x29, #-0xa8]
10084fe04:     	stur	xzr, [x29, #-0xb0]
10084fe08:     	ldp	x0, x8, [sp, #0x1c8]
10084fe0c:     	str	x8, [sp, #0x1c8]
10084fe10:     	ldr	x8, [sp, #0x1c0]
10084fe14:     	str	x8, [sp, #0x160]
10084fe18:     	ldr	x9, [sp, #0x188]
10084fe1c:     	ldr	x8, [sp, #0x108]
10084fe20:     	stp	x9, x8, [sp, #0x190]
10084fe24:     	cbz	x0, 0x10084fe4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6710>
10084fe28:     	ldr	x8, [x0]
10084fe2c:     	subs	x8, x8, #0x1
10084fe30:     	str	x8, [x0]
10084fe34:     	b.ne	0x10084fe44 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6708>
10084fe38:     	ldr	x8, [x0, #0x8]
10084fe3c:     	ldr	x8, [x8, #0x30]
10084fe40:     	blr	x8
10084fe44:     	ldr	x8, [sp, #0x1c8]
10084fe48:     	str	x8, [sp, #0x1d0]
10084fe4c:     	ldr	x9, [sp, #0x120]
10084fe50:     	ldr	x8, [x9]
10084fe54:     	subs	x8, x8, #0x1
10084fe58:     	str	x8, [x9]
10084fe5c:     	b.ne	0x10084fe70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6734>
10084fe60:     	ldr	x0, [sp, #0x120]
10084fe64:     	ldr	x8, [x0, #0x8]
10084fe68:     	ldr	x8, [x8, #0x30]
10084fe6c:     	blr	x8
10084fe70:     	ldr	q0, [sp, #0x270]
10084fe74:     	stur	q0, [x29, #-0xb0]
10084fe78:     	ldr	x8, [sp, #0x280]
10084fe7c:     	stur	x8, [x29, #-0xa0]
10084fe80:     	ldr	x8, [sp, #0x110]
10084fe84:     	str	x8, [sp, #0x1c8]
10084fe88:     	ldr	x8, [sp, #0x118]
10084fe8c:     	str	x8, [sp, #0x1c0]
10084fe90:     	b	0x10084e99c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5260>
10084fe94:     	ldr	x9, [sp, #0x200]
10084fe98:     	ldr	q0, [x9, #0x60]
10084fe9c:     	stur	q0, [x29, #-0xb0]
10084fea0:     	ldr	x8, [x9, #0x70]
10084fea4:     	stur	x8, [x29, #-0xa0]
10084fea8:     	stp	xzr, xzr, [x9, #0x68]
10084feac:     	stur	xzr, [x9, #0x60]
10084feb0:     	str	x21, [sp, #0x198]
10084feb4:     	b	0x10084fcc8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x658c>
10084feb8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084febc:     	ldr	x2, [x8, #0x478]
10084fec0:     	sub	x1, x29, #0xb0
10084fec4:     	ldr	x0, [sp, #0x200]
10084fec8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084fecc:     	ldur	x8, [x29, #-0xb0]
10084fed0:     	cmp	x8, x27
10084fed4:     	b.eq	0x10084fef4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x67b8>
10084fed8:     	cbz	x8, 0x10084fef4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x67b8>
10084fedc:     	sub	x8, x29, #0xb0
10084fee0:     	sub	x1, x29, #0xb0
10084fee4:     	orr	x2, x8, #0x8
10084fee8:     	add	x3, x8, #0x10
10084feec:     	ldr	x0, [sp, #0x200]
10084fef0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084fef4:     	ldur	x1, [x29, #-0xa8]
10084fef8:     	ldr	x8, [sp, #0x200]
10084fefc:     	ldr	x0, [x8, #0x140]
10084ff00:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084ff04:     	ldr	x8, [x20]
10084ff08:     	subs	x8, x8, #0x1
10084ff0c:     	str	x8, [x20]
10084ff10:     	b.ne	0x10084ff24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x67e8>
10084ff14:     	ldr	x8, [x20, #0x8]
10084ff18:     	ldr	x8, [x8, #0x30]
10084ff1c:     	mov	x0, x20
10084ff20:     	blr	x8
10084ff24:     	ldr	x8, [x21]
10084ff28:     	subs	x8, x8, #0x1
10084ff2c:     	str	x8, [x21]
10084ff30:     	b.eq	0x100850174 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6a38>
10084ff34:     	mov	w21, #0x102             ; =258
10084ff38:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10084ff3c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ff40:     	ldr	x2, [x8, #0x3e0]
10084ff44:     	sub	x1, x29, #0xb0
10084ff48:     	ldr	x0, [sp, #0x200]
10084ff4c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084ff50:     	ldur	x8, [x29, #-0xb0]
10084ff54:     	cmp	x8, x27
10084ff58:     	b.eq	0x10084ff78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x683c>
10084ff5c:     	cbz	x8, 0x10084ff78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x683c>
10084ff60:     	sub	x8, x29, #0xb0
10084ff64:     	sub	x1, x29, #0xb0
10084ff68:     	orr	x2, x8, #0x8
10084ff6c:     	add	x3, x8, #0x10
10084ff70:     	ldr	x0, [sp, #0x200]
10084ff74:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084ff78:     	ldur	x1, [x29, #-0xa8]
10084ff7c:     	ldr	x8, [sp, #0x200]
10084ff80:     	ldr	x0, [x8, #0x140]
10084ff84:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084ff88:     	mov	w21, #0xf2              ; =242
10084ff8c:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10084ff90:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ff94:     	ldr	x2, [x8, #0x478]
10084ff98:     	sub	x1, x29, #0xb0
10084ff9c:     	ldr	x0, [sp, #0x200]
10084ffa0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084ffa4:     	ldur	x8, [x29, #-0xb0]
10084ffa8:     	cmp	x8, x27
10084ffac:     	b.eq	0x10084ffcc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6890>
10084ffb0:     	cbz	x8, 0x10084ffcc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6890>
10084ffb4:     	sub	x8, x29, #0xb0
10084ffb8:     	sub	x1, x29, #0xb0
10084ffbc:     	orr	x2, x8, #0x8
10084ffc0:     	add	x3, x8, #0x10
10084ffc4:     	ldr	x0, [sp, #0x200]
10084ffc8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10084ffcc:     	ldur	x1, [x29, #-0xa8]
10084ffd0:     	ldr	x8, [sp, #0x200]
10084ffd4:     	ldr	x0, [x8, #0x140]
10084ffd8:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10084ffdc:     	mov	w21, #0xf5              ; =245
10084ffe0:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10084ffe4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10084ffe8:     	ldr	x2, [x8, #0x310]
10084ffec:     	sub	x1, x29, #0xb0
10084fff0:     	ldr	x0, [sp, #0x200]
10084fff4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10084fff8:     	ldur	x8, [x29, #-0xb0]
10084fffc:     	cmp	x8, x27
100850000:     	b.eq	0x100850020 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x68e4>
100850004:     	cbz	x8, 0x100850020 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x68e4>
100850008:     	sub	x8, x29, #0xb0
10085000c:     	sub	x1, x29, #0xb0
100850010:     	orr	x2, x8, #0x8
100850014:     	add	x3, x8, #0x10
100850018:     	ldr	x0, [sp, #0x200]
10085001c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850020:     	ldur	x1, [x29, #-0xa8]
100850024:     	ldr	x8, [sp, #0x200]
100850028:     	ldr	x0, [x8, #0x140]
10085002c:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850030:     	b	0x10084f6b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5f78>
100850034:     	ldr	x9, [sp, #0x200]
100850038:     	ldr	q0, [x9, #0x60]
10085003c:     	stur	q0, [x29, #-0xb0]
100850040:     	ldr	x8, [x9, #0x70]
100850044:     	stur	x8, [x29, #-0xa0]
100850048:     	stp	xzr, xzr, [x9, #0x68]
10085004c:     	stur	xzr, [x9, #0x60]
100850050:     	mov	w21, #0xf2              ; =242
100850054:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
100850058:     	ldr	x9, [sp, #0x200]
10085005c:     	ldr	q0, [x9, #0x60]
100850060:     	stur	q0, [x29, #-0xb0]
100850064:     	ldr	x8, [x9, #0x70]
100850068:     	stur	x8, [x29, #-0xa0]
10085006c:     	stp	xzr, xzr, [x9, #0x68]
100850070:     	stur	xzr, [x9, #0x60]
100850074:     	stur	x8, [x29, #-0xc0]
100850078:     	ldur	q0, [x29, #-0xb0]
10085007c:     	stur	q0, [x29, #-0xd0]
100850080:     	b	0x10084fa04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62c8>
100850084:     	ldr	x9, [sp, #0x200]
100850088:     	ldr	q0, [x9, #0x60]
10085008c:     	stur	q0, [x29, #-0xb0]
100850090:     	ldr	x8, [x9, #0x70]
100850094:     	stur	x8, [x29, #-0xa0]
100850098:     	stp	xzr, xzr, [x9, #0x68]
10085009c:     	stur	xzr, [x9, #0x60]
1008500a0:     	mov	w21, #0xf9              ; =249
1008500a4:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
1008500a8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008500ac:     	ldr	x2, [x8, #0x3e0]
1008500b0:     	sub	x1, x29, #0xb0
1008500b4:     	ldr	x0, [sp, #0x200]
1008500b8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008500bc:     	ldur	x8, [x29, #-0xb0]
1008500c0:     	cmp	x8, x27
1008500c4:     	b.eq	0x1008500e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69a8>
1008500c8:     	cbz	x8, 0x1008500e4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69a8>
1008500cc:     	sub	x8, x29, #0xb0
1008500d0:     	sub	x1, x29, #0xb0
1008500d4:     	orr	x2, x8, #0x8
1008500d8:     	add	x3, x8, #0x10
1008500dc:     	ldr	x0, [sp, #0x200]
1008500e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008500e4:     	ldur	x1, [x29, #-0xa8]
1008500e8:     	ldr	x8, [sp, #0x200]
1008500ec:     	ldr	x0, [x8, #0x140]
1008500f0:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008500f4:     	mov	w21, #0xfa              ; =250
1008500f8:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
1008500fc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850100:     	ldr	x2, [x8, #0x478]
100850104:     	sub	x1, x29, #0xb0
100850108:     	ldr	x0, [sp, #0x200]
10085010c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850110:     	ldur	x8, [x29, #-0xb0]
100850114:     	cmp	x8, x27
100850118:     	b.eq	0x100850138 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69fc>
10085011c:     	cbz	x8, 0x100850138 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x69fc>
100850120:     	sub	x8, x29, #0xb0
100850124:     	sub	x1, x29, #0xb0
100850128:     	orr	x2, x8, #0x8
10085012c:     	add	x3, x8, #0x10
100850130:     	ldr	x0, [sp, #0x200]
100850134:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850138:     	ldur	x1, [x29, #-0xa8]
10085013c:     	ldr	x8, [sp, #0x200]
100850140:     	ldr	x0, [x8, #0x140]
100850144:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850148:     	mov	w21, #0xfd              ; =253
10085014c:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
100850150:     	ldr	x9, [sp, #0x200]
100850154:     	ldr	q0, [x9, #0x60]
100850158:     	stur	q0, [x29, #-0xb0]
10085015c:     	ldr	x8, [x9, #0x70]
100850160:     	stur	x8, [x29, #-0xa0]
100850164:     	stp	xzr, xzr, [x9, #0x68]
100850168:     	stur	xzr, [x9, #0x60]
10085016c:     	mov	w21, #0xfa              ; =250
100850170:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
100850174:     	ldr	x8, [x21, #0x8]
100850178:     	ldr	x8, [x8, #0x30]
10085017c:     	mov	x0, x21
100850180:     	blr	x8
100850184:     	mov	w21, #0x102             ; =258
100850188:     	b	0x10084fa24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e8>
10085018c:     	ldr	x9, [sp, #0x200]
100850190:     	ldr	q0, [x9, #0x60]
100850194:     	stur	q0, [x29, #-0xb0]
100850198:     	ldr	x8, [x9, #0x70]
10085019c:     	stur	x8, [x29, #-0xa0]
1008501a0:     	stp	xzr, xzr, [x9, #0x68]
1008501a4:     	stur	xzr, [x9, #0x60]
1008501a8:     	ldr	x8, [x19]
1008501ac:     	subs	x8, x8, #0x1
1008501b0:     	str	x8, [x19]
1008501b4:     	b.ne	0x10084f880 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6144>
1008501b8:     	ldr	x8, [x19, #0x8]
1008501bc:     	ldr	x8, [x8, #0x30]
1008501c0:     	mov	x0, x19
1008501c4:     	blr	x8
1008501c8:     	b	0x10084f880 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6144>
1008501cc:     	ldr	x9, [sp, #0x200]
1008501d0:     	ldr	q0, [x9, #0x60]
1008501d4:     	stur	q0, [x29, #-0xb0]
1008501d8:     	ldr	x8, [x9, #0x70]
1008501dc:     	stur	x8, [x29, #-0xa0]
1008501e0:     	stur	xzr, [x9, #0x70]
1008501e4:     	mov	w21, #0x114             ; =276
1008501e8:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
1008501ec:     	ldr	x9, [sp, #0x200]
1008501f0:     	ldr	q0, [x9, #0x60]
1008501f4:     	stur	q0, [x29, #-0xb0]
1008501f8:     	ldr	x8, [x9, #0x70]
1008501fc:     	stur	x8, [x29, #-0xa0]
100850200:     	stur	xzr, [x9, #0x70]
100850204:     	mov	w21, #0x11f             ; =287
100850208:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
10085020c:     	ldr	x9, [sp, #0x200]
100850210:     	ldr	q0, [x9, #0x60]
100850214:     	stur	q0, [x29, #-0xb0]
100850218:     	ldr	x8, [x9, #0x70]
10085021c:     	stur	x8, [x29, #-0xa0]
100850220:     	stp	xzr, xzr, [x9, #0x68]
100850224:     	mov	w21, #0xe1              ; =225
100850228:     	stur	xzr, [x9, #0x60]
10085022c:     	ldp	x8, x9, [sp, #0x190]
100850230:     	str	x9, [sp, #0x108]
100850234:     	str	x8, [sp, #0x188]
100850238:     	ldr	x8, [sp, #0x160]
10085023c:     	stp	x8, x19, [sp, #0x1c0]
100850240:     	b	0x10084fdf0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x66b4>
100850244:     	ldr	x8, [sp, #0x200]
100850248:     	ldur	x8, [x8, #0x60]
10085024c:     	stur	x8, [x29, #-0xb0]
100850250:     	b	0x10084f5b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x5e74>
100850254:     	ldr	x9, [sp, #0x200]
100850258:     	ldr	q0, [x9, #0x60]
10085025c:     	stur	q0, [x29, #-0xb0]
100850260:     	ldr	x8, [x9, #0x70]
100850264:     	stur	x8, [x29, #-0xa0]
100850268:     	stur	xzr, [x9, #0x70]
10085026c:     	mov	w21, #0xe1              ; =225
100850270:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
100850274:     	ldr	x9, [sp, #0x200]
100850278:     	ldr	q0, [x9, #0x60]
10085027c:     	stur	q0, [x29, #-0xb0]
100850280:     	ldr	x8, [x9, #0x70]
100850284:     	stur	x8, [x29, #-0xa0]
100850288:     	stur	xzr, [x9, #0x70]
10085028c:     	mov	w21, #0x10b             ; =267
100850290:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
100850294:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850298:     	ldr	x2, [x8, #0x3e0]
10085029c:     	sub	x1, x29, #0xb0
1008502a0:     	ldr	x0, [sp, #0x200]
1008502a4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008502a8:     	ldur	x8, [x29, #-0xb0]
1008502ac:     	cmp	x8, x27
1008502b0:     	b.eq	0x1008502d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b94>
1008502b4:     	cbz	x8, 0x1008502d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6b94>
1008502b8:     	sub	x8, x29, #0xb0
1008502bc:     	sub	x1, x29, #0xb0
1008502c0:     	orr	x2, x8, #0x8
1008502c4:     	add	x3, x8, #0x10
1008502c8:     	ldr	x0, [sp, #0x200]
1008502cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008502d0:     	ldur	x1, [x29, #-0xa8]
1008502d4:     	ldr	x8, [sp, #0x200]
1008502d8:     	ldr	x0, [x8, #0x140]
1008502dc:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008502e0:     	mov	w21, #0x10c             ; =268
1008502e4:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
1008502e8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008502ec:     	ldr	x2, [x8, #0x478]
1008502f0:     	sub	x1, x29, #0xb0
1008502f4:     	ldr	x0, [sp, #0x200]
1008502f8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008502fc:     	ldur	x8, [x29, #-0xb0]
100850300:     	cmp	x8, x27
100850304:     	b.eq	0x100850324 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6be8>
100850308:     	cbz	x8, 0x100850324 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6be8>
10085030c:     	sub	x8, x29, #0xb0
100850310:     	sub	x1, x29, #0xb0
100850314:     	orr	x2, x8, #0x8
100850318:     	add	x3, x8, #0x10
10085031c:     	ldr	x0, [sp, #0x200]
100850320:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850324:     	ldur	x1, [x29, #-0xa8]
100850328:     	ldr	x8, [sp, #0x200]
10085032c:     	ldr	x0, [x8, #0x140]
100850330:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850334:     	mov	w21, #0x10f             ; =271
100850338:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
10085033c:     	ldr	x9, [sp, #0x200]
100850340:     	ldr	q0, [x9, #0x60]
100850344:     	stur	q0, [x29, #-0xb0]
100850348:     	ldr	x8, [x9, #0x70]
10085034c:     	stur	x8, [x29, #-0xa0]
100850350:     	stur	xzr, [x9, #0x70]
100850354:     	mov	w21, #0x111             ; =273
100850358:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
10085035c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850360:     	ldr	x2, [x8, #0x310]
100850364:     	sub	x1, x29, #0xb0
100850368:     	ldr	x0, [sp, #0x200]
10085036c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850370:     	ldur	x8, [x29, #-0xb0]
100850374:     	cmp	x8, x27
100850378:     	b.eq	0x100850398 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c5c>
10085037c:     	cbz	x8, 0x100850398 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6c5c>
100850380:     	sub	x8, x29, #0xb0
100850384:     	sub	x1, x29, #0xb0
100850388:     	orr	x2, x8, #0x8
10085038c:     	add	x3, x8, #0x10
100850390:     	ldr	x0, [sp, #0x200]
100850394:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850398:     	ldur	x1, [x29, #-0xa8]
10085039c:     	ldr	x8, [sp, #0x200]
1008503a0:     	ldr	x0, [x8, #0x140]
1008503a4:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008503a8:     	mov	w21, #0x114             ; =276
1008503ac:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
1008503b0:     	ldr	x9, [sp, #0x200]
1008503b4:     	ldr	q0, [x9, #0x60]
1008503b8:     	stur	q0, [x29, #-0xb0]
1008503bc:     	ldr	x8, [x9, #0x70]
1008503c0:     	stur	x8, [x29, #-0xa0]
1008503c4:     	stur	xzr, [x9, #0x70]
1008503c8:     	mov	w21, #0x10c             ; =268
1008503cc:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
1008503d0:     	ldr	x8, [x21]
1008503d4:     	subs	x8, x8, #0x1
1008503d8:     	str	x8, [x21]
1008503dc:     	b.ne	0x1008503f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6cb4>
1008503e0:     	ldr	x8, [x21, #0x8]
1008503e4:     	ldr	x8, [x8, #0x30]
1008503e8:     	mov	x0, x21
1008503ec:     	blr	x8
1008503f0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008503f4:     	ldr	x2, [x8, #0x478]
1008503f8:     	sub	x1, x29, #0xb0
1008503fc:     	ldr	x0, [sp, #0x200]
100850400:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850404:     	ldur	x8, [x29, #-0xb0]
100850408:     	cmp	x8, x27
10085040c:     	b.eq	0x10085042c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6cf0>
100850410:     	cbz	x8, 0x10085042c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6cf0>
100850414:     	sub	x8, x29, #0xb0
100850418:     	sub	x1, x29, #0xb0
10085041c:     	orr	x2, x8, #0x8
100850420:     	add	x3, x8, #0x10
100850424:     	ldr	x0, [sp, #0x200]
100850428:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10085042c:     	ldur	x1, [x29, #-0xa8]
100850430:     	ldr	x8, [sp, #0x200]
100850434:     	ldr	x0, [x8, #0x140]
100850438:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
10085043c:     	mov	w21, #0x116             ; =278
100850440:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
100850444:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850448:     	ldr	x2, [x8, #0x310]
10085044c:     	sub	x1, x29, #0xb0
100850450:     	ldr	x0, [sp, #0x200]
100850454:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850458:     	ldur	x8, [x29, #-0xb0]
10085045c:     	cmp	x8, x27
100850460:     	b.eq	0x100850480 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d44>
100850464:     	cbz	x8, 0x100850480 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d44>
100850468:     	sub	x8, x29, #0xb0
10085046c:     	sub	x1, x29, #0xb0
100850470:     	orr	x2, x8, #0x8
100850474:     	add	x3, x8, #0x10
100850478:     	ldr	x0, [sp, #0x200]
10085047c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850480:     	ldur	x1, [x29, #-0xa8]
100850484:     	ldr	x8, [sp, #0x200]
100850488:     	ldr	x0, [x8, #0x140]
10085048c:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850490:     	mov	w21, #0x11f             ; =287
100850494:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
100850498:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10085049c:     	ldr	x2, [x8, #0x3e0]
1008504a0:     	sub	x1, x29, #0xb0
1008504a4:     	ldr	x0, [sp, #0x200]
1008504a8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008504ac:     	ldur	x8, [x29, #-0xb0]
1008504b0:     	cmp	x8, x27
1008504b4:     	b.eq	0x1008504d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d98>
1008504b8:     	cbz	x8, 0x1008504d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6d98>
1008504bc:     	sub	x8, x29, #0xb0
1008504c0:     	sub	x1, x29, #0xb0
1008504c4:     	orr	x2, x8, #0x8
1008504c8:     	add	x3, x8, #0x10
1008504cc:     	ldr	x0, [sp, #0x200]
1008504d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008504d4:     	ldur	x1, [x29, #-0xa8]
1008504d8:     	ldr	x8, [sp, #0x200]
1008504dc:     	ldr	x0, [x8, #0x140]
1008504e0:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008504e4:     	mov	w21, #0x118             ; =280
1008504e8:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
1008504ec:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008504f0:     	ldr	x2, [x8, #0x478]
1008504f4:     	sub	x1, x29, #0xb0
1008504f8:     	ldr	x0, [sp, #0x200]
1008504fc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850500:     	ldur	x8, [x29, #-0xb0]
100850504:     	cmp	x8, x27
100850508:     	b.eq	0x100850528 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6dec>
10085050c:     	cbz	x8, 0x100850528 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6dec>
100850510:     	sub	x8, x29, #0xb0
100850514:     	sub	x1, x29, #0xb0
100850518:     	orr	x2, x8, #0x8
10085051c:     	add	x3, x8, #0x10
100850520:     	ldr	x0, [sp, #0x200]
100850524:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850528:     	ldur	x1, [x29, #-0xa8]
10085052c:     	ldr	x8, [sp, #0x200]
100850530:     	ldr	x0, [x8, #0x140]
100850534:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850538:     	mov	w21, #0x11b             ; =283
10085053c:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
100850540:     	ldr	x9, [sp, #0x200]
100850544:     	ldr	q0, [x9, #0x60]
100850548:     	stur	q0, [x29, #-0xb0]
10085054c:     	ldr	x8, [x9, #0x70]
100850550:     	stur	x8, [x29, #-0xa0]
100850554:     	stur	xzr, [x9, #0x70]
100850558:     	mov	w21, #0x118             ; =280
10085055c:     	b	0x100850628 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eec>
100850560:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850564:     	ldr	x2, [x8, #0x3e0]
100850568:     	sub	x1, x29, #0xb0
10085056c:     	ldr	x0, [sp, #0x200]
100850570:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100850574:     	ldur	x8, [x29, #-0xb0]
100850578:     	cmp	x8, x27
10085057c:     	b.eq	0x10085059c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e60>
100850580:     	cbz	x8, 0x10085059c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6e60>
100850584:     	sub	x8, x29, #0xb0
100850588:     	sub	x1, x29, #0xb0
10085058c:     	orr	x2, x8, #0x8
100850590:     	add	x3, x8, #0x10
100850594:     	ldr	x0, [sp, #0x200]
100850598:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10085059c:     	ldur	x1, [x29, #-0xa8]
1008505a0:     	ldr	x8, [sp, #0x200]
1008505a4:     	ldr	x0, [x8, #0x140]
1008505a8:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
1008505ac:     	mov	w21, #0x123             ; =291
1008505b0:     	b	0x100850604 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6ec8>
1008505b4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
1008505b8:     	ldr	x2, [x8, #0x478]
1008505bc:     	sub	x1, x29, #0xb0
1008505c0:     	ldr	x0, [sp, #0x200]
1008505c4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008505c8:     	ldur	x8, [x29, #-0xb0]
1008505cc:     	cmp	x8, x27
1008505d0:     	b.eq	0x1008505f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eb4>
1008505d4:     	cbz	x8, 0x1008505f0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x6eb4>
1008505d8:     	sub	x8, x29, #0xb0
1008505dc:     	sub	x1, x29, #0xb0
1008505e0:     	orr	x2, x8, #0x8
1008505e4:     	add	x3, x8, #0x10
1008505e8:     	ldr	x0, [sp, #0x200]
1008505ec:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008505f0:     	ldur	x1, [x29, #-0xa8]
1008505f4:     	ldr	x8, [sp, #0x200]
1008505f8:     	ldr	x0, [x8, #0x140]
1008505fc:     	bl	0x100841e74 <_CHAIN_EXCEPTION>
100850600:     	mov	w21, #0x126             ; =294
100850604:     	stp	x28, x20, [sp, #0x168]
100850608:     	b	0x10084fa1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e0>
10085060c:     	ldr	x9, [sp, #0x200]
100850610:     	ldr	q0, [x9, #0x60]
100850614:     	stur	q0, [x29, #-0xb0]
100850618:     	ldr	x8, [x9, #0x70]
10085061c:     	stur	x8, [x29, #-0xa0]
100850620:     	stur	xzr, [x9, #0x70]
100850624:     	mov	w21, #0x123             ; =291
100850628:     	stp	x28, x20, [sp, #0x168]
10085062c:     	stp	xzr, xzr, [x9, #0x60]
100850630:     	b	0x10084fa1c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis+0x62e0>

00000001008506c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue>:
1008506c4:     	sub	sp, sp, #0x110
1008506c8:     	stp	x28, x27, [sp, #0xb0]
1008506cc:     	stp	x26, x25, [sp, #0xc0]
1008506d0:     	stp	x24, x23, [sp, #0xd0]
1008506d4:     	stp	x22, x21, [sp, #0xe0]
1008506d8:     	stp	x20, x19, [sp, #0xf0]
1008506dc:     	stp	x29, x30, [sp, #0x100]
1008506e0:     	add	x29, sp, #0x100
1008506e4:     	mov	x28, x1
1008506e8:     	mov	x25, x0
1008506ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008506f0:     	ldr	x8, [x8, #0x10]
1008506f4:     	ldr	x8, [x8]
1008506f8:     	stur	x8, [x29, #-0x60]
1008506fc:     	ldp	x23, x22, [x2]
100850700:     	ldp	x21, x26, [x2, #0x10]
100850704:     	ldr	x19, [x2, #0x20]
100850708:     	stp	xzr, xzr, [sp, #0x60]
10085070c:     	str	xzr, [sp, #0x70]
100850710:     	mov	w1, #0x4                ; =4
100850714:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100850718:     	mov	x24, x0
10085071c:     	ldr	x8, [x23]
100850720:     	add	x8, x8, #0x1
100850724:     	str	x8, [x23]
100850728:     	str	x23, [x0, #0x18]
10085072c:     	ldr	x8, [x22]
100850730:     	add	x8, x8, #0x1
100850734:     	str	x8, [x22]
100850738:     	str	x22, [x0, #0x20]
10085073c:     	ldr	x8, [x21]
100850740:     	add	x8, x8, #0x1
100850744:     	str	x8, [x21]
100850748:     	str	x21, [x0, #0x28]
10085074c:     	ldr	x8, [x19]
100850750:     	add	x8, x8, #0x1
100850754:     	str	x8, [x19]
100850758:     	str	x19, [x0, #0x30]
10085075c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850760:     	ldr	x27, [x8, #0x220]
100850764:     	cbz	x27, 0x1008507a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe0>
100850768:     	ldr	x8, [x27]
10085076c:     	cmp	x8, #0x2
100850770:     	b.lt	0x100850780 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xbc>
100850774:     	sub	x8, x8, #0x1
100850778:     	str	x8, [x27]
10085077c:     	b	0x1008507a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe0>
100850780:     	ldr	x9, [x27, #0x10]
100850784:     	cbz	x9, 0x1008507cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x108>
100850788:     	subs	x8, x8, #0x1
10085078c:     	str	x8, [x27]
100850790:     	b.ne	0x1008507a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe0>
100850794:     	ldr	x8, [x27, #0x8]
100850798:     	ldr	x8, [x8, #0x30]
10085079c:     	mov	x0, x27
1008507a0:     	blr	x8
1008507a4:     	adrp	x20, 0x102606000 <__MergedGlobals.82+0x288>
1008507a8:     	add	x20, x20, #0x1d0
1008507ac:     	ldr	x1, [x20]
1008507b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008507b4:     	ldr	x2, [x8, #0xb20]
1008507b8:     	mov	x0, x25
1008507bc:     	mov	w3, #0x48               ; =72
1008507c0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008507c4:     	mov	x27, x0
1008507c8:     	str	x0, [x20, #0x50]
1008507cc:     	ldr	x9, [x25, #0x38]
1008507d0:     	add	x10, x27, #0x58
1008507d4:     	ldr	x8, [x9, #0x8]
1008507d8:     	str	x8, [x27, #0x88]
1008507dc:     	str	x10, [x9, #0x8]
1008507e0:     	cbz	x8, 0x10085082c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x168>
1008507e4:     	ldrb	w9, [x8, #0x45]
1008507e8:     	cmp	w9, #0x1
1008507ec:     	b.eq	0x10085080c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x148>
1008507f0:     	ldr	x9, [x8, #0x38]
1008507f4:     	ldr	x10, [x8, #0x20]
1008507f8:     	ldrsw	x11, [x10, #0xa8]
1008507fc:     	add	x10, x10, x11, lsl #1
100850800:     	add	x10, x10, #0xb8
100850804:     	cmp	x9, x10
100850808:     	b.lo	0x10085082c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x168>
10085080c:     	ldr	x9, [x27, #0x80]
100850810:     	cbz	x9, 0x10085082c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x168>
100850814:     	ldr	x8, [x8, #0x28]
100850818:     	str	x8, [x9, #0x10]
10085081c:     	cbz	x8, 0x10085082c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x168>
100850820:     	ldr	x9, [x8]
100850824:     	add	x9, x9, #0x1
100850828:     	str	x9, [x8]
10085082c:     	str	wzr, [x27, #0x40]
100850830:     	ldr	x8, [x27]
100850834:     	add	x8, x8, #0x1
100850838:     	str	x8, [x27]
10085083c:     	ldr	x8, [x28, #0xe8]
100850840:     	ldr	x0, [x8, #0x10]
100850844:     	cbz	x0, 0x100850880 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x1bc>
100850848:     	mov	x1, x24
10085084c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100850850:     	cmp	w0, #0x1
100850854:     	b.eq	0x10085100c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x948>
100850858:     	cmn	w0, #0x1
10085085c:     	stp	x26, x28, [sp, #0x50]
100850860:     	b.ne	0x100850c7c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x5b8>
100850864:     	ldr	q0, [x25, #0x60]
100850868:     	str	q0, [sp, #0x60]
10085086c:     	ldr	x8, [x25, #0x70]
100850870:     	str	x8, [sp, #0x70]
100850874:     	stp	xzr, xzr, [x25, #0x68]
100850878:     	str	xzr, [x25, #0x60]
10085087c:     	b	0x100850954 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x290>
100850880:     	stp	x26, x28, [sp, #0x50]
100850884:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850888:     	ldr	x2, [x8, #0x560]
10085088c:     	add	x1, sp, #0x60
100850890:     	mov	x0, x25
100850894:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100850898:     	ldr	x8, [sp, #0x60]
10085089c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008508a0:     	ldr	x26, [x26, #0x388]
1008508a4:     	cmp	x8, x26
1008508a8:     	b.eq	0x1008508c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x204>
1008508ac:     	cbz	x8, 0x1008508c8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x204>
1008508b0:     	add	x8, sp, #0x60
1008508b4:     	add	x1, sp, #0x60
1008508b8:     	orr	x2, x8, #0x8
1008508bc:     	add	x3, x8, #0x10
1008508c0:     	mov	x0, x25
1008508c4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008508c8:     	ldr	x20, [sp, #0x68]
1008508cc:     	ldr	x28, [x25, #0x140]
1008508d0:     	mov	w1, #0xa5               ; =165
1008508d4:     	cmp	x28, x20
1008508d8:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008508dc:     	cbz	x28, 0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008508e0:     	cmp	x28, x26
1008508e4:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008508e8:     	mov	x0, x28
1008508ec:     	mov	x8, x0
1008508f0:     	ldr	x0, [x0, #0x30]
1008508f4:     	cbz	x0, 0x100850920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x25c>
1008508f8:     	cmp	x0, x20
1008508fc:     	b.ne	0x1008508ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x228>
100850900:     	str	xzr, [x8, #0x30]
100850904:     	ldr	x8, [x0]
100850908:     	subs	x8, x8, #0x1
10085090c:     	str	x8, [x0]
100850910:     	b.ne	0x100850920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x25c>
100850914:     	ldr	x8, [x0, #0x8]
100850918:     	ldr	x8, [x8, #0x30]
10085091c:     	blr	x8
100850920:     	ldr	x8, [x28]
100850924:     	add	x8, x8, #0x1
100850928:     	str	x8, [x28]
10085092c:     	ldr	x0, [x20, #0x30]
100850930:     	str	x28, [x20, #0x30]
100850934:     	cbz	x0, 0x100850954 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x290>
100850938:     	ldr	x8, [x0]
10085093c:     	subs	x8, x8, #0x1
100850940:     	str	x8, [x0]
100850944:     	b.ne	0x100850954 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x290>
100850948:     	ldr	x8, [x0, #0x8]
10085094c:     	ldr	x8, [x8, #0x30]
100850950:     	blr	x8
100850954:     	mov	w1, #0xa5               ; =165
100850958:     	ldr	x20, [sp, #0x70]
10085095c:     	cbz	x20, 0x100850994 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x2d0>
100850960:     	ldr	x8, [x20, #0x18]
100850964:     	cmp	x8, x27
100850968:     	ldr	x28, [sp, #0x50]
10085096c:     	b.eq	0x1008509d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x310>
100850970:     	mov	x0, x27
100850974:     	bl	0x102443930 <_MAKE_TRACEBACK>
100850978:     	str	x20, [x0, #0x10]
10085097c:     	ldr	x8, [x20]
100850980:     	add	x8, x8, #0x1
100850984:     	str	x8, [x20]
100850988:     	ldr	x8, [sp, #0x70]
10085098c:     	cbnz	x8, 0x1008509a8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x2e4>
100850990:     	b	0x1008509d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x30c>
100850994:     	mov	x0, x27
100850998:     	bl	0x102443930 <_MAKE_TRACEBACK>
10085099c:     	ldr	x8, [sp, #0x70]
1008509a0:     	ldr	x28, [sp, #0x50]
1008509a4:     	cbz	x8, 0x1008509d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x30c>
1008509a8:     	ldr	x9, [x8]
1008509ac:     	subs	x9, x9, #0x1
1008509b0:     	str	x9, [x8]
1008509b4:     	b.ne	0x1008509d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x30c>
1008509b8:     	ldr	x9, [x8, #0x8]
1008509bc:     	ldr	x9, [x9, #0x30]
1008509c0:     	mov	x20, x0
1008509c4:     	mov	x0, x8
1008509c8:     	blr	x9
1008509cc:     	mov	x0, x20
1008509d0:     	str	x0, [sp, #0x70]
1008509d4:     	ldr	x10, [sp, #0x58]
1008509d8:     	ldp	x9, x8, [x10, #0xe0]
1008509dc:     	ldr	x10, [x10, #0xd8]
1008509e0:     	stp	x9, x10, [sp, #0x38]
1008509e4:     	stp	x24, x8, [sp, #0x28]
1008509e8:     	stp	x28, x19, [sp, #0x18]
1008509ec:     	stp	x22, x21, [sp, #0x8]
1008509f0:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1008509f4:     	add	x1, x1, #0x45c
1008509f8:     	str	x23, [sp]
1008509fc:     	mov	x0, x27
100850a00:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100850a04:     	adrp	x20, 0x102606000 <__MergedGlobals.82+0x288>
100850a08:     	ldr	x0, [x20, #0x220]
100850a0c:     	cmp	x27, x0
100850a10:     	b.ne	0x100850a34 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x370>
100850a14:     	ldr	x8, [x0]
100850a18:     	subs	x8, x8, #0x1
100850a1c:     	str	x8, [x0]
100850a20:     	b.ne	0x100850a30 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x36c>
100850a24:     	ldr	x8, [x0, #0x8]
100850a28:     	ldr	x8, [x8, #0x30]
100850a2c:     	blr	x8
100850a30:     	str	xzr, [x20, #0x220]
100850a34:     	ldr	x8, [x25, #0x38]
100850a38:     	ldr	x9, [x8, #0x8]
100850a3c:     	ldp	x26, x9, [x9, #0x28]
100850a40:     	str	x9, [x8, #0x8]
100850a44:     	mov	w8, #-0x1               ; =-1
100850a48:     	str	w8, [x26, #0x40]
100850a4c:     	ldr	x0, [x26, #0x10]
100850a50:     	cbz	x0, 0x100850a68 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x3a4>
100850a54:     	str	xzr, [x26, #0x10]
100850a58:     	ldr	x8, [x0]
100850a5c:     	subs	x8, x8, #0x1
100850a60:     	str	x8, [x0]
100850a64:     	b.eq	0x100850e48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x784>
100850a68:     	ldr	x8, [x26]
100850a6c:     	subs	x8, x8, #0x1
100850a70:     	str	x8, [x26]
100850a74:     	b.ne	0x100850a88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x3c4>
100850a78:     	ldr	x8, [x26, #0x8]
100850a7c:     	ldr	x8, [x8, #0x30]
100850a80:     	mov	x0, x26
100850a84:     	blr	x8
100850a88:     	str	xzr, [x26, #0x88]
100850a8c:     	ldr	q0, [sp, #0x60]
100850a90:     	str	q0, [sp, #0x80]
100850a94:     	ldr	x8, [sp, #0x70]
100850a98:     	str	x8, [sp, #0x90]
100850a9c:     	stp	xzr, xzr, [sp, #0x60]
100850aa0:     	str	xzr, [sp, #0x70]
100850aa4:     	ldr	x8, [x24]
100850aa8:     	subs	x8, x8, #0x1
100850aac:     	str	x8, [x24]
100850ab0:     	b.ne	0x100850ac4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x400>
100850ab4:     	ldr	x8, [x24, #0x8]
100850ab8:     	ldr	x8, [x8, #0x30]
100850abc:     	mov	x0, x24
100850ac0:     	blr	x8
100850ac4:     	ldr	q0, [sp, #0x80]
100850ac8:     	str	q0, [sp, #0x60]
100850acc:     	ldr	x8, [sp, #0x90]
100850ad0:     	str	x8, [sp, #0x70]
100850ad4:     	ldr	x8, [x23]
100850ad8:     	subs	x8, x8, #0x1
100850adc:     	str	x8, [x23]
100850ae0:     	b.eq	0x100850be8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x524>
100850ae4:     	ldr	x8, [x22]
100850ae8:     	subs	x8, x8, #0x1
100850aec:     	str	x8, [x22]
100850af0:     	b.eq	0x100850c08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x544>
100850af4:     	ldr	x8, [x21]
100850af8:     	subs	x8, x8, #0x1
100850afc:     	str	x8, [x21]
100850b00:     	b.eq	0x100850c28 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x564>
100850b04:     	ldr	x8, [x28]
100850b08:     	subs	x8, x8, #0x1
100850b0c:     	str	x8, [x28]
100850b10:     	b.eq	0x100850c48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x584>
100850b14:     	ldr	x8, [x19]
100850b18:     	subs	x8, x8, #0x1
100850b1c:     	str	x8, [x19]
100850b20:     	b.eq	0x100850c68 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x5a4>
100850b24:     	ldr	x8, [sp, #0x70]
100850b28:     	ldp	x0, x20, [x25, #0x60]
100850b2c:     	ldr	x19, [x25, #0x70]
100850b30:     	ldr	q0, [sp, #0x60]
100850b34:     	str	q0, [x25, #0x60]
100850b38:     	str	x8, [x25, #0x70]
100850b3c:     	cbz	x0, 0x100850b5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x498>
100850b40:     	ldr	x8, [x0]
100850b44:     	subs	x8, x8, #0x1
100850b48:     	str	x8, [x0]
100850b4c:     	b.ne	0x100850b5c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x498>
100850b50:     	ldr	x8, [x0, #0x8]
100850b54:     	ldr	x8, [x8, #0x30]
100850b58:     	blr	x8
100850b5c:     	cbz	x20, 0x100850b80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4bc>
100850b60:     	ldr	x8, [x20]
100850b64:     	subs	x8, x8, #0x1
100850b68:     	str	x8, [x20]
100850b6c:     	b.ne	0x100850b80 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4bc>
100850b70:     	ldr	x8, [x20, #0x8]
100850b74:     	ldr	x8, [x8, #0x30]
100850b78:     	mov	x0, x20
100850b7c:     	blr	x8
100850b80:     	mov	x0, #0x0                ; =0
100850b84:     	cbz	x19, 0x100850bb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4ec>
100850b88:     	ldr	x8, [x19]
100850b8c:     	subs	x8, x8, #0x1
100850b90:     	str	x8, [x19]
100850b94:     	b.ne	0x100850bb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4ec>
100850b98:     	ldr	x8, [x19, #0x8]
100850b9c:     	ldr	x8, [x8, #0x30]
100850ba0:     	mov	x20, x0
100850ba4:     	mov	x0, x19
100850ba8:     	blr	x8
100850bac:     	mov	x0, x20
100850bb0:     	ldur	x8, [x29, #-0x60]
100850bb4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850bb8:     	ldr	x9, [x9, #0x10]
100850bbc:     	ldr	x9, [x9]
100850bc0:     	cmp	x9, x8
100850bc4:     	b.ne	0x100851618 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xf54>
100850bc8:     	ldp	x29, x30, [sp, #0x100]
100850bcc:     	ldp	x20, x19, [sp, #0xf0]
100850bd0:     	ldp	x22, x21, [sp, #0xe0]
100850bd4:     	ldp	x24, x23, [sp, #0xd0]
100850bd8:     	ldp	x26, x25, [sp, #0xc0]
100850bdc:     	ldp	x28, x27, [sp, #0xb0]
100850be0:     	add	sp, sp, #0x110
100850be4:     	ret
100850be8:     	ldr	x8, [x23, #0x8]
100850bec:     	ldr	x8, [x8, #0x30]
100850bf0:     	mov	x0, x23
100850bf4:     	blr	x8
100850bf8:     	ldr	x8, [x22]
100850bfc:     	subs	x8, x8, #0x1
100850c00:     	str	x8, [x22]
100850c04:     	b.ne	0x100850af4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x430>
100850c08:     	ldr	x8, [x22, #0x8]
100850c0c:     	ldr	x8, [x8, #0x30]
100850c10:     	mov	x0, x22
100850c14:     	blr	x8
100850c18:     	ldr	x8, [x21]
100850c1c:     	subs	x8, x8, #0x1
100850c20:     	str	x8, [x21]
100850c24:     	b.ne	0x100850b04 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x440>
100850c28:     	ldr	x8, [x21, #0x8]
100850c2c:     	ldr	x8, [x8, #0x30]
100850c30:     	mov	x0, x21
100850c34:     	blr	x8
100850c38:     	ldr	x8, [x28]
100850c3c:     	subs	x8, x8, #0x1
100850c40:     	str	x8, [x28]
100850c44:     	b.ne	0x100850b14 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x450>
100850c48:     	ldr	x8, [x28, #0x8]
100850c4c:     	ldr	x8, [x8, #0x30]
100850c50:     	mov	x0, x28
100850c54:     	blr	x8
100850c58:     	ldr	x8, [x19]
100850c5c:     	subs	x8, x8, #0x1
100850c60:     	str	x8, [x19]
100850c64:     	b.ne	0x100850b24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x460>
100850c68:     	ldr	x8, [x19, #0x8]
100850c6c:     	ldr	x8, [x8, #0x30]
100850c70:     	mov	x0, x19
100850c74:     	blr	x8
100850c78:     	b	0x100850b24 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x460>
100850c7c:     	ldr	x8, [x28, #0xe0]
100850c80:     	ldr	x1, [x8, #0x10]
100850c84:     	cbz	x1, 0x100850e68 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x7a4>
100850c88:     	mov	x0, x25
100850c8c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100850c90:     	cbz	x0, 0x100850864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x1a0>
100850c94:     	mov	x28, x0
100850c98:     	ldr	x8, [sp, #0x58]
100850c9c:     	ldr	x8, [x8, #0xd8]
100850ca0:     	ldr	x1, [x8, #0x10]
100850ca4:     	cbz	x1, 0x100850ee8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x824>
100850ca8:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850cac:     	ldr	x2, [x8, #0x568]
100850cb0:     	mov	x0, x25
100850cb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100850cb8:     	cbz	x0, 0x100850f88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x8c4>
100850cbc:     	mov	x20, x0
100850cc0:     	mov	x0, x28
100850cc4:     	mov	x1, x20
100850cc8:     	bl	0x102586204 <_RICH_COMPARE_GE_NBOOL_LONG_OBJECT>
100850ccc:     	ldr	x8, [x28]
100850cd0:     	subs	x8, x8, #0x1
100850cd4:     	str	x8, [x28]
100850cd8:     	b.eq	0x100850fc0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x8fc>
100850cdc:     	ldr	x8, [x20]
100850ce0:     	subs	x8, x8, #0x1
100850ce4:     	str	x8, [x20]
100850ce8:     	b.eq	0x100850fe8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x924>
100850cec:     	cmp	w0, #0x1
100850cf0:     	ldp	x26, x20, [sp, #0x50]
100850cf4:     	b.eq	0x10085100c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x948>
100850cf8:     	cmn	w0, #0x1
100850cfc:     	b.eq	0x100850864 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x1a0>
100850d00:     	ldr	x8, [x20, #0xe8]
100850d04:     	ldr	x1, [x8, #0x10]
100850d08:     	cbz	x1, 0x100851198 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xad4>
100850d0c:     	mov	w8, #0xa7               ; =167
100850d10:     	str	w8, [x27, #0x28]
100850d14:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850d18:     	ldr	x2, [x8, #0x570]
100850d1c:     	mov	x0, x25
100850d20:     	mov	x3, x24
100850d24:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100850d28:     	cbz	x0, 0x100851270 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xbac>
100850d2c:     	ldr	x8, [x0]
100850d30:     	subs	x8, x8, #0x1
100850d34:     	str	x8, [x0]
100850d38:     	b.ne	0x100850d48 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x684>
100850d3c:     	ldr	x8, [x0, #0x8]
100850d40:     	ldr	x8, [x8, #0x30]
100850d44:     	blr	x8
100850d48:     	ldr	x8, [x20, #0xe0]
100850d4c:     	ldr	x1, [x8, #0x10]
100850d50:     	cbz	x1, 0x100851290 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xbcc>
100850d54:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850d58:     	ldr	x2, [x8, #0x330]
100850d5c:     	mov	x0, x25
100850d60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100850d64:     	cbz	x0, 0x1008515cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xf08>
100850d68:     	str	x0, [sp, #0x48]
100850d6c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850d70:     	add	x8, x8, #0x478
100850d74:     	ldr	x20, [x8, #0x100]
100850d78:     	mov	w0, #0x1                ; =1
100850d7c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100850d80:     	mov	x28, x0
100850d84:     	mov	x1, x20
100850d88:     	mov	x2, x23
100850d8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100850d90:     	mov	x0, x25
100850d94:     	mov	w1, #0x5                ; =5
100850d98:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100850d9c:     	mov	x26, x0
100850da0:     	str	x28, [x0, #0x18]
100850da4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850da8:     	add	x8, x8, #0x478
100850dac:     	ldr	x20, [x8, #0x108]
100850db0:     	mov	w0, #0x1                ; =1
100850db4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100850db8:     	mov	x28, x0
100850dbc:     	mov	x1, x20
100850dc0:     	mov	x2, x22
100850dc4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100850dc8:     	str	x28, [x26, #0x20]
100850dcc:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850dd0:     	add	x8, x8, #0x478
100850dd4:     	ldr	x20, [x8]
100850dd8:     	mov	w0, #0x1                ; =1
100850ddc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100850de0:     	mov	x28, x0
100850de4:     	mov	x1, x20
100850de8:     	mov	x2, x21
100850dec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100850df0:     	str	x28, [x26, #0x28]
100850df4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850df8:     	ldr	x8, [x8, #0x3a0]
100850dfc:     	cmp	x19, x8
100850e00:     	b.eq	0x100851398 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcd4>
100850e04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850e08:     	ldr	x8, [x8, #0x380]
100850e0c:     	cmp	x19, x8
100850e10:     	b.eq	0x100851424 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd60>
100850e14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850e18:     	ldr	x8, [x8, #0x388]
100850e1c:     	cmp	x19, x8
100850e20:     	b.eq	0x100851424 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd60>
100850e24:     	ldr	x8, [x19, #0x8]
100850e28:     	ldr	x9, [x8, #0x60]
100850e2c:     	cbz	x9, 0x10085135c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc98>
100850e30:     	ldr	x9, [x9, #0x48]
100850e34:     	cbz	x9, 0x10085135c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc98>
100850e38:     	mov	x0, x19
100850e3c:     	blr	x9
100850e40:     	sxtw	x0, w0
100850e44:     	b	0x100851390 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xccc>
100850e48:     	ldr	x8, [x0, #0x8]
100850e4c:     	ldr	x8, [x8, #0x30]
100850e50:     	blr	x8
100850e54:     	ldr	x8, [x26]
100850e58:     	subs	x8, x8, #0x1
100850e5c:     	str	x8, [x26]
100850e60:     	b.ne	0x100850a88 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x3c4>
100850e64:     	b	0x100850a78 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x3b4>
100850e68:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850e6c:     	ldr	x2, [x8, #0x558]
100850e70:     	add	x1, sp, #0x60
100850e74:     	mov	x0, x25
100850e78:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100850e7c:     	ldr	x8, [sp, #0x60]
100850e80:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850e84:     	ldr	x26, [x26, #0x388]
100850e88:     	cmp	x8, x26
100850e8c:     	b.eq	0x100850eac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x7e8>
100850e90:     	cbz	x8, 0x100850eac <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x7e8>
100850e94:     	add	x8, sp, #0x60
100850e98:     	add	x1, sp, #0x60
100850e9c:     	orr	x2, x8, #0x8
100850ea0:     	add	x3, x8, #0x10
100850ea4:     	mov	x0, x25
100850ea8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850eac:     	ldr	x20, [sp, #0x68]
100850eb0:     	ldr	x28, [x25, #0x140]
100850eb4:     	mov	w1, #0xa5               ; =165
100850eb8:     	cmp	x28, x20
100850ebc:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850ec0:     	cbz	x28, 0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850ec4:     	cmp	x28, x26
100850ec8:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850ecc:     	mov	x0, x28
100850ed0:     	mov	x8, x0
100850ed4:     	ldr	x0, [x0, #0x30]
100850ed8:     	cbz	x0, 0x100850920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x25c>
100850edc:     	cmp	x0, x20
100850ee0:     	b.ne	0x100850ed0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x80c>
100850ee4:     	b	0x100850900 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x23c>
100850ee8:     	ldr	x8, [x28]
100850eec:     	subs	x8, x8, #0x1
100850ef0:     	str	x8, [x28]
100850ef4:     	b.ne	0x100850f08 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x844>
100850ef8:     	ldr	x8, [x28, #0x8]
100850efc:     	ldr	x8, [x8, #0x30]
100850f00:     	mov	x0, x28
100850f04:     	blr	x8
100850f08:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100850f0c:     	ldr	x2, [x8, #0x310]
100850f10:     	add	x1, sp, #0x60
100850f14:     	mov	x0, x25
100850f18:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100850f1c:     	ldr	x8, [sp, #0x60]
100850f20:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100850f24:     	ldr	x26, [x26, #0x388]
100850f28:     	cmp	x8, x26
100850f2c:     	b.eq	0x100850f4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x888>
100850f30:     	cbz	x8, 0x100850f4c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x888>
100850f34:     	add	x8, sp, #0x60
100850f38:     	add	x1, sp, #0x60
100850f3c:     	orr	x2, x8, #0x8
100850f40:     	add	x3, x8, #0x10
100850f44:     	mov	x0, x25
100850f48:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100850f4c:     	ldr	x20, [sp, #0x68]
100850f50:     	ldr	x28, [x25, #0x140]
100850f54:     	mov	w1, #0xa5               ; =165
100850f58:     	cmp	x28, x20
100850f5c:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850f60:     	cbz	x28, 0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850f64:     	cmp	x28, x26
100850f68:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100850f6c:     	mov	x0, x28
100850f70:     	mov	x8, x0
100850f74:     	ldr	x0, [x0, #0x30]
100850f78:     	cbz	x0, 0x100850920 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x25c>
100850f7c:     	cmp	x0, x20
100850f80:     	b.ne	0x100850f70 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x8ac>
100850f84:     	b	0x100850900 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x23c>
100850f88:     	ldr	q0, [x25, #0x60]
100850f8c:     	str	q0, [sp, #0x60]
100850f90:     	ldr	x8, [x25, #0x70]
100850f94:     	str	x8, [sp, #0x70]
100850f98:     	stp	xzr, xzr, [x25, #0x68]
100850f9c:     	str	xzr, [x25, #0x60]
100850fa0:     	ldr	x8, [x28]
100850fa4:     	subs	x8, x8, #0x1
100850fa8:     	str	x8, [x28]
100850fac:     	b.ne	0x100850954 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x290>
100850fb0:     	ldr	x8, [x28, #0x8]
100850fb4:     	ldr	x8, [x8, #0x30]
100850fb8:     	mov	x0, x28
100850fbc:     	b	0x100850950 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x28c>
100850fc0:     	ldr	x8, [x28, #0x8]
100850fc4:     	ldr	x8, [x8, #0x30]
100850fc8:     	mov	x26, x0
100850fcc:     	mov	x0, x28
100850fd0:     	blr	x8
100850fd4:     	mov	x0, x26
100850fd8:     	ldr	x8, [x20]
100850fdc:     	subs	x8, x8, #0x1
100850fe0:     	str	x8, [x20]
100850fe4:     	b.ne	0x100850cec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x628>
100850fe8:     	ldr	x8, [x20, #0x8]
100850fec:     	ldr	x8, [x8, #0x30]
100850ff0:     	mov	x26, x0
100850ff4:     	mov	x0, x20
100850ff8:     	blr	x8
100850ffc:     	mov	x0, x26
100851000:     	cmp	w0, #0x1
100851004:     	ldp	x26, x20, [sp, #0x50]
100851008:     	b.ne	0x100850cf8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x634>
10085100c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100851010:     	ldr	x8, [x8, #0x388]
100851014:     	ldr	x9, [x8]
100851018:     	add	x9, x9, #0x1
10085101c:     	str	x9, [x8]
100851020:     	ldr	x8, [x25, #0x38]
100851024:     	ldr	x9, [x8, #0x8]
100851028:     	ldp	x25, x9, [x9, #0x28]
10085102c:     	str	x9, [x8, #0x8]
100851030:     	mov	w8, #-0x1               ; =-1
100851034:     	str	w8, [x25, #0x40]
100851038:     	ldr	x0, [x25, #0x10]
10085103c:     	cbz	x0, 0x100851060 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x99c>
100851040:     	str	xzr, [x25, #0x10]
100851044:     	ldr	x8, [x0]
100851048:     	subs	x8, x8, #0x1
10085104c:     	str	x8, [x0]
100851050:     	b.ne	0x100851060 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x99c>
100851054:     	ldr	x8, [x0, #0x8]
100851058:     	ldr	x8, [x8, #0x30]
10085105c:     	blr	x8
100851060:     	ldr	x8, [x25]
100851064:     	subs	x8, x8, #0x1
100851068:     	str	x8, [x25]
10085106c:     	b.eq	0x1008510e0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa1c>
100851070:     	str	xzr, [x25, #0x88]
100851074:     	ldr	x8, [x24]
100851078:     	subs	x8, x8, #0x1
10085107c:     	str	x8, [x24]
100851080:     	b.eq	0x100851104 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa40>
100851084:     	ldr	x8, [x23]
100851088:     	subs	x8, x8, #0x1
10085108c:     	str	x8, [x23]
100851090:     	b.eq	0x100851124 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa60>
100851094:     	ldr	x8, [x22]
100851098:     	subs	x8, x8, #0x1
10085109c:     	str	x8, [x22]
1008510a0:     	b.eq	0x100851144 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa80>
1008510a4:     	ldr	x8, [x21]
1008510a8:     	subs	x8, x8, #0x1
1008510ac:     	str	x8, [x21]
1008510b0:     	b.eq	0x100851164 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xaa0>
1008510b4:     	ldr	x8, [x26]
1008510b8:     	subs	x8, x8, #0x1
1008510bc:     	str	x8, [x26]
1008510c0:     	b.eq	0x100851184 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xac0>
1008510c4:     	ldr	x8, [x19]
1008510c8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008510cc:     	ldr	x0, [x0, #0x388]
1008510d0:     	subs	x8, x8, #0x1
1008510d4:     	str	x8, [x19]
1008510d8:     	b.ne	0x100850bb0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4ec>
1008510dc:     	b	0x100850b98 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x4d4>
1008510e0:     	ldr	x8, [x25, #0x8]
1008510e4:     	ldr	x8, [x8, #0x30]
1008510e8:     	mov	x0, x25
1008510ec:     	blr	x8
1008510f0:     	str	xzr, [x25, #0x88]
1008510f4:     	ldr	x8, [x24]
1008510f8:     	subs	x8, x8, #0x1
1008510fc:     	str	x8, [x24]
100851100:     	b.ne	0x100851084 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x9c0>
100851104:     	ldr	x8, [x24, #0x8]
100851108:     	ldr	x8, [x8, #0x30]
10085110c:     	mov	x0, x24
100851110:     	blr	x8
100851114:     	ldr	x8, [x23]
100851118:     	subs	x8, x8, #0x1
10085111c:     	str	x8, [x23]
100851120:     	b.ne	0x100851094 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x9d0>
100851124:     	ldr	x8, [x23, #0x8]
100851128:     	ldr	x8, [x8, #0x30]
10085112c:     	mov	x0, x23
100851130:     	blr	x8
100851134:     	ldr	x8, [x22]
100851138:     	subs	x8, x8, #0x1
10085113c:     	str	x8, [x22]
100851140:     	b.ne	0x1008510a4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x9e0>
100851144:     	ldr	x8, [x22, #0x8]
100851148:     	ldr	x8, [x8, #0x30]
10085114c:     	mov	x0, x22
100851150:     	blr	x8
100851154:     	ldr	x8, [x21]
100851158:     	subs	x8, x8, #0x1
10085115c:     	str	x8, [x21]
100851160:     	b.ne	0x1008510b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x9f0>
100851164:     	ldr	x8, [x21, #0x8]
100851168:     	ldr	x8, [x8, #0x30]
10085116c:     	mov	x0, x21
100851170:     	blr	x8
100851174:     	ldr	x8, [x26]
100851178:     	subs	x8, x8, #0x1
10085117c:     	str	x8, [x26]
100851180:     	b.ne	0x1008510c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa00>
100851184:     	ldr	x8, [x26, #0x8]
100851188:     	ldr	x8, [x8, #0x30]
10085118c:     	mov	x0, x26
100851190:     	blr	x8
100851194:     	b	0x1008510c4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa00>
100851198:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10085119c:     	ldr	x2, [x8, #0x560]
1008511a0:     	add	x1, sp, #0x60
1008511a4:     	mov	x0, x25
1008511a8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008511ac:     	ldr	x8, [sp, #0x60]
1008511b0:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008511b4:     	ldr	x26, [x26, #0x388]
1008511b8:     	cmp	x8, x26
1008511bc:     	b.eq	0x1008511dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xb18>
1008511c0:     	cbz	x8, 0x1008511dc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xb18>
1008511c4:     	add	x8, sp, #0x60
1008511c8:     	add	x1, sp, #0x60
1008511cc:     	orr	x2, x8, #0x8
1008511d0:     	add	x3, x8, #0x10
1008511d4:     	mov	x0, x25
1008511d8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008511dc:     	ldr	x20, [sp, #0x68]
1008511e0:     	ldr	x28, [x25, #0x140]
1008511e4:     	mov	w1, #0xa7               ; =167
1008511e8:     	cmp	x28, x20
1008511ec:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008511f0:     	cbz	x28, 0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008511f4:     	cmp	x28, x26
1008511f8:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008511fc:     	mov	x0, x28
100851200:     	mov	x8, x0
100851204:     	ldr	x0, [x0, #0x30]
100851208:     	cbz	x0, 0x100851234 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xb70>
10085120c:     	cmp	x0, x20
100851210:     	b.ne	0x100851200 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xb3c>
100851214:     	str	xzr, [x8, #0x30]
100851218:     	ldr	x8, [x0]
10085121c:     	subs	x8, x8, #0x1
100851220:     	str	x8, [x0]
100851224:     	b.ne	0x100851234 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xb70>
100851228:     	ldr	x8, [x0, #0x8]
10085122c:     	ldr	x8, [x8, #0x30]
100851230:     	blr	x8
100851234:     	ldr	x8, [x28]
100851238:     	add	x8, x8, #0x1
10085123c:     	str	x8, [x28]
100851240:     	ldr	x0, [x20, #0x30]
100851244:     	str	x28, [x20, #0x30]
100851248:     	cbz	x0, 0x100851268 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xba4>
10085124c:     	ldr	x8, [x0]
100851250:     	subs	x8, x8, #0x1
100851254:     	str	x8, [x0]
100851258:     	b.ne	0x100851268 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xba4>
10085125c:     	ldr	x8, [x0, #0x8]
100851260:     	ldr	x8, [x8, #0x30]
100851264:     	blr	x8
100851268:     	mov	w1, #0xa7               ; =167
10085126c:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851270:     	ldr	q0, [x25, #0x60]
100851274:     	str	q0, [sp, #0x60]
100851278:     	ldr	x8, [x25, #0x70]
10085127c:     	str	x8, [sp, #0x70]
100851280:     	stp	xzr, xzr, [x25, #0x68]
100851284:     	str	xzr, [x25, #0x60]
100851288:     	mov	w1, #0xa7               ; =167
10085128c:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851290:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100851294:     	ldr	x2, [x8, #0x558]
100851298:     	add	x1, sp, #0x60
10085129c:     	mov	x0, x25
1008512a0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008512a4:     	ldr	x8, [sp, #0x60]
1008512a8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008512ac:     	ldr	x26, [x26, #0x388]
1008512b0:     	cmp	x8, x26
1008512b4:     	b.eq	0x1008512d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc10>
1008512b8:     	cbz	x8, 0x1008512d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc10>
1008512bc:     	add	x8, sp, #0x60
1008512c0:     	add	x1, sp, #0x60
1008512c4:     	orr	x2, x8, #0x8
1008512c8:     	add	x3, x8, #0x10
1008512cc:     	mov	x0, x25
1008512d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008512d4:     	ldr	x20, [sp, #0x68]
1008512d8:     	ldr	x28, [x25, #0x140]
1008512dc:     	mov	w1, #0xa8               ; =168
1008512e0:     	cmp	x28, x20
1008512e4:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008512e8:     	cbz	x28, 0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008512ec:     	cmp	x28, x26
1008512f0:     	b.eq	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008512f4:     	mov	x0, x28
1008512f8:     	mov	x8, x0
1008512fc:     	ldr	x0, [x0, #0x30]
100851300:     	cbz	x0, 0x10085132c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc68>
100851304:     	cmp	x0, x20
100851308:     	b.ne	0x1008512f8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc34>
10085130c:     	str	xzr, [x8, #0x30]
100851310:     	ldr	x8, [x0]
100851314:     	subs	x8, x8, #0x1
100851318:     	str	x8, [x0]
10085131c:     	b.ne	0x10085132c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc68>
100851320:     	ldr	x8, [x0, #0x8]
100851324:     	ldr	x8, [x8, #0x30]
100851328:     	blr	x8
10085132c:     	ldr	x8, [x28]
100851330:     	add	x8, x8, #0x1
100851334:     	str	x8, [x28]
100851338:     	ldr	x0, [x20, #0x30]
10085133c:     	str	x28, [x20, #0x30]
100851340:     	cbz	x0, 0x100851354 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xc90>
100851344:     	ldr	x8, [x0]
100851348:     	subs	x8, x8, #0x1
10085134c:     	str	x8, [x0]
100851350:     	b.eq	0x1008513bc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcf8>
100851354:     	mov	w1, #0xa8               ; =168
100851358:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
10085135c:     	ldr	x9, [x8, #0x70]
100851360:     	cbz	x9, 0x100851378 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcb4>
100851364:     	ldr	x9, [x9]
100851368:     	cbz	x9, 0x100851378 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcb4>
10085136c:     	mov	x0, x19
100851370:     	blr	x9
100851374:     	b	0x100851390 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xccc>
100851378:     	ldr	x8, [x8, #0x68]
10085137c:     	cbz	x8, 0x100851398 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcd4>
100851380:     	ldr	x8, [x8]
100851384:     	cbz	x8, 0x100851398 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xcd4>
100851388:     	mov	x0, x19
10085138c:     	blr	x8
100851390:     	cmp	x0, #0x0
100851394:     	b.le	0x1008513d0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd0c>
100851398:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10085139c:     	ldr	x28, [x8, #0x588]
1008513a0:     	mov	w0, #0x1                ; =1
1008513a4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1008513a8:     	mov	x20, x0
1008513ac:     	mov	x1, x28
1008513b0:     	mov	x2, x19
1008513b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008513b8:     	b	0x100851430 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd6c>
1008513bc:     	ldr	x8, [x0, #0x8]
1008513c0:     	ldr	x8, [x8, #0x30]
1008513c4:     	blr	x8
1008513c8:     	mov	w1, #0xa8               ; =168
1008513cc:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008513d0:     	cbz	x0, 0x100851424 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd60>
1008513d4:     	ldr	q0, [x25, #0x60]
1008513d8:     	str	q0, [sp, #0x60]
1008513dc:     	ldr	x8, [x25, #0x70]
1008513e0:     	str	x8, [sp, #0x70]
1008513e4:     	stp	xzr, xzr, [x25, #0x68]
1008513e8:     	str	xzr, [x25, #0x60]
1008513ec:     	ldr	x0, [sp, #0x48]
1008513f0:     	ldr	x8, [x0]
1008513f4:     	subs	x8, x8, #0x1
1008513f8:     	str	x8, [x0]
1008513fc:     	b.ne	0x10085140c <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xd48>
100851400:     	ldr	x8, [x0, #0x8]
100851404:     	ldr	x8, [x8, #0x30]
100851408:     	blr	x8
10085140c:     	ldr	x8, [x26]
100851410:     	subs	x8, x8, #0x1
100851414:     	str	x8, [x26]
100851418:     	b.eq	0x100851600 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xf3c>
10085141c:     	mov	w1, #0xad               ; =173
100851420:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851424:     	mov	x0, x25
100851428:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10085142c:     	mov	x20, x0
100851430:     	str	x20, [x26, #0x30]
100851434:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
100851438:     	ldr	x20, [x8, #0x590]
10085143c:     	mov	w0, #0x1                ; =1
100851440:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100851444:     	mov	x28, x0
100851448:     	mov	x1, x20
10085144c:     	ldr	x2, [sp, #0x50]
100851450:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100851454:     	str	x28, [x26, #0x38]
100851458:     	str	x26, [sp, #0x80]
10085145c:     	add	x1, sp, #0x80
100851460:     	mov	x0, x25
100851464:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100851468:     	cbz	x0, 0x100851564 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xea0>
10085146c:     	mov	x28, x0
100851470:     	mov	w8, #0xa8               ; =168
100851474:     	str	w8, [x27, #0x28]
100851478:     	mov	x0, x25
10085147c:     	ldr	x20, [sp, #0x48]
100851480:     	mov	x1, x20
100851484:     	mov	x2, x28
100851488:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10085148c:     	mov	x26, x0
100851490:     	ldr	x8, [x20]
100851494:     	subs	x8, x8, #0x1
100851498:     	str	x8, [x20]
10085149c:     	b.eq	0x100851598 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xed4>
1008514a0:     	ldr	x8, [x28]
1008514a4:     	subs	x8, x8, #0x1
1008514a8:     	str	x8, [x28]
1008514ac:     	b.eq	0x1008515b8 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xef4>
1008514b0:     	cbz	x26, 0x1008515cc <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xf08>
1008514b4:     	ldr	x8, [x26]
1008514b8:     	subs	x8, x8, #0x1
1008514bc:     	str	x8, [x26]
1008514c0:     	b.ne	0x1008514d4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe10>
1008514c4:     	ldr	x8, [x26, #0x8]
1008514c8:     	ldr	x8, [x8, #0x30]
1008514cc:     	mov	x0, x26
1008514d0:     	blr	x8
1008514d4:     	ldr	x8, [x25, #0x38]
1008514d8:     	ldr	x9, [x8, #0x8]
1008514dc:     	ldp	x25, x9, [x9, #0x28]
1008514e0:     	str	x9, [x8, #0x8]
1008514e4:     	mov	w8, #-0x1               ; =-1
1008514e8:     	str	w8, [x25, #0x40]
1008514ec:     	ldr	x0, [x25, #0x10]
1008514f0:     	cbz	x0, 0x100851514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe50>
1008514f4:     	str	xzr, [x25, #0x10]
1008514f8:     	ldr	x8, [x0]
1008514fc:     	subs	x8, x8, #0x1
100851500:     	str	x8, [x0]
100851504:     	b.ne	0x100851514 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe50>
100851508:     	ldr	x8, [x0, #0x8]
10085150c:     	ldr	x8, [x8, #0x30]
100851510:     	blr	x8
100851514:     	ldr	x8, [x25]
100851518:     	subs	x8, x8, #0x1
10085151c:     	str	x8, [x25]
100851520:     	ldr	x26, [sp, #0x50]
100851524:     	b.ne	0x100851538 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xe74>
100851528:     	ldr	x8, [x25, #0x8]
10085152c:     	ldr	x8, [x8, #0x30]
100851530:     	mov	x0, x25
100851534:     	blr	x8
100851538:     	str	xzr, [x25, #0x88]
10085153c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100851540:     	ldr	x8, [x8, #0x388]
100851544:     	ldr	x9, [x8]
100851548:     	add	x9, x9, #0x1
10085154c:     	str	x9, [x8]
100851550:     	ldr	x8, [x24]
100851554:     	subs	x8, x8, #0x1
100851558:     	str	x8, [x24]
10085155c:     	b.ne	0x100851084 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x9c0>
100851560:     	b	0x100851104 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xa40>
100851564:     	ldr	q0, [x25, #0x60]
100851568:     	str	q0, [sp, #0x60]
10085156c:     	ldr	x8, [x25, #0x70]
100851570:     	str	x8, [sp, #0x70]
100851574:     	stp	xzr, xzr, [x25, #0x68]
100851578:     	str	xzr, [x25, #0x60]
10085157c:     	ldr	x0, [sp, #0x48]
100851580:     	ldr	x8, [x0]
100851584:     	subs	x8, x8, #0x1
100851588:     	str	x8, [x0]
10085158c:     	b.eq	0x1008515ec <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xf28>
100851590:     	mov	w1, #0xa9               ; =169
100851594:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851598:     	ldr	x8, [x20, #0x8]
10085159c:     	ldr	x8, [x8, #0x30]
1008515a0:     	mov	x0, x20
1008515a4:     	blr	x8
1008515a8:     	ldr	x8, [x28]
1008515ac:     	subs	x8, x8, #0x1
1008515b0:     	str	x8, [x28]
1008515b4:     	b.ne	0x1008514b0 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xdec>
1008515b8:     	ldr	x8, [x28, #0x8]
1008515bc:     	ldr	x8, [x8, #0x30]
1008515c0:     	mov	x0, x28
1008515c4:     	blr	x8
1008515c8:     	cbnz	x26, 0x1008514b4 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0xdf0>
1008515cc:     	ldr	q0, [x25, #0x60]
1008515d0:     	str	q0, [sp, #0x60]
1008515d4:     	ldr	x8, [x25, #0x70]
1008515d8:     	str	x8, [sp, #0x70]
1008515dc:     	stp	xzr, xzr, [x25, #0x68]
1008515e0:     	str	xzr, [x25, #0x60]
1008515e4:     	mov	w1, #0xa8               ; =168
1008515e8:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
1008515ec:     	ldr	x8, [x0, #0x8]
1008515f0:     	ldr	x8, [x8, #0x30]
1008515f4:     	blr	x8
1008515f8:     	mov	w1, #0xa9               ; =169
1008515fc:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851600:     	ldr	x8, [x26, #0x8]
100851604:     	ldr	x8, [x8, #0x30]
100851608:     	mov	x0, x26
10085160c:     	blr	x8
100851610:     	mov	w1, #0xad               ; =173
100851614:     	b	0x100850958 <_impl_backend$services$custom_provider_agent_review$$$function__7__review_agent_analysis$$$function__1_add_issue+0x294>
100851618:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

