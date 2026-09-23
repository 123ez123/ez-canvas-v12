; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.http_route_dispatcher
; NOT original source code.

0000000100ba11ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__>:
100ba11ac:     	stp	x28, x27, [sp, #-0x60]!
100ba11b0:     	stp	x26, x25, [sp, #0x10]
100ba11b4:     	stp	x24, x23, [sp, #0x20]
100ba11b8:     	stp	x22, x21, [sp, #0x30]
100ba11bc:     	stp	x20, x19, [sp, #0x40]
100ba11c0:     	stp	x29, x30, [sp, #0x50]
100ba11c4:     	add	x29, sp, #0x50
100ba11c8:     	sub	sp, sp, #0x270
100ba11cc:     	mov	x19, x2
100ba11d0:     	mov	x26, x0
100ba11d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba11d8:     	ldr	x8, [x8, #0x10]
100ba11dc:     	ldr	x8, [x8]
100ba11e0:     	stur	x8, [x29, #-0x60]
100ba11e4:     	ldp	x25, x24, [x2]
100ba11e8:     	ldp	x23, x9, [x2, #0x10]
100ba11ec:     	ldp	x10, x11, [x2, #0x20]
100ba11f0:     	stp	x10, x9, [x29, #-0xd8]
100ba11f4:     	ldp	x9, x10, [x2, #0x30]
100ba11f8:     	stp	x9, x11, [x29, #-0xe8]
100ba11fc:     	ldp	x9, x11, [x2, #0x40]
100ba1200:     	stp	x9, x10, [x29, #-0xf8]
100ba1204:     	ldp	x9, x10, [x2, #0x50]
100ba1208:     	stp	x11, x9, [sp, #0x138]
100ba120c:     	ldp	x9, x11, [x2, #0x60]
100ba1210:     	stp	x10, x9, [sp, #0x148]
100ba1214:     	ldp	x9, x10, [x2, #0x70]
100ba1218:     	stp	x11, x9, [sp, #0x158]
100ba121c:     	ldp	x9, x8, [x2, #0x80]
100ba1220:     	stp	x10, x9, [sp, #0x168]
100ba1224:     	str	x8, [sp, #0x178]
100ba1228:     	ldp	x8, x0, [x2, #0x90]
100ba122c:     	stur	x8, [x29, #-0xc8]
100ba1230:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100ba1234:     	mov	x27, x0
100ba1238:     	ldp	x9, x10, [x19, #0xa0]
100ba123c:     	stur	x9, [x29, #-0x100]
100ba1240:     	ldp	x9, x11, [x19, #0xb0]
100ba1244:     	stp	x9, x10, [sp, #0x1b0]
100ba1248:     	ldp	x9, x10, [x19, #0xc0]
100ba124c:     	stp	x9, x11, [sp, #0x1a0]
100ba1250:     	ldp	x9, x11, [x19, #0xd0]
100ba1254:     	stp	x9, x10, [sp, #0x190]
100ba1258:     	ldp	x8, x21, [x19, #0xe0]
100ba125c:     	stp	x8, x11, [sp, #0x180]
100ba1260:     	ldp	x22, x19, [x19, #0xf0]
100ba1264:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100ba1268:     	str	x0, [sp, #0x130]
100ba126c:     	stp	xzr, xzr, [x29, #-0xa0]
100ba1270:     	stur	xzr, [x29, #-0x90]
100ba1274:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1278:     	ldr	x28, [x8, #0x1b0]
100ba127c:     	cbz	x28, 0x100ba12bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x110>
100ba1280:     	ldr	x8, [x28]
100ba1284:     	cmp	x8, #0x2
100ba1288:     	b.lt	0x100ba1298 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xec>
100ba128c:     	sub	x8, x8, #0x1
100ba1290:     	str	x8, [x28]
100ba1294:     	b	0x100ba12bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x110>
100ba1298:     	ldr	x9, [x28, #0x10]
100ba129c:     	cbz	x9, 0x100ba12e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x138>
100ba12a0:     	subs	x8, x8, #0x1
100ba12a4:     	str	x8, [x28]
100ba12a8:     	b.ne	0x100ba12bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x110>
100ba12ac:     	ldr	x8, [x28, #0x8]
100ba12b0:     	ldr	x8, [x8, #0x30]
100ba12b4:     	mov	x0, x28
100ba12b8:     	blr	x8
100ba12bc:     	adrp	x20, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba12c0:     	add	x20, x20, #0x148
100ba12c4:     	ldr	x1, [x20]
100ba12c8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba12cc:     	ldr	x2, [x8, #0xc80]
100ba12d0:     	mov	x0, x26
100ba12d4:     	mov	w3, #0x108              ; =264
100ba12d8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba12dc:     	mov	x28, x0
100ba12e0:     	str	x0, [x20, #0x68]
100ba12e4:     	str	x21, [sp, #0x128]
100ba12e8:     	ldr	x9, [x26, #0x38]
100ba12ec:     	add	x10, x28, #0x58
100ba12f0:     	ldr	x8, [x9, #0x8]
100ba12f4:     	str	x8, [x28, #0x88]
100ba12f8:     	str	x10, [x9, #0x8]
100ba12fc:     	cbz	x8, 0x100ba1348 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19c>
100ba1300:     	ldrb	w9, [x8, #0x45]
100ba1304:     	cmp	w9, #0x1
100ba1308:     	b.eq	0x100ba1328 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x17c>
100ba130c:     	ldr	x9, [x8, #0x38]
100ba1310:     	ldr	x10, [x8, #0x20]
100ba1314:     	ldrsw	x11, [x10, #0xa8]
100ba1318:     	add	x10, x10, x11, lsl #1
100ba131c:     	add	x10, x10, #0xb8
100ba1320:     	cmp	x9, x10
100ba1324:     	b.lo	0x100ba1348 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19c>
100ba1328:     	ldr	x9, [x28, #0x80]
100ba132c:     	cbz	x9, 0x100ba1348 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19c>
100ba1330:     	ldr	x8, [x8, #0x28]
100ba1334:     	str	x8, [x9, #0x10]
100ba1338:     	cbz	x8, 0x100ba1348 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19c>
100ba133c:     	ldr	x9, [x8]
100ba1340:     	add	x9, x9, #0x1
100ba1344:     	str	x9, [x8]
100ba1348:     	str	wzr, [x28, #0x40]
100ba134c:     	ldr	x8, [x28]
100ba1350:     	add	x8, x8, #0x1
100ba1354:     	str	x8, [x28]
100ba1358:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba135c:     	ldr	x21, [x21, #0x3a0]
100ba1360:     	cmp	x24, x21
100ba1364:     	b.eq	0x100ba13b8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x20c>
100ba1368:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba136c:     	ldr	x8, [x8, #0x380]
100ba1370:     	cmp	x24, x8
100ba1374:     	b.eq	0x100ba1400 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x254>
100ba1378:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba137c:     	ldr	x8, [x8, #0x388]
100ba1380:     	cmp	x24, x8
100ba1384:     	b.eq	0x100ba1400 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x254>
100ba1388:     	ldr	x8, [x24, #0x8]
100ba138c:     	ldr	x9, [x8, #0x60]
100ba1390:     	cbz	x9, 0x100ba13c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x214>
100ba1394:     	ldr	x9, [x9, #0x48]
100ba1398:     	cbz	x9, 0x100ba13c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x214>
100ba139c:     	mov	x0, x24
100ba13a0:     	blr	x9
100ba13a4:     	sxtw	x0, w0
100ba13a8:     	mov	x8, x24
100ba13ac:     	cmp	x0, #0x0
100ba13b0:     	b.gt	0x100ba140c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x260>
100ba13b4:     	b	0x100ba13fc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x250>
100ba13b8:     	mov	x8, x21
100ba13bc:     	b	0x100ba140c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x260>
100ba13c0:     	ldr	x9, [x8, #0x70]
100ba13c4:     	cbz	x9, 0x100ba13d0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x224>
100ba13c8:     	ldr	x9, [x9]
100ba13cc:     	cbnz	x9, 0x100ba13e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x23c>
100ba13d0:     	ldr	x9, [x8, #0x68]
100ba13d4:     	mov	x8, x24
100ba13d8:     	cbz	x9, 0x100ba140c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x260>
100ba13dc:     	ldr	x9, [x9]
100ba13e0:     	mov	x8, x24
100ba13e4:     	cbz	x9, 0x100ba140c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x260>
100ba13e8:     	mov	x0, x24
100ba13ec:     	blr	x9
100ba13f0:     	mov	x8, x24
100ba13f4:     	cmp	x0, #0x0
100ba13f8:     	b.gt	0x100ba140c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x260>
100ba13fc:     	cbnz	x0, 0x100ba14f8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x34c>
100ba1400:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba1404:     	add	x8, x8, #0xf78
100ba1408:     	ldr	x8, [x8, #0x48]
100ba140c:     	mov	x0, x8
100ba1410:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ba1414:     	cbz	x0, 0x100ba14f8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x34c>
100ba1418:     	mov	x20, x0
100ba141c:     	str	x22, [sp, #0x120]
100ba1420:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1424:     	ldr	x2, [x8, #0x268]
100ba1428:     	mov	x0, x26
100ba142c:     	mov	x1, x25
100ba1430:     	mov	x3, x20
100ba1434:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1438:     	mov	x22, x0
100ba143c:     	ldr	x8, [x20]
100ba1440:     	subs	x8, x8, #0x1
100ba1444:     	str	x8, [x20]
100ba1448:     	b.eq	0x100ba1518 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x36c>
100ba144c:     	tbz	w22, #0x0, 0x100ba152c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x380>
100ba1450:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1454:     	ldr	x2, [x8, #0x270]
100ba1458:     	mov	x0, x26
100ba145c:     	mov	x1, x25
100ba1460:     	mov	x3, x23
100ba1464:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1468:     	tbz	w0, #0x0, 0x100ba154c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3a0>
100ba146c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1470:     	ldr	x2, [x8, #0x278]
100ba1474:     	mov	x0, x26
100ba1478:     	mov	x1, x25
100ba147c:     	ldur	x3, [x29, #-0xd0]
100ba1480:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1484:     	ldr	x22, [sp, #0x120]
100ba1488:     	tbz	w0, #0x0, 0x100ba1ea8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xcfc>
100ba148c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1490:     	ldr	x2, [x8, #0x280]
100ba1494:     	mov	x0, x26
100ba1498:     	mov	x1, x25
100ba149c:     	ldur	x3, [x29, #-0xd8]
100ba14a0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba14a4:     	tbz	w0, #0x0, 0x100ba1ec8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd1c>
100ba14a8:     	ldr	x20, [sp, #0x128]
100ba14ac:     	cmp	x20, x21
100ba14b0:     	b.eq	0x100ba1f24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd78>
100ba14b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba14b8:     	ldr	x8, [x8, #0x380]
100ba14bc:     	cmp	x20, x8
100ba14c0:     	b.eq	0x100ba1f38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd8c>
100ba14c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba14c8:     	ldr	x8, [x8, #0x388]
100ba14cc:     	cmp	x20, x8
100ba14d0:     	b.eq	0x100ba1f38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd8c>
100ba14d4:     	ldr	x8, [x20, #0x8]
100ba14d8:     	ldr	x9, [x8, #0x60]
100ba14dc:     	cbz	x9, 0x100ba1ee8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd3c>
100ba14e0:     	ldr	x9, [x9, #0x48]
100ba14e4:     	cbz	x9, 0x100ba1ee8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd3c>
100ba14e8:     	mov	x0, x20
100ba14ec:     	blr	x9
100ba14f0:     	sxtw	x0, w0
100ba14f4:     	b	0x100ba1f1c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd70>
100ba14f8:     	ldr	q0, [x26, #0x60]
100ba14fc:     	stur	q0, [x29, #-0xa0]
100ba1500:     	ldr	x8, [x26, #0x70]
100ba1504:     	stur	x8, [x29, #-0x90]
100ba1508:     	stp	xzr, xzr, [x26, #0x68]
100ba150c:     	str	xzr, [x26, #0x60]
100ba1510:     	mov	w1, #0x32               ; =50
100ba1514:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba1518:     	ldr	x8, [x20, #0x8]
100ba151c:     	ldr	x8, [x8, #0x30]
100ba1520:     	mov	x0, x20
100ba1524:     	blr	x8
100ba1528:     	tbnz	w22, #0x0, 0x100ba1450 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2a4>
100ba152c:     	ldr	q0, [x26, #0x60]
100ba1530:     	stur	q0, [x29, #-0xa0]
100ba1534:     	ldr	x8, [x26, #0x70]
100ba1538:     	stur	x8, [x29, #-0x90]
100ba153c:     	stp	xzr, xzr, [x26, #0x68]
100ba1540:     	str	xzr, [x26, #0x60]
100ba1544:     	mov	w1, #0x32               ; =50
100ba1548:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba154c:     	ldr	q0, [x26, #0x60]
100ba1550:     	stur	q0, [x29, #-0xa0]
100ba1554:     	ldr	x8, [x26, #0x70]
100ba1558:     	stur	x8, [x29, #-0x90]
100ba155c:     	stp	xzr, xzr, [x26, #0x68]
100ba1560:     	str	xzr, [x26, #0x60]
100ba1564:     	mov	w1, #0x33               ; =51
100ba1568:     	ldr	x22, [sp, #0x120]
100ba156c:     	ldur	x9, [x29, #-0xc8]
100ba1570:     	ldur	x21, [x29, #-0x90]
100ba1574:     	cbz	x21, 0x100ba15ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x400>
100ba1578:     	ldr	x8, [x21, #0x18]
100ba157c:     	cmp	x8, x28
100ba1580:     	b.eq	0x100ba15e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x438>
100ba1584:     	mov	x0, x28
100ba1588:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba158c:     	mov	x20, x0
100ba1590:     	str	x21, [x0, #0x10]
100ba1594:     	ldr	x8, [x21]
100ba1598:     	add	x8, x8, #0x1
100ba159c:     	str	x8, [x21]
100ba15a0:     	ldur	x0, [x29, #-0x90]
100ba15a4:     	cbnz	x0, 0x100ba15c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x414>
100ba15a8:     	b	0x100ba15dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x430>
100ba15ac:     	mov	x0, x28
100ba15b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba15b4:     	mov	x20, x0
100ba15b8:     	ldur	x0, [x29, #-0x90]
100ba15bc:     	cbz	x0, 0x100ba15dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x430>
100ba15c0:     	ldr	x8, [x0]
100ba15c4:     	subs	x8, x8, #0x1
100ba15c8:     	str	x8, [x0]
100ba15cc:     	b.ne	0x100ba15dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x430>
100ba15d0:     	ldr	x8, [x0, #0x8]
100ba15d4:     	ldr	x8, [x8, #0x30]
100ba15d8:     	blr	x8
100ba15dc:     	stur	x20, [x29, #-0x90]
100ba15e0:     	ldur	x9, [x29, #-0xc8]
100ba15e4:     	ldp	x21, x8, [sp, #0x128]
100ba15e8:     	stp	x19, x8, [sp, #0xf8]
100ba15ec:     	stp	x21, x22, [sp, #0xe8]
100ba15f0:     	ldp	x10, x8, [sp, #0x180]
100ba15f4:     	stp	x8, x10, [sp, #0xd8]
100ba15f8:     	ldp	x10, x8, [sp, #0x190]
100ba15fc:     	stp	x8, x10, [sp, #0xc8]
100ba1600:     	ldp	x10, x8, [sp, #0x1a0]
100ba1604:     	stp	x8, x10, [sp, #0xb8]
100ba1608:     	ldp	x10, x8, [sp, #0x1b0]
100ba160c:     	stp	x8, x10, [sp, #0xa8]
100ba1610:     	ldur	x8, [x29, #-0x100]
100ba1614:     	stp	x27, x8, [sp, #0x98]
100ba1618:     	ldp	x11, x10, [sp, #0x170]
100ba161c:     	stp	x10, x9, [sp, #0x88]
100ba1620:     	ldp	x10, x9, [sp, #0x160]
100ba1624:     	stp	x9, x11, [sp, #0x78]
100ba1628:     	ldp	x11, x9, [sp, #0x150]
100ba162c:     	stp	x9, x10, [sp, #0x68]
100ba1630:     	ldp	x10, x9, [sp, #0x140]
100ba1634:     	stp	x9, x11, [sp, #0x58]
100ba1638:     	ldr	x8, [sp, #0x138]
100ba163c:     	stp	x8, x10, [sp, #0x48]
100ba1640:     	ldur	x8, [x29, #-0xf8]
100ba1644:     	str	x8, [sp, #0x40]
100ba1648:     	ldur	x8, [x29, #-0xf0]
100ba164c:     	str	x8, [sp, #0x38]
100ba1650:     	ldur	x8, [x29, #-0xe8]
100ba1654:     	str	x8, [sp, #0x30]
100ba1658:     	ldur	x8, [x29, #-0xe0]
100ba165c:     	str	x8, [sp, #0x28]
100ba1660:     	ldur	x8, [x29, #-0xd8]
100ba1664:     	str	x8, [sp, #0x20]
100ba1668:     	ldur	x8, [x29, #-0xd0]
100ba166c:     	stp	x23, x8, [sp, #0x10]
100ba1670:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100ba1674:     	add	x1, x1, #0x7f4
100ba1678:     	stp	x25, x24, [sp]
100ba167c:     	mov	x0, x28
100ba1680:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba1684:     	adrp	x9, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1688:     	ldr	x0, [x9, #0x1b0]
100ba168c:     	cmp	x28, x0
100ba1690:     	b.ne	0x100ba16b8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x50c>
100ba1694:     	ldr	x8, [x0]
100ba1698:     	subs	x8, x8, #0x1
100ba169c:     	str	x8, [x0]
100ba16a0:     	b.ne	0x100ba16b4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x508>
100ba16a4:     	ldr	x8, [x0, #0x8]
100ba16a8:     	ldr	x8, [x8, #0x30]
100ba16ac:     	blr	x8
100ba16b0:     	adrp	x9, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba16b4:     	str	xzr, [x9, #0x1b0]
100ba16b8:     	ldr	x8, [x26, #0x38]
100ba16bc:     	ldr	x9, [x8, #0x8]
100ba16c0:     	ldp	x20, x9, [x9, #0x28]
100ba16c4:     	str	x9, [x8, #0x8]
100ba16c8:     	mov	w8, #-0x1               ; =-1
100ba16cc:     	str	w8, [x20, #0x40]
100ba16d0:     	ldr	x0, [x20, #0x10]
100ba16d4:     	cbz	x0, 0x100ba16ec <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x540>
100ba16d8:     	str	xzr, [x20, #0x10]
100ba16dc:     	ldr	x8, [x0]
100ba16e0:     	subs	x8, x8, #0x1
100ba16e4:     	str	x8, [x0]
100ba16e8:     	b.eq	0x100ba1e84 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xcd8>
100ba16ec:     	ldr	x8, [x20]
100ba16f0:     	subs	x8, x8, #0x1
100ba16f4:     	str	x8, [x20]
100ba16f8:     	ldr	x28, [sp, #0x1a8]
100ba16fc:     	b.ne	0x100ba1710 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x564>
100ba1700:     	ldr	x8, [x20, #0x8]
100ba1704:     	ldr	x8, [x8, #0x30]
100ba1708:     	mov	x0, x20
100ba170c:     	blr	x8
100ba1710:     	str	xzr, [x20, #0x88]
100ba1714:     	ldur	q0, [x29, #-0xa0]
100ba1718:     	stur	q0, [x29, #-0xc0]
100ba171c:     	ldur	x8, [x29, #-0x90]
100ba1720:     	stur	x8, [x29, #-0xb0]
100ba1724:     	stp	xzr, xzr, [x29, #-0xa0]
100ba1728:     	stur	xzr, [x29, #-0x90]
100ba172c:     	ldr	x8, [x27]
100ba1730:     	subs	x8, x8, #0x1
100ba1734:     	str	x8, [x27]
100ba1738:     	b.eq	0x100ba1a70 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x8c4>
100ba173c:     	ldr	x0, [sp, #0x130]
100ba1740:     	ldr	x8, [x0]
100ba1744:     	subs	x8, x8, #0x1
100ba1748:     	str	x8, [x0]
100ba174c:     	b.eq	0x100ba1a94 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x8e8>
100ba1750:     	ldur	q0, [x29, #-0xc0]
100ba1754:     	stur	q0, [x29, #-0xa0]
100ba1758:     	ldur	x8, [x29, #-0xb0]
100ba175c:     	stur	x8, [x29, #-0x90]
100ba1760:     	ldr	x8, [x25]
100ba1764:     	subs	x8, x8, #0x1
100ba1768:     	str	x8, [x25]
100ba176c:     	ldr	x27, [sp, #0x1a0]
100ba1770:     	b.eq	0x100ba1aa4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x8f8>
100ba1774:     	ldr	x8, [x24]
100ba1778:     	subs	x8, x8, #0x1
100ba177c:     	str	x8, [x24]
100ba1780:     	b.eq	0x100ba1ac4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x918>
100ba1784:     	ldr	x8, [x23]
100ba1788:     	subs	x8, x8, #0x1
100ba178c:     	str	x8, [x23]
100ba1790:     	ldr	x25, [sp, #0x198]
100ba1794:     	b.eq	0x100ba1ae8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x93c>
100ba1798:     	ldur	x0, [x29, #-0xd0]
100ba179c:     	ldr	x8, [x0]
100ba17a0:     	subs	x8, x8, #0x1
100ba17a4:     	str	x8, [x0]
100ba17a8:     	ldr	x24, [sp, #0x190]
100ba17ac:     	b.eq	0x100ba1b10 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x964>
100ba17b0:     	ldur	x0, [x29, #-0xd8]
100ba17b4:     	ldr	x8, [x0]
100ba17b8:     	subs	x8, x8, #0x1
100ba17bc:     	str	x8, [x0]
100ba17c0:     	ldp	x20, x23, [sp, #0x180]
100ba17c4:     	b.eq	0x100ba1b34 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x988>
100ba17c8:     	ldur	x0, [x29, #-0xe0]
100ba17cc:     	ldr	x8, [x0]
100ba17d0:     	subs	x8, x8, #0x1
100ba17d4:     	str	x8, [x0]
100ba17d8:     	b.eq	0x100ba1b54 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x9a8>
100ba17dc:     	ldur	x0, [x29, #-0xe8]
100ba17e0:     	ldr	x8, [x0]
100ba17e4:     	subs	x8, x8, #0x1
100ba17e8:     	str	x8, [x0]
100ba17ec:     	b.eq	0x100ba1b74 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x9c8>
100ba17f0:     	ldur	x0, [x29, #-0xf0]
100ba17f4:     	ldr	x8, [x0]
100ba17f8:     	subs	x8, x8, #0x1
100ba17fc:     	str	x8, [x0]
100ba1800:     	b.eq	0x100ba1b94 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x9e8>
100ba1804:     	ldur	x0, [x29, #-0xf8]
100ba1808:     	ldr	x8, [x0]
100ba180c:     	subs	x8, x8, #0x1
100ba1810:     	str	x8, [x0]
100ba1814:     	b.eq	0x100ba1bb4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xa08>
100ba1818:     	ldr	x0, [sp, #0x138]
100ba181c:     	ldr	x8, [x0]
100ba1820:     	subs	x8, x8, #0x1
100ba1824:     	str	x8, [x0]
100ba1828:     	b.eq	0x100ba1bd4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xa28>
100ba182c:     	ldr	x0, [sp, #0x140]
100ba1830:     	ldr	x8, [x0]
100ba1834:     	subs	x8, x8, #0x1
100ba1838:     	str	x8, [x0]
100ba183c:     	b.eq	0x100ba1bf4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xa48>
100ba1840:     	ldr	x0, [sp, #0x148]
100ba1844:     	ldr	x8, [x0]
100ba1848:     	subs	x8, x8, #0x1
100ba184c:     	str	x8, [x0]
100ba1850:     	b.eq	0x100ba1c14 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xa68>
100ba1854:     	ldr	x0, [sp, #0x150]
100ba1858:     	ldr	x8, [x0]
100ba185c:     	subs	x8, x8, #0x1
100ba1860:     	str	x8, [x0]
100ba1864:     	b.eq	0x100ba1c34 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xa88>
100ba1868:     	ldr	x0, [sp, #0x158]
100ba186c:     	ldr	x8, [x0]
100ba1870:     	subs	x8, x8, #0x1
100ba1874:     	str	x8, [x0]
100ba1878:     	b.eq	0x100ba1c54 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xaa8>
100ba187c:     	ldr	x0, [sp, #0x160]
100ba1880:     	ldr	x8, [x0]
100ba1884:     	subs	x8, x8, #0x1
100ba1888:     	str	x8, [x0]
100ba188c:     	b.eq	0x100ba1c74 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xac8>
100ba1890:     	ldr	x0, [sp, #0x168]
100ba1894:     	ldr	x8, [x0]
100ba1898:     	subs	x8, x8, #0x1
100ba189c:     	str	x8, [x0]
100ba18a0:     	b.eq	0x100ba1c94 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xae8>
100ba18a4:     	ldr	x0, [sp, #0x170]
100ba18a8:     	ldr	x8, [x0]
100ba18ac:     	subs	x8, x8, #0x1
100ba18b0:     	str	x8, [x0]
100ba18b4:     	b.eq	0x100ba1cb4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xb08>
100ba18b8:     	ldr	x0, [sp, #0x178]
100ba18bc:     	ldr	x8, [x0]
100ba18c0:     	subs	x8, x8, #0x1
100ba18c4:     	str	x8, [x0]
100ba18c8:     	b.eq	0x100ba1cd4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xb28>
100ba18cc:     	ldur	x0, [x29, #-0xc8]
100ba18d0:     	ldr	x8, [x0]
100ba18d4:     	subs	x8, x8, #0x1
100ba18d8:     	str	x8, [x0]
100ba18dc:     	b.eq	0x100ba1cf4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xb48>
100ba18e0:     	ldur	x0, [x29, #-0x100]
100ba18e4:     	ldr	x8, [x0]
100ba18e8:     	subs	x8, x8, #0x1
100ba18ec:     	str	x8, [x0]
100ba18f0:     	b.eq	0x100ba1d14 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xb68>
100ba18f4:     	ldr	x0, [sp, #0x1b8]
100ba18f8:     	ldr	x8, [x0]
100ba18fc:     	subs	x8, x8, #0x1
100ba1900:     	str	x8, [x0]
100ba1904:     	b.eq	0x100ba1d34 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xb88>
100ba1908:     	ldr	x0, [sp, #0x1b0]
100ba190c:     	ldr	x8, [x0]
100ba1910:     	subs	x8, x8, #0x1
100ba1914:     	str	x8, [x0]
100ba1918:     	b.eq	0x100ba1d54 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xba8>
100ba191c:     	ldr	x8, [x28]
100ba1920:     	subs	x8, x8, #0x1
100ba1924:     	str	x8, [x28]
100ba1928:     	b.eq	0x100ba1d70 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xbc4>
100ba192c:     	ldr	x8, [x27]
100ba1930:     	subs	x8, x8, #0x1
100ba1934:     	str	x8, [x27]
100ba1938:     	b.eq	0x100ba1d90 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xbe4>
100ba193c:     	ldr	x8, [x25]
100ba1940:     	subs	x8, x8, #0x1
100ba1944:     	str	x8, [x25]
100ba1948:     	b.eq	0x100ba1db0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xc04>
100ba194c:     	ldr	x8, [x24]
100ba1950:     	subs	x8, x8, #0x1
100ba1954:     	str	x8, [x24]
100ba1958:     	b.eq	0x100ba1dd0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xc24>
100ba195c:     	ldr	x8, [x23]
100ba1960:     	subs	x8, x8, #0x1
100ba1964:     	str	x8, [x23]
100ba1968:     	b.eq	0x100ba1df0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xc44>
100ba196c:     	ldr	x8, [x20]
100ba1970:     	subs	x8, x8, #0x1
100ba1974:     	str	x8, [x20]
100ba1978:     	b.eq	0x100ba1e10 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xc64>
100ba197c:     	ldr	x8, [x21]
100ba1980:     	subs	x8, x8, #0x1
100ba1984:     	str	x8, [x21]
100ba1988:     	b.eq	0x100ba1e30 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xc84>
100ba198c:     	ldr	x8, [x22]
100ba1990:     	subs	x8, x8, #0x1
100ba1994:     	str	x8, [x22]
100ba1998:     	b.eq	0x100ba1e50 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xca4>
100ba199c:     	ldr	x8, [x19]
100ba19a0:     	subs	x8, x8, #0x1
100ba19a4:     	str	x8, [x19]
100ba19a8:     	b.eq	0x100ba1e70 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xcc4>
100ba19ac:     	ldur	x8, [x29, #-0x90]
100ba19b0:     	ldp	x0, x20, [x26, #0x60]
100ba19b4:     	ldr	x19, [x26, #0x70]
100ba19b8:     	ldur	q0, [x29, #-0xa0]
100ba19bc:     	str	q0, [x26, #0x60]
100ba19c0:     	str	x8, [x26, #0x70]
100ba19c4:     	cbz	x0, 0x100ba19e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x838>
100ba19c8:     	ldr	x8, [x0]
100ba19cc:     	subs	x8, x8, #0x1
100ba19d0:     	str	x8, [x0]
100ba19d4:     	b.ne	0x100ba19e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x838>
100ba19d8:     	ldr	x8, [x0, #0x8]
100ba19dc:     	ldr	x8, [x8, #0x30]
100ba19e0:     	blr	x8
100ba19e4:     	cbz	x20, 0x100ba1a08 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x85c>
100ba19e8:     	ldr	x8, [x20]
100ba19ec:     	subs	x8, x8, #0x1
100ba19f0:     	str	x8, [x20]
100ba19f4:     	b.ne	0x100ba1a08 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x85c>
100ba19f8:     	ldr	x8, [x20, #0x8]
100ba19fc:     	ldr	x8, [x8, #0x30]
100ba1a00:     	mov	x0, x20
100ba1a04:     	blr	x8
100ba1a08:     	mov	x0, #0x0                ; =0
100ba1a0c:     	cbz	x19, 0x100ba1a38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x88c>
100ba1a10:     	ldr	x8, [x19]
100ba1a14:     	subs	x8, x8, #0x1
100ba1a18:     	str	x8, [x19]
100ba1a1c:     	b.ne	0x100ba1a38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x88c>
100ba1a20:     	ldr	x8, [x19, #0x8]
100ba1a24:     	ldr	x8, [x8, #0x30]
100ba1a28:     	mov	x20, x0
100ba1a2c:     	mov	x0, x19
100ba1a30:     	blr	x8
100ba1a34:     	mov	x0, x20
100ba1a38:     	ldur	x8, [x29, #-0x60]
100ba1a3c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba1a40:     	ldr	x9, [x9, #0x10]
100ba1a44:     	ldr	x9, [x9]
100ba1a48:     	cmp	x9, x8
100ba1a4c:     	b.ne	0x100ba2540 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1394>
100ba1a50:     	add	sp, sp, #0x270
100ba1a54:     	ldp	x29, x30, [sp, #0x50]
100ba1a58:     	ldp	x20, x19, [sp, #0x40]
100ba1a5c:     	ldp	x22, x21, [sp, #0x30]
100ba1a60:     	ldp	x24, x23, [sp, #0x20]
100ba1a64:     	ldp	x26, x25, [sp, #0x10]
100ba1a68:     	ldp	x28, x27, [sp], #0x60
100ba1a6c:     	ret
100ba1a70:     	ldr	x8, [x27, #0x8]
100ba1a74:     	ldr	x8, [x8, #0x30]
100ba1a78:     	mov	x0, x27
100ba1a7c:     	blr	x8
100ba1a80:     	ldr	x0, [sp, #0x130]
100ba1a84:     	ldr	x8, [x0]
100ba1a88:     	subs	x8, x8, #0x1
100ba1a8c:     	str	x8, [x0]
100ba1a90:     	b.ne	0x100ba1750 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x5a4>
100ba1a94:     	ldr	x8, [x0, #0x8]
100ba1a98:     	ldr	x8, [x8, #0x30]
100ba1a9c:     	blr	x8
100ba1aa0:     	b	0x100ba1750 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x5a4>
100ba1aa4:     	ldr	x8, [x25, #0x8]
100ba1aa8:     	ldr	x8, [x8, #0x30]
100ba1aac:     	mov	x0, x25
100ba1ab0:     	blr	x8
100ba1ab4:     	ldr	x8, [x24]
100ba1ab8:     	subs	x8, x8, #0x1
100ba1abc:     	str	x8, [x24]
100ba1ac0:     	b.ne	0x100ba1784 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x5d8>
100ba1ac4:     	ldr	x8, [x24, #0x8]
100ba1ac8:     	ldr	x8, [x8, #0x30]
100ba1acc:     	mov	x0, x24
100ba1ad0:     	blr	x8
100ba1ad4:     	ldr	x8, [x23]
100ba1ad8:     	subs	x8, x8, #0x1
100ba1adc:     	str	x8, [x23]
100ba1ae0:     	ldr	x25, [sp, #0x198]
100ba1ae4:     	b.ne	0x100ba1798 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x5ec>
100ba1ae8:     	ldr	x8, [x23, #0x8]
100ba1aec:     	ldr	x8, [x8, #0x30]
100ba1af0:     	mov	x0, x23
100ba1af4:     	blr	x8
100ba1af8:     	ldur	x0, [x29, #-0xd0]
100ba1afc:     	ldr	x8, [x0]
100ba1b00:     	subs	x8, x8, #0x1
100ba1b04:     	str	x8, [x0]
100ba1b08:     	ldr	x24, [sp, #0x190]
100ba1b0c:     	b.ne	0x100ba17b0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x604>
100ba1b10:     	ldr	x8, [x0, #0x8]
100ba1b14:     	ldr	x8, [x8, #0x30]
100ba1b18:     	blr	x8
100ba1b1c:     	ldur	x0, [x29, #-0xd8]
100ba1b20:     	ldr	x8, [x0]
100ba1b24:     	subs	x8, x8, #0x1
100ba1b28:     	str	x8, [x0]
100ba1b2c:     	ldp	x20, x23, [sp, #0x180]
100ba1b30:     	b.ne	0x100ba17c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x61c>
100ba1b34:     	ldr	x8, [x0, #0x8]
100ba1b38:     	ldr	x8, [x8, #0x30]
100ba1b3c:     	blr	x8
100ba1b40:     	ldur	x0, [x29, #-0xe0]
100ba1b44:     	ldr	x8, [x0]
100ba1b48:     	subs	x8, x8, #0x1
100ba1b4c:     	str	x8, [x0]
100ba1b50:     	b.ne	0x100ba17dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x630>
100ba1b54:     	ldr	x8, [x0, #0x8]
100ba1b58:     	ldr	x8, [x8, #0x30]
100ba1b5c:     	blr	x8
100ba1b60:     	ldur	x0, [x29, #-0xe8]
100ba1b64:     	ldr	x8, [x0]
100ba1b68:     	subs	x8, x8, #0x1
100ba1b6c:     	str	x8, [x0]
100ba1b70:     	b.ne	0x100ba17f0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x644>
100ba1b74:     	ldr	x8, [x0, #0x8]
100ba1b78:     	ldr	x8, [x8, #0x30]
100ba1b7c:     	blr	x8
100ba1b80:     	ldur	x0, [x29, #-0xf0]
100ba1b84:     	ldr	x8, [x0]
100ba1b88:     	subs	x8, x8, #0x1
100ba1b8c:     	str	x8, [x0]
100ba1b90:     	b.ne	0x100ba1804 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x658>
100ba1b94:     	ldr	x8, [x0, #0x8]
100ba1b98:     	ldr	x8, [x8, #0x30]
100ba1b9c:     	blr	x8
100ba1ba0:     	ldur	x0, [x29, #-0xf8]
100ba1ba4:     	ldr	x8, [x0]
100ba1ba8:     	subs	x8, x8, #0x1
100ba1bac:     	str	x8, [x0]
100ba1bb0:     	b.ne	0x100ba1818 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x66c>
100ba1bb4:     	ldr	x8, [x0, #0x8]
100ba1bb8:     	ldr	x8, [x8, #0x30]
100ba1bbc:     	blr	x8
100ba1bc0:     	ldr	x0, [sp, #0x138]
100ba1bc4:     	ldr	x8, [x0]
100ba1bc8:     	subs	x8, x8, #0x1
100ba1bcc:     	str	x8, [x0]
100ba1bd0:     	b.ne	0x100ba182c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x680>
100ba1bd4:     	ldr	x8, [x0, #0x8]
100ba1bd8:     	ldr	x8, [x8, #0x30]
100ba1bdc:     	blr	x8
100ba1be0:     	ldr	x0, [sp, #0x140]
100ba1be4:     	ldr	x8, [x0]
100ba1be8:     	subs	x8, x8, #0x1
100ba1bec:     	str	x8, [x0]
100ba1bf0:     	b.ne	0x100ba1840 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x694>
100ba1bf4:     	ldr	x8, [x0, #0x8]
100ba1bf8:     	ldr	x8, [x8, #0x30]
100ba1bfc:     	blr	x8
100ba1c00:     	ldr	x0, [sp, #0x148]
100ba1c04:     	ldr	x8, [x0]
100ba1c08:     	subs	x8, x8, #0x1
100ba1c0c:     	str	x8, [x0]
100ba1c10:     	b.ne	0x100ba1854 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x6a8>
100ba1c14:     	ldr	x8, [x0, #0x8]
100ba1c18:     	ldr	x8, [x8, #0x30]
100ba1c1c:     	blr	x8
100ba1c20:     	ldr	x0, [sp, #0x150]
100ba1c24:     	ldr	x8, [x0]
100ba1c28:     	subs	x8, x8, #0x1
100ba1c2c:     	str	x8, [x0]
100ba1c30:     	b.ne	0x100ba1868 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x6bc>
100ba1c34:     	ldr	x8, [x0, #0x8]
100ba1c38:     	ldr	x8, [x8, #0x30]
100ba1c3c:     	blr	x8
100ba1c40:     	ldr	x0, [sp, #0x158]
100ba1c44:     	ldr	x8, [x0]
100ba1c48:     	subs	x8, x8, #0x1
100ba1c4c:     	str	x8, [x0]
100ba1c50:     	b.ne	0x100ba187c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x6d0>
100ba1c54:     	ldr	x8, [x0, #0x8]
100ba1c58:     	ldr	x8, [x8, #0x30]
100ba1c5c:     	blr	x8
100ba1c60:     	ldr	x0, [sp, #0x160]
100ba1c64:     	ldr	x8, [x0]
100ba1c68:     	subs	x8, x8, #0x1
100ba1c6c:     	str	x8, [x0]
100ba1c70:     	b.ne	0x100ba1890 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x6e4>
100ba1c74:     	ldr	x8, [x0, #0x8]
100ba1c78:     	ldr	x8, [x8, #0x30]
100ba1c7c:     	blr	x8
100ba1c80:     	ldr	x0, [sp, #0x168]
100ba1c84:     	ldr	x8, [x0]
100ba1c88:     	subs	x8, x8, #0x1
100ba1c8c:     	str	x8, [x0]
100ba1c90:     	b.ne	0x100ba18a4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x6f8>
100ba1c94:     	ldr	x8, [x0, #0x8]
100ba1c98:     	ldr	x8, [x8, #0x30]
100ba1c9c:     	blr	x8
100ba1ca0:     	ldr	x0, [sp, #0x170]
100ba1ca4:     	ldr	x8, [x0]
100ba1ca8:     	subs	x8, x8, #0x1
100ba1cac:     	str	x8, [x0]
100ba1cb0:     	b.ne	0x100ba18b8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x70c>
100ba1cb4:     	ldr	x8, [x0, #0x8]
100ba1cb8:     	ldr	x8, [x8, #0x30]
100ba1cbc:     	blr	x8
100ba1cc0:     	ldr	x0, [sp, #0x178]
100ba1cc4:     	ldr	x8, [x0]
100ba1cc8:     	subs	x8, x8, #0x1
100ba1ccc:     	str	x8, [x0]
100ba1cd0:     	b.ne	0x100ba18cc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x720>
100ba1cd4:     	ldr	x8, [x0, #0x8]
100ba1cd8:     	ldr	x8, [x8, #0x30]
100ba1cdc:     	blr	x8
100ba1ce0:     	ldur	x0, [x29, #-0xc8]
100ba1ce4:     	ldr	x8, [x0]
100ba1ce8:     	subs	x8, x8, #0x1
100ba1cec:     	str	x8, [x0]
100ba1cf0:     	b.ne	0x100ba18e0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x734>
100ba1cf4:     	ldr	x8, [x0, #0x8]
100ba1cf8:     	ldr	x8, [x8, #0x30]
100ba1cfc:     	blr	x8
100ba1d00:     	ldur	x0, [x29, #-0x100]
100ba1d04:     	ldr	x8, [x0]
100ba1d08:     	subs	x8, x8, #0x1
100ba1d0c:     	str	x8, [x0]
100ba1d10:     	b.ne	0x100ba18f4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x748>
100ba1d14:     	ldr	x8, [x0, #0x8]
100ba1d18:     	ldr	x8, [x8, #0x30]
100ba1d1c:     	blr	x8
100ba1d20:     	ldr	x0, [sp, #0x1b8]
100ba1d24:     	ldr	x8, [x0]
100ba1d28:     	subs	x8, x8, #0x1
100ba1d2c:     	str	x8, [x0]
100ba1d30:     	b.ne	0x100ba1908 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x75c>
100ba1d34:     	ldr	x8, [x0, #0x8]
100ba1d38:     	ldr	x8, [x8, #0x30]
100ba1d3c:     	blr	x8
100ba1d40:     	ldr	x0, [sp, #0x1b0]
100ba1d44:     	ldr	x8, [x0]
100ba1d48:     	subs	x8, x8, #0x1
100ba1d4c:     	str	x8, [x0]
100ba1d50:     	b.ne	0x100ba191c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x770>
100ba1d54:     	ldr	x8, [x0, #0x8]
100ba1d58:     	ldr	x8, [x8, #0x30]
100ba1d5c:     	blr	x8
100ba1d60:     	ldr	x8, [x28]
100ba1d64:     	subs	x8, x8, #0x1
100ba1d68:     	str	x8, [x28]
100ba1d6c:     	b.ne	0x100ba192c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x780>
100ba1d70:     	ldr	x8, [x28, #0x8]
100ba1d74:     	ldr	x8, [x8, #0x30]
100ba1d78:     	mov	x0, x28
100ba1d7c:     	blr	x8
100ba1d80:     	ldr	x8, [x27]
100ba1d84:     	subs	x8, x8, #0x1
100ba1d88:     	str	x8, [x27]
100ba1d8c:     	b.ne	0x100ba193c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x790>
100ba1d90:     	ldr	x8, [x27, #0x8]
100ba1d94:     	ldr	x8, [x8, #0x30]
100ba1d98:     	mov	x0, x27
100ba1d9c:     	blr	x8
100ba1da0:     	ldr	x8, [x25]
100ba1da4:     	subs	x8, x8, #0x1
100ba1da8:     	str	x8, [x25]
100ba1dac:     	b.ne	0x100ba194c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7a0>
100ba1db0:     	ldr	x8, [x25, #0x8]
100ba1db4:     	ldr	x8, [x8, #0x30]
100ba1db8:     	mov	x0, x25
100ba1dbc:     	blr	x8
100ba1dc0:     	ldr	x8, [x24]
100ba1dc4:     	subs	x8, x8, #0x1
100ba1dc8:     	str	x8, [x24]
100ba1dcc:     	b.ne	0x100ba195c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7b0>
100ba1dd0:     	ldr	x8, [x24, #0x8]
100ba1dd4:     	ldr	x8, [x8, #0x30]
100ba1dd8:     	mov	x0, x24
100ba1ddc:     	blr	x8
100ba1de0:     	ldr	x8, [x23]
100ba1de4:     	subs	x8, x8, #0x1
100ba1de8:     	str	x8, [x23]
100ba1dec:     	b.ne	0x100ba196c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7c0>
100ba1df0:     	ldr	x8, [x23, #0x8]
100ba1df4:     	ldr	x8, [x8, #0x30]
100ba1df8:     	mov	x0, x23
100ba1dfc:     	blr	x8
100ba1e00:     	ldr	x8, [x20]
100ba1e04:     	subs	x8, x8, #0x1
100ba1e08:     	str	x8, [x20]
100ba1e0c:     	b.ne	0x100ba197c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7d0>
100ba1e10:     	ldr	x8, [x20, #0x8]
100ba1e14:     	ldr	x8, [x8, #0x30]
100ba1e18:     	mov	x0, x20
100ba1e1c:     	blr	x8
100ba1e20:     	ldr	x8, [x21]
100ba1e24:     	subs	x8, x8, #0x1
100ba1e28:     	str	x8, [x21]
100ba1e2c:     	b.ne	0x100ba198c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7e0>
100ba1e30:     	ldr	x8, [x21, #0x8]
100ba1e34:     	ldr	x8, [x8, #0x30]
100ba1e38:     	mov	x0, x21
100ba1e3c:     	blr	x8
100ba1e40:     	ldr	x8, [x22]
100ba1e44:     	subs	x8, x8, #0x1
100ba1e48:     	str	x8, [x22]
100ba1e4c:     	b.ne	0x100ba199c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x7f0>
100ba1e50:     	ldr	x8, [x22, #0x8]
100ba1e54:     	ldr	x8, [x8, #0x30]
100ba1e58:     	mov	x0, x22
100ba1e5c:     	blr	x8
100ba1e60:     	ldr	x8, [x19]
100ba1e64:     	subs	x8, x8, #0x1
100ba1e68:     	str	x8, [x19]
100ba1e6c:     	b.ne	0x100ba19ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x800>
100ba1e70:     	ldr	x8, [x19, #0x8]
100ba1e74:     	ldr	x8, [x8, #0x30]
100ba1e78:     	mov	x0, x19
100ba1e7c:     	blr	x8
100ba1e80:     	b	0x100ba19ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x800>
100ba1e84:     	ldr	x8, [x0, #0x8]
100ba1e88:     	ldr	x8, [x8, #0x30]
100ba1e8c:     	blr	x8
100ba1e90:     	ldr	x8, [x20]
100ba1e94:     	subs	x8, x8, #0x1
100ba1e98:     	str	x8, [x20]
100ba1e9c:     	ldr	x28, [sp, #0x1a8]
100ba1ea0:     	b.ne	0x100ba1710 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x564>
100ba1ea4:     	b	0x100ba1700 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x554>
100ba1ea8:     	ldr	q0, [x26, #0x60]
100ba1eac:     	stur	q0, [x29, #-0xa0]
100ba1eb0:     	ldr	x8, [x26, #0x70]
100ba1eb4:     	stur	x8, [x29, #-0x90]
100ba1eb8:     	stp	xzr, xzr, [x26, #0x68]
100ba1ebc:     	str	xzr, [x26, #0x60]
100ba1ec0:     	mov	w1, #0x34               ; =52
100ba1ec4:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba1ec8:     	ldr	q0, [x26, #0x60]
100ba1ecc:     	stur	q0, [x29, #-0xa0]
100ba1ed0:     	ldr	x8, [x26, #0x70]
100ba1ed4:     	stur	x8, [x29, #-0x90]
100ba1ed8:     	stp	xzr, xzr, [x26, #0x68]
100ba1edc:     	str	xzr, [x26, #0x60]
100ba1ee0:     	mov	w1, #0x35               ; =53
100ba1ee4:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba1ee8:     	ldr	x9, [x8, #0x70]
100ba1eec:     	cbz	x9, 0x100ba1f04 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd58>
100ba1ef0:     	ldr	x9, [x9]
100ba1ef4:     	cbz	x9, 0x100ba1f04 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd58>
100ba1ef8:     	mov	x0, x20
100ba1efc:     	blr	x9
100ba1f00:     	b	0x100ba1f1c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd70>
100ba1f04:     	ldr	x8, [x8, #0x68]
100ba1f08:     	cbz	x8, 0x100ba1f24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd78>
100ba1f0c:     	ldr	x8, [x8]
100ba1f10:     	cbz	x8, 0x100ba1f24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd78>
100ba1f14:     	mov	x0, x20
100ba1f18:     	blr	x8
100ba1f1c:     	cmp	x0, #0x0
100ba1f20:     	b.le	0x100ba1f34 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xd88>
100ba1f24:     	ldr	x8, [x20]
100ba1f28:     	add	x8, x8, #0x1
100ba1f2c:     	str	x8, [x20]
100ba1f30:     	b	0x100ba1f70 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xdc4>
100ba1f34:     	cbnz	x0, 0x100ba205c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xeb0>
100ba1f38:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1f3c:     	add	x8, x8, #0xf0
100ba1f40:     	ldp	x1, x2, [x8, #0x198]
100ba1f44:     	ldr	x3, [x8]
100ba1f48:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba1f4c:     	ldr	x7, [x8, #0xc80]
100ba1f50:     	movi.2d	v0, #0000000000000000
100ba1f54:     	stp	q0, q0, [sp]
100ba1f58:     	mov	x0, #0x0                ; =0
100ba1f5c:     	mov	x4, #0x0                ; =0
100ba1f60:     	mov	x5, #0x0                ; =0
100ba1f64:     	mov	x6, #0x0                ; =0
100ba1f68:     	bl	0x102401f44 <_Nuitka_Function_New>
100ba1f6c:     	mov	x20, x0
100ba1f70:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1f74:     	ldr	x2, [x8, #0x298]
100ba1f78:     	mov	x0, x26
100ba1f7c:     	mov	x1, x25
100ba1f80:     	mov	x3, x20
100ba1f84:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1f88:     	ldr	x8, [x20]
100ba1f8c:     	subs	x8, x8, #0x1
100ba1f90:     	str	x8, [x20]
100ba1f94:     	b.ne	0x100ba1fb0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xe04>
100ba1f98:     	ldr	x8, [x20, #0x8]
100ba1f9c:     	ldr	x8, [x8, #0x30]
100ba1fa0:     	mov	x21, x0
100ba1fa4:     	mov	x0, x20
100ba1fa8:     	blr	x8
100ba1fac:     	mov	x0, x21
100ba1fb0:     	tbz	w0, #0x0, 0x100ba205c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xeb0>
100ba1fb4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1fb8:     	ldr	x2, [x8, #0x2a0]
100ba1fbc:     	mov	x0, x26
100ba1fc0:     	mov	x1, x25
100ba1fc4:     	ldur	x3, [x29, #-0xe0]
100ba1fc8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1fcc:     	tbz	w0, #0x0, 0x100ba207c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xed0>
100ba1fd0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1fd4:     	ldr	x2, [x8, #0x2a8]
100ba1fd8:     	mov	x0, x26
100ba1fdc:     	mov	x1, x25
100ba1fe0:     	ldur	x3, [x29, #-0xe8]
100ba1fe4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba1fe8:     	tbz	w0, #0x0, 0x100ba209c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xef0>
100ba1fec:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba1ff0:     	ldr	x2, [x8, #0x2b0]
100ba1ff4:     	mov	x0, x26
100ba1ff8:     	mov	x1, x25
100ba1ffc:     	ldur	x3, [x29, #-0xf0]
100ba2000:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2004:     	tbz	w0, #0x0, 0x100ba20bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xf10>
100ba2008:     	adrp	x21, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba200c:     	ldr	x2, [x21, #0x2b8]
100ba2010:     	mov	x0, x26
100ba2014:     	mov	x1, x25
100ba2018:     	ldur	x3, [x29, #-0xf8]
100ba201c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2020:     	tbz	w0, #0x0, 0x100ba20dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xf30>
100ba2024:     	ldur	x0, [x29, #-0x100]
100ba2028:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba202c:     	cmp	w0, #0x1
100ba2030:     	b.eq	0x100ba20fc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xf50>
100ba2034:     	cmn	w0, #0x1
100ba2038:     	b.ne	0x100ba2110 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xf64>
100ba203c:     	ldr	q0, [x26, #0x60]
100ba2040:     	stur	q0, [x29, #-0xa0]
100ba2044:     	ldr	x8, [x26, #0x70]
100ba2048:     	stur	x8, [x29, #-0x90]
100ba204c:     	stp	xzr, xzr, [x26, #0x68]
100ba2050:     	str	xzr, [x26, #0x60]
100ba2054:     	mov	w1, #0x3e               ; =62
100ba2058:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba205c:     	ldr	q0, [x26, #0x60]
100ba2060:     	stur	q0, [x29, #-0xa0]
100ba2064:     	ldr	x8, [x26, #0x70]
100ba2068:     	stur	x8, [x29, #-0x90]
100ba206c:     	stp	xzr, xzr, [x26, #0x68]
100ba2070:     	str	xzr, [x26, #0x60]
100ba2074:     	mov	w1, #0x36               ; =54
100ba2078:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba207c:     	ldr	q0, [x26, #0x60]
100ba2080:     	stur	q0, [x29, #-0xa0]
100ba2084:     	ldr	x8, [x26, #0x70]
100ba2088:     	stur	x8, [x29, #-0x90]
100ba208c:     	stp	xzr, xzr, [x26, #0x68]
100ba2090:     	str	xzr, [x26, #0x60]
100ba2094:     	mov	w1, #0x37               ; =55
100ba2098:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba209c:     	ldr	q0, [x26, #0x60]
100ba20a0:     	stur	q0, [x29, #-0xa0]
100ba20a4:     	ldr	x8, [x26, #0x70]
100ba20a8:     	stur	x8, [x29, #-0x90]
100ba20ac:     	stp	xzr, xzr, [x26, #0x68]
100ba20b0:     	str	xzr, [x26, #0x60]
100ba20b4:     	mov	w1, #0x3a               ; =58
100ba20b8:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba20bc:     	ldr	q0, [x26, #0x60]
100ba20c0:     	stur	q0, [x29, #-0xa0]
100ba20c4:     	ldr	x8, [x26, #0x70]
100ba20c8:     	stur	x8, [x29, #-0x90]
100ba20cc:     	stp	xzr, xzr, [x26, #0x68]
100ba20d0:     	str	xzr, [x26, #0x60]
100ba20d4:     	mov	w1, #0x3b               ; =59
100ba20d8:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba20dc:     	ldr	q0, [x26, #0x60]
100ba20e0:     	stur	q0, [x29, #-0xa0]
100ba20e4:     	ldr	x8, [x26, #0x70]
100ba20e8:     	stur	x8, [x29, #-0x90]
100ba20ec:     	stp	xzr, xzr, [x26, #0x68]
100ba20f0:     	str	xzr, [x26, #0x60]
100ba20f4:     	mov	w1, #0x3c               ; =60
100ba20f8:     	b	0x100ba156c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3c0>
100ba20fc:     	ldur	x20, [x29, #-0x100]
100ba2100:     	ldr	x8, [x20]
100ba2104:     	add	x8, x8, #0x1
100ba2108:     	str	x8, [x20]
100ba210c:     	b	0x100ba2118 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xf6c>
100ba2110:     	bl	0x100ba3710 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__2_lambda>
100ba2114:     	mov	x20, x0
100ba2118:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba211c:     	ldr	x2, [x8, #0x2c0]
100ba2120:     	mov	x0, x26
100ba2124:     	mov	x1, x25
100ba2128:     	mov	x3, x20
100ba212c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2130:     	mov	x22, x0
100ba2134:     	ldr	x8, [x20]
100ba2138:     	subs	x8, x8, #0x1
100ba213c:     	str	x8, [x20]
100ba2140:     	b.ne	0x100ba2154 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xfa8>
100ba2144:     	ldr	x8, [x20, #0x8]
100ba2148:     	ldr	x8, [x8, #0x30]
100ba214c:     	mov	x0, x20
100ba2150:     	blr	x8
100ba2154:     	tbz	w22, #0x0, 0x100ba2194 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0xfe8>
100ba2158:     	ldr	x20, [sp, #0x1b8]
100ba215c:     	mov	x0, x20
100ba2160:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba2164:     	cmp	w0, #0x1
100ba2168:     	b.eq	0x100ba21b4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1008>
100ba216c:     	cmn	w0, #0x1
100ba2170:     	b.ne	0x100ba21c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1018>
100ba2174:     	ldr	q0, [x26, #0x60]
100ba2178:     	stur	q0, [x29, #-0xa0]
100ba217c:     	ldr	x8, [x26, #0x70]
100ba2180:     	stur	x8, [x29, #-0x90]
100ba2184:     	stp	xzr, xzr, [x26, #0x68]
100ba2188:     	str	xzr, [x26, #0x60]
100ba218c:     	mov	w1, #0x41               ; =65
100ba2190:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2194:     	ldr	q0, [x26, #0x60]
100ba2198:     	stur	q0, [x29, #-0xa0]
100ba219c:     	ldr	x8, [x26, #0x70]
100ba21a0:     	stur	x8, [x29, #-0x90]
100ba21a4:     	stp	xzr, xzr, [x26, #0x68]
100ba21a8:     	str	xzr, [x26, #0x60]
100ba21ac:     	mov	w1, #0x3d               ; =61
100ba21b0:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba21b4:     	ldr	x8, [x20]
100ba21b8:     	add	x8, x8, #0x1
100ba21bc:     	str	x8, [x20]
100ba21c0:     	b	0x100ba21cc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1020>
100ba21c4:     	bl	0x100ba375c <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__3_lambda>
100ba21c8:     	mov	x20, x0
100ba21cc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba21d0:     	ldr	x2, [x8, #0x2c8]
100ba21d4:     	mov	x0, x26
100ba21d8:     	mov	x1, x25
100ba21dc:     	mov	x3, x20
100ba21e0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba21e4:     	ldr	x8, [x20]
100ba21e8:     	subs	x8, x8, #0x1
100ba21ec:     	str	x8, [x20]
100ba21f0:     	b.ne	0x100ba2214 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1068>
100ba21f4:     	ldr	x8, [x20, #0x8]
100ba21f8:     	ldr	x8, [x8, #0x30]
100ba21fc:     	mov	x22, x21
100ba2200:     	mov	x21, x0
100ba2204:     	mov	x0, x20
100ba2208:     	blr	x8
100ba220c:     	mov	x0, x21
100ba2210:     	mov	x21, x22
100ba2214:     	tbz	w0, #0x0, 0x100ba2254 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x10a8>
100ba2218:     	ldr	x20, [sp, #0x1b0]
100ba221c:     	mov	x0, x20
100ba2220:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba2224:     	cmp	w0, #0x1
100ba2228:     	b.eq	0x100ba2274 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x10c8>
100ba222c:     	cmn	w0, #0x1
100ba2230:     	b.ne	0x100ba2284 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x10d8>
100ba2234:     	ldr	q0, [x26, #0x60]
100ba2238:     	stur	q0, [x29, #-0xa0]
100ba223c:     	ldr	x8, [x26, #0x70]
100ba2240:     	stur	x8, [x29, #-0x90]
100ba2244:     	stp	xzr, xzr, [x26, #0x68]
100ba2248:     	str	xzr, [x26, #0x60]
100ba224c:     	mov	w1, #0x44               ; =68
100ba2250:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2254:     	ldr	q0, [x26, #0x60]
100ba2258:     	stur	q0, [x29, #-0xa0]
100ba225c:     	ldr	x8, [x26, #0x70]
100ba2260:     	stur	x8, [x29, #-0x90]
100ba2264:     	stp	xzr, xzr, [x26, #0x68]
100ba2268:     	str	xzr, [x26, #0x60]
100ba226c:     	mov	w1, #0x40               ; =64
100ba2270:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2274:     	ldr	x8, [x20]
100ba2278:     	add	x8, x8, #0x1
100ba227c:     	str	x8, [x20]
100ba2280:     	b	0x100ba228c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x10e0>
100ba2284:     	bl	0x100ba37a8 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__4_lambda>
100ba2288:     	mov	x20, x0
100ba228c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2290:     	ldr	x2, [x8, #0x2d0]
100ba2294:     	mov	x0, x26
100ba2298:     	mov	x1, x25
100ba229c:     	mov	x3, x20
100ba22a0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba22a4:     	mov	x22, x0
100ba22a8:     	ldr	x8, [x20]
100ba22ac:     	subs	x8, x8, #0x1
100ba22b0:     	str	x8, [x20]
100ba22b4:     	b.ne	0x100ba22c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x111c>
100ba22b8:     	ldr	x8, [x20, #0x8]
100ba22bc:     	ldr	x8, [x8, #0x30]
100ba22c0:     	mov	x0, x20
100ba22c4:     	blr	x8
100ba22c8:     	tbz	w22, #0x0, 0x100ba2304 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1158>
100ba22cc:     	ldr	x0, [sp, #0x1a8]
100ba22d0:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba22d4:     	cmp	w0, #0x1
100ba22d8:     	b.eq	0x100ba2324 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1178>
100ba22dc:     	cmn	w0, #0x1
100ba22e0:     	b.ne	0x100ba2338 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x118c>
100ba22e4:     	ldr	q0, [x26, #0x60]
100ba22e8:     	stur	q0, [x29, #-0xa0]
100ba22ec:     	ldr	x8, [x26, #0x70]
100ba22f0:     	stur	x8, [x29, #-0x90]
100ba22f4:     	stp	xzr, xzr, [x26, #0x68]
100ba22f8:     	str	xzr, [x26, #0x60]
100ba22fc:     	mov	w1, #0x47               ; =71
100ba2300:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2304:     	ldr	q0, [x26, #0x60]
100ba2308:     	stur	q0, [x29, #-0xa0]
100ba230c:     	ldr	x8, [x26, #0x70]
100ba2310:     	stur	x8, [x29, #-0x90]
100ba2314:     	stp	xzr, xzr, [x26, #0x68]
100ba2318:     	str	xzr, [x26, #0x60]
100ba231c:     	mov	w1, #0x43               ; =67
100ba2320:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2324:     	ldr	x20, [sp, #0x1a8]
100ba2328:     	ldr	x8, [x20]
100ba232c:     	add	x8, x8, #0x1
100ba2330:     	str	x8, [x20]
100ba2334:     	b	0x100ba2340 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1194>
100ba2338:     	bl	0x100ba37f4 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__5_lambda>
100ba233c:     	mov	x20, x0
100ba2340:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2344:     	ldr	x2, [x8, #0x2d8]
100ba2348:     	mov	x0, x26
100ba234c:     	mov	x1, x25
100ba2350:     	mov	x3, x20
100ba2354:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2358:     	mov	x22, x0
100ba235c:     	ldr	x8, [x20]
100ba2360:     	subs	x8, x8, #0x1
100ba2364:     	str	x8, [x20]
100ba2368:     	b.ne	0x100ba237c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x11d0>
100ba236c:     	ldr	x8, [x20, #0x8]
100ba2370:     	ldr	x8, [x8, #0x30]
100ba2374:     	mov	x0, x20
100ba2378:     	blr	x8
100ba237c:     	tbz	w22, #0x0, 0x100ba23b8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x120c>
100ba2380:     	ldr	x0, [sp, #0x1a0]
100ba2384:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba2388:     	cmp	w0, #0x1
100ba238c:     	b.eq	0x100ba23d8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x122c>
100ba2390:     	cmn	w0, #0x1
100ba2394:     	b.ne	0x100ba23ec <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1240>
100ba2398:     	ldr	q0, [x26, #0x60]
100ba239c:     	stur	q0, [x29, #-0xa0]
100ba23a0:     	ldr	x8, [x26, #0x70]
100ba23a4:     	stur	x8, [x29, #-0x90]
100ba23a8:     	stp	xzr, xzr, [x26, #0x68]
100ba23ac:     	str	xzr, [x26, #0x60]
100ba23b0:     	mov	w1, #0x4a               ; =74
100ba23b4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba23b8:     	ldr	q0, [x26, #0x60]
100ba23bc:     	stur	q0, [x29, #-0xa0]
100ba23c0:     	ldr	x8, [x26, #0x70]
100ba23c4:     	stur	x8, [x29, #-0x90]
100ba23c8:     	stp	xzr, xzr, [x26, #0x68]
100ba23cc:     	str	xzr, [x26, #0x60]
100ba23d0:     	mov	w1, #0x46               ; =70
100ba23d4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba23d8:     	ldr	x20, [sp, #0x1a0]
100ba23dc:     	ldr	x8, [x20]
100ba23e0:     	add	x8, x8, #0x1
100ba23e4:     	str	x8, [x20]
100ba23e8:     	b	0x100ba23f4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1248>
100ba23ec:     	bl	0x100ba3840 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__6_lambda>
100ba23f0:     	mov	x20, x0
100ba23f4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba23f8:     	ldr	x2, [x8, #0x2e0]
100ba23fc:     	mov	x0, x26
100ba2400:     	mov	x1, x25
100ba2404:     	mov	x3, x20
100ba2408:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba240c:     	mov	x22, x0
100ba2410:     	ldr	x8, [x20]
100ba2414:     	subs	x8, x8, #0x1
100ba2418:     	str	x8, [x20]
100ba241c:     	b.ne	0x100ba2430 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1284>
100ba2420:     	ldr	x8, [x20, #0x8]
100ba2424:     	ldr	x8, [x8, #0x30]
100ba2428:     	mov	x0, x20
100ba242c:     	blr	x8
100ba2430:     	tbz	w22, #0x0, 0x100ba246c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x12c0>
100ba2434:     	ldr	x0, [sp, #0x198]
100ba2438:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba243c:     	cmp	w0, #0x1
100ba2440:     	b.eq	0x100ba248c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x12e0>
100ba2444:     	cmn	w0, #0x1
100ba2448:     	b.ne	0x100ba24a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x12f4>
100ba244c:     	ldr	q0, [x26, #0x60]
100ba2450:     	stur	q0, [x29, #-0xa0]
100ba2454:     	ldr	x8, [x26, #0x70]
100ba2458:     	stur	x8, [x29, #-0x90]
100ba245c:     	stp	xzr, xzr, [x26, #0x68]
100ba2460:     	str	xzr, [x26, #0x60]
100ba2464:     	mov	w1, #0x4d               ; =77
100ba2468:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba246c:     	ldr	q0, [x26, #0x60]
100ba2470:     	stur	q0, [x29, #-0xa0]
100ba2474:     	ldr	x8, [x26, #0x70]
100ba2478:     	stur	x8, [x29, #-0x90]
100ba247c:     	stp	xzr, xzr, [x26, #0x68]
100ba2480:     	str	xzr, [x26, #0x60]
100ba2484:     	mov	w1, #0x49               ; =73
100ba2488:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba248c:     	ldr	x20, [sp, #0x198]
100ba2490:     	ldr	x8, [x20]
100ba2494:     	add	x8, x8, #0x1
100ba2498:     	str	x8, [x20]
100ba249c:     	b	0x100ba24a8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x12fc>
100ba24a0:     	bl	0x100ba388c <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__7_lambda>
100ba24a4:     	mov	x20, x0
100ba24a8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba24ac:     	ldr	x2, [x8, #0x2e8]
100ba24b0:     	mov	x0, x26
100ba24b4:     	mov	x1, x25
100ba24b8:     	mov	x3, x20
100ba24bc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba24c0:     	mov	x22, x0
100ba24c4:     	ldr	x8, [x20]
100ba24c8:     	subs	x8, x8, #0x1
100ba24cc:     	str	x8, [x20]
100ba24d0:     	b.ne	0x100ba24e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1338>
100ba24d4:     	ldr	x8, [x20, #0x8]
100ba24d8:     	ldr	x8, [x8, #0x30]
100ba24dc:     	mov	x0, x20
100ba24e0:     	blr	x8
100ba24e4:     	tbz	w22, #0x0, 0x100ba2520 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1374>
100ba24e8:     	ldr	x0, [sp, #0x190]
100ba24ec:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba24f0:     	cmp	w0, #0x1
100ba24f4:     	b.eq	0x100ba2544 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1398>
100ba24f8:     	cmn	w0, #0x1
100ba24fc:     	b.ne	0x100ba2558 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x13ac>
100ba2500:     	ldr	q0, [x26, #0x60]
100ba2504:     	stur	q0, [x29, #-0xa0]
100ba2508:     	ldr	x8, [x26, #0x70]
100ba250c:     	stur	x8, [x29, #-0x90]
100ba2510:     	stp	xzr, xzr, [x26, #0x68]
100ba2514:     	str	xzr, [x26, #0x60]
100ba2518:     	mov	w1, #0x50               ; =80
100ba251c:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2520:     	ldr	q0, [x26, #0x60]
100ba2524:     	stur	q0, [x29, #-0xa0]
100ba2528:     	ldr	x8, [x26, #0x70]
100ba252c:     	stur	x8, [x29, #-0x90]
100ba2530:     	stp	xzr, xzr, [x26, #0x68]
100ba2534:     	str	xzr, [x26, #0x60]
100ba2538:     	mov	w1, #0x4c               ; =76
100ba253c:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2540:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ba2544:     	ldr	x20, [sp, #0x190]
100ba2548:     	ldr	x8, [x20]
100ba254c:     	add	x8, x8, #0x1
100ba2550:     	str	x8, [x20]
100ba2554:     	b	0x100ba2560 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x13b4>
100ba2558:     	bl	0x100ba38d8 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__8_lambda>
100ba255c:     	mov	x20, x0
100ba2560:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2564:     	ldr	x2, [x8, #0x2f0]
100ba2568:     	mov	x0, x26
100ba256c:     	mov	x1, x25
100ba2570:     	mov	x3, x20
100ba2574:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2578:     	mov	x22, x0
100ba257c:     	ldr	x8, [x20]
100ba2580:     	subs	x8, x8, #0x1
100ba2584:     	str	x8, [x20]
100ba2588:     	b.ne	0x100ba259c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x13f0>
100ba258c:     	ldr	x8, [x20, #0x8]
100ba2590:     	ldr	x8, [x8, #0x30]
100ba2594:     	mov	x0, x20
100ba2598:     	blr	x8
100ba259c:     	tbz	w22, #0x0, 0x100ba25d8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x142c>
100ba25a0:     	ldr	x0, [sp, #0x188]
100ba25a4:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba25a8:     	cmp	w0, #0x1
100ba25ac:     	b.eq	0x100ba25f8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x144c>
100ba25b0:     	cmn	w0, #0x1
100ba25b4:     	b.ne	0x100ba260c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1460>
100ba25b8:     	ldr	q0, [x26, #0x60]
100ba25bc:     	stur	q0, [x29, #-0xa0]
100ba25c0:     	ldr	x8, [x26, #0x70]
100ba25c4:     	stur	x8, [x29, #-0x90]
100ba25c8:     	stp	xzr, xzr, [x26, #0x68]
100ba25cc:     	str	xzr, [x26, #0x60]
100ba25d0:     	mov	w1, #0x53               ; =83
100ba25d4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba25d8:     	ldr	q0, [x26, #0x60]
100ba25dc:     	stur	q0, [x29, #-0xa0]
100ba25e0:     	ldr	x8, [x26, #0x70]
100ba25e4:     	stur	x8, [x29, #-0x90]
100ba25e8:     	stp	xzr, xzr, [x26, #0x68]
100ba25ec:     	str	xzr, [x26, #0x60]
100ba25f0:     	mov	w1, #0x4f               ; =79
100ba25f4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba25f8:     	ldr	x20, [sp, #0x188]
100ba25fc:     	ldr	x8, [x20]
100ba2600:     	add	x8, x8, #0x1
100ba2604:     	str	x8, [x20]
100ba2608:     	b	0x100ba2614 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1468>
100ba260c:     	bl	0x100ba3924 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__9_lambda>
100ba2610:     	mov	x20, x0
100ba2614:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2618:     	ldr	x2, [x8, #0x2f8]
100ba261c:     	mov	x0, x26
100ba2620:     	mov	x1, x25
100ba2624:     	mov	x3, x20
100ba2628:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba262c:     	mov	x22, x0
100ba2630:     	ldr	x8, [x20]
100ba2634:     	subs	x8, x8, #0x1
100ba2638:     	str	x8, [x20]
100ba263c:     	b.ne	0x100ba2650 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x14a4>
100ba2640:     	ldr	x8, [x20, #0x8]
100ba2644:     	ldr	x8, [x8, #0x30]
100ba2648:     	mov	x0, x20
100ba264c:     	blr	x8
100ba2650:     	tbz	w22, #0x0, 0x100ba268c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x14e0>
100ba2654:     	ldr	x0, [sp, #0x180]
100ba2658:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba265c:     	cmp	w0, #0x1
100ba2660:     	b.eq	0x100ba26ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1500>
100ba2664:     	cmn	w0, #0x1
100ba2668:     	b.ne	0x100ba26c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1514>
100ba266c:     	ldr	q0, [x26, #0x60]
100ba2670:     	stur	q0, [x29, #-0xa0]
100ba2674:     	ldr	x8, [x26, #0x70]
100ba2678:     	stur	x8, [x29, #-0x90]
100ba267c:     	stp	xzr, xzr, [x26, #0x68]
100ba2680:     	str	xzr, [x26, #0x60]
100ba2684:     	mov	w1, #0x56               ; =86
100ba2688:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba268c:     	ldr	q0, [x26, #0x60]
100ba2690:     	stur	q0, [x29, #-0xa0]
100ba2694:     	ldr	x8, [x26, #0x70]
100ba2698:     	stur	x8, [x29, #-0x90]
100ba269c:     	stp	xzr, xzr, [x26, #0x68]
100ba26a0:     	str	xzr, [x26, #0x60]
100ba26a4:     	mov	w1, #0x52               ; =82
100ba26a8:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba26ac:     	ldr	x20, [sp, #0x180]
100ba26b0:     	ldr	x8, [x20]
100ba26b4:     	add	x8, x8, #0x1
100ba26b8:     	str	x8, [x20]
100ba26bc:     	b	0x100ba26dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1530>
100ba26c0:     	stur	x27, [x29, #-0x80]
100ba26c4:     	ldr	x8, [x27]
100ba26c8:     	add	x8, x8, #0x1
100ba26cc:     	str	x8, [x27]
100ba26d0:     	sub	x0, x29, #0x80
100ba26d4:     	bl	0x100ba3970 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda>
100ba26d8:     	mov	x20, x0
100ba26dc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba26e0:     	ldr	x2, [x8, #0x300]
100ba26e4:     	mov	x0, x26
100ba26e8:     	mov	x1, x25
100ba26ec:     	mov	x3, x20
100ba26f0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba26f4:     	mov	x22, x0
100ba26f8:     	ldr	x8, [x20]
100ba26fc:     	subs	x8, x8, #0x1
100ba2700:     	str	x8, [x20]
100ba2704:     	b.ne	0x100ba2718 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x156c>
100ba2708:     	ldr	x8, [x20, #0x8]
100ba270c:     	ldr	x8, [x8, #0x30]
100ba2710:     	mov	x0, x20
100ba2714:     	blr	x8
100ba2718:     	tbz	w22, #0x0, 0x100ba28e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1738>
100ba271c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2720:     	ldr	x2, [x8, #0x308]
100ba2724:     	mov	x0, x26
100ba2728:     	mov	x1, x25
100ba272c:     	ldr	x3, [sp, #0x138]
100ba2730:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2734:     	tbz	w0, #0x0, 0x100ba2904 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1758>
100ba2738:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba273c:     	ldr	x2, [x8, #0x310]
100ba2740:     	mov	x0, x26
100ba2744:     	mov	x1, x25
100ba2748:     	ldr	x3, [sp, #0x140]
100ba274c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2750:     	tbz	w0, #0x0, 0x100ba2924 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1778>
100ba2754:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2758:     	ldr	x2, [x8, #0x318]
100ba275c:     	mov	x0, x26
100ba2760:     	mov	x1, x25
100ba2764:     	ldr	x3, [sp, #0x148]
100ba2768:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba276c:     	tbz	w0, #0x0, 0x100ba2944 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1798>
100ba2770:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2774:     	ldr	x2, [x8, #0x320]
100ba2778:     	mov	x0, x26
100ba277c:     	mov	x1, x25
100ba2780:     	ldr	x3, [sp, #0x150]
100ba2784:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2788:     	tbz	w0, #0x0, 0x100ba2964 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x17b8>
100ba278c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2790:     	ldr	x2, [x8, #0x328]
100ba2794:     	mov	x0, x26
100ba2798:     	mov	x1, x25
100ba279c:     	ldr	x3, [sp, #0x158]
100ba27a0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba27a4:     	tbz	w0, #0x0, 0x100ba2984 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x17d8>
100ba27a8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba27ac:     	ldr	x2, [x8, #0x330]
100ba27b0:     	mov	x0, x26
100ba27b4:     	mov	x1, x25
100ba27b8:     	ldr	x3, [sp, #0x160]
100ba27bc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba27c0:     	tbz	w0, #0x0, 0x100ba29a4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x17f8>
100ba27c4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba27c8:     	ldr	x2, [x8, #0x338]
100ba27cc:     	mov	x0, x26
100ba27d0:     	mov	x1, x25
100ba27d4:     	ldr	x3, [sp, #0x168]
100ba27d8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba27dc:     	tbz	w0, #0x0, 0x100ba29c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1818>
100ba27e0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba27e4:     	ldr	x2, [x8, #0x340]
100ba27e8:     	mov	x0, x26
100ba27ec:     	mov	x1, x25
100ba27f0:     	ldr	x3, [sp, #0x170]
100ba27f4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba27f8:     	tbz	w0, #0x0, 0x100ba29e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1838>
100ba27fc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2800:     	ldr	x2, [x8, #0x348]
100ba2804:     	mov	x0, x26
100ba2808:     	mov	x1, x25
100ba280c:     	ldr	x3, [sp, #0x178]
100ba2810:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2814:     	tbz	w0, #0x0, 0x100ba2a04 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1858>
100ba2818:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba281c:     	ldr	x2, [x8, #0x350]
100ba2820:     	mov	x0, x26
100ba2824:     	mov	x1, x25
100ba2828:     	ldur	x3, [x29, #-0xc8]
100ba282c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2830:     	tbz	w0, #0x0, 0x100ba2a24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1878>
100ba2834:     	ldr	x3, [x27, #0x10]
100ba2838:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba283c:     	ldr	x2, [x8, #0x358]
100ba2840:     	mov	x0, x26
100ba2844:     	mov	x1, x25
100ba2848:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba284c:     	tbz	w0, #0x0, 0x100ba2a44 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1898>
100ba2850:     	bl	0x100ba39c4 <_module_var_accessor_backend$services$http_route_dispatcher$DirectorCameraRouteService>
100ba2854:     	cbz	x0, 0x100ba3608 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x245c>
100ba2858:     	mov	x1, x0
100ba285c:     	mov	w8, #0x64               ; =100
100ba2860:     	str	w8, [x28, #0x28]
100ba2864:     	mov	x0, x26
100ba2868:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100ba286c:     	cbz	x0, 0x100ba2a64 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x18b8>
100ba2870:     	mov	x20, x0
100ba2874:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2878:     	ldr	x2, [x8, #0x368]
100ba287c:     	mov	x0, x26
100ba2880:     	mov	x1, x25
100ba2884:     	mov	x3, x20
100ba2888:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba288c:     	mov	x22, x0
100ba2890:     	ldr	x8, [x20]
100ba2894:     	subs	x8, x8, #0x1
100ba2898:     	str	x8, [x20]
100ba289c:     	b.ne	0x100ba28b0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1704>
100ba28a0:     	ldr	x8, [x20, #0x8]
100ba28a4:     	ldr	x8, [x8, #0x30]
100ba28a8:     	mov	x0, x20
100ba28ac:     	blr	x8
100ba28b0:     	tbz	w22, #0x0, 0x100ba2a64 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x18b8>
100ba28b4:     	bl	0x100ba3ae8 <_module_var_accessor_backend$services$http_route_dispatcher$CanvasMcpRouteService>
100ba28b8:     	cbz	x0, 0x100ba3620 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2474>
100ba28bc:     	mov	x20, x0
100ba28c0:     	mov	x0, x19
100ba28c4:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba28c8:     	cmp	w0, #0x1
100ba28cc:     	b.eq	0x100ba2a84 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x18d8>
100ba28d0:     	cmn	w0, #0x1
100ba28d4:     	b.eq	0x100ba2b4c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19a0>
100ba28d8:     	mov	x0, x26
100ba28dc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100ba28e0:     	b	0x100ba2a94 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x18e8>
100ba28e4:     	ldr	q0, [x26, #0x60]
100ba28e8:     	stur	q0, [x29, #-0xa0]
100ba28ec:     	ldr	x8, [x26, #0x70]
100ba28f0:     	stur	x8, [x29, #-0x90]
100ba28f4:     	stp	xzr, xzr, [x26, #0x68]
100ba28f8:     	str	xzr, [x26, #0x60]
100ba28fc:     	mov	w1, #0x55               ; =85
100ba2900:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2904:     	ldr	q0, [x26, #0x60]
100ba2908:     	stur	q0, [x29, #-0xa0]
100ba290c:     	ldr	x8, [x26, #0x70]
100ba2910:     	stur	x8, [x29, #-0x90]
100ba2914:     	stp	xzr, xzr, [x26, #0x68]
100ba2918:     	str	xzr, [x26, #0x60]
100ba291c:     	mov	w1, #0x59               ; =89
100ba2920:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2924:     	ldr	q0, [x26, #0x60]
100ba2928:     	stur	q0, [x29, #-0xa0]
100ba292c:     	ldr	x8, [x26, #0x70]
100ba2930:     	stur	x8, [x29, #-0x90]
100ba2934:     	stp	xzr, xzr, [x26, #0x68]
100ba2938:     	str	xzr, [x26, #0x60]
100ba293c:     	mov	w1, #0x5a               ; =90
100ba2940:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2944:     	ldr	q0, [x26, #0x60]
100ba2948:     	stur	q0, [x29, #-0xa0]
100ba294c:     	ldr	x8, [x26, #0x70]
100ba2950:     	stur	x8, [x29, #-0x90]
100ba2954:     	stp	xzr, xzr, [x26, #0x68]
100ba2958:     	str	xzr, [x26, #0x60]
100ba295c:     	mov	w1, #0x5b               ; =91
100ba2960:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2964:     	ldr	q0, [x26, #0x60]
100ba2968:     	stur	q0, [x29, #-0xa0]
100ba296c:     	ldr	x8, [x26, #0x70]
100ba2970:     	stur	x8, [x29, #-0x90]
100ba2974:     	stp	xzr, xzr, [x26, #0x68]
100ba2978:     	str	xzr, [x26, #0x60]
100ba297c:     	mov	w1, #0x5c               ; =92
100ba2980:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2984:     	ldr	q0, [x26, #0x60]
100ba2988:     	stur	q0, [x29, #-0xa0]
100ba298c:     	ldr	x8, [x26, #0x70]
100ba2990:     	stur	x8, [x29, #-0x90]
100ba2994:     	stp	xzr, xzr, [x26, #0x68]
100ba2998:     	str	xzr, [x26, #0x60]
100ba299c:     	mov	w1, #0x5d               ; =93
100ba29a0:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba29a4:     	ldr	q0, [x26, #0x60]
100ba29a8:     	stur	q0, [x29, #-0xa0]
100ba29ac:     	ldr	x8, [x26, #0x70]
100ba29b0:     	stur	x8, [x29, #-0x90]
100ba29b4:     	stp	xzr, xzr, [x26, #0x68]
100ba29b8:     	str	xzr, [x26, #0x60]
100ba29bc:     	mov	w1, #0x5e               ; =94
100ba29c0:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba29c4:     	ldr	q0, [x26, #0x60]
100ba29c8:     	stur	q0, [x29, #-0xa0]
100ba29cc:     	ldr	x8, [x26, #0x70]
100ba29d0:     	stur	x8, [x29, #-0x90]
100ba29d4:     	stp	xzr, xzr, [x26, #0x68]
100ba29d8:     	str	xzr, [x26, #0x60]
100ba29dc:     	mov	w1, #0x5f               ; =95
100ba29e0:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba29e4:     	ldr	q0, [x26, #0x60]
100ba29e8:     	stur	q0, [x29, #-0xa0]
100ba29ec:     	ldr	x8, [x26, #0x70]
100ba29f0:     	stur	x8, [x29, #-0x90]
100ba29f4:     	stp	xzr, xzr, [x26, #0x68]
100ba29f8:     	str	xzr, [x26, #0x60]
100ba29fc:     	mov	w1, #0x60               ; =96
100ba2a00:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2a04:     	ldr	q0, [x26, #0x60]
100ba2a08:     	stur	q0, [x29, #-0xa0]
100ba2a0c:     	ldr	x8, [x26, #0x70]
100ba2a10:     	stur	x8, [x29, #-0x90]
100ba2a14:     	stp	xzr, xzr, [x26, #0x68]
100ba2a18:     	str	xzr, [x26, #0x60]
100ba2a1c:     	mov	w1, #0x61               ; =97
100ba2a20:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2a24:     	ldr	q0, [x26, #0x60]
100ba2a28:     	stur	q0, [x29, #-0xa0]
100ba2a2c:     	ldr	x8, [x26, #0x70]
100ba2a30:     	stur	x8, [x29, #-0x90]
100ba2a34:     	stp	xzr, xzr, [x26, #0x68]
100ba2a38:     	str	xzr, [x26, #0x60]
100ba2a3c:     	mov	w1, #0x62               ; =98
100ba2a40:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2a44:     	ldr	q0, [x26, #0x60]
100ba2a48:     	stur	q0, [x29, #-0xa0]
100ba2a4c:     	ldr	x8, [x26, #0x70]
100ba2a50:     	stur	x8, [x29, #-0x90]
100ba2a54:     	stp	xzr, xzr, [x26, #0x68]
100ba2a58:     	str	xzr, [x26, #0x60]
100ba2a5c:     	mov	w1, #0x63               ; =99
100ba2a60:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2a64:     	ldr	q0, [x26, #0x60]
100ba2a68:     	stur	q0, [x29, #-0xa0]
100ba2a6c:     	ldr	x8, [x26, #0x70]
100ba2a70:     	stur	x8, [x29, #-0x90]
100ba2a74:     	stp	xzr, xzr, [x26, #0x68]
100ba2a78:     	str	xzr, [x26, #0x60]
100ba2a7c:     	mov	w1, #0x64               ; =100
100ba2a80:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2a84:     	ldr	x8, [x19]
100ba2a88:     	add	x8, x8, #0x1
100ba2a8c:     	str	x8, [x19]
100ba2a90:     	mov	x0, x19
100ba2a94:     	ldr	x8, [x20]
100ba2a98:     	add	x8, x8, #0x1
100ba2a9c:     	str	x8, [x20]
100ba2aa0:     	stp	x20, x0, [x29, #-0x80]
100ba2aa4:     	sub	x1, x29, #0x80
100ba2aa8:     	mov	x0, x26
100ba2aac:     	bl	0x10055a7c8 <_impl___main__$$$helper_function_complex_call_helper_star_dict>
100ba2ab0:     	cbz	x0, 0x100ba2b4c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19a0>
100ba2ab4:     	mov	x20, x0
100ba2ab8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2abc:     	ldr	x2, [x8, #0x378]
100ba2ac0:     	mov	x0, x26
100ba2ac4:     	mov	x1, x25
100ba2ac8:     	mov	x3, x20
100ba2acc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2ad0:     	mov	x22, x0
100ba2ad4:     	ldr	x8, [x20]
100ba2ad8:     	subs	x8, x8, #0x1
100ba2adc:     	str	x8, [x20]
100ba2ae0:     	b.ne	0x100ba2af4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1948>
100ba2ae4:     	ldr	x8, [x20, #0x8]
100ba2ae8:     	ldr	x8, [x8, #0x30]
100ba2aec:     	mov	x0, x20
100ba2af0:     	blr	x8
100ba2af4:     	tbz	w22, #0x0, 0x100ba2b4c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19a0>
100ba2af8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2afc:     	ldr	x2, [x8, #0x380]
100ba2b00:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba2b04:     	ldr	x3, [x3, #0x388]
100ba2b08:     	mov	x0, x26
100ba2b0c:     	mov	x1, x25
100ba2b10:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2b14:     	tbz	w0, #0x0, 0x100ba2b6c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19c0>
100ba2b18:     	ldr	x0, [sp, #0x120]
100ba2b1c:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100ba2b20:     	cbz	w0, 0x100ba2e3c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1c90>
100ba2b24:     	cmn	w0, #0x1
100ba2b28:     	b.ne	0x100ba2b8c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19e0>
100ba2b2c:     	ldr	q0, [x26, #0x60]
100ba2b30:     	stur	q0, [x29, #-0xa0]
100ba2b34:     	ldr	x8, [x26, #0x70]
100ba2b38:     	stur	x8, [x29, #-0x90]
100ba2b3c:     	stp	xzr, xzr, [x26, #0x68]
100ba2b40:     	str	xzr, [x26, #0x60]
100ba2b44:     	mov	w1, #0x67               ; =103
100ba2b48:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2b4c:     	ldr	q0, [x26, #0x60]
100ba2b50:     	stur	q0, [x29, #-0xa0]
100ba2b54:     	ldr	x8, [x26, #0x70]
100ba2b58:     	stur	x8, [x29, #-0x90]
100ba2b5c:     	stp	xzr, xzr, [x26, #0x68]
100ba2b60:     	str	xzr, [x26, #0x60]
100ba2b64:     	mov	w1, #0x65               ; =101
100ba2b68:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2b6c:     	ldr	q0, [x26, #0x60]
100ba2b70:     	stur	q0, [x29, #-0xa0]
100ba2b74:     	ldr	x8, [x26, #0x70]
100ba2b78:     	stur	x8, [x29, #-0x90]
100ba2b7c:     	stp	xzr, xzr, [x26, #0x68]
100ba2b80:     	str	xzr, [x26, #0x60]
100ba2b84:     	mov	w1, #0x66               ; =102
100ba2b88:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba2b8c:     	mov	w8, #0x68               ; =104
100ba2b90:     	str	w8, [x28, #0x28]
100ba2b94:     	ldr	x2, [x21, #0x2b8]
100ba2b98:     	mov	x0, x26
100ba2b9c:     	mov	x1, x25
100ba2ba0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba2ba4:     	cbz	x0, 0x100ba35a8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x23fc>
100ba2ba8:     	mov	x8, x0
100ba2bac:     	ldr	x9, [sp, #0x130]
100ba2bb0:     	ldr	x0, [x9, #0x10]
100ba2bb4:     	str	x8, [x9, #0x10]
100ba2bb8:     	cbz	x0, 0x100ba2bd8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1a2c>
100ba2bbc:     	ldr	x8, [x0]
100ba2bc0:     	subs	x8, x8, #0x1
100ba2bc4:     	str	x8, [x0]
100ba2bc8:     	b.ne	0x100ba2bd8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1a2c>
100ba2bcc:     	ldr	x8, [x0, #0x8]
100ba2bd0:     	ldr	x8, [x8, #0x30]
100ba2bd4:     	blr	x8
100ba2bd8:     	bl	0x100ba3c0c <_module_var_accessor_backend$services$http_route_dispatcher$CollaborationControlService>
100ba2bdc:     	str	x0, [sp, #0x118]
100ba2be0:     	cbz	x0, 0x100ba3638 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x248c>
100ba2be4:     	ldr	x9, [sp, #0x118]
100ba2be8:     	ldr	x8, [x9]
100ba2bec:     	add	x8, x8, #0x1
100ba2bf0:     	str	x8, [x9]
100ba2bf4:     	mov	x0, x26
100ba2bf8:     	mov	w1, #0x3                ; =3
100ba2bfc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100ba2c00:     	mov	x21, x0
100ba2c04:     	ldr	x9, [sp, #0x120]
100ba2c08:     	ldr	x8, [x9]
100ba2c0c:     	add	x8, x8, #0x1
100ba2c10:     	str	x8, [x9]
100ba2c14:     	str	x9, [x0, #0x18]
100ba2c18:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2c1c:     	add	x8, x8, #0x390
100ba2c20:     	ldr	x8, [x8]
100ba2c24:     	str	x8, [sp, #0x110]
100ba2c28:     	ldr	x22, [x27, #0x10]
100ba2c2c:     	mov	w0, #0x1                ; =1
100ba2c30:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100ba2c34:     	mov	x20, x0
100ba2c38:     	ldr	x1, [sp, #0x110]
100ba2c3c:     	mov	x2, x22
100ba2c40:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba2c44:     	str	x21, [sp, #0x110]
100ba2c48:     	str	x20, [x21, #0x20]
100ba2c4c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2c50:     	add	x8, x8, #0x390
100ba2c54:     	ldr	x22, [x8, #0x8]
100ba2c58:     	ldr	x9, [sp, #0x130]
100ba2c5c:     	stur	x9, [x29, #-0x80]
100ba2c60:     	ldr	x8, [x9]
100ba2c64:     	add	x8, x8, #0x1
100ba2c68:     	str	x8, [x9]
100ba2c6c:     	sub	x0, x29, #0x80
100ba2c70:     	bl	0x100ba3d30 <_MAKE_FUNCTION_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda>
100ba2c74:     	mov	x20, x0
100ba2c78:     	mov	w0, #0x1                ; =1
100ba2c7c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100ba2c80:     	mov	x21, x0
100ba2c84:     	mov	x1, x22
100ba2c88:     	mov	x2, x20
100ba2c8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba2c90:     	ldr	x8, [x20]
100ba2c94:     	subs	x8, x8, #0x1
100ba2c98:     	str	x8, [x20]
100ba2c9c:     	b.ne	0x100ba2cb0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1b04>
100ba2ca0:     	ldr	x8, [x20, #0x8]
100ba2ca4:     	ldr	x8, [x8, #0x30]
100ba2ca8:     	mov	x0, x20
100ba2cac:     	blr	x8
100ba2cb0:     	ldp	x10, x9, [sp, #0x110]
100ba2cb4:     	str	x21, [x10, #0x28]
100ba2cb8:     	ldr	x8, [x9]
100ba2cbc:     	add	x8, x8, #0x1
100ba2cc0:     	str	x8, [x9]
100ba2cc4:     	stp	x9, x10, [x29, #-0x80]
100ba2cc8:     	sub	x1, x29, #0x80
100ba2ccc:     	mov	x0, x26
100ba2cd0:     	bl	0x102489d68 <_impl___main__$$$helper_function_complex_call_helper_dict_unpacking_checks>
100ba2cd4:     	cbz	x0, 0x100ba30e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f38>
100ba2cd8:     	ldr	x9, [sp, #0x118]
100ba2cdc:     	ldr	x8, [x9]
100ba2ce0:     	add	x8, x8, #0x1
100ba2ce4:     	str	x8, [x9]
100ba2ce8:     	stp	x9, x0, [x29, #-0x80]
100ba2cec:     	sub	x1, x29, #0x80
100ba2cf0:     	mov	x0, x26
100ba2cf4:     	bl	0x10055a7c8 <_impl___main__$$$helper_function_complex_call_helper_star_dict>
100ba2cf8:     	cbz	x0, 0x100ba30e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f38>
100ba2cfc:     	mov	x20, x0
100ba2d00:     	ldr	x9, [sp, #0x118]
100ba2d04:     	ldr	x8, [x9]
100ba2d08:     	subs	x8, x8, #0x1
100ba2d0c:     	str	x8, [x9]
100ba2d10:     	b.ne	0x100ba2d24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1b78>
100ba2d14:     	ldr	x0, [sp, #0x118]
100ba2d18:     	ldr	x8, [x0, #0x8]
100ba2d1c:     	ldr	x8, [x8, #0x30]
100ba2d20:     	blr	x8
100ba2d24:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2d28:     	ldr	x2, [x8, #0x380]
100ba2d2c:     	mov	x0, x26
100ba2d30:     	mov	x1, x25
100ba2d34:     	mov	x3, x20
100ba2d38:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2d3c:     	mov	x22, x0
100ba2d40:     	ldr	x8, [x20]
100ba2d44:     	subs	x8, x8, #0x1
100ba2d48:     	str	x8, [x20]
100ba2d4c:     	b.ne	0x100ba2d60 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1bb4>
100ba2d50:     	ldr	x8, [x20, #0x8]
100ba2d54:     	ldr	x8, [x8, #0x30]
100ba2d58:     	mov	x0, x20
100ba2d5c:     	blr	x8
100ba2d60:     	tbz	w22, #0x0, 0x100ba35c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x241c>
100ba2d64:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2d68:     	ldr	x2, [x8, #0x380]
100ba2d6c:     	mov	x0, x26
100ba2d70:     	mov	x1, x25
100ba2d74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba2d78:     	cbz	x0, 0x100ba35e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x243c>
100ba2d7c:     	mov	x20, x0
100ba2d80:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2d84:     	ldr	x2, [x8, #0x3a0]
100ba2d88:     	mov	x0, x26
100ba2d8c:     	mov	x1, x20
100ba2d90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba2d94:     	mov	x22, x0
100ba2d98:     	ldr	x8, [x20]
100ba2d9c:     	subs	x8, x8, #0x1
100ba2da0:     	str	x8, [x20]
100ba2da4:     	b.ne	0x100ba2db8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1c0c>
100ba2da8:     	ldr	x8, [x20, #0x8]
100ba2dac:     	ldr	x8, [x8, #0x30]
100ba2db0:     	mov	x0, x20
100ba2db4:     	blr	x8
100ba2db8:     	cbz	x22, 0x100ba35e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x243c>
100ba2dbc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2dc0:     	ldr	x2, [x8, #0x3a8]
100ba2dc4:     	mov	x0, x26
100ba2dc8:     	mov	x1, x22
100ba2dcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba2dd0:     	mov	x21, x0
100ba2dd4:     	ldr	x8, [x22]
100ba2dd8:     	subs	x8, x8, #0x1
100ba2ddc:     	str	x8, [x22]
100ba2de0:     	b.ne	0x100ba2df4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1c48>
100ba2de4:     	ldr	x8, [x22, #0x8]
100ba2de8:     	ldr	x8, [x8, #0x30]
100ba2dec:     	mov	x0, x22
100ba2df0:     	blr	x8
100ba2df4:     	cbz	x21, 0x100ba35e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x243c>
100ba2df8:     	ldr	x8, [sp, #0x130]
100ba2dfc:     	ldr	x1, [x8, #0x10]
100ba2e00:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba2e04:     	ldr	x2, [x8, #0x3b0]
100ba2e08:     	mov	x0, x26
100ba2e0c:     	mov	x3, x21
100ba2e10:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100ba2e14:     	mov	x20, x0
100ba2e18:     	ldr	x8, [x21]
100ba2e1c:     	subs	x8, x8, #0x1
100ba2e20:     	str	x8, [x21]
100ba2e24:     	b.ne	0x100ba2e38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1c8c>
100ba2e28:     	ldr	x8, [x21, #0x8]
100ba2e2c:     	ldr	x8, [x8, #0x30]
100ba2e30:     	mov	x0, x21
100ba2e34:     	blr	x8
100ba2e38:     	tbz	w20, #0x0, 0x100ba35e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x243c>
100ba2e3c:     	ldr	x0, [x26, #0x38]
100ba2e40:     	bl	0x100ba1114 <_popFrameStack>
100ba2e44:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba2e48:     	ldr	x9, [x9, #0x388]
100ba2e4c:     	ldr	x8, [x9]
100ba2e50:     	add	x8, x8, #0x1
100ba2e54:     	str	x8, [x9]
100ba2e58:     	ldr	x8, [x27]
100ba2e5c:     	subs	x8, x8, #0x1
100ba2e60:     	str	x8, [x27]
100ba2e64:     	b.eq	0x100ba3144 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f98>
100ba2e68:     	ldr	x9, [sp, #0x130]
100ba2e6c:     	ldr	x8, [x9]
100ba2e70:     	subs	x8, x8, #0x1
100ba2e74:     	str	x8, [x9]
100ba2e78:     	b.eq	0x100ba3168 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1fbc>
100ba2e7c:     	ldr	x8, [x25]
100ba2e80:     	subs	x8, x8, #0x1
100ba2e84:     	str	x8, [x25]
100ba2e88:     	b.eq	0x100ba3188 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1fdc>
100ba2e8c:     	ldr	x8, [x24]
100ba2e90:     	subs	x8, x8, #0x1
100ba2e94:     	str	x8, [x24]
100ba2e98:     	b.eq	0x100ba31a8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ffc>
100ba2e9c:     	ldr	x8, [x23]
100ba2ea0:     	subs	x8, x8, #0x1
100ba2ea4:     	str	x8, [x23]
100ba2ea8:     	b.eq	0x100ba31c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x201c>
100ba2eac:     	ldur	x9, [x29, #-0xd0]
100ba2eb0:     	ldr	x8, [x9]
100ba2eb4:     	subs	x8, x8, #0x1
100ba2eb8:     	str	x8, [x9]
100ba2ebc:     	b.eq	0x100ba31ec <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2040>
100ba2ec0:     	ldur	x9, [x29, #-0xd8]
100ba2ec4:     	ldr	x8, [x9]
100ba2ec8:     	subs	x8, x8, #0x1
100ba2ecc:     	str	x8, [x9]
100ba2ed0:     	b.eq	0x100ba3210 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2064>
100ba2ed4:     	ldur	x9, [x29, #-0xe0]
100ba2ed8:     	ldr	x8, [x9]
100ba2edc:     	subs	x8, x8, #0x1
100ba2ee0:     	str	x8, [x9]
100ba2ee4:     	b.eq	0x100ba3234 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2088>
100ba2ee8:     	ldur	x9, [x29, #-0xe8]
100ba2eec:     	ldr	x8, [x9]
100ba2ef0:     	subs	x8, x8, #0x1
100ba2ef4:     	str	x8, [x9]
100ba2ef8:     	b.eq	0x100ba3258 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x20ac>
100ba2efc:     	ldur	x9, [x29, #-0xf0]
100ba2f00:     	ldr	x8, [x9]
100ba2f04:     	subs	x8, x8, #0x1
100ba2f08:     	str	x8, [x9]
100ba2f0c:     	b.eq	0x100ba327c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x20d0>
100ba2f10:     	ldur	x9, [x29, #-0xf8]
100ba2f14:     	ldr	x8, [x9]
100ba2f18:     	subs	x8, x8, #0x1
100ba2f1c:     	str	x8, [x9]
100ba2f20:     	b.eq	0x100ba32a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x20f4>
100ba2f24:     	ldr	x9, [sp, #0x138]
100ba2f28:     	ldr	x8, [x9]
100ba2f2c:     	subs	x8, x8, #0x1
100ba2f30:     	str	x8, [x9]
100ba2f34:     	b.eq	0x100ba32c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2118>
100ba2f38:     	ldr	x9, [sp, #0x140]
100ba2f3c:     	ldr	x8, [x9]
100ba2f40:     	subs	x8, x8, #0x1
100ba2f44:     	str	x8, [x9]
100ba2f48:     	b.eq	0x100ba32e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x213c>
100ba2f4c:     	ldr	x9, [sp, #0x148]
100ba2f50:     	ldr	x8, [x9]
100ba2f54:     	subs	x8, x8, #0x1
100ba2f58:     	str	x8, [x9]
100ba2f5c:     	b.eq	0x100ba330c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2160>
100ba2f60:     	ldr	x9, [sp, #0x150]
100ba2f64:     	ldr	x8, [x9]
100ba2f68:     	subs	x8, x8, #0x1
100ba2f6c:     	str	x8, [x9]
100ba2f70:     	b.eq	0x100ba3330 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2184>
100ba2f74:     	ldr	x9, [sp, #0x158]
100ba2f78:     	ldr	x8, [x9]
100ba2f7c:     	subs	x8, x8, #0x1
100ba2f80:     	str	x8, [x9]
100ba2f84:     	b.eq	0x100ba3354 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x21a8>
100ba2f88:     	ldr	x9, [sp, #0x160]
100ba2f8c:     	ldr	x8, [x9]
100ba2f90:     	subs	x8, x8, #0x1
100ba2f94:     	str	x8, [x9]
100ba2f98:     	b.eq	0x100ba3378 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x21cc>
100ba2f9c:     	ldr	x9, [sp, #0x168]
100ba2fa0:     	ldr	x8, [x9]
100ba2fa4:     	subs	x8, x8, #0x1
100ba2fa8:     	str	x8, [x9]
100ba2fac:     	b.eq	0x100ba339c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x21f0>
100ba2fb0:     	ldr	x9, [sp, #0x170]
100ba2fb4:     	ldr	x8, [x9]
100ba2fb8:     	subs	x8, x8, #0x1
100ba2fbc:     	str	x8, [x9]
100ba2fc0:     	b.eq	0x100ba33c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2214>
100ba2fc4:     	ldr	x9, [sp, #0x178]
100ba2fc8:     	ldr	x8, [x9]
100ba2fcc:     	subs	x8, x8, #0x1
100ba2fd0:     	str	x8, [x9]
100ba2fd4:     	b.eq	0x100ba33e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2238>
100ba2fd8:     	ldur	x9, [x29, #-0xc8]
100ba2fdc:     	ldr	x8, [x9]
100ba2fe0:     	subs	x8, x8, #0x1
100ba2fe4:     	str	x8, [x9]
100ba2fe8:     	b.eq	0x100ba3408 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x225c>
100ba2fec:     	ldur	x9, [x29, #-0x100]
100ba2ff0:     	ldr	x8, [x9]
100ba2ff4:     	subs	x8, x8, #0x1
100ba2ff8:     	str	x8, [x9]
100ba2ffc:     	b.eq	0x100ba342c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2280>
100ba3000:     	ldr	x9, [sp, #0x1b8]
100ba3004:     	ldr	x8, [x9]
100ba3008:     	subs	x8, x8, #0x1
100ba300c:     	str	x8, [x9]
100ba3010:     	b.eq	0x100ba3450 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x22a4>
100ba3014:     	ldr	x9, [sp, #0x1b0]
100ba3018:     	ldr	x8, [x9]
100ba301c:     	subs	x8, x8, #0x1
100ba3020:     	str	x8, [x9]
100ba3024:     	b.eq	0x100ba3474 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x22c8>
100ba3028:     	ldr	x9, [sp, #0x1a8]
100ba302c:     	ldr	x8, [x9]
100ba3030:     	subs	x8, x8, #0x1
100ba3034:     	str	x8, [x9]
100ba3038:     	b.eq	0x100ba3498 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x22ec>
100ba303c:     	ldr	x9, [sp, #0x1a0]
100ba3040:     	ldr	x8, [x9]
100ba3044:     	subs	x8, x8, #0x1
100ba3048:     	str	x8, [x9]
100ba304c:     	b.eq	0x100ba34bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2310>
100ba3050:     	ldr	x9, [sp, #0x198]
100ba3054:     	ldr	x8, [x9]
100ba3058:     	subs	x8, x8, #0x1
100ba305c:     	str	x8, [x9]
100ba3060:     	b.eq	0x100ba34e0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2334>
100ba3064:     	ldr	x9, [sp, #0x190]
100ba3068:     	ldr	x8, [x9]
100ba306c:     	subs	x8, x8, #0x1
100ba3070:     	str	x8, [x9]
100ba3074:     	b.eq	0x100ba3504 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2358>
100ba3078:     	ldr	x9, [sp, #0x188]
100ba307c:     	ldr	x8, [x9]
100ba3080:     	subs	x8, x8, #0x1
100ba3084:     	str	x8, [x9]
100ba3088:     	b.eq	0x100ba3528 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x237c>
100ba308c:     	ldr	x9, [sp, #0x180]
100ba3090:     	ldr	x8, [x9]
100ba3094:     	subs	x8, x8, #0x1
100ba3098:     	str	x8, [x9]
100ba309c:     	b.eq	0x100ba354c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x23a0>
100ba30a0:     	ldr	x9, [sp, #0x128]
100ba30a4:     	ldr	x8, [x9]
100ba30a8:     	subs	x8, x8, #0x1
100ba30ac:     	str	x8, [x9]
100ba30b0:     	b.eq	0x100ba3570 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x23c4>
100ba30b4:     	ldr	x9, [sp, #0x120]
100ba30b8:     	ldr	x8, [x9]
100ba30bc:     	subs	x8, x8, #0x1
100ba30c0:     	str	x8, [x9]
100ba30c4:     	b.eq	0x100ba3594 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x23e8>
100ba30c8:     	ldr	x8, [x19]
100ba30cc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba30d0:     	ldr	x0, [x0, #0x388]
100ba30d4:     	subs	x8, x8, #0x1
100ba30d8:     	str	x8, [x19]
100ba30dc:     	b.ne	0x100ba1a38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x88c>
100ba30e0:     	b	0x100ba1a20 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x874>
100ba30e4:     	ldr	q0, [x26, #0x60]
100ba30e8:     	stur	q0, [x29, #-0xa0]
100ba30ec:     	ldr	x8, [x26, #0x70]
100ba30f0:     	stp	xzr, xzr, [x26, #0x68]
100ba30f4:     	str	xzr, [x26, #0x60]
100ba30f8:     	stur	x8, [x29, #-0x70]
100ba30fc:     	ldur	q0, [x29, #-0xa0]
100ba3100:     	stur	q0, [x29, #-0x80]
100ba3104:     	stp	xzr, xzr, [x29, #-0x98]
100ba3108:     	stur	xzr, [x29, #-0xa0]
100ba310c:     	ldr	x9, [sp, #0x118]
100ba3110:     	ldr	x8, [x9]
100ba3114:     	subs	x8, x8, #0x1
100ba3118:     	str	x8, [x9]
100ba311c:     	b.ne	0x100ba3130 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f84>
100ba3120:     	ldr	x0, [sp, #0x118]
100ba3124:     	ldr	x8, [x0, #0x8]
100ba3128:     	ldr	x8, [x8, #0x30]
100ba312c:     	blr	x8
100ba3130:     	ldur	q0, [x29, #-0x80]
100ba3134:     	stur	q0, [x29, #-0xa0]
100ba3138:     	ldur	x8, [x29, #-0x70]
100ba313c:     	stur	x8, [x29, #-0x90]
100ba3140:     	b	0x100ba35e0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2434>
100ba3144:     	ldr	x8, [x27, #0x8]
100ba3148:     	ldr	x8, [x8, #0x30]
100ba314c:     	mov	x0, x27
100ba3150:     	blr	x8
100ba3154:     	ldr	x9, [sp, #0x130]
100ba3158:     	ldr	x8, [x9]
100ba315c:     	subs	x8, x8, #0x1
100ba3160:     	str	x8, [x9]
100ba3164:     	b.ne	0x100ba2e7c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1cd0>
100ba3168:     	ldr	x0, [sp, #0x130]
100ba316c:     	ldr	x8, [x0, #0x8]
100ba3170:     	ldr	x8, [x8, #0x30]
100ba3174:     	blr	x8
100ba3178:     	ldr	x8, [x25]
100ba317c:     	subs	x8, x8, #0x1
100ba3180:     	str	x8, [x25]
100ba3184:     	b.ne	0x100ba2e8c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ce0>
100ba3188:     	ldr	x8, [x25, #0x8]
100ba318c:     	ldr	x8, [x8, #0x30]
100ba3190:     	mov	x0, x25
100ba3194:     	blr	x8
100ba3198:     	ldr	x8, [x24]
100ba319c:     	subs	x8, x8, #0x1
100ba31a0:     	str	x8, [x24]
100ba31a4:     	b.ne	0x100ba2e9c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1cf0>
100ba31a8:     	ldr	x8, [x24, #0x8]
100ba31ac:     	ldr	x8, [x8, #0x30]
100ba31b0:     	mov	x0, x24
100ba31b4:     	blr	x8
100ba31b8:     	ldr	x8, [x23]
100ba31bc:     	subs	x8, x8, #0x1
100ba31c0:     	str	x8, [x23]
100ba31c4:     	b.ne	0x100ba2eac <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d00>
100ba31c8:     	ldr	x8, [x23, #0x8]
100ba31cc:     	ldr	x8, [x8, #0x30]
100ba31d0:     	mov	x0, x23
100ba31d4:     	blr	x8
100ba31d8:     	ldur	x9, [x29, #-0xd0]
100ba31dc:     	ldr	x8, [x9]
100ba31e0:     	subs	x8, x8, #0x1
100ba31e4:     	str	x8, [x9]
100ba31e8:     	b.ne	0x100ba2ec0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d14>
100ba31ec:     	ldur	x0, [x29, #-0xd0]
100ba31f0:     	ldr	x8, [x0, #0x8]
100ba31f4:     	ldr	x8, [x8, #0x30]
100ba31f8:     	blr	x8
100ba31fc:     	ldur	x9, [x29, #-0xd8]
100ba3200:     	ldr	x8, [x9]
100ba3204:     	subs	x8, x8, #0x1
100ba3208:     	str	x8, [x9]
100ba320c:     	b.ne	0x100ba2ed4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d28>
100ba3210:     	ldur	x0, [x29, #-0xd8]
100ba3214:     	ldr	x8, [x0, #0x8]
100ba3218:     	ldr	x8, [x8, #0x30]
100ba321c:     	blr	x8
100ba3220:     	ldur	x9, [x29, #-0xe0]
100ba3224:     	ldr	x8, [x9]
100ba3228:     	subs	x8, x8, #0x1
100ba322c:     	str	x8, [x9]
100ba3230:     	b.ne	0x100ba2ee8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d3c>
100ba3234:     	ldur	x0, [x29, #-0xe0]
100ba3238:     	ldr	x8, [x0, #0x8]
100ba323c:     	ldr	x8, [x8, #0x30]
100ba3240:     	blr	x8
100ba3244:     	ldur	x9, [x29, #-0xe8]
100ba3248:     	ldr	x8, [x9]
100ba324c:     	subs	x8, x8, #0x1
100ba3250:     	str	x8, [x9]
100ba3254:     	b.ne	0x100ba2efc <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d50>
100ba3258:     	ldur	x0, [x29, #-0xe8]
100ba325c:     	ldr	x8, [x0, #0x8]
100ba3260:     	ldr	x8, [x8, #0x30]
100ba3264:     	blr	x8
100ba3268:     	ldur	x9, [x29, #-0xf0]
100ba326c:     	ldr	x8, [x9]
100ba3270:     	subs	x8, x8, #0x1
100ba3274:     	str	x8, [x9]
100ba3278:     	b.ne	0x100ba2f10 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d64>
100ba327c:     	ldur	x0, [x29, #-0xf0]
100ba3280:     	ldr	x8, [x0, #0x8]
100ba3284:     	ldr	x8, [x8, #0x30]
100ba3288:     	blr	x8
100ba328c:     	ldur	x9, [x29, #-0xf8]
100ba3290:     	ldr	x8, [x9]
100ba3294:     	subs	x8, x8, #0x1
100ba3298:     	str	x8, [x9]
100ba329c:     	b.ne	0x100ba2f24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d78>
100ba32a0:     	ldur	x0, [x29, #-0xf8]
100ba32a4:     	ldr	x8, [x0, #0x8]
100ba32a8:     	ldr	x8, [x8, #0x30]
100ba32ac:     	blr	x8
100ba32b0:     	ldr	x9, [sp, #0x138]
100ba32b4:     	ldr	x8, [x9]
100ba32b8:     	subs	x8, x8, #0x1
100ba32bc:     	str	x8, [x9]
100ba32c0:     	b.ne	0x100ba2f38 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1d8c>
100ba32c4:     	ldr	x0, [sp, #0x138]
100ba32c8:     	ldr	x8, [x0, #0x8]
100ba32cc:     	ldr	x8, [x8, #0x30]
100ba32d0:     	blr	x8
100ba32d4:     	ldr	x9, [sp, #0x140]
100ba32d8:     	ldr	x8, [x9]
100ba32dc:     	subs	x8, x8, #0x1
100ba32e0:     	str	x8, [x9]
100ba32e4:     	b.ne	0x100ba2f4c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1da0>
100ba32e8:     	ldr	x0, [sp, #0x140]
100ba32ec:     	ldr	x8, [x0, #0x8]
100ba32f0:     	ldr	x8, [x8, #0x30]
100ba32f4:     	blr	x8
100ba32f8:     	ldr	x9, [sp, #0x148]
100ba32fc:     	ldr	x8, [x9]
100ba3300:     	subs	x8, x8, #0x1
100ba3304:     	str	x8, [x9]
100ba3308:     	b.ne	0x100ba2f60 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1db4>
100ba330c:     	ldr	x0, [sp, #0x148]
100ba3310:     	ldr	x8, [x0, #0x8]
100ba3314:     	ldr	x8, [x8, #0x30]
100ba3318:     	blr	x8
100ba331c:     	ldr	x9, [sp, #0x150]
100ba3320:     	ldr	x8, [x9]
100ba3324:     	subs	x8, x8, #0x1
100ba3328:     	str	x8, [x9]
100ba332c:     	b.ne	0x100ba2f74 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1dc8>
100ba3330:     	ldr	x0, [sp, #0x150]
100ba3334:     	ldr	x8, [x0, #0x8]
100ba3338:     	ldr	x8, [x8, #0x30]
100ba333c:     	blr	x8
100ba3340:     	ldr	x9, [sp, #0x158]
100ba3344:     	ldr	x8, [x9]
100ba3348:     	subs	x8, x8, #0x1
100ba334c:     	str	x8, [x9]
100ba3350:     	b.ne	0x100ba2f88 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ddc>
100ba3354:     	ldr	x0, [sp, #0x158]
100ba3358:     	ldr	x8, [x0, #0x8]
100ba335c:     	ldr	x8, [x8, #0x30]
100ba3360:     	blr	x8
100ba3364:     	ldr	x9, [sp, #0x160]
100ba3368:     	ldr	x8, [x9]
100ba336c:     	subs	x8, x8, #0x1
100ba3370:     	str	x8, [x9]
100ba3374:     	b.ne	0x100ba2f9c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1df0>
100ba3378:     	ldr	x0, [sp, #0x160]
100ba337c:     	ldr	x8, [x0, #0x8]
100ba3380:     	ldr	x8, [x8, #0x30]
100ba3384:     	blr	x8
100ba3388:     	ldr	x9, [sp, #0x168]
100ba338c:     	ldr	x8, [x9]
100ba3390:     	subs	x8, x8, #0x1
100ba3394:     	str	x8, [x9]
100ba3398:     	b.ne	0x100ba2fb0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e04>
100ba339c:     	ldr	x0, [sp, #0x168]
100ba33a0:     	ldr	x8, [x0, #0x8]
100ba33a4:     	ldr	x8, [x8, #0x30]
100ba33a8:     	blr	x8
100ba33ac:     	ldr	x9, [sp, #0x170]
100ba33b0:     	ldr	x8, [x9]
100ba33b4:     	subs	x8, x8, #0x1
100ba33b8:     	str	x8, [x9]
100ba33bc:     	b.ne	0x100ba2fc4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e18>
100ba33c0:     	ldr	x0, [sp, #0x170]
100ba33c4:     	ldr	x8, [x0, #0x8]
100ba33c8:     	ldr	x8, [x8, #0x30]
100ba33cc:     	blr	x8
100ba33d0:     	ldr	x9, [sp, #0x178]
100ba33d4:     	ldr	x8, [x9]
100ba33d8:     	subs	x8, x8, #0x1
100ba33dc:     	str	x8, [x9]
100ba33e0:     	b.ne	0x100ba2fd8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e2c>
100ba33e4:     	ldr	x0, [sp, #0x178]
100ba33e8:     	ldr	x8, [x0, #0x8]
100ba33ec:     	ldr	x8, [x8, #0x30]
100ba33f0:     	blr	x8
100ba33f4:     	ldur	x9, [x29, #-0xc8]
100ba33f8:     	ldr	x8, [x9]
100ba33fc:     	subs	x8, x8, #0x1
100ba3400:     	str	x8, [x9]
100ba3404:     	b.ne	0x100ba2fec <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e40>
100ba3408:     	ldur	x0, [x29, #-0xc8]
100ba340c:     	ldr	x8, [x0, #0x8]
100ba3410:     	ldr	x8, [x8, #0x30]
100ba3414:     	blr	x8
100ba3418:     	ldur	x9, [x29, #-0x100]
100ba341c:     	ldr	x8, [x9]
100ba3420:     	subs	x8, x8, #0x1
100ba3424:     	str	x8, [x9]
100ba3428:     	b.ne	0x100ba3000 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e54>
100ba342c:     	ldur	x0, [x29, #-0x100]
100ba3430:     	ldr	x8, [x0, #0x8]
100ba3434:     	ldr	x8, [x8, #0x30]
100ba3438:     	blr	x8
100ba343c:     	ldr	x9, [sp, #0x1b8]
100ba3440:     	ldr	x8, [x9]
100ba3444:     	subs	x8, x8, #0x1
100ba3448:     	str	x8, [x9]
100ba344c:     	b.ne	0x100ba3014 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e68>
100ba3450:     	ldr	x0, [sp, #0x1b8]
100ba3454:     	ldr	x8, [x0, #0x8]
100ba3458:     	ldr	x8, [x8, #0x30]
100ba345c:     	blr	x8
100ba3460:     	ldr	x9, [sp, #0x1b0]
100ba3464:     	ldr	x8, [x9]
100ba3468:     	subs	x8, x8, #0x1
100ba346c:     	str	x8, [x9]
100ba3470:     	b.ne	0x100ba3028 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e7c>
100ba3474:     	ldr	x0, [sp, #0x1b0]
100ba3478:     	ldr	x8, [x0, #0x8]
100ba347c:     	ldr	x8, [x8, #0x30]
100ba3480:     	blr	x8
100ba3484:     	ldr	x9, [sp, #0x1a8]
100ba3488:     	ldr	x8, [x9]
100ba348c:     	subs	x8, x8, #0x1
100ba3490:     	str	x8, [x9]
100ba3494:     	b.ne	0x100ba303c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1e90>
100ba3498:     	ldr	x0, [sp, #0x1a8]
100ba349c:     	ldr	x8, [x0, #0x8]
100ba34a0:     	ldr	x8, [x8, #0x30]
100ba34a4:     	blr	x8
100ba34a8:     	ldr	x9, [sp, #0x1a0]
100ba34ac:     	ldr	x8, [x9]
100ba34b0:     	subs	x8, x8, #0x1
100ba34b4:     	str	x8, [x9]
100ba34b8:     	b.ne	0x100ba3050 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ea4>
100ba34bc:     	ldr	x0, [sp, #0x1a0]
100ba34c0:     	ldr	x8, [x0, #0x8]
100ba34c4:     	ldr	x8, [x8, #0x30]
100ba34c8:     	blr	x8
100ba34cc:     	ldr	x9, [sp, #0x198]
100ba34d0:     	ldr	x8, [x9]
100ba34d4:     	subs	x8, x8, #0x1
100ba34d8:     	str	x8, [x9]
100ba34dc:     	b.ne	0x100ba3064 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1eb8>
100ba34e0:     	ldr	x0, [sp, #0x198]
100ba34e4:     	ldr	x8, [x0, #0x8]
100ba34e8:     	ldr	x8, [x8, #0x30]
100ba34ec:     	blr	x8
100ba34f0:     	ldr	x9, [sp, #0x190]
100ba34f4:     	ldr	x8, [x9]
100ba34f8:     	subs	x8, x8, #0x1
100ba34fc:     	str	x8, [x9]
100ba3500:     	b.ne	0x100ba3078 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ecc>
100ba3504:     	ldr	x0, [sp, #0x190]
100ba3508:     	ldr	x8, [x0, #0x8]
100ba350c:     	ldr	x8, [x8, #0x30]
100ba3510:     	blr	x8
100ba3514:     	ldr	x9, [sp, #0x188]
100ba3518:     	ldr	x8, [x9]
100ba351c:     	subs	x8, x8, #0x1
100ba3520:     	str	x8, [x9]
100ba3524:     	b.ne	0x100ba308c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ee0>
100ba3528:     	ldr	x0, [sp, #0x188]
100ba352c:     	ldr	x8, [x0, #0x8]
100ba3530:     	ldr	x8, [x8, #0x30]
100ba3534:     	blr	x8
100ba3538:     	ldr	x9, [sp, #0x180]
100ba353c:     	ldr	x8, [x9]
100ba3540:     	subs	x8, x8, #0x1
100ba3544:     	str	x8, [x9]
100ba3548:     	b.ne	0x100ba30a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1ef4>
100ba354c:     	ldr	x0, [sp, #0x180]
100ba3550:     	ldr	x8, [x0, #0x8]
100ba3554:     	ldr	x8, [x8, #0x30]
100ba3558:     	blr	x8
100ba355c:     	ldr	x9, [sp, #0x128]
100ba3560:     	ldr	x8, [x9]
100ba3564:     	subs	x8, x8, #0x1
100ba3568:     	str	x8, [x9]
100ba356c:     	b.ne	0x100ba30b4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f08>
100ba3570:     	ldr	x0, [sp, #0x128]
100ba3574:     	ldr	x8, [x0, #0x8]
100ba3578:     	ldr	x8, [x8, #0x30]
100ba357c:     	blr	x8
100ba3580:     	ldr	x9, [sp, #0x120]
100ba3584:     	ldr	x8, [x9]
100ba3588:     	subs	x8, x8, #0x1
100ba358c:     	str	x8, [x9]
100ba3590:     	b.ne	0x100ba30c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f1c>
100ba3594:     	ldr	x0, [sp, #0x120]
100ba3598:     	ldr	x8, [x0, #0x8]
100ba359c:     	ldr	x8, [x8, #0x30]
100ba35a0:     	blr	x8
100ba35a4:     	b	0x100ba30c8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x1f1c>
100ba35a8:     	ldr	q0, [x26, #0x60]
100ba35ac:     	stur	q0, [x29, #-0xa0]
100ba35b0:     	ldr	x8, [x26, #0x70]
100ba35b4:     	stur	x8, [x29, #-0x90]
100ba35b8:     	stp	xzr, xzr, [x26, #0x68]
100ba35bc:     	str	xzr, [x26, #0x60]
100ba35c0:     	mov	w1, #0x68               ; =104
100ba35c4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba35c8:     	ldr	q0, [x26, #0x60]
100ba35cc:     	stur	q0, [x29, #-0xa0]
100ba35d0:     	ldr	x8, [x26, #0x70]
100ba35d4:     	stur	x8, [x29, #-0x90]
100ba35d8:     	stp	xzr, xzr, [x26, #0x68]
100ba35dc:     	str	xzr, [x26, #0x60]
100ba35e0:     	mov	w1, #0x69               ; =105
100ba35e4:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba35e8:     	ldr	q0, [x26, #0x60]
100ba35ec:     	stur	q0, [x29, #-0xa0]
100ba35f0:     	ldr	x8, [x26, #0x70]
100ba35f4:     	stur	x8, [x29, #-0x90]
100ba35f8:     	stp	xzr, xzr, [x26, #0x68]
100ba35fc:     	str	xzr, [x26, #0x60]
100ba3600:     	mov	w1, #0x6a               ; =106
100ba3604:     	b	0x100ba1568 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x3bc>
100ba3608:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba360c:     	ldr	x2, [x8, #0x360]
100ba3610:     	sub	x1, x29, #0xa0
100ba3614:     	mov	x0, x26
100ba3618:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ba361c:     	b	0x100ba2a7c <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x18d0>
100ba3620:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3624:     	ldr	x2, [x8, #0x370]
100ba3628:     	sub	x1, x29, #0xa0
100ba362c:     	mov	x0, x26
100ba3630:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ba3634:     	b	0x100ba2b64 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x19b8>
100ba3638:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba363c:     	ldr	x2, [x8, #0x388]
100ba3640:     	sub	x1, x29, #0xa0
100ba3644:     	mov	x0, x26
100ba3648:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ba364c:     	b	0x100ba35e0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__+0x2434>

0000000100ba3d84 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda>:
100ba3d84:     	sub	sp, sp, #0x90
100ba3d88:     	stp	x26, x25, [sp, #0x40]
100ba3d8c:     	stp	x24, x23, [sp, #0x50]
100ba3d90:     	stp	x22, x21, [sp, #0x60]
100ba3d94:     	stp	x20, x19, [sp, #0x70]
100ba3d98:     	stp	x29, x30, [sp, #0x80]
100ba3d9c:     	add	x29, sp, #0x80
100ba3da0:     	mov	x20, x1
100ba3da4:     	mov	x19, x0
100ba3da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba3dac:     	ldr	x8, [x8, #0x10]
100ba3db0:     	ldr	x8, [x8]
100ba3db4:     	str	x8, [sp, #0x38]
100ba3db8:     	stp	xzr, xzr, [sp, #0x10]
100ba3dbc:     	str	xzr, [sp, #0x20]
100ba3dc0:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3dc4:     	ldr	x21, [x23, #0x1b8]
100ba3dc8:     	cbz	x21, 0x100ba3e08 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x84>
100ba3dcc:     	ldr	x8, [x21]
100ba3dd0:     	cmp	x8, #0x2
100ba3dd4:     	b.lt	0x100ba3de4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x60>
100ba3dd8:     	sub	x8, x8, #0x1
100ba3ddc:     	str	x8, [x21]
100ba3de0:     	b	0x100ba3e08 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x84>
100ba3de4:     	ldr	x9, [x21, #0x10]
100ba3de8:     	cbz	x9, 0x100ba3e30 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0xac>
100ba3dec:     	subs	x8, x8, #0x1
100ba3df0:     	str	x8, [x21]
100ba3df4:     	b.ne	0x100ba3e08 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x84>
100ba3df8:     	ldr	x8, [x21, #0x8]
100ba3dfc:     	ldr	x8, [x8, #0x30]
100ba3e00:     	mov	x0, x21
100ba3e04:     	blr	x8
100ba3e08:     	adrp	x22, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3e0c:     	add	x22, x22, #0x140
100ba3e10:     	ldr	x1, [x22]
100ba3e14:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba3e18:     	ldr	x2, [x8, #0xc80]
100ba3e1c:     	mov	x0, x19
100ba3e20:     	mov	w3, #0x8                ; =8
100ba3e24:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba3e28:     	mov	x21, x0
100ba3e2c:     	str	x0, [x22, #0x78]
100ba3e30:     	ldr	x9, [x19, #0x38]
100ba3e34:     	add	x10, x21, #0x58
100ba3e38:     	ldr	x8, [x9, #0x8]
100ba3e3c:     	str	x8, [x21, #0x88]
100ba3e40:     	str	x10, [x9, #0x8]
100ba3e44:     	cbz	x8, 0x100ba3e90 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x10c>
100ba3e48:     	ldrb	w9, [x8, #0x45]
100ba3e4c:     	cmp	w9, #0x1
100ba3e50:     	b.eq	0x100ba3e70 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0xec>
100ba3e54:     	ldr	x9, [x8, #0x38]
100ba3e58:     	ldr	x10, [x8, #0x20]
100ba3e5c:     	ldrsw	x11, [x10, #0xa8]
100ba3e60:     	add	x10, x10, x11, lsl #1
100ba3e64:     	add	x10, x10, #0xb8
100ba3e68:     	cmp	x9, x10
100ba3e6c:     	b.lo	0x100ba3e90 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x10c>
100ba3e70:     	ldr	x9, [x21, #0x80]
100ba3e74:     	cbz	x9, 0x100ba3e90 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x10c>
100ba3e78:     	ldr	x8, [x8, #0x28]
100ba3e7c:     	str	x8, [x9, #0x10]
100ba3e80:     	cbz	x8, 0x100ba3e90 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x10c>
100ba3e84:     	ldr	x9, [x8]
100ba3e88:     	add	x9, x9, #0x1
100ba3e8c:     	str	x9, [x8]
100ba3e90:     	str	wzr, [x21, #0x40]
100ba3e94:     	ldr	x8, [x21]
100ba3e98:     	add	x8, x8, #0x1
100ba3e9c:     	str	x8, [x21]
100ba3ea0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba3ea4:     	ldr	x0, [x8, #0xc88]
100ba3ea8:     	ldr	x22, [x0, #0x20]
100ba3eac:     	ldrb	w8, [x22, #0xa]
100ba3eb0:     	cbz	w8, 0x100ba42dc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x558>
100ba3eb4:     	ldr	w8, [x22, #0xc]
100ba3eb8:     	cbz	w8, 0x100ba3edc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x158>
100ba3ebc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba3ec0:     	ldr	w10, [x9, #0xda0]
100ba3ec4:     	cmp	w8, w10
100ba3ec8:     	b.ne	0x100ba3f00 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x17c>
100ba3ecc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3ed0:     	ldr	x0, [x8, #0x1c0]
100ba3ed4:     	tbz	x0, #0x3f, 0x100ba3f24 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x1a0>
100ba3ed8:     	b	0x100ba431c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x598>
100ba3edc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba3ee0:     	ldr	w8, [x9, #0xda4]
100ba3ee4:     	add	w10, w8, #0x1
100ba3ee8:     	str	w10, [x9, #0xda4]
100ba3eec:     	str	w8, [x22, #0xc]
100ba3ef0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba3ef4:     	ldr	w10, [x9, #0xda0]
100ba3ef8:     	cmp	w8, w10
100ba3efc:     	b.eq	0x100ba3ecc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x148>
100ba3f00:     	str	w8, [x9, #0xda0]
100ba3f04:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3f08:     	add	x24, x24, #0x1c0
100ba3f0c:     	ldr	x1, [x24, #0x1f8]
100ba3f10:     	ldr	x2, [x1, #0x18]
100ba3f14:     	mov	x0, x22
100ba3f18:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba3f1c:     	str	x0, [x24]
100ba3f20:     	tbnz	x0, #0x3f, 0x100ba431c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x598>
100ba3f24:     	ldrb	w8, [x22, #0x9]
100ba3f28:     	mov	w9, #0x1                ; =1
100ba3f2c:     	lsl	x8, x9, x8
100ba3f30:     	add	x8, x22, x8
100ba3f34:     	add	x24, x8, #0x20
100ba3f38:     	add	x8, x24, x0, lsl #4
100ba3f3c:     	ldr	x1, [x8, #0x8]
100ba3f40:     	cbz	x1, 0x100ba42f0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x56c>
100ba3f44:     	ldr	x8, [x20, #0xd8]
100ba3f48:     	ldr	x8, [x8, #0x10]
100ba3f4c:     	cbz	x8, 0x100ba3fd8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x254>
100ba3f50:     	mov	w9, #0x57               ; =87
100ba3f54:     	str	w9, [x21, #0x28]
100ba3f58:     	str	x8, [sp, #0x30]
100ba3f5c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3f60:     	ldr	x3, [x8, #0x3c0]
100ba3f64:     	add	x2, sp, #0x30
100ba3f68:     	mov	x0, x19
100ba3f6c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100ba3f70:     	cbz	x0, 0x100ba40a8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x324>
100ba3f74:     	ldr	x8, [x19, #0x38]
100ba3f78:     	ldr	x9, [x8, #0x8]
100ba3f7c:     	ldp	x19, x9, [x9, #0x28]
100ba3f80:     	str	x9, [x8, #0x8]
100ba3f84:     	mov	w8, #-0x1               ; =-1
100ba3f88:     	str	w8, [x19, #0x40]
100ba3f8c:     	ldr	x8, [x19, #0x10]
100ba3f90:     	cbz	x8, 0x100ba3fa8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x224>
100ba3f94:     	str	xzr, [x19, #0x10]
100ba3f98:     	ldr	x9, [x8]
100ba3f9c:     	subs	x9, x9, #0x1
100ba3fa0:     	str	x9, [x8]
100ba3fa4:     	b.eq	0x100ba42b0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x52c>
100ba3fa8:     	ldr	x8, [x19]
100ba3fac:     	subs	x8, x8, #0x1
100ba3fb0:     	str	x8, [x19]
100ba3fb4:     	b.ne	0x100ba3fd0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x24c>
100ba3fb8:     	ldr	x8, [x19, #0x8]
100ba3fbc:     	ldr	x8, [x8, #0x30]
100ba3fc0:     	mov	x20, x0
100ba3fc4:     	mov	x0, x19
100ba3fc8:     	blr	x8
100ba3fcc:     	mov	x0, x20
100ba3fd0:     	str	xzr, [x19, #0x88]
100ba3fd4:     	b	0x100ba425c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x4d8>
100ba3fd8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba3fdc:     	ldr	x2, [x8, #0x390]
100ba3fe0:     	add	x1, sp, #0x10
100ba3fe4:     	mov	x0, x19
100ba3fe8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100ba3fec:     	ldr	x8, [sp, #0x10]
100ba3ff0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba3ff4:     	ldr	x25, [x25, #0x388]
100ba3ff8:     	cmp	x8, x25
100ba3ffc:     	b.eq	0x100ba401c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x298>
100ba4000:     	cbz	x8, 0x100ba401c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x298>
100ba4004:     	add	x8, sp, #0x10
100ba4008:     	add	x1, sp, #0x10
100ba400c:     	orr	x2, x8, #0x8
100ba4010:     	add	x3, x8, #0x10
100ba4014:     	mov	x0, x19
100ba4018:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ba401c:     	ldr	x22, [sp, #0x18]
100ba4020:     	ldr	x24, [x19, #0x140]
100ba4024:     	cmp	x24, x22
100ba4028:     	b.eq	0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba402c:     	cbz	x24, 0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba4030:     	cmp	x24, x25
100ba4034:     	b.eq	0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba4038:     	mov	x0, x24
100ba403c:     	mov	x8, x0
100ba4040:     	ldr	x0, [x0, #0x30]
100ba4044:     	cbz	x0, 0x100ba4070 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x2ec>
100ba4048:     	cmp	x0, x22
100ba404c:     	b.ne	0x100ba403c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x2b8>
100ba4050:     	str	xzr, [x8, #0x30]
100ba4054:     	ldr	x8, [x0]
100ba4058:     	subs	x8, x8, #0x1
100ba405c:     	str	x8, [x0]
100ba4060:     	b.ne	0x100ba4070 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x2ec>
100ba4064:     	ldr	x8, [x0, #0x8]
100ba4068:     	ldr	x8, [x8, #0x30]
100ba406c:     	blr	x8
100ba4070:     	ldr	x8, [x24]
100ba4074:     	add	x8, x8, #0x1
100ba4078:     	str	x8, [x24]
100ba407c:     	ldr	x0, [x22, #0x30]
100ba4080:     	str	x24, [x22, #0x30]
100ba4084:     	cbz	x0, 0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba4088:     	ldr	x8, [x0]
100ba408c:     	subs	x8, x8, #0x1
100ba4090:     	str	x8, [x0]
100ba4094:     	b.ne	0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba4098:     	ldr	x8, [x0, #0x8]
100ba409c:     	ldr	x8, [x8, #0x30]
100ba40a0:     	blr	x8
100ba40a4:     	b	0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba40a8:     	ldr	q0, [x19, #0x60]
100ba40ac:     	str	q0, [sp, #0x10]
100ba40b0:     	ldr	x8, [x19, #0x70]
100ba40b4:     	str	x8, [sp, #0x20]
100ba40b8:     	stp	xzr, xzr, [x19, #0x68]
100ba40bc:     	str	xzr, [x19, #0x60]
100ba40c0:     	ldr	x22, [sp, #0x20]
100ba40c4:     	cbz	x22, 0x100ba40fc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x378>
100ba40c8:     	ldr	x8, [x22, #0x18]
100ba40cc:     	cmp	x8, x21
100ba40d0:     	b.eq	0x100ba413c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3b8>
100ba40d4:     	mov	x0, x21
100ba40d8:     	mov	w1, #0x57               ; =87
100ba40dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba40e0:     	str	x22, [x0, #0x10]
100ba40e4:     	ldr	x8, [x22]
100ba40e8:     	add	x8, x8, #0x1
100ba40ec:     	str	x8, [x22]
100ba40f0:     	ldr	x8, [sp, #0x20]
100ba40f4:     	cbnz	x8, 0x100ba4110 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x38c>
100ba40f8:     	b	0x100ba4138 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3b4>
100ba40fc:     	mov	x0, x21
100ba4100:     	mov	w1, #0x57               ; =87
100ba4104:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba4108:     	ldr	x8, [sp, #0x20]
100ba410c:     	cbz	x8, 0x100ba4138 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3b4>
100ba4110:     	ldr	x9, [x8]
100ba4114:     	subs	x9, x9, #0x1
100ba4118:     	str	x9, [x8]
100ba411c:     	b.ne	0x100ba4138 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3b4>
100ba4120:     	ldr	x9, [x8, #0x8]
100ba4124:     	ldr	x9, [x9, #0x30]
100ba4128:     	mov	x22, x0
100ba412c:     	mov	x0, x8
100ba4130:     	blr	x9
100ba4134:     	mov	x0, x22
100ba4138:     	str	x0, [sp, #0x20]
100ba413c:     	ldr	x8, [x20, #0xd8]
100ba4140:     	str	x8, [sp]
100ba4144:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba4148:     	add	x1, x1, #0x934
100ba414c:     	mov	x0, x21
100ba4150:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba4154:     	ldr	x0, [x23, #0x1b8]
100ba4158:     	cmp	x21, x0
100ba415c:     	b.ne	0x100ba4180 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3fc>
100ba4160:     	ldr	x8, [x0]
100ba4164:     	subs	x8, x8, #0x1
100ba4168:     	str	x8, [x0]
100ba416c:     	b.ne	0x100ba417c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x3f8>
100ba4170:     	ldr	x8, [x0, #0x8]
100ba4174:     	ldr	x8, [x8, #0x30]
100ba4178:     	blr	x8
100ba417c:     	str	xzr, [x23, #0x1b8]
100ba4180:     	ldr	x8, [x19, #0x38]
100ba4184:     	ldr	x9, [x8, #0x8]
100ba4188:     	ldp	x20, x9, [x9, #0x28]
100ba418c:     	str	x9, [x8, #0x8]
100ba4190:     	mov	w8, #-0x1               ; =-1
100ba4194:     	str	w8, [x20, #0x40]
100ba4198:     	ldr	x0, [x20, #0x10]
100ba419c:     	cbz	x0, 0x100ba41b4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x430>
100ba41a0:     	str	xzr, [x20, #0x10]
100ba41a4:     	ldr	x8, [x0]
100ba41a8:     	subs	x8, x8, #0x1
100ba41ac:     	str	x8, [x0]
100ba41b0:     	b.eq	0x100ba4290 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x50c>
100ba41b4:     	ldr	x8, [x20]
100ba41b8:     	subs	x8, x8, #0x1
100ba41bc:     	str	x8, [x20]
100ba41c0:     	b.ne	0x100ba41d4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x450>
100ba41c4:     	ldr	x8, [x20, #0x8]
100ba41c8:     	ldr	x8, [x8, #0x30]
100ba41cc:     	mov	x0, x20
100ba41d0:     	blr	x8
100ba41d4:     	str	xzr, [x20, #0x88]
100ba41d8:     	ldr	x8, [sp, #0x20]
100ba41dc:     	ldp	x0, x21, [x19, #0x60]
100ba41e0:     	ldr	x20, [x19, #0x70]
100ba41e4:     	ldr	q0, [sp, #0x10]
100ba41e8:     	str	q0, [x19, #0x60]
100ba41ec:     	str	x8, [x19, #0x70]
100ba41f0:     	cbz	x0, 0x100ba4210 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x48c>
100ba41f4:     	ldr	x8, [x0]
100ba41f8:     	subs	x8, x8, #0x1
100ba41fc:     	str	x8, [x0]
100ba4200:     	b.ne	0x100ba4210 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x48c>
100ba4204:     	ldr	x8, [x0, #0x8]
100ba4208:     	ldr	x8, [x8, #0x30]
100ba420c:     	blr	x8
100ba4210:     	cbz	x21, 0x100ba4234 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x4b0>
100ba4214:     	ldr	x8, [x21]
100ba4218:     	subs	x8, x8, #0x1
100ba421c:     	str	x8, [x21]
100ba4220:     	b.ne	0x100ba4234 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x4b0>
100ba4224:     	ldr	x8, [x21, #0x8]
100ba4228:     	ldr	x8, [x8, #0x30]
100ba422c:     	mov	x0, x21
100ba4230:     	blr	x8
100ba4234:     	cbz	x20, 0x100ba4258 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x4d4>
100ba4238:     	ldr	x8, [x20]
100ba423c:     	subs	x8, x8, #0x1
100ba4240:     	str	x8, [x20]
100ba4244:     	b.ne	0x100ba4258 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x4d4>
100ba4248:     	ldr	x8, [x20, #0x8]
100ba424c:     	ldr	x8, [x8, #0x30]
100ba4250:     	mov	x0, x20
100ba4254:     	blr	x8
100ba4258:     	mov	x0, #0x0                ; =0
100ba425c:     	ldr	x8, [sp, #0x38]
100ba4260:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba4264:     	ldr	x9, [x9, #0x10]
100ba4268:     	ldr	x9, [x9]
100ba426c:     	cmp	x9, x8
100ba4270:     	b.ne	0x100ba4338 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x5b4>
100ba4274:     	ldp	x29, x30, [sp, #0x80]
100ba4278:     	ldp	x20, x19, [sp, #0x70]
100ba427c:     	ldp	x22, x21, [sp, #0x60]
100ba4280:     	ldp	x24, x23, [sp, #0x50]
100ba4284:     	ldp	x26, x25, [sp, #0x40]
100ba4288:     	add	sp, sp, #0x90
100ba428c:     	ret
100ba4290:     	ldr	x8, [x0, #0x8]
100ba4294:     	ldr	x8, [x8, #0x30]
100ba4298:     	blr	x8
100ba429c:     	ldr	x8, [x20]
100ba42a0:     	subs	x8, x8, #0x1
100ba42a4:     	str	x8, [x20]
100ba42a8:     	b.ne	0x100ba41d4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x450>
100ba42ac:     	b	0x100ba41c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x440>
100ba42b0:     	ldr	x9, [x8, #0x8]
100ba42b4:     	ldr	x9, [x9, #0x30]
100ba42b8:     	mov	x20, x0
100ba42bc:     	mov	x0, x8
100ba42c0:     	blr	x9
100ba42c4:     	mov	x0, x20
100ba42c8:     	ldr	x8, [x19]
100ba42cc:     	subs	x8, x8, #0x1
100ba42d0:     	str	x8, [x19]
100ba42d4:     	b.ne	0x100ba3fd0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x24c>
100ba42d8:     	b	0x100ba3fb8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x234>
100ba42dc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba42e0:     	ldr	x1, [x8, #0x3b8]
100ba42e4:     	bl	0x100ba09fc <_GET_STRING_DICT_VALUE>
100ba42e8:     	mov	x1, x0
100ba42ec:     	b	0x100ba4318 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x594>
100ba42f0:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba42f4:     	add	x25, x25, #0x1c0
100ba42f8:     	ldr	x1, [x25, #0x1f8]
100ba42fc:     	ldr	x2, [x1, #0x18]
100ba4300:     	mov	x0, x22
100ba4304:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba4308:     	str	x0, [x25]
100ba430c:     	tbnz	x0, #0x3f, 0x100ba431c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x598>
100ba4310:     	add	x8, x24, x0, lsl #4
100ba4314:     	ldr	x1, [x8, #0x8]
100ba4318:     	cbnz	x1, 0x100ba3f44 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x1c0>
100ba431c:     	add	x1, sp, #0x10
100ba4320:     	add	x2, sp, #0x30
100ba4324:     	mov	x0, x19
100ba4328:     	bl	0x1024b5460 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1>
100ba432c:     	tbnz	w0, #0x0, 0x100ba40c0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x33c>
100ba4330:     	ldr	x1, [sp, #0x30]
100ba4334:     	b	0x100ba3f44 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda+0x1c0>
100ba4338:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba433c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda>:
100ba433c:     	sub	sp, sp, #0x90
100ba4340:     	stp	x26, x25, [sp, #0x40]
100ba4344:     	stp	x24, x23, [sp, #0x50]
100ba4348:     	stp	x22, x21, [sp, #0x60]
100ba434c:     	stp	x20, x19, [sp, #0x70]
100ba4350:     	stp	x29, x30, [sp, #0x80]
100ba4354:     	add	x29, sp, #0x80
100ba4358:     	mov	x21, x1
100ba435c:     	mov	x20, x0
100ba4360:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba4364:     	ldr	x8, [x8, #0x10]
100ba4368:     	ldr	x8, [x8]
100ba436c:     	str	x8, [sp, #0x38]
100ba4370:     	ldr	x19, [x2]
100ba4374:     	stp	xzr, xzr, [sp, #0x10]
100ba4378:     	str	xzr, [sp, #0x20]
100ba437c:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4380:     	ldr	x22, [x25, #0x1e0]
100ba4384:     	cbz	x22, 0x100ba43c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x88>
100ba4388:     	ldr	x8, [x22]
100ba438c:     	cmp	x8, #0x2
100ba4390:     	b.lt	0x100ba43a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x64>
100ba4394:     	sub	x8, x8, #0x1
100ba4398:     	str	x8, [x22]
100ba439c:     	b	0x100ba43c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x88>
100ba43a0:     	ldr	x9, [x22, #0x10]
100ba43a4:     	cbz	x9, 0x100ba43ec <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0xb0>
100ba43a8:     	subs	x8, x8, #0x1
100ba43ac:     	str	x8, [x22]
100ba43b0:     	b.ne	0x100ba43c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x88>
100ba43b4:     	ldr	x8, [x22, #0x8]
100ba43b8:     	ldr	x8, [x8, #0x30]
100ba43bc:     	mov	x0, x22
100ba43c0:     	blr	x8
100ba43c4:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba43c8:     	add	x23, x23, #0x138
100ba43cc:     	ldr	x1, [x23]
100ba43d0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba43d4:     	ldr	x2, [x8, #0xc80]
100ba43d8:     	mov	x0, x20
100ba43dc:     	mov	w3, #0x10               ; =16
100ba43e0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba43e4:     	mov	x22, x0
100ba43e8:     	str	x0, [x23, #0xa8]
100ba43ec:     	ldr	x9, [x20, #0x38]
100ba43f0:     	add	x10, x22, #0x58
100ba43f4:     	ldr	x8, [x9, #0x8]
100ba43f8:     	str	x8, [x22, #0x88]
100ba43fc:     	str	x10, [x9, #0x8]
100ba4400:     	cbz	x8, 0x100ba444c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x110>
100ba4404:     	ldrb	w9, [x8, #0x45]
100ba4408:     	cmp	w9, #0x1
100ba440c:     	b.eq	0x100ba442c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0xf0>
100ba4410:     	ldr	x9, [x8, #0x38]
100ba4414:     	ldr	x10, [x8, #0x20]
100ba4418:     	ldrsw	x11, [x10, #0xa8]
100ba441c:     	add	x10, x10, x11, lsl #1
100ba4420:     	add	x10, x10, #0xb8
100ba4424:     	cmp	x9, x10
100ba4428:     	b.lo	0x100ba444c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x110>
100ba442c:     	ldr	x9, [x22, #0x80]
100ba4430:     	cbz	x9, 0x100ba444c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x110>
100ba4434:     	ldr	x8, [x8, #0x28]
100ba4438:     	str	x8, [x9, #0x10]
100ba443c:     	cbz	x8, 0x100ba444c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x110>
100ba4440:     	ldr	x9, [x8]
100ba4444:     	add	x9, x9, #0x1
100ba4448:     	str	x9, [x8]
100ba444c:     	str	wzr, [x22, #0x40]
100ba4450:     	ldr	x8, [x22]
100ba4454:     	add	x8, x8, #0x1
100ba4458:     	str	x8, [x22]
100ba445c:     	ldr	x8, [x21, #0xd8]
100ba4460:     	ldr	x1, [x8, #0x10]
100ba4464:     	cbz	x1, 0x100ba452c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x1f0>
100ba4468:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba446c:     	ldr	x2, [x8, #0x3c8]
100ba4470:     	mov	x0, x20
100ba4474:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba4478:     	cbz	x0, 0x100ba4610 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2d4>
100ba447c:     	mov	x24, x0
100ba4480:     	mov	w8, #0x69               ; =105
100ba4484:     	str	w8, [x22, #0x28]
100ba4488:     	str	x19, [sp, #0x30]
100ba448c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4490:     	add	x8, x8, #0x3d0
100ba4494:     	ldp	x9, x4, [x8]
100ba4498:     	add	x2, sp, #0x30
100ba449c:     	add	x3, x9, #0x18
100ba44a0:     	mov	x0, x20
100ba44a4:     	mov	x1, x24
100ba44a8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100ba44ac:     	mov	x23, x0
100ba44b0:     	ldr	x8, [x24]
100ba44b4:     	subs	x8, x8, #0x1
100ba44b8:     	str	x8, [x24]
100ba44bc:     	b.eq	0x100ba45fc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2c0>
100ba44c0:     	cbz	x23, 0x100ba4610 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2d4>
100ba44c4:     	ldr	x8, [x20, #0x38]
100ba44c8:     	ldr	x9, [x8, #0x8]
100ba44cc:     	ldp	x20, x9, [x9, #0x28]
100ba44d0:     	str	x9, [x8, #0x8]
100ba44d4:     	mov	w8, #-0x1               ; =-1
100ba44d8:     	str	w8, [x20, #0x40]
100ba44dc:     	ldr	x0, [x20, #0x10]
100ba44e0:     	cbz	x0, 0x100ba4504 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x1c8>
100ba44e4:     	str	xzr, [x20, #0x10]
100ba44e8:     	ldr	x8, [x0]
100ba44ec:     	subs	x8, x8, #0x1
100ba44f0:     	str	x8, [x0]
100ba44f4:     	b.ne	0x100ba4504 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x1c8>
100ba44f8:     	ldr	x8, [x0, #0x8]
100ba44fc:     	ldr	x8, [x8, #0x30]
100ba4500:     	blr	x8
100ba4504:     	ldr	x8, [x20]
100ba4508:     	subs	x8, x8, #0x1
100ba450c:     	str	x8, [x20]
100ba4510:     	b.ne	0x100ba4524 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x1e8>
100ba4514:     	ldr	x8, [x20, #0x8]
100ba4518:     	ldr	x8, [x8, #0x30]
100ba451c:     	mov	x0, x20
100ba4520:     	blr	x8
100ba4524:     	str	xzr, [x20, #0x88]
100ba4528:     	b	0x100ba47a4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x468>
100ba452c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4530:     	ldr	x2, [x8, #0x3a0]
100ba4534:     	add	x1, sp, #0x10
100ba4538:     	mov	x0, x20
100ba453c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100ba4540:     	ldr	x8, [sp, #0x10]
100ba4544:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba4548:     	ldr	x26, [x26, #0x388]
100ba454c:     	cmp	x8, x26
100ba4550:     	b.eq	0x100ba4570 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x234>
100ba4554:     	cbz	x8, 0x100ba4570 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x234>
100ba4558:     	add	x8, sp, #0x10
100ba455c:     	add	x1, sp, #0x10
100ba4560:     	orr	x2, x8, #0x8
100ba4564:     	add	x3, x8, #0x10
100ba4568:     	mov	x0, x20
100ba456c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ba4570:     	ldr	x23, [sp, #0x18]
100ba4574:     	ldr	x24, [x20, #0x140]
100ba4578:     	cmp	x24, x23
100ba457c:     	b.eq	0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba4580:     	cbz	x24, 0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba4584:     	cmp	x24, x26
100ba4588:     	b.eq	0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba458c:     	mov	x0, x24
100ba4590:     	mov	x8, x0
100ba4594:     	ldr	x0, [x0, #0x30]
100ba4598:     	cbz	x0, 0x100ba45c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x288>
100ba459c:     	cmp	x0, x23
100ba45a0:     	b.ne	0x100ba4590 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x254>
100ba45a4:     	str	xzr, [x8, #0x30]
100ba45a8:     	ldr	x8, [x0]
100ba45ac:     	subs	x8, x8, #0x1
100ba45b0:     	str	x8, [x0]
100ba45b4:     	b.ne	0x100ba45c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x288>
100ba45b8:     	ldr	x8, [x0, #0x8]
100ba45bc:     	ldr	x8, [x8, #0x30]
100ba45c0:     	blr	x8
100ba45c4:     	ldr	x8, [x24]
100ba45c8:     	add	x8, x8, #0x1
100ba45cc:     	str	x8, [x24]
100ba45d0:     	ldr	x0, [x23, #0x30]
100ba45d4:     	str	x24, [x23, #0x30]
100ba45d8:     	cbz	x0, 0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba45dc:     	ldr	x8, [x0]
100ba45e0:     	subs	x8, x8, #0x1
100ba45e4:     	str	x8, [x0]
100ba45e8:     	b.ne	0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba45ec:     	ldr	x8, [x0, #0x8]
100ba45f0:     	ldr	x8, [x8, #0x30]
100ba45f4:     	blr	x8
100ba45f8:     	b	0x100ba4628 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x2ec>
100ba45fc:     	ldr	x8, [x24, #0x8]
100ba4600:     	ldr	x8, [x8, #0x30]
100ba4604:     	mov	x0, x24
100ba4608:     	blr	x8
100ba460c:     	cbnz	x23, 0x100ba44c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x188>
100ba4610:     	ldr	q0, [x20, #0x60]
100ba4614:     	str	q0, [sp, #0x10]
100ba4618:     	ldr	x8, [x20, #0x70]
100ba461c:     	str	x8, [sp, #0x20]
100ba4620:     	stp	xzr, xzr, [x20, #0x68]
100ba4624:     	str	xzr, [x20, #0x60]
100ba4628:     	ldr	x23, [sp, #0x20]
100ba462c:     	cbz	x23, 0x100ba4664 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x328>
100ba4630:     	ldr	x8, [x23, #0x18]
100ba4634:     	cmp	x8, x22
100ba4638:     	b.eq	0x100ba46a4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x368>
100ba463c:     	mov	x0, x22
100ba4640:     	mov	w1, #0x69               ; =105
100ba4644:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba4648:     	str	x23, [x0, #0x10]
100ba464c:     	ldr	x8, [x23]
100ba4650:     	add	x8, x8, #0x1
100ba4654:     	str	x8, [x23]
100ba4658:     	ldr	x8, [sp, #0x20]
100ba465c:     	cbnz	x8, 0x100ba4678 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x33c>
100ba4660:     	b	0x100ba46a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x364>
100ba4664:     	mov	x0, x22
100ba4668:     	mov	w1, #0x69               ; =105
100ba466c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba4670:     	ldr	x8, [sp, #0x20]
100ba4674:     	cbz	x8, 0x100ba46a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x364>
100ba4678:     	ldr	x9, [x8]
100ba467c:     	subs	x9, x9, #0x1
100ba4680:     	str	x9, [x8]
100ba4684:     	b.ne	0x100ba46a0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x364>
100ba4688:     	ldr	x9, [x8, #0x8]
100ba468c:     	ldr	x9, [x9, #0x30]
100ba4690:     	mov	x23, x0
100ba4694:     	mov	x0, x8
100ba4698:     	blr	x9
100ba469c:     	mov	x0, x23
100ba46a0:     	str	x0, [sp, #0x20]
100ba46a4:     	ldr	x8, [x21, #0xd8]
100ba46a8:     	stp	x19, x8, [sp]
100ba46ac:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba46b0:     	add	x1, x1, #0xc28
100ba46b4:     	mov	x0, x22
100ba46b8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba46bc:     	ldr	x0, [x25, #0x1e0]
100ba46c0:     	cmp	x22, x0
100ba46c4:     	b.ne	0x100ba46e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x3ac>
100ba46c8:     	ldr	x8, [x0]
100ba46cc:     	subs	x8, x8, #0x1
100ba46d0:     	str	x8, [x0]
100ba46d4:     	b.ne	0x100ba46e4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x3a8>
100ba46d8:     	ldr	x8, [x0, #0x8]
100ba46dc:     	ldr	x8, [x8, #0x30]
100ba46e0:     	blr	x8
100ba46e4:     	str	xzr, [x25, #0x1e0]
100ba46e8:     	ldr	x8, [x20, #0x38]
100ba46ec:     	ldr	x9, [x8, #0x8]
100ba46f0:     	ldp	x21, x9, [x9, #0x28]
100ba46f4:     	str	x9, [x8, #0x8]
100ba46f8:     	mov	w8, #-0x1               ; =-1
100ba46fc:     	str	w8, [x21, #0x40]
100ba4700:     	ldr	x0, [x21, #0x10]
100ba4704:     	cbz	x0, 0x100ba471c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x3e0>
100ba4708:     	str	xzr, [x21, #0x10]
100ba470c:     	ldr	x8, [x0]
100ba4710:     	subs	x8, x8, #0x1
100ba4714:     	str	x8, [x0]
100ba4718:     	b.eq	0x100ba47fc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x4c0>
100ba471c:     	ldr	x8, [x21]
100ba4720:     	subs	x8, x8, #0x1
100ba4724:     	str	x8, [x21]
100ba4728:     	b.eq	0x100ba4818 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x4dc>
100ba472c:     	str	xzr, [x21, #0x88]
100ba4730:     	ldr	x8, [x19]
100ba4734:     	subs	x8, x8, #0x1
100ba4738:     	str	x8, [x19]
100ba473c:     	b.eq	0x100ba483c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x500>
100ba4740:     	ldr	x8, [sp, #0x20]
100ba4744:     	ldp	x0, x21, [x20, #0x60]
100ba4748:     	ldr	x19, [x20, #0x70]
100ba474c:     	ldr	q0, [sp, #0x10]
100ba4750:     	str	q0, [x20, #0x60]
100ba4754:     	str	x8, [x20, #0x70]
100ba4758:     	cbz	x0, 0x100ba4778 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x43c>
100ba475c:     	ldr	x8, [x0]
100ba4760:     	subs	x8, x8, #0x1
100ba4764:     	str	x8, [x0]
100ba4768:     	b.ne	0x100ba4778 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x43c>
100ba476c:     	ldr	x8, [x0, #0x8]
100ba4770:     	ldr	x8, [x8, #0x30]
100ba4774:     	blr	x8
100ba4778:     	cbz	x21, 0x100ba479c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x460>
100ba477c:     	ldr	x8, [x21]
100ba4780:     	subs	x8, x8, #0x1
100ba4784:     	str	x8, [x21]
100ba4788:     	b.ne	0x100ba479c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x460>
100ba478c:     	ldr	x8, [x21, #0x8]
100ba4790:     	ldr	x8, [x8, #0x30]
100ba4794:     	mov	x0, x21
100ba4798:     	blr	x8
100ba479c:     	mov	x23, #0x0               ; =0
100ba47a0:     	cbz	x19, 0x100ba47c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x488>
100ba47a4:     	ldr	x8, [x19]
100ba47a8:     	subs	x8, x8, #0x1
100ba47ac:     	str	x8, [x19]
100ba47b0:     	b.ne	0x100ba47c4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x488>
100ba47b4:     	ldr	x8, [x19, #0x8]
100ba47b8:     	ldr	x8, [x8, #0x30]
100ba47bc:     	mov	x0, x19
100ba47c0:     	blr	x8
100ba47c4:     	ldr	x8, [sp, #0x38]
100ba47c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba47cc:     	ldr	x9, [x9, #0x10]
100ba47d0:     	ldr	x9, [x9]
100ba47d4:     	cmp	x9, x8
100ba47d8:     	b.ne	0x100ba4850 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x514>
100ba47dc:     	mov	x0, x23
100ba47e0:     	ldp	x29, x30, [sp, #0x80]
100ba47e4:     	ldp	x20, x19, [sp, #0x70]
100ba47e8:     	ldp	x22, x21, [sp, #0x60]
100ba47ec:     	ldp	x24, x23, [sp, #0x50]
100ba47f0:     	ldp	x26, x25, [sp, #0x40]
100ba47f4:     	add	sp, sp, #0x90
100ba47f8:     	ret
100ba47fc:     	ldr	x8, [x0, #0x8]
100ba4800:     	ldr	x8, [x8, #0x30]
100ba4804:     	blr	x8
100ba4808:     	ldr	x8, [x21]
100ba480c:     	subs	x8, x8, #0x1
100ba4810:     	str	x8, [x21]
100ba4814:     	b.ne	0x100ba472c <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x3f0>
100ba4818:     	ldr	x8, [x21, #0x8]
100ba481c:     	ldr	x8, [x8, #0x30]
100ba4820:     	mov	x0, x21
100ba4824:     	blr	x8
100ba4828:     	str	xzr, [x21, #0x88]
100ba482c:     	ldr	x8, [x19]
100ba4830:     	subs	x8, x8, #0x1
100ba4834:     	str	x8, [x19]
100ba4838:     	b.ne	0x100ba4740 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x404>
100ba483c:     	ldr	x8, [x19, #0x8]
100ba4840:     	ldr	x8, [x8, #0x30]
100ba4844:     	mov	x0, x19
100ba4848:     	blr	x8
100ba484c:     	b	0x100ba4740 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__11_lambda+0x404>
100ba4850:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba4854 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query>:
100ba4854:     	sub	sp, sp, #0xd0
100ba4858:     	stp	x28, x27, [sp, #0x70]
100ba485c:     	stp	x26, x25, [sp, #0x80]
100ba4860:     	stp	x24, x23, [sp, #0x90]
100ba4864:     	stp	x22, x21, [sp, #0xa0]
100ba4868:     	stp	x20, x19, [sp, #0xb0]
100ba486c:     	stp	x29, x30, [sp, #0xc0]
100ba4870:     	add	x29, sp, #0xc0
100ba4874:     	mov	x22, x0
100ba4878:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba487c:     	ldr	x8, [x8, #0x10]
100ba4880:     	ldr	x8, [x8]
100ba4884:     	stur	x8, [x29, #-0x58]
100ba4888:     	ldp	x21, x20, [x2]
100ba488c:     	ldr	x19, [x2, #0x10]
100ba4890:     	stp	xzr, xzr, [sp, #0x30]
100ba4894:     	str	xzr, [sp, #0x40]
100ba4898:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba489c:     	ldr	x23, [x28, #0x1e8]
100ba48a0:     	cbz	x23, 0x100ba48e0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8c>
100ba48a4:     	ldr	x8, [x23]
100ba48a8:     	cmp	x8, #0x2
100ba48ac:     	b.lt	0x100ba48bc <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x68>
100ba48b0:     	sub	x8, x8, #0x1
100ba48b4:     	str	x8, [x23]
100ba48b8:     	b	0x100ba48e0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8c>
100ba48bc:     	ldr	x9, [x23, #0x10]
100ba48c0:     	cbz	x9, 0x100ba4908 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0xb4>
100ba48c4:     	subs	x8, x8, #0x1
100ba48c8:     	str	x8, [x23]
100ba48cc:     	b.ne	0x100ba48e0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8c>
100ba48d0:     	ldr	x8, [x23, #0x8]
100ba48d4:     	ldr	x8, [x8, #0x30]
100ba48d8:     	mov	x0, x23
100ba48dc:     	blr	x8
100ba48e0:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba48e4:     	add	x24, x24, #0x170
100ba48e8:     	ldr	x1, [x24]
100ba48ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba48f0:     	ldr	x2, [x8, #0xc80]
100ba48f4:     	mov	x0, x22
100ba48f8:     	mov	w3, #0x20               ; =32
100ba48fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba4900:     	mov	x23, x0
100ba4904:     	str	x0, [x24, #0x78]
100ba4908:     	ldr	x9, [x22, #0x38]
100ba490c:     	add	x10, x23, #0x58
100ba4910:     	ldr	x8, [x9, #0x8]
100ba4914:     	str	x8, [x23, #0x88]
100ba4918:     	str	x10, [x9, #0x8]
100ba491c:     	cbz	x8, 0x100ba4968 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x114>
100ba4920:     	ldrb	w9, [x8, #0x45]
100ba4924:     	cmp	w9, #0x1
100ba4928:     	b.eq	0x100ba4948 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0xf4>
100ba492c:     	ldr	x9, [x8, #0x38]
100ba4930:     	ldr	x10, [x8, #0x20]
100ba4934:     	ldrsw	x11, [x10, #0xa8]
100ba4938:     	add	x10, x10, x11, lsl #1
100ba493c:     	add	x10, x10, #0xb8
100ba4940:     	cmp	x9, x10
100ba4944:     	b.lo	0x100ba4968 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x114>
100ba4948:     	ldr	x9, [x23, #0x80]
100ba494c:     	cbz	x9, 0x100ba4968 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x114>
100ba4950:     	ldr	x8, [x8, #0x28]
100ba4954:     	str	x8, [x9, #0x10]
100ba4958:     	cbz	x8, 0x100ba4968 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x114>
100ba495c:     	ldr	x9, [x8]
100ba4960:     	add	x9, x9, #0x1
100ba4964:     	str	x9, [x8]
100ba4968:     	str	wzr, [x23, #0x40]
100ba496c:     	ldr	x8, [x23]
100ba4970:     	add	x8, x8, #0x1
100ba4974:     	str	x8, [x23]
100ba4978:     	bl	0x100ba5198 <_module_var_accessor_backend$services$http_route_dispatcher$urllib>
100ba497c:     	cbz	x0, 0x100ba5160 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x90c>
100ba4980:     	mov	x1, x0
100ba4984:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4988:     	ldr	x2, [x27, #0x3e8]
100ba498c:     	mov	x0, x22
100ba4990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba4994:     	mov	x24, x0
100ba4998:     	cbz	x0, 0x100ba4cd8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x484>
100ba499c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba49a0:     	ldr	x2, [x8, #0x3f0]
100ba49a4:     	mov	x0, x22
100ba49a8:     	mov	x1, x24
100ba49ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba49b0:     	mov	x25, x0
100ba49b4:     	ldr	x8, [x24]
100ba49b8:     	subs	x8, x8, #0x1
100ba49bc:     	str	x8, [x24]
100ba49c0:     	b.eq	0x100ba4a28 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x1d4>
100ba49c4:     	cbz	x25, 0x100ba4a3c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x1e8>
100ba49c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba49cc:     	ldr	x8, [x8, #0x3a0]
100ba49d0:     	cmp	x20, x8
100ba49d4:     	b.eq	0x100ba4a90 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x23c>
100ba49d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba49dc:     	ldr	x8, [x8, #0x380]
100ba49e0:     	cmp	x20, x8
100ba49e4:     	b.eq	0x100ba4a84 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x230>
100ba49e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba49ec:     	ldr	x8, [x8, #0x388]
100ba49f0:     	cmp	x20, x8
100ba49f4:     	b.eq	0x100ba4a84 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x230>
100ba49f8:     	ldr	x8, [x20, #0x8]
100ba49fc:     	ldr	x9, [x8, #0x60]
100ba4a00:     	cbz	x9, 0x100ba4a44 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x1f0>
100ba4a04:     	ldr	x9, [x9, #0x48]
100ba4a08:     	cbz	x9, 0x100ba4a44 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x1f0>
100ba4a0c:     	mov	x0, x20
100ba4a10:     	blr	x9
100ba4a14:     	sxtw	x0, w0
100ba4a18:     	mov	x8, x20
100ba4a1c:     	cmp	x0, #0x0
100ba4a20:     	b.gt	0x100ba4a90 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x23c>
100ba4a24:     	b	0x100ba4a80 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x22c>
100ba4a28:     	ldr	x8, [x24, #0x8]
100ba4a2c:     	ldr	x8, [x8, #0x30]
100ba4a30:     	mov	x0, x24
100ba4a34:     	blr	x8
100ba4a38:     	cbnz	x25, 0x100ba49c8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x174>
100ba4a3c:     	mov	x24, #0x0               ; =0
100ba4a40:     	b	0x100ba4cd8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x484>
100ba4a44:     	ldr	x9, [x8, #0x70]
100ba4a48:     	cbz	x9, 0x100ba4a54 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x200>
100ba4a4c:     	ldr	x9, [x9]
100ba4a50:     	cbnz	x9, 0x100ba4a6c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x218>
100ba4a54:     	ldr	x9, [x8, #0x68]
100ba4a58:     	mov	x8, x20
100ba4a5c:     	cbz	x9, 0x100ba4a90 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x23c>
100ba4a60:     	ldr	x9, [x9]
100ba4a64:     	mov	x8, x20
100ba4a68:     	cbz	x9, 0x100ba4a90 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x23c>
100ba4a6c:     	mov	x0, x20
100ba4a70:     	blr	x9
100ba4a74:     	mov	x8, x20
100ba4a78:     	cmp	x0, #0x0
100ba4a7c:     	b.gt	0x100ba4a90 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x23c>
100ba4a80:     	cbnz	x0, 0x100ba4c64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x410>
100ba4a84:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba4a88:     	add	x8, x8, #0xf78
100ba4a8c:     	ldr	x8, [x8, #0x48]
100ba4a90:     	mov	x0, x8
100ba4a94:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ba4a98:     	cbz	x0, 0x100ba4c64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x410>
100ba4a9c:     	mov	x26, x0
100ba4aa0:     	mov	w8, #0x6e               ; =110
100ba4aa4:     	str	w8, [x23, #0x28]
100ba4aa8:     	mov	x0, x22
100ba4aac:     	mov	x1, x25
100ba4ab0:     	mov	x2, x26
100ba4ab4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ba4ab8:     	mov	x24, x0
100ba4abc:     	ldr	x8, [x25]
100ba4ac0:     	subs	x8, x8, #0x1
100ba4ac4:     	str	x8, [x25]
100ba4ac8:     	b.eq	0x100ba4ca4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x450>
100ba4acc:     	ldr	x8, [x26]
100ba4ad0:     	subs	x8, x8, #0x1
100ba4ad4:     	str	x8, [x26]
100ba4ad8:     	b.eq	0x100ba4cc4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x470>
100ba4adc:     	cbz	x24, 0x100ba4cd8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x484>
100ba4ae0:     	bl	0x100ba5198 <_module_var_accessor_backend$services$http_route_dispatcher$urllib>
100ba4ae4:     	cbz	x0, 0x100ba5178 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x924>
100ba4ae8:     	mov	x1, x0
100ba4aec:     	ldr	x2, [x27, #0x3e8]
100ba4af0:     	mov	x0, x22
100ba4af4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba4af8:     	cbz	x0, 0x100ba50b8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x864>
100ba4afc:     	mov	x26, x0
100ba4b00:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4b04:     	ldr	x2, [x8, #0x3f8]
100ba4b08:     	mov	x0, x22
100ba4b0c:     	mov	x1, x26
100ba4b10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba4b14:     	mov	x25, x0
100ba4b18:     	ldr	x8, [x26]
100ba4b1c:     	subs	x8, x8, #0x1
100ba4b20:     	str	x8, [x26]
100ba4b24:     	b.ne	0x100ba4b38 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x2e4>
100ba4b28:     	ldr	x8, [x26, #0x8]
100ba4b2c:     	ldr	x8, [x8, #0x30]
100ba4b30:     	mov	x0, x26
100ba4b34:     	blr	x8
100ba4b38:     	cbz	x25, 0x100ba50b8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x864>
100ba4b3c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4b40:     	ldr	x2, [x8, #0x400]
100ba4b44:     	mov	x0, x22
100ba4b48:     	mov	x1, x24
100ba4b4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba4b50:     	cbz	x0, 0x100ba4fb8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x764>
100ba4b54:     	mov	x26, x0
100ba4b58:     	mov	x0, x19
100ba4b5c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100ba4b60:     	cbz	x0, 0x100ba4ff8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x7a4>
100ba4b64:     	mov	w8, #0x6f               ; =111
100ba4b68:     	str	w8, [x23, #0x28]
100ba4b6c:     	str	x26, [sp, #0x48]
100ba4b70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba4b74:     	ldr	x8, [x8, #0x3a0]
100ba4b78:     	stp	x8, x0, [sp, #0x50]
100ba4b7c:     	mov	x27, x0
100ba4b80:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba4b84:     	ldr	x4, [x8, #0x408]
100ba4b88:     	add	x2, sp, #0x48
100ba4b8c:     	add	x3, sp, #0x50
100ba4b90:     	mov	x0, x22
100ba4b94:     	mov	x1, x25
100ba4b98:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100ba4b9c:     	ldr	x8, [x25]
100ba4ba0:     	subs	x8, x8, #0x1
100ba4ba4:     	str	x8, [x25]
100ba4ba8:     	str	x0, [sp, #0x28]
100ba4bac:     	b.eq	0x100ba5058 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x804>
100ba4bb0:     	ldr	x8, [x26]
100ba4bb4:     	subs	x8, x8, #0x1
100ba4bb8:     	str	x8, [x26]
100ba4bbc:     	b.eq	0x100ba507c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x828>
100ba4bc0:     	ldr	x8, [x27]
100ba4bc4:     	subs	x8, x8, #0x1
100ba4bc8:     	str	x8, [x27]
100ba4bcc:     	b.eq	0x100ba50a0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x84c>
100ba4bd0:     	cbz	x0, 0x100ba50b8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x864>
100ba4bd4:     	ldr	x8, [x22, #0x38]
100ba4bd8:     	ldr	x9, [x8, #0x8]
100ba4bdc:     	ldp	x22, x9, [x9, #0x28]
100ba4be0:     	str	x9, [x8, #0x8]
100ba4be4:     	mov	w8, #-0x1               ; =-1
100ba4be8:     	str	w8, [x22, #0x40]
100ba4bec:     	ldr	x8, [x22, #0x10]
100ba4bf0:     	cbz	x8, 0x100ba4c1c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x3c8>
100ba4bf4:     	str	xzr, [x22, #0x10]
100ba4bf8:     	ldr	x9, [x8]
100ba4bfc:     	subs	x9, x9, #0x1
100ba4c00:     	str	x9, [x8]
100ba4c04:     	b.ne	0x100ba4c1c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x3c8>
100ba4c08:     	ldr	x9, [x8, #0x8]
100ba4c0c:     	ldr	x9, [x9, #0x30]
100ba4c10:     	mov	x0, x8
100ba4c14:     	blr	x9
100ba4c18:     	ldr	x0, [sp, #0x28]
100ba4c1c:     	ldr	x8, [x22]
100ba4c20:     	subs	x8, x8, #0x1
100ba4c24:     	str	x8, [x22]
100ba4c28:     	b.eq	0x100ba50d8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x884>
100ba4c2c:     	str	xzr, [x22, #0x88]
100ba4c30:     	ldr	x8, [x24]
100ba4c34:     	subs	x8, x8, #0x1
100ba4c38:     	str	x8, [x24]
100ba4c3c:     	b.eq	0x100ba5100 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8ac>
100ba4c40:     	ldr	x8, [x21]
100ba4c44:     	subs	x8, x8, #0x1
100ba4c48:     	str	x8, [x21]
100ba4c4c:     	b.eq	0x100ba5124 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8d0>
100ba4c50:     	ldr	x8, [x20]
100ba4c54:     	subs	x8, x8, #0x1
100ba4c58:     	str	x8, [x20]
100ba4c5c:     	b.ne	0x100ba4ee4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x690>
100ba4c60:     	b	0x100ba5148 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x8f4>
100ba4c64:     	ldr	q0, [x22, #0x60]
100ba4c68:     	str	q0, [sp, #0x30]
100ba4c6c:     	ldr	x8, [x22, #0x70]
100ba4c70:     	str	x8, [sp, #0x40]
100ba4c74:     	stp	xzr, xzr, [x22, #0x68]
100ba4c78:     	str	xzr, [x22, #0x60]
100ba4c7c:     	ldr	x8, [x25]
100ba4c80:     	subs	x8, x8, #0x1
100ba4c84:     	str	x8, [x25]
100ba4c88:     	b.ne	0x100ba4c9c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x448>
100ba4c8c:     	ldr	x8, [x25, #0x8]
100ba4c90:     	ldr	x8, [x8, #0x30]
100ba4c94:     	mov	x0, x25
100ba4c98:     	blr	x8
100ba4c9c:     	mov	x24, #0x0               ; =0
100ba4ca0:     	b	0x100ba4cf0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x49c>
100ba4ca4:     	ldr	x8, [x25, #0x8]
100ba4ca8:     	ldr	x8, [x8, #0x30]
100ba4cac:     	mov	x0, x25
100ba4cb0:     	blr	x8
100ba4cb4:     	ldr	x8, [x26]
100ba4cb8:     	subs	x8, x8, #0x1
100ba4cbc:     	str	x8, [x26]
100ba4cc0:     	b.ne	0x100ba4adc <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x288>
100ba4cc4:     	ldr	x8, [x26, #0x8]
100ba4cc8:     	ldr	x8, [x8, #0x30]
100ba4ccc:     	mov	x0, x26
100ba4cd0:     	blr	x8
100ba4cd4:     	cbnz	x24, 0x100ba4ae0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x28c>
100ba4cd8:     	ldr	q0, [x22, #0x60]
100ba4cdc:     	str	q0, [sp, #0x30]
100ba4ce0:     	ldr	x8, [x22, #0x70]
100ba4ce4:     	str	x8, [sp, #0x40]
100ba4ce8:     	stp	xzr, xzr, [x22, #0x68]
100ba4cec:     	str	xzr, [x22, #0x60]
100ba4cf0:     	mov	w1, #0x6e               ; =110
100ba4cf4:     	ldr	x25, [sp, #0x40]
100ba4cf8:     	cbz	x25, 0x100ba4d2c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4d8>
100ba4cfc:     	ldr	x8, [x25, #0x18]
100ba4d00:     	cmp	x8, x23
100ba4d04:     	b.eq	0x100ba4d68 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x514>
100ba4d08:     	mov	x0, x23
100ba4d0c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba4d10:     	str	x25, [x0, #0x10]
100ba4d14:     	ldr	x8, [x25]
100ba4d18:     	add	x8, x8, #0x1
100ba4d1c:     	str	x8, [x25]
100ba4d20:     	ldr	x8, [sp, #0x40]
100ba4d24:     	cbnz	x8, 0x100ba4d3c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4e8>
100ba4d28:     	b	0x100ba4d64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x510>
100ba4d2c:     	mov	x0, x23
100ba4d30:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba4d34:     	ldr	x8, [sp, #0x40]
100ba4d38:     	cbz	x8, 0x100ba4d64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x510>
100ba4d3c:     	ldr	x9, [x8]
100ba4d40:     	subs	x9, x9, #0x1
100ba4d44:     	str	x9, [x8]
100ba4d48:     	b.ne	0x100ba4d64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x510>
100ba4d4c:     	ldr	x9, [x8, #0x8]
100ba4d50:     	ldr	x9, [x9, #0x30]
100ba4d54:     	mov	x25, x0
100ba4d58:     	mov	x0, x8
100ba4d5c:     	blr	x9
100ba4d60:     	mov	x0, x25
100ba4d64:     	str	x0, [sp, #0x40]
100ba4d68:     	stp	x19, x24, [sp, #0x10]
100ba4d6c:     	stp	x21, x20, [sp]
100ba4d70:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba4d74:     	add	x1, x1, #0xc2b
100ba4d78:     	mov	x0, x23
100ba4d7c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba4d80:     	ldr	x0, [x28, #0x1e8]
100ba4d84:     	cmp	x23, x0
100ba4d88:     	b.ne	0x100ba4dac <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x558>
100ba4d8c:     	ldr	x8, [x0]
100ba4d90:     	subs	x8, x8, #0x1
100ba4d94:     	str	x8, [x0]
100ba4d98:     	b.ne	0x100ba4da8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x554>
100ba4d9c:     	ldr	x8, [x0, #0x8]
100ba4da0:     	ldr	x8, [x8, #0x30]
100ba4da4:     	blr	x8
100ba4da8:     	str	xzr, [x28, #0x1e8]
100ba4dac:     	ldr	x8, [x22, #0x38]
100ba4db0:     	ldr	x9, [x8, #0x8]
100ba4db4:     	ldp	x23, x9, [x9, #0x28]
100ba4db8:     	str	x9, [x8, #0x8]
100ba4dbc:     	mov	w8, #-0x1               ; =-1
100ba4dc0:     	str	w8, [x23, #0x40]
100ba4dc4:     	ldr	x0, [x23, #0x10]
100ba4dc8:     	cbz	x0, 0x100ba4de0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x58c>
100ba4dcc:     	str	xzr, [x23, #0x10]
100ba4dd0:     	ldr	x8, [x0]
100ba4dd4:     	subs	x8, x8, #0x1
100ba4dd8:     	str	x8, [x0]
100ba4ddc:     	b.eq	0x100ba4f98 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x744>
100ba4de0:     	ldr	x8, [x23]
100ba4de4:     	subs	x8, x8, #0x1
100ba4de8:     	str	x8, [x23]
100ba4dec:     	b.ne	0x100ba4e00 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x5ac>
100ba4df0:     	ldr	x8, [x23, #0x8]
100ba4df4:     	ldr	x8, [x8, #0x30]
100ba4df8:     	mov	x0, x23
100ba4dfc:     	blr	x8
100ba4e00:     	str	xzr, [x23, #0x88]
100ba4e04:     	ldr	q0, [sp, #0x30]
100ba4e08:     	str	q0, [sp, #0x50]
100ba4e0c:     	ldr	x8, [sp, #0x40]
100ba4e10:     	str	x8, [sp, #0x60]
100ba4e14:     	stp	xzr, xzr, [sp, #0x30]
100ba4e18:     	str	xzr, [sp, #0x40]
100ba4e1c:     	cbz	x24, 0x100ba4e40 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x5ec>
100ba4e20:     	ldr	x8, [x24]
100ba4e24:     	subs	x8, x8, #0x1
100ba4e28:     	str	x8, [x24]
100ba4e2c:     	b.ne	0x100ba4e40 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x5ec>
100ba4e30:     	ldr	x8, [x24, #0x8]
100ba4e34:     	ldr	x8, [x8, #0x30]
100ba4e38:     	mov	x0, x24
100ba4e3c:     	blr	x8
100ba4e40:     	ldr	q0, [sp, #0x50]
100ba4e44:     	str	q0, [sp, #0x30]
100ba4e48:     	ldr	x8, [sp, #0x60]
100ba4e4c:     	str	x8, [sp, #0x40]
100ba4e50:     	ldr	x8, [x21]
100ba4e54:     	subs	x8, x8, #0x1
100ba4e58:     	str	x8, [x21]
100ba4e5c:     	b.eq	0x100ba4f44 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x6f0>
100ba4e60:     	ldr	x8, [x20]
100ba4e64:     	subs	x8, x8, #0x1
100ba4e68:     	str	x8, [x20]
100ba4e6c:     	b.eq	0x100ba4f64 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x710>
100ba4e70:     	ldr	x8, [x19]
100ba4e74:     	subs	x8, x8, #0x1
100ba4e78:     	str	x8, [x19]
100ba4e7c:     	b.eq	0x100ba4f84 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x730>
100ba4e80:     	ldr	x8, [sp, #0x40]
100ba4e84:     	ldp	x0, x20, [x22, #0x60]
100ba4e88:     	ldr	x19, [x22, #0x70]
100ba4e8c:     	ldr	q0, [sp, #0x30]
100ba4e90:     	str	q0, [x22, #0x60]
100ba4e94:     	str	x8, [x22, #0x70]
100ba4e98:     	cbz	x0, 0x100ba4eb8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x664>
100ba4e9c:     	ldr	x8, [x0]
100ba4ea0:     	subs	x8, x8, #0x1
100ba4ea4:     	str	x8, [x0]
100ba4ea8:     	b.ne	0x100ba4eb8 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x664>
100ba4eac:     	ldr	x8, [x0, #0x8]
100ba4eb0:     	ldr	x8, [x8, #0x30]
100ba4eb4:     	blr	x8
100ba4eb8:     	cbz	x20, 0x100ba4edc <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x688>
100ba4ebc:     	ldr	x8, [x20]
100ba4ec0:     	subs	x8, x8, #0x1
100ba4ec4:     	str	x8, [x20]
100ba4ec8:     	b.ne	0x100ba4edc <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x688>
100ba4ecc:     	ldr	x8, [x20, #0x8]
100ba4ed0:     	ldr	x8, [x8, #0x30]
100ba4ed4:     	mov	x0, x20
100ba4ed8:     	blr	x8
100ba4edc:     	mov	x0, #0x0                ; =0
100ba4ee0:     	cbz	x19, 0x100ba4f0c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x6b8>
100ba4ee4:     	ldr	x8, [x19]
100ba4ee8:     	subs	x8, x8, #0x1
100ba4eec:     	str	x8, [x19]
100ba4ef0:     	b.ne	0x100ba4f0c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x6b8>
100ba4ef4:     	ldr	x8, [x19, #0x8]
100ba4ef8:     	ldr	x8, [x8, #0x30]
100ba4efc:     	mov	x20, x0
100ba4f00:     	mov	x0, x19
100ba4f04:     	blr	x8
100ba4f08:     	mov	x0, x20
100ba4f0c:     	ldur	x8, [x29, #-0x58]
100ba4f10:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba4f14:     	ldr	x9, [x9, #0x10]
100ba4f18:     	ldr	x9, [x9]
100ba4f1c:     	cmp	x9, x8
100ba4f20:     	b.ne	0x100ba5194 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x940>
100ba4f24:     	ldp	x29, x30, [sp, #0xc0]
100ba4f28:     	ldp	x20, x19, [sp, #0xb0]
100ba4f2c:     	ldp	x22, x21, [sp, #0xa0]
100ba4f30:     	ldp	x24, x23, [sp, #0x90]
100ba4f34:     	ldp	x26, x25, [sp, #0x80]
100ba4f38:     	ldp	x28, x27, [sp, #0x70]
100ba4f3c:     	add	sp, sp, #0xd0
100ba4f40:     	ret
100ba4f44:     	ldr	x8, [x21, #0x8]
100ba4f48:     	ldr	x8, [x8, #0x30]
100ba4f4c:     	mov	x0, x21
100ba4f50:     	blr	x8
100ba4f54:     	ldr	x8, [x20]
100ba4f58:     	subs	x8, x8, #0x1
100ba4f5c:     	str	x8, [x20]
100ba4f60:     	b.ne	0x100ba4e70 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x61c>
100ba4f64:     	ldr	x8, [x20, #0x8]
100ba4f68:     	ldr	x8, [x8, #0x30]
100ba4f6c:     	mov	x0, x20
100ba4f70:     	blr	x8
100ba4f74:     	ldr	x8, [x19]
100ba4f78:     	subs	x8, x8, #0x1
100ba4f7c:     	str	x8, [x19]
100ba4f80:     	b.ne	0x100ba4e80 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x62c>
100ba4f84:     	ldr	x8, [x19, #0x8]
100ba4f88:     	ldr	x8, [x8, #0x30]
100ba4f8c:     	mov	x0, x19
100ba4f90:     	blr	x8
100ba4f94:     	b	0x100ba4e80 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x62c>
100ba4f98:     	ldr	x8, [x0, #0x8]
100ba4f9c:     	ldr	x8, [x8, #0x30]
100ba4fa0:     	blr	x8
100ba4fa4:     	ldr	x8, [x23]
100ba4fa8:     	subs	x8, x8, #0x1
100ba4fac:     	str	x8, [x23]
100ba4fb0:     	b.ne	0x100ba4e00 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x5ac>
100ba4fb4:     	b	0x100ba4df0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x59c>
100ba4fb8:     	ldr	q0, [x22, #0x60]
100ba4fbc:     	str	q0, [sp, #0x30]
100ba4fc0:     	ldr	x8, [x22, #0x70]
100ba4fc4:     	str	x8, [sp, #0x40]
100ba4fc8:     	stp	xzr, xzr, [x22, #0x68]
100ba4fcc:     	str	xzr, [x22, #0x60]
100ba4fd0:     	ldr	x8, [x25]
100ba4fd4:     	subs	x8, x8, #0x1
100ba4fd8:     	str	x8, [x25]
100ba4fdc:     	b.ne	0x100ba4ff0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x79c>
100ba4fe0:     	ldr	x8, [x25, #0x8]
100ba4fe4:     	ldr	x8, [x8, #0x30]
100ba4fe8:     	mov	x0, x25
100ba4fec:     	blr	x8
100ba4ff0:     	mov	w1, #0x70               ; =112
100ba4ff4:     	b	0x100ba4cf4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4a0>
100ba4ff8:     	ldr	q0, [x22, #0x60]
100ba4ffc:     	str	q0, [sp, #0x30]
100ba5000:     	ldr	x8, [x22, #0x70]
100ba5004:     	str	x8, [sp, #0x40]
100ba5008:     	stp	xzr, xzr, [x22, #0x68]
100ba500c:     	str	xzr, [x22, #0x60]
100ba5010:     	ldr	x8, [x25]
100ba5014:     	subs	x8, x8, #0x1
100ba5018:     	str	x8, [x25]
100ba501c:     	b.ne	0x100ba5030 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x7dc>
100ba5020:     	ldr	x8, [x25, #0x8]
100ba5024:     	ldr	x8, [x8, #0x30]
100ba5028:     	mov	x0, x25
100ba502c:     	blr	x8
100ba5030:     	ldr	x8, [x26]
100ba5034:     	subs	x8, x8, #0x1
100ba5038:     	str	x8, [x26]
100ba503c:     	b.ne	0x100ba5050 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x7fc>
100ba5040:     	ldr	x8, [x26, #0x8]
100ba5044:     	ldr	x8, [x8, #0x30]
100ba5048:     	mov	x0, x26
100ba504c:     	blr	x8
100ba5050:     	mov	w1, #0x72               ; =114
100ba5054:     	b	0x100ba4cf4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4a0>
100ba5058:     	ldr	x8, [x25, #0x8]
100ba505c:     	ldr	x8, [x8, #0x30]
100ba5060:     	mov	x0, x25
100ba5064:     	blr	x8
100ba5068:     	ldr	x0, [sp, #0x28]
100ba506c:     	ldr	x8, [x26]
100ba5070:     	subs	x8, x8, #0x1
100ba5074:     	str	x8, [x26]
100ba5078:     	b.ne	0x100ba4bc0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x36c>
100ba507c:     	ldr	x8, [x26, #0x8]
100ba5080:     	ldr	x8, [x8, #0x30]
100ba5084:     	mov	x0, x26
100ba5088:     	blr	x8
100ba508c:     	ldr	x0, [sp, #0x28]
100ba5090:     	ldr	x8, [x27]
100ba5094:     	subs	x8, x8, #0x1
100ba5098:     	str	x8, [x27]
100ba509c:     	b.ne	0x100ba4bd0 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x37c>
100ba50a0:     	ldr	x8, [x27, #0x8]
100ba50a4:     	ldr	x8, [x8, #0x30]
100ba50a8:     	mov	x0, x27
100ba50ac:     	blr	x8
100ba50b0:     	ldr	x0, [sp, #0x28]
100ba50b4:     	cbnz	x0, 0x100ba4bd4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x380>
100ba50b8:     	ldr	q0, [x22, #0x60]
100ba50bc:     	str	q0, [sp, #0x30]
100ba50c0:     	ldr	x8, [x22, #0x70]
100ba50c4:     	str	x8, [sp, #0x40]
100ba50c8:     	stp	xzr, xzr, [x22, #0x68]
100ba50cc:     	str	xzr, [x22, #0x60]
100ba50d0:     	mov	w1, #0x6f               ; =111
100ba50d4:     	b	0x100ba4cf4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4a0>
100ba50d8:     	ldr	x8, [x22, #0x8]
100ba50dc:     	ldr	x8, [x8, #0x30]
100ba50e0:     	mov	x0, x22
100ba50e4:     	blr	x8
100ba50e8:     	ldr	x0, [sp, #0x28]
100ba50ec:     	str	xzr, [x22, #0x88]
100ba50f0:     	ldr	x8, [x24]
100ba50f4:     	subs	x8, x8, #0x1
100ba50f8:     	str	x8, [x24]
100ba50fc:     	b.ne	0x100ba4c40 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x3ec>
100ba5100:     	ldr	x8, [x24, #0x8]
100ba5104:     	ldr	x8, [x8, #0x30]
100ba5108:     	mov	x0, x24
100ba510c:     	blr	x8
100ba5110:     	ldr	x0, [sp, #0x28]
100ba5114:     	ldr	x8, [x21]
100ba5118:     	subs	x8, x8, #0x1
100ba511c:     	str	x8, [x21]
100ba5120:     	b.ne	0x100ba4c50 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x3fc>
100ba5124:     	ldr	x8, [x21, #0x8]
100ba5128:     	ldr	x8, [x8, #0x30]
100ba512c:     	mov	x0, x21
100ba5130:     	blr	x8
100ba5134:     	ldr	x0, [sp, #0x28]
100ba5138:     	ldr	x8, [x20]
100ba513c:     	subs	x8, x8, #0x1
100ba5140:     	str	x8, [x20]
100ba5144:     	b.ne	0x100ba4ee4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x690>
100ba5148:     	ldr	x8, [x20, #0x8]
100ba514c:     	ldr	x8, [x8, #0x30]
100ba5150:     	mov	x0, x20
100ba5154:     	blr	x8
100ba5158:     	ldr	x0, [sp, #0x28]
100ba515c:     	b	0x100ba4ee4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x690>
100ba5160:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5164:     	ldr	x2, [x8, #0x3e0]
100ba5168:     	add	x1, sp, #0x30
100ba516c:     	mov	x0, x22
100ba5170:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ba5174:     	b	0x100ba4c9c <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x448>
100ba5178:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba517c:     	ldr	x2, [x8, #0x3e0]
100ba5180:     	add	x1, sp, #0x30
100ba5184:     	mov	x0, x22
100ba5188:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ba518c:     	mov	w1, #0x6f               ; =111
100ba5190:     	b	0x100ba4cf4 <_impl_backend$services$http_route_dispatcher$$$function__2__parse_query+0x4a0>
100ba5194:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba52bc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag>:
100ba52bc:     	sub	sp, sp, #0xa0
100ba52c0:     	stp	x28, x27, [sp, #0x40]
100ba52c4:     	stp	x26, x25, [sp, #0x50]
100ba52c8:     	stp	x24, x23, [sp, #0x60]
100ba52cc:     	stp	x22, x21, [sp, #0x70]
100ba52d0:     	stp	x20, x19, [sp, #0x80]
100ba52d4:     	stp	x29, x30, [sp, #0x90]
100ba52d8:     	add	x29, sp, #0x90
100ba52dc:     	mov	x23, x0
100ba52e0:     	ldp	x22, x21, [x2]
100ba52e4:     	ldp	x20, x19, [x2, #0x10]
100ba52e8:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba52ec:     	ldr	x24, [x28, #0x1f8]
100ba52f0:     	cbz	x24, 0x100ba5330 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x74>
100ba52f4:     	ldr	x8, [x24]
100ba52f8:     	cmp	x8, #0x2
100ba52fc:     	b.lt	0x100ba530c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x50>
100ba5300:     	sub	x8, x8, #0x1
100ba5304:     	str	x8, [x24]
100ba5308:     	b	0x100ba5330 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x74>
100ba530c:     	ldr	x9, [x24, #0x10]
100ba5310:     	cbz	x9, 0x100ba5358 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x9c>
100ba5314:     	subs	x8, x8, #0x1
100ba5318:     	str	x8, [x24]
100ba531c:     	b.ne	0x100ba5330 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x74>
100ba5320:     	ldr	x8, [x24, #0x8]
100ba5324:     	ldr	x8, [x8, #0x30]
100ba5328:     	mov	x0, x24
100ba532c:     	blr	x8
100ba5330:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5334:     	add	x25, x25, #0x178
100ba5338:     	ldr	x1, [x25]
100ba533c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba5340:     	ldr	x2, [x8, #0xc80]
100ba5344:     	mov	x0, x23
100ba5348:     	mov	w3, #0x28               ; =40
100ba534c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba5350:     	mov	x24, x0
100ba5354:     	str	x0, [x25, #0x80]
100ba5358:     	ldr	x9, [x23, #0x38]
100ba535c:     	add	x10, x24, #0x58
100ba5360:     	ldr	x8, [x9, #0x8]
100ba5364:     	str	x8, [x24, #0x88]
100ba5368:     	str	x10, [x9, #0x8]
100ba536c:     	cbz	x8, 0x100ba53b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xfc>
100ba5370:     	ldrb	w9, [x8, #0x45]
100ba5374:     	cmp	w9, #0x1
100ba5378:     	b.eq	0x100ba5398 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xdc>
100ba537c:     	ldr	x9, [x8, #0x38]
100ba5380:     	ldr	x10, [x8, #0x20]
100ba5384:     	ldrsw	x11, [x10, #0xa8]
100ba5388:     	add	x10, x10, x11, lsl #1
100ba538c:     	add	x10, x10, #0xb8
100ba5390:     	cmp	x9, x10
100ba5394:     	b.lo	0x100ba53b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xfc>
100ba5398:     	ldr	x9, [x24, #0x80]
100ba539c:     	cbz	x9, 0x100ba53b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xfc>
100ba53a0:     	ldr	x8, [x8, #0x28]
100ba53a4:     	str	x8, [x9, #0x10]
100ba53a8:     	cbz	x8, 0x100ba53b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xfc>
100ba53ac:     	ldr	x9, [x8]
100ba53b0:     	add	x9, x9, #0x1
100ba53b4:     	str	x9, [x8]
100ba53b8:     	str	wzr, [x24, #0x40]
100ba53bc:     	ldr	x8, [x24]
100ba53c0:     	add	x8, x8, #0x1
100ba53c4:     	str	x8, [x24]
100ba53c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba53cc:     	add	x8, x8, #0xf78
100ba53d0:     	ldr	x2, [x8, #0x160]
100ba53d4:     	mov	x0, x23
100ba53d8:     	mov	x1, x21
100ba53dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba53e0:     	mov	x25, x0
100ba53e4:     	cbz	x0, 0x100ba5644 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x388>
100ba53e8:     	mov	x0, x20
100ba53ec:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ba53f0:     	cbz	x0, 0x100ba548c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x1d0>
100ba53f4:     	mov	x26, x0
100ba53f8:     	mov	w8, #0x77               ; =119
100ba53fc:     	str	w8, [x24, #0x28]
100ba5400:     	mov	x0, x23
100ba5404:     	mov	x1, x25
100ba5408:     	mov	x2, x26
100ba540c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ba5410:     	mov	x27, x0
100ba5414:     	ldr	x8, [x25]
100ba5418:     	subs	x8, x8, #0x1
100ba541c:     	str	x8, [x25]
100ba5420:     	b.eq	0x100ba54cc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x210>
100ba5424:     	ldr	x8, [x26]
100ba5428:     	subs	x8, x8, #0x1
100ba542c:     	str	x8, [x26]
100ba5430:     	b.eq	0x100ba54ec <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x230>
100ba5434:     	cbz	x27, 0x100ba5500 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x244>
100ba5438:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba543c:     	ldr	x26, [x26, #0x3a0]
100ba5440:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5444:     	ldr	x9, [x9, #0x388]
100ba5448:     	cmp	x27, x26
100ba544c:     	b.eq	0x100ba5508 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x24c>
100ba5450:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5454:     	ldr	x8, [x8, #0x380]
100ba5458:     	cmp	x27, x8
100ba545c:     	b.eq	0x100ba5584 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2c8>
100ba5460:     	cmp	x27, x9
100ba5464:     	b.eq	0x100ba5584 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2c8>
100ba5468:     	ldr	x8, [x27, #0x8]
100ba546c:     	ldr	x9, [x8, #0x60]
100ba5470:     	cbz	x9, 0x100ba5510 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x254>
100ba5474:     	ldr	x9, [x9, #0x48]
100ba5478:     	cbz	x9, 0x100ba5510 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x254>
100ba547c:     	mov	x0, x27
100ba5480:     	blr	x9
100ba5484:     	sxtw	x0, w0
100ba5488:     	b	0x100ba5544 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x288>
100ba548c:     	ldr	q0, [x23, #0x60]
100ba5490:     	str	q0, [sp, #0x30]
100ba5494:     	ldr	x26, [x23, #0x70]
100ba5498:     	stp	xzr, xzr, [x23, #0x68]
100ba549c:     	str	xzr, [x23, #0x60]
100ba54a0:     	ldr	x8, [x25]
100ba54a4:     	subs	x8, x8, #0x1
100ba54a8:     	str	x8, [x25]
100ba54ac:     	b.ne	0x100ba54c0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x204>
100ba54b0:     	ldr	x8, [x25, #0x8]
100ba54b4:     	ldr	x8, [x8, #0x30]
100ba54b8:     	mov	x0, x25
100ba54bc:     	blr	x8
100ba54c0:     	mov	x25, #0x0               ; =0
100ba54c4:     	mov	w1, #0x77               ; =119
100ba54c8:     	b	0x100ba565c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3a0>
100ba54cc:     	ldr	x8, [x25, #0x8]
100ba54d0:     	ldr	x8, [x8, #0x30]
100ba54d4:     	mov	x0, x25
100ba54d8:     	blr	x8
100ba54dc:     	ldr	x8, [x26]
100ba54e0:     	subs	x8, x8, #0x1
100ba54e4:     	str	x8, [x26]
100ba54e8:     	b.ne	0x100ba5434 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x178>
100ba54ec:     	ldr	x8, [x26, #0x8]
100ba54f0:     	ldr	x8, [x8, #0x30]
100ba54f4:     	mov	x0, x26
100ba54f8:     	blr	x8
100ba54fc:     	cbnz	x27, 0x100ba5438 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x17c>
100ba5500:     	mov	x25, #0x0               ; =0
100ba5504:     	b	0x100ba5644 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x388>
100ba5508:     	mov	x27, x26
100ba550c:     	b	0x100ba55b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2fc>
100ba5510:     	ldr	x9, [x8, #0x70]
100ba5514:     	cbz	x9, 0x100ba552c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x270>
100ba5518:     	ldr	x9, [x9]
100ba551c:     	cbz	x9, 0x100ba552c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x270>
100ba5520:     	mov	x0, x27
100ba5524:     	blr	x9
100ba5528:     	b	0x100ba5544 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x288>
100ba552c:     	ldr	x8, [x8, #0x68]
100ba5530:     	cbz	x8, 0x100ba55b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2fc>
100ba5534:     	ldr	x8, [x8]
100ba5538:     	cbz	x8, 0x100ba55b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2fc>
100ba553c:     	mov	x0, x27
100ba5540:     	blr	x8
100ba5544:     	cmp	x0, #0x0
100ba5548:     	b.gt	0x100ba55b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2fc>
100ba554c:     	cbz	x0, 0x100ba5584 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2c8>
100ba5550:     	ldr	q0, [x23, #0x60]
100ba5554:     	str	q0, [sp, #0x30]
100ba5558:     	ldr	x26, [x23, #0x70]
100ba555c:     	stp	xzr, xzr, [x23, #0x68]
100ba5560:     	str	xzr, [x23, #0x60]
100ba5564:     	ldr	x8, [x27]
100ba5568:     	subs	x8, x8, #0x1
100ba556c:     	str	x8, [x27]
100ba5570:     	b.ne	0x100ba54c0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x204>
100ba5574:     	ldr	x8, [x27, #0x8]
100ba5578:     	ldr	x8, [x8, #0x30]
100ba557c:     	mov	x0, x27
100ba5580:     	b	0x100ba54bc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x200>
100ba5584:     	ldr	x8, [x27]
100ba5588:     	subs	x8, x8, #0x1
100ba558c:     	str	x8, [x27]
100ba5590:     	b.ne	0x100ba55a4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x2e8>
100ba5594:     	ldr	x8, [x27, #0x8]
100ba5598:     	ldr	x8, [x8, #0x30]
100ba559c:     	mov	x0, x27
100ba55a0:     	blr	x8
100ba55a4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba55a8:     	ldr	x1, [x1, #0x388]
100ba55ac:     	mov	x0, x23
100ba55b0:     	bl	0x1024129d4 <_MAKE_LIST1>
100ba55b4:     	mov	x27, x0
100ba55b8:     	ldr	x8, [x27, #0x8]
100ba55bc:     	ldr	x9, [x8, #0x70]
100ba55c0:     	cbz	x9, 0x100ba5600 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x344>
100ba55c4:     	ldr	x9, [x9, #0x8]
100ba55c8:     	cbz	x9, 0x100ba5600 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x344>
100ba55cc:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba55d0:     	ldr	x10, [x10, #0x230]
100ba55d4:     	cmp	x8, x10
100ba55d8:     	b.eq	0x100ba5bb0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8f4>
100ba55dc:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba55e0:     	ldr	x10, [x10, #0x2c0]
100ba55e4:     	cmp	x8, x10
100ba55e8:     	b.eq	0x100ba5be4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x928>
100ba55ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba55f0:     	add	x8, x8, #0xf78
100ba55f4:     	ldr	x1, [x8, #0x10]
100ba55f8:     	mov	x0, x27
100ba55fc:     	b	0x100ba5618 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x35c>
100ba5600:     	ldr	x9, [x8, #0x68]
100ba5604:     	cbz	x9, 0x100ba5918 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x65c>
100ba5608:     	ldr	x9, [x9, #0x18]
100ba560c:     	cbz	x9, 0x100ba5918 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x65c>
100ba5610:     	mov	x0, x27
100ba5614:     	mov	x1, #0x0                ; =0
100ba5618:     	blr	x9
100ba561c:     	mov	x25, x0
100ba5620:     	ldr	x8, [x27]
100ba5624:     	subs	x8, x8, #0x1
100ba5628:     	str	x8, [x27]
100ba562c:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5630:     	ldr	x8, [x27, #0x8]
100ba5634:     	ldr	x8, [x8, #0x30]
100ba5638:     	mov	x0, x27
100ba563c:     	blr	x8
100ba5640:     	cbnz	x25, 0x100ba59d4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x718>
100ba5644:     	ldr	q0, [x23, #0x60]
100ba5648:     	str	q0, [sp, #0x30]
100ba564c:     	ldr	x26, [x23, #0x70]
100ba5650:     	str	xzr, [x23, #0x70]
100ba5654:     	mov	w1, #0x77               ; =119
100ba5658:     	stp	xzr, xzr, [x23, #0x60]
100ba565c:     	cbz	x26, 0x100ba5698 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3dc>
100ba5660:     	ldr	x8, [x26, #0x18]
100ba5664:     	cmp	x8, x24
100ba5668:     	b.eq	0x100ba56a8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3ec>
100ba566c:     	mov	x0, x24
100ba5670:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba5674:     	mov	x27, x0
100ba5678:     	str	x26, [x0, #0x10]
100ba567c:     	ldr	x8, [x26]
100ba5680:     	cbnz	x8, 0x100ba56ac <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3f0>
100ba5684:     	ldr	x8, [x26, #0x8]
100ba5688:     	ldr	x8, [x8, #0x30]
100ba568c:     	mov	x0, x26
100ba5690:     	blr	x8
100ba5694:     	b	0x100ba56ac <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3f0>
100ba5698:     	mov	x0, x24
100ba569c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba56a0:     	mov	x27, x0
100ba56a4:     	b	0x100ba56ac <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3f0>
100ba56a8:     	mov	x27, x26
100ba56ac:     	stp	x19, x25, [sp, #0x18]
100ba56b0:     	stp	x21, x20, [sp, #0x8]
100ba56b4:     	str	x22, [sp]
100ba56b8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba56bc:     	add	x1, x1, #0xbcc
100ba56c0:     	mov	x0, x24
100ba56c4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba56c8:     	ldr	x0, [x28, #0x1f8]
100ba56cc:     	cmp	x24, x0
100ba56d0:     	b.ne	0x100ba56f4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x438>
100ba56d4:     	ldr	x8, [x0]
100ba56d8:     	subs	x8, x8, #0x1
100ba56dc:     	str	x8, [x0]
100ba56e0:     	b.ne	0x100ba56f0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x434>
100ba56e4:     	ldr	x8, [x0, #0x8]
100ba56e8:     	ldr	x8, [x8, #0x30]
100ba56ec:     	blr	x8
100ba56f0:     	str	xzr, [x28, #0x1f8]
100ba56f4:     	ldr	x8, [x23, #0x38]
100ba56f8:     	ldr	x9, [x8, #0x8]
100ba56fc:     	ldp	x24, x9, [x9, #0x28]
100ba5700:     	str	x9, [x8, #0x8]
100ba5704:     	mov	w8, #-0x1               ; =-1
100ba5708:     	str	w8, [x24, #0x40]
100ba570c:     	ldr	x0, [x24, #0x10]
100ba5710:     	cbz	x0, 0x100ba5728 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x46c>
100ba5714:     	str	xzr, [x24, #0x10]
100ba5718:     	ldr	x8, [x0]
100ba571c:     	subs	x8, x8, #0x1
100ba5720:     	str	x8, [x0]
100ba5724:     	b.eq	0x100ba5744 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x488>
100ba5728:     	ldr	x8, [x24]
100ba572c:     	subs	x8, x8, #0x1
100ba5730:     	str	x8, [x24]
100ba5734:     	b.eq	0x100ba5760 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4a4>
100ba5738:     	str	xzr, [x24, #0x88]
100ba573c:     	cbnz	x25, 0x100ba5778 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4bc>
100ba5740:     	b	0x100ba5788 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4cc>
100ba5744:     	ldr	x8, [x0, #0x8]
100ba5748:     	ldr	x8, [x8, #0x30]
100ba574c:     	blr	x8
100ba5750:     	ldr	x8, [x24]
100ba5754:     	subs	x8, x8, #0x1
100ba5758:     	str	x8, [x24]
100ba575c:     	b.ne	0x100ba5738 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x47c>
100ba5760:     	ldr	x8, [x24, #0x8]
100ba5764:     	ldr	x8, [x8, #0x30]
100ba5768:     	mov	x0, x24
100ba576c:     	blr	x8
100ba5770:     	str	xzr, [x24, #0x88]
100ba5774:     	cbz	x25, 0x100ba5788 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4cc>
100ba5778:     	ldr	x8, [x25]
100ba577c:     	subs	x8, x8, #0x1
100ba5780:     	str	x8, [x25]
100ba5784:     	b.eq	0x100ba57e4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x528>
100ba5788:     	ldr	x8, [x22]
100ba578c:     	subs	x8, x8, #0x1
100ba5790:     	str	x8, [x22]
100ba5794:     	b.eq	0x100ba5804 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x548>
100ba5798:     	ldr	x8, [x21]
100ba579c:     	subs	x8, x8, #0x1
100ba57a0:     	str	x8, [x21]
100ba57a4:     	b.eq	0x100ba5824 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x568>
100ba57a8:     	ldr	x8, [x20]
100ba57ac:     	subs	x8, x8, #0x1
100ba57b0:     	str	x8, [x20]
100ba57b4:     	b.eq	0x100ba5844 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x588>
100ba57b8:     	ldr	x8, [x19]
100ba57bc:     	subs	x8, x8, #0x1
100ba57c0:     	str	x8, [x19]
100ba57c4:     	b.eq	0x100ba5864 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x5a8>
100ba57c8:     	ldp	x0, x20, [x23, #0x60]
100ba57cc:     	ldr	x19, [x23, #0x70]
100ba57d0:     	ldr	q0, [sp, #0x30]
100ba57d4:     	str	q0, [x23, #0x60]
100ba57d8:     	str	x27, [x23, #0x70]
100ba57dc:     	cbnz	x0, 0x100ba588c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x5d0>
100ba57e0:     	b	0x100ba58a8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x5ec>
100ba57e4:     	ldr	x8, [x25, #0x8]
100ba57e8:     	ldr	x8, [x8, #0x30]
100ba57ec:     	mov	x0, x25
100ba57f0:     	blr	x8
100ba57f4:     	ldr	x8, [x22]
100ba57f8:     	subs	x8, x8, #0x1
100ba57fc:     	str	x8, [x22]
100ba5800:     	b.ne	0x100ba5798 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4dc>
100ba5804:     	ldr	x8, [x22, #0x8]
100ba5808:     	ldr	x8, [x8, #0x30]
100ba580c:     	mov	x0, x22
100ba5810:     	blr	x8
100ba5814:     	ldr	x8, [x21]
100ba5818:     	subs	x8, x8, #0x1
100ba581c:     	str	x8, [x21]
100ba5820:     	b.ne	0x100ba57a8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4ec>
100ba5824:     	ldr	x8, [x21, #0x8]
100ba5828:     	ldr	x8, [x8, #0x30]
100ba582c:     	mov	x0, x21
100ba5830:     	blr	x8
100ba5834:     	ldr	x8, [x20]
100ba5838:     	subs	x8, x8, #0x1
100ba583c:     	str	x8, [x20]
100ba5840:     	b.ne	0x100ba57b8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x4fc>
100ba5844:     	ldr	x8, [x20, #0x8]
100ba5848:     	ldr	x8, [x8, #0x30]
100ba584c:     	mov	x0, x20
100ba5850:     	blr	x8
100ba5854:     	ldr	x8, [x19]
100ba5858:     	subs	x8, x8, #0x1
100ba585c:     	str	x8, [x19]
100ba5860:     	b.ne	0x100ba57c8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x50c>
100ba5864:     	ldr	x8, [x19, #0x8]
100ba5868:     	ldr	x8, [x8, #0x30]
100ba586c:     	mov	x0, x19
100ba5870:     	blr	x8
100ba5874:     	ldp	x0, x20, [x23, #0x60]
100ba5878:     	ldr	x19, [x23, #0x70]
100ba587c:     	ldr	q0, [sp, #0x30]
100ba5880:     	str	q0, [x23, #0x60]
100ba5884:     	str	x27, [x23, #0x70]
100ba5888:     	cbz	x0, 0x100ba58a8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x5ec>
100ba588c:     	ldr	x8, [x0]
100ba5890:     	subs	x8, x8, #0x1
100ba5894:     	str	x8, [x0]
100ba5898:     	b.ne	0x100ba58a8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x5ec>
100ba589c:     	ldr	x8, [x0, #0x8]
100ba58a0:     	ldr	x8, [x8, #0x30]
100ba58a4:     	blr	x8
100ba58a8:     	cbz	x20, 0x100ba58cc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x610>
100ba58ac:     	ldr	x8, [x20]
100ba58b0:     	subs	x8, x8, #0x1
100ba58b4:     	str	x8, [x20]
100ba58b8:     	b.ne	0x100ba58cc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x610>
100ba58bc:     	ldr	x8, [x20, #0x8]
100ba58c0:     	ldr	x8, [x8, #0x30]
100ba58c4:     	mov	x0, x20
100ba58c8:     	blr	x8
100ba58cc:     	mov	x26, #0x0               ; =0
100ba58d0:     	cbz	x19, 0x100ba58f4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x638>
100ba58d4:     	ldr	x8, [x19]
100ba58d8:     	subs	x8, x8, #0x1
100ba58dc:     	str	x8, [x19]
100ba58e0:     	b.ne	0x100ba58f4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x638>
100ba58e4:     	ldr	x8, [x19, #0x8]
100ba58e8:     	ldr	x8, [x8, #0x30]
100ba58ec:     	mov	x0, x19
100ba58f0:     	blr	x8
100ba58f4:     	mov	x0, x26
100ba58f8:     	ldp	x29, x30, [sp, #0x90]
100ba58fc:     	ldp	x20, x19, [sp, #0x80]
100ba5900:     	ldp	x22, x21, [sp, #0x70]
100ba5904:     	ldp	x24, x23, [sp, #0x60]
100ba5908:     	ldp	x26, x25, [sp, #0x50]
100ba590c:     	ldp	x28, x27, [sp, #0x40]
100ba5910:     	add	sp, sp, #0xa0
100ba5914:     	ret
100ba5918:     	ldrb	w8, [x8, #0xab]
100ba591c:     	tbnz	w8, #0x7, 0x100ba5948 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x68c>
100ba5920:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100ba5924:     	add	x0, x0, #0xa31
100ba5928:     	mov	x1, x27
100ba592c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100ba5930:     	mov	x25, #0x0               ; =0
100ba5934:     	ldr	x8, [x27]
100ba5938:     	subs	x8, x8, #0x1
100ba593c:     	str	x8, [x27]
100ba5940:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5944:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba594c:     	ldr	x8, [x8, #0x2b8]
100ba5950:     	cmp	x27, x8
100ba5954:     	b.eq	0x100ba5c10 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x954>
100ba5958:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba595c:     	add	x8, x8, #0xf78
100ba5960:     	ldr	x2, [x8, #0x310]
100ba5964:     	mov	x0, x23
100ba5968:     	mov	x1, x27
100ba596c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba5970:     	cbz	x0, 0x100ba5d2c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa70>
100ba5974:     	mov	x28, x0
100ba5978:     	mov	x0, #0x0                ; =0
100ba597c:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100ba5980:     	mov	x2, x0
100ba5984:     	mov	x0, x23
100ba5988:     	mov	x1, x28
100ba598c:     	str	x2, [sp, #0x30]
100ba5990:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ba5994:     	mov	x25, x0
100ba5998:     	ldr	x8, [x28]
100ba599c:     	subs	x8, x8, #0x1
100ba59a0:     	str	x8, [x28]
100ba59a4:     	b.eq	0x100ba5d4c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa90>
100ba59a8:     	ldr	x0, [sp, #0x30]
100ba59ac:     	ldr	x8, [x0]
100ba59b0:     	subs	x8, x8, #0x1
100ba59b4:     	str	x8, [x0]
100ba59b8:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba59bc:     	b.eq	0x100ba5d74 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xab8>
100ba59c0:     	ldr	x8, [x27]
100ba59c4:     	subs	x8, x8, #0x1
100ba59c8:     	str	x8, [x27]
100ba59cc:     	b.eq	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba59d0:     	cbz	x25, 0x100ba5644 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x388>
100ba59d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba59d8:     	ldr	x8, [x8, #0x388]
100ba59dc:     	cmp	x25, x8
100ba59e0:     	b.eq	0x100ba5b4c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x890>
100ba59e4:     	mov	x0, x25
100ba59e8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ba59ec:     	cbz	x0, 0x100ba5fdc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xd20>
100ba59f0:     	mov	x28, x0
100ba59f4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba59f8:     	ldr	x2, [x8, #0x410]
100ba59fc:     	mov	x0, x23
100ba5a00:     	mov	x1, x28
100ba5a04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba5a08:     	mov	x27, x0
100ba5a0c:     	ldr	x8, [x28]
100ba5a10:     	subs	x8, x8, #0x1
100ba5a14:     	str	x8, [x28]
100ba5a18:     	b.ne	0x100ba5a2c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x770>
100ba5a1c:     	ldr	x8, [x28, #0x8]
100ba5a20:     	ldr	x8, [x8, #0x30]
100ba5a24:     	mov	x0, x28
100ba5a28:     	blr	x8
100ba5a2c:     	cbz	x27, 0x100ba5b90 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8d4>
100ba5a30:     	mov	w8, #0x7a               ; =122
100ba5a34:     	str	w8, [x24, #0x28]
100ba5a38:     	mov	x0, x23
100ba5a3c:     	mov	x1, x27
100ba5a40:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100ba5a44:     	mov	x28, x0
100ba5a48:     	ldr	x8, [x27]
100ba5a4c:     	subs	x8, x8, #0x1
100ba5a50:     	str	x8, [x27]
100ba5a54:     	b.ne	0x100ba5a68 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x7ac>
100ba5a58:     	ldr	x8, [x27, #0x8]
100ba5a5c:     	ldr	x8, [x8, #0x30]
100ba5a60:     	mov	x0, x27
100ba5a64:     	blr	x8
100ba5a68:     	cbz	x28, 0x100ba5b90 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8d4>
100ba5a6c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba5a70:     	add	x8, x8, #0xf78
100ba5a74:     	ldr	x2, [x8, #0x1b8]
100ba5a78:     	mov	x0, x23
100ba5a7c:     	mov	x1, x28
100ba5a80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba5a84:     	mov	x27, x0
100ba5a88:     	ldr	x8, [x28]
100ba5a8c:     	subs	x8, x8, #0x1
100ba5a90:     	str	x8, [x28]
100ba5a94:     	b.ne	0x100ba5aa8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x7ec>
100ba5a98:     	ldr	x8, [x28, #0x8]
100ba5a9c:     	ldr	x8, [x8, #0x30]
100ba5aa0:     	mov	x0, x28
100ba5aa4:     	blr	x8
100ba5aa8:     	cbz	x27, 0x100ba5b90 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8d4>
100ba5aac:     	mov	w8, #0x7a               ; =122
100ba5ab0:     	str	w8, [x24, #0x28]
100ba5ab4:     	mov	x0, x23
100ba5ab8:     	mov	x1, x27
100ba5abc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100ba5ac0:     	mov	x28, x0
100ba5ac4:     	ldr	x8, [x27]
100ba5ac8:     	subs	x8, x8, #0x1
100ba5acc:     	str	x8, [x27]
100ba5ad0:     	b.ne	0x100ba5ae4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x828>
100ba5ad4:     	ldr	x8, [x27, #0x8]
100ba5ad8:     	ldr	x8, [x8, #0x30]
100ba5adc:     	mov	x0, x27
100ba5ae0:     	blr	x8
100ba5ae4:     	cbz	x28, 0x100ba5b90 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8d4>
100ba5ae8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5aec:     	ldr	x2, [x8, #0x418]
100ba5af0:     	mov	x0, x23
100ba5af4:     	mov	x1, x22
100ba5af8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba5afc:     	cbz	x0, 0x100ba5f64 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xca8>
100ba5b00:     	mov	x27, x0
100ba5b04:     	mov	x1, x28
100ba5b08:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100ba5b0c:     	ldr	x8, [x28]
100ba5b10:     	subs	x8, x8, #0x1
100ba5b14:     	str	x8, [x28]
100ba5b18:     	b.eq	0x100ba5f90 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xcd4>
100ba5b1c:     	ldr	x8, [x27]
100ba5b20:     	subs	x8, x8, #0x1
100ba5b24:     	str	x8, [x27]
100ba5b28:     	b.eq	0x100ba5fb8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xcfc>
100ba5b2c:     	cmn	w0, #0x1
100ba5b30:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5b34:     	b.eq	0x100ba5fdc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xd20>
100ba5b38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5b3c:     	ldr	x8, [x8, #0x380]
100ba5b40:     	cmp	w0, #0x1
100ba5b44:     	csel	x26, x26, x8, eq
100ba5b48:     	b	0x100ba5dbc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb00>
100ba5b4c:     	cmp	x19, x26
100ba5b50:     	b.eq	0x100ba5dbc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb00>
100ba5b54:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5b58:     	ldr	x26, [x26, #0x380]
100ba5b5c:     	cmp	x19, x26
100ba5b60:     	b.eq	0x100ba5dbc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb00>
100ba5b64:     	cmp	x19, x8
100ba5b68:     	b.eq	0x100ba5dbc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb00>
100ba5b6c:     	ldr	x8, [x19, #0x8]
100ba5b70:     	ldr	x9, [x8, #0x60]
100ba5b74:     	cbz	x9, 0x100ba5d10 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa54>
100ba5b78:     	ldr	x9, [x9, #0x48]
100ba5b7c:     	cbz	x9, 0x100ba5d10 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa54>
100ba5b80:     	mov	x0, x19
100ba5b84:     	blr	x9
100ba5b88:     	sxtw	x0, w0
100ba5b8c:     	b	0x100ba5dac <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xaf0>
100ba5b90:     	ldr	q0, [x23, #0x60]
100ba5b94:     	str	q0, [sp, #0x30]
100ba5b98:     	ldr	x26, [x23, #0x70]
100ba5b9c:     	stp	xzr, xzr, [x23, #0x68]
100ba5ba0:     	mov	w1, #0x7a               ; =122
100ba5ba4:     	str	xzr, [x23, #0x60]
100ba5ba8:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5bac:     	b	0x100ba565c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3a0>
100ba5bb0:     	ldr	x8, [x27, #0x10]
100ba5bb4:     	cmp	x8, #0x0
100ba5bb8:     	b.le	0x100ba5c58 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x99c>
100ba5bbc:     	ldr	x8, [x27, #0x18]
100ba5bc0:     	ldr	x25, [x8]
100ba5bc4:     	ldr	x8, [x25]
100ba5bc8:     	add	x8, x8, #0x1
100ba5bcc:     	str	x8, [x25]
100ba5bd0:     	ldr	x8, [x27]
100ba5bd4:     	subs	x8, x8, #0x1
100ba5bd8:     	str	x8, [x27]
100ba5bdc:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5be0:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5be4:     	ldr	x8, [x10, #0x68]
100ba5be8:     	ldr	x8, [x8, #0x18]
100ba5bec:     	mov	x0, x27
100ba5bf0:     	mov	x1, #0x0                ; =0
100ba5bf4:     	blr	x8
100ba5bf8:     	mov	x25, x0
100ba5bfc:     	ldr	x8, [x27]
100ba5c00:     	subs	x8, x8, #0x1
100ba5c04:     	str	x8, [x27]
100ba5c08:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5c0c:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5c10:     	mov	x0, #0x0                ; =0
100ba5c14:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100ba5c18:     	mov	x28, x0
100ba5c1c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5c20:     	ldr	x0, [x0, #0x2b8]
100ba5c24:     	mov	x1, x28
100ba5c28:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100ba5c2c:     	mov	x25, x0
100ba5c30:     	ldr	x8, [x28]
100ba5c34:     	subs	x8, x8, #0x1
100ba5c38:     	str	x8, [x28]
100ba5c3c:     	b.eq	0x100ba5ef8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xc3c>
100ba5c40:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5c44:     	ldr	x8, [x27]
100ba5c48:     	subs	x8, x8, #0x1
100ba5c4c:     	str	x8, [x27]
100ba5c50:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5c54:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5c58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5c5c:     	ldr	x8, [x8, #0x120]
100ba5c60:     	ldr	x25, [x8]
100ba5c64:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100ba5c68:     	add	x0, x0, #0xa52
100ba5c6c:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
100ba5c70:     	mov	x8, x0
100ba5c74:     	ldp	x0, x28, [x23, #0x60]
100ba5c78:     	ldr	x10, [x23, #0x70]
100ba5c7c:     	ldr	x9, [x25]
100ba5c80:     	add	x9, x9, #0x1
100ba5c84:     	str	x9, [x25]
100ba5c88:     	stp	x25, x8, [x23, #0x60]
100ba5c8c:     	str	xzr, [x23, #0x70]
100ba5c90:     	cbz	x0, 0x100ba5cb8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x9fc>
100ba5c94:     	ldr	x8, [x0]
100ba5c98:     	subs	x8, x8, #0x1
100ba5c9c:     	str	x8, [x0]
100ba5ca0:     	b.ne	0x100ba5cb8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x9fc>
100ba5ca4:     	ldr	x8, [x0, #0x8]
100ba5ca8:     	ldr	x8, [x8, #0x30]
100ba5cac:     	mov	x25, x10
100ba5cb0:     	blr	x8
100ba5cb4:     	mov	x10, x25
100ba5cb8:     	cbz	x28, 0x100ba5ce4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa28>
100ba5cbc:     	ldr	x8, [x28]
100ba5cc0:     	subs	x8, x8, #0x1
100ba5cc4:     	str	x8, [x28]
100ba5cc8:     	b.ne	0x100ba5ce4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xa28>
100ba5ccc:     	ldr	x8, [x28, #0x8]
100ba5cd0:     	ldr	x8, [x8, #0x30]
100ba5cd4:     	mov	x0, x28
100ba5cd8:     	mov	x25, x10
100ba5cdc:     	blr	x8
100ba5ce0:     	mov	x10, x25
100ba5ce4:     	cbz	x10, 0x100ba5f48 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xc8c>
100ba5ce8:     	ldr	x8, [x10]
100ba5cec:     	subs	x8, x8, #0x1
100ba5cf0:     	str	x8, [x10]
100ba5cf4:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5cf8:     	b.ne	0x100ba5930 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x674>
100ba5cfc:     	ldr	x8, [x10, #0x8]
100ba5d00:     	ldr	x8, [x8, #0x30]
100ba5d04:     	mov	x0, x10
100ba5d08:     	blr	x8
100ba5d0c:     	b	0x100ba5930 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x674>
100ba5d10:     	ldr	x9, [x8, #0x70]
100ba5d14:     	cbz	x9, 0x100ba5d94 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xad8>
100ba5d18:     	ldr	x9, [x9]
100ba5d1c:     	cbz	x9, 0x100ba5d94 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xad8>
100ba5d20:     	mov	x0, x19
100ba5d24:     	blr	x9
100ba5d28:     	b	0x100ba5dac <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xaf0>
100ba5d2c:     	ldr	x2, [x27, #0x18]
100ba5d30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5d34:     	ldr	x8, [x8, #0x1c0]
100ba5d38:     	ldr	x0, [x8]
100ba5d3c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba5d40:     	add	x1, x1, #0xa12
100ba5d44:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100ba5d48:     	b	0x100ba5930 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x674>
100ba5d4c:     	ldr	x8, [x28, #0x8]
100ba5d50:     	ldr	x8, [x8, #0x30]
100ba5d54:     	mov	x0, x28
100ba5d58:     	blr	x8
100ba5d5c:     	ldr	x0, [sp, #0x30]
100ba5d60:     	ldr	x8, [x0]
100ba5d64:     	subs	x8, x8, #0x1
100ba5d68:     	str	x8, [x0]
100ba5d6c:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5d70:     	b.ne	0x100ba59c0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x704>
100ba5d74:     	ldr	x8, [x0, #0x8]
100ba5d78:     	ldr	x8, [x8, #0x30]
100ba5d7c:     	blr	x8
100ba5d80:     	ldr	x8, [x27]
100ba5d84:     	subs	x8, x8, #0x1
100ba5d88:     	str	x8, [x27]
100ba5d8c:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5d90:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5d94:     	ldr	x8, [x8, #0x68]
100ba5d98:     	cbz	x8, 0x100ba5db4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xaf8>
100ba5d9c:     	ldr	x8, [x8]
100ba5da0:     	cbz	x8, 0x100ba5db4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xaf8>
100ba5da4:     	mov	x0, x19
100ba5da8:     	blr	x8
100ba5dac:     	cmp	x0, #0x0
100ba5db0:     	b.le	0x100ba5f20 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xc64>
100ba5db4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5db8:     	ldr	x26, [x26, #0x3a0]
100ba5dbc:     	ldr	x8, [x26]
100ba5dc0:     	add	x8, x8, #0x1
100ba5dc4:     	str	x8, [x26]
100ba5dc8:     	ldr	x8, [x23, #0x38]
100ba5dcc:     	ldr	x9, [x8, #0x8]
100ba5dd0:     	ldp	x23, x9, [x9, #0x28]
100ba5dd4:     	str	x9, [x8, #0x8]
100ba5dd8:     	mov	w8, #-0x1               ; =-1
100ba5ddc:     	str	w8, [x23, #0x40]
100ba5de0:     	ldr	x0, [x23, #0x10]
100ba5de4:     	cbz	x0, 0x100ba5e08 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb4c>
100ba5de8:     	str	xzr, [x23, #0x10]
100ba5dec:     	ldr	x8, [x0]
100ba5df0:     	subs	x8, x8, #0x1
100ba5df4:     	str	x8, [x0]
100ba5df8:     	b.ne	0x100ba5e08 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb4c>
100ba5dfc:     	ldr	x8, [x0, #0x8]
100ba5e00:     	ldr	x8, [x8, #0x30]
100ba5e04:     	blr	x8
100ba5e08:     	ldr	x8, [x23]
100ba5e0c:     	subs	x8, x8, #0x1
100ba5e10:     	str	x8, [x23]
100ba5e14:     	b.eq	0x100ba5e60 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xba4>
100ba5e18:     	str	xzr, [x23, #0x88]
100ba5e1c:     	ldr	x8, [x25]
100ba5e20:     	subs	x8, x8, #0x1
100ba5e24:     	str	x8, [x25]
100ba5e28:     	b.eq	0x100ba5e84 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xbc8>
100ba5e2c:     	ldr	x8, [x22]
100ba5e30:     	subs	x8, x8, #0x1
100ba5e34:     	str	x8, [x22]
100ba5e38:     	b.eq	0x100ba5ea4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xbe8>
100ba5e3c:     	ldr	x8, [x21]
100ba5e40:     	subs	x8, x8, #0x1
100ba5e44:     	str	x8, [x21]
100ba5e48:     	b.eq	0x100ba5ec4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xc08>
100ba5e4c:     	ldr	x8, [x20]
100ba5e50:     	subs	x8, x8, #0x1
100ba5e54:     	str	x8, [x20]
100ba5e58:     	b.ne	0x100ba58d4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x618>
100ba5e5c:     	b	0x100ba5ee4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xc28>
100ba5e60:     	ldr	x8, [x23, #0x8]
100ba5e64:     	ldr	x8, [x8, #0x30]
100ba5e68:     	mov	x0, x23
100ba5e6c:     	blr	x8
100ba5e70:     	str	xzr, [x23, #0x88]
100ba5e74:     	ldr	x8, [x25]
100ba5e78:     	subs	x8, x8, #0x1
100ba5e7c:     	str	x8, [x25]
100ba5e80:     	b.ne	0x100ba5e2c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb70>
100ba5e84:     	ldr	x8, [x25, #0x8]
100ba5e88:     	ldr	x8, [x8, #0x30]
100ba5e8c:     	mov	x0, x25
100ba5e90:     	blr	x8
100ba5e94:     	ldr	x8, [x22]
100ba5e98:     	subs	x8, x8, #0x1
100ba5e9c:     	str	x8, [x22]
100ba5ea0:     	b.ne	0x100ba5e3c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb80>
100ba5ea4:     	ldr	x8, [x22, #0x8]
100ba5ea8:     	ldr	x8, [x8, #0x30]
100ba5eac:     	mov	x0, x22
100ba5eb0:     	blr	x8
100ba5eb4:     	ldr	x8, [x21]
100ba5eb8:     	subs	x8, x8, #0x1
100ba5ebc:     	str	x8, [x21]
100ba5ec0:     	b.ne	0x100ba5e4c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb90>
100ba5ec4:     	ldr	x8, [x21, #0x8]
100ba5ec8:     	ldr	x8, [x8, #0x30]
100ba5ecc:     	mov	x0, x21
100ba5ed0:     	blr	x8
100ba5ed4:     	ldr	x8, [x20]
100ba5ed8:     	subs	x8, x8, #0x1
100ba5edc:     	str	x8, [x20]
100ba5ee0:     	b.ne	0x100ba58d4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x618>
100ba5ee4:     	ldr	x8, [x20, #0x8]
100ba5ee8:     	ldr	x8, [x8, #0x30]
100ba5eec:     	mov	x0, x20
100ba5ef0:     	blr	x8
100ba5ef4:     	b	0x100ba58d4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x618>
100ba5ef8:     	ldr	x8, [x28, #0x8]
100ba5efc:     	ldr	x8, [x8, #0x30]
100ba5f00:     	mov	x0, x28
100ba5f04:     	blr	x8
100ba5f08:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5f0c:     	ldr	x8, [x27]
100ba5f10:     	subs	x8, x8, #0x1
100ba5f14:     	str	x8, [x27]
100ba5f18:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5f1c:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5f20:     	cbz	x0, 0x100ba5dbc <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xb00>
100ba5f24:     	ldr	q0, [x23, #0x60]
100ba5f28:     	str	q0, [sp, #0x30]
100ba5f2c:     	ldr	x26, [x23, #0x70]
100ba5f30:     	stp	xzr, xzr, [x23, #0x68]
100ba5f34:     	str	xzr, [x23, #0x60]
100ba5f38:     	mov	w1, #0x79               ; =121
100ba5f3c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba5f40:     	ldr	x25, [x25, #0x388]
100ba5f44:     	b	0x100ba565c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x3a0>
100ba5f48:     	mov	x25, #0x0               ; =0
100ba5f4c:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5f50:     	ldr	x8, [x27]
100ba5f54:     	subs	x8, x8, #0x1
100ba5f58:     	str	x8, [x27]
100ba5f5c:     	b.ne	0x100ba59d0 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x714>
100ba5f60:     	b	0x100ba5630 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x374>
100ba5f64:     	ldr	q0, [x23, #0x60]
100ba5f68:     	str	q0, [sp, #0x30]
100ba5f6c:     	ldr	x26, [x23, #0x70]
100ba5f70:     	stp	xzr, xzr, [x23, #0x68]
100ba5f74:     	str	xzr, [x23, #0x60]
100ba5f78:     	ldr	x8, [x28]
100ba5f7c:     	subs	x8, x8, #0x1
100ba5f80:     	str	x8, [x28]
100ba5f84:     	b.eq	0x100ba5ff4 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0xd38>
100ba5f88:     	mov	w1, #0x7a               ; =122
100ba5f8c:     	b	0x100ba5ba8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8ec>
100ba5f90:     	ldr	x8, [x28, #0x8]
100ba5f94:     	ldr	x8, [x8, #0x30]
100ba5f98:     	str	w0, [sp, #0x30]
100ba5f9c:     	mov	x0, x28
100ba5fa0:     	blr	x8
100ba5fa4:     	ldr	w0, [sp, #0x30]
100ba5fa8:     	ldr	x8, [x27]
100ba5fac:     	subs	x8, x8, #0x1
100ba5fb0:     	str	x8, [x27]
100ba5fb4:     	b.ne	0x100ba5b2c <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x870>
100ba5fb8:     	ldr	x8, [x27, #0x8]
100ba5fbc:     	ldr	x8, [x8, #0x30]
100ba5fc0:     	mov	x28, x0
100ba5fc4:     	mov	x0, x27
100ba5fc8:     	blr	x8
100ba5fcc:     	mov	x0, x28
100ba5fd0:     	cmn	w0, #0x1
100ba5fd4:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba5fd8:     	b.ne	0x100ba5b38 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x87c>
100ba5fdc:     	ldr	q0, [x23, #0x60]
100ba5fe0:     	str	q0, [sp, #0x30]
100ba5fe4:     	ldr	x26, [x23, #0x70]
100ba5fe8:     	str	xzr, [x23, #0x70]
100ba5fec:     	mov	w1, #0x7a               ; =122
100ba5ff0:     	b	0x100ba5658 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x39c>
100ba5ff4:     	ldr	x8, [x28, #0x8]
100ba5ff8:     	ldr	x8, [x8, #0x30]
100ba5ffc:     	mov	x0, x28
100ba6000:     	blr	x8
100ba6004:     	mov	w1, #0x7a               ; =122
100ba6008:     	b	0x100ba5ba8 <_impl_backend$services$http_route_dispatcher$$$function__3__parse_query_flag+0x8ec>

0000000100ba60d8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload>:
100ba60d8:     	sub	sp, sp, #0x90
100ba60dc:     	stp	x28, x27, [sp, #0x30]
100ba60e0:     	stp	x26, x25, [sp, #0x40]
100ba60e4:     	stp	x24, x23, [sp, #0x50]
100ba60e8:     	stp	x22, x21, [sp, #0x60]
100ba60ec:     	stp	x20, x19, [sp, #0x70]
100ba60f0:     	stp	x29, x30, [sp, #0x80]
100ba60f4:     	add	x29, sp, #0x80
100ba60f8:     	mov	x20, x0
100ba60fc:     	ldr	x19, [x2]
100ba6100:     	stp	xzr, xzr, [sp, #0x10]
100ba6104:     	str	xzr, [sp, #0x20]
100ba6108:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba610c:     	ldr	x21, [x25, #0x200]
100ba6110:     	cbz	x21, 0x100ba6150 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x78>
100ba6114:     	ldr	x8, [x21]
100ba6118:     	cmp	x8, #0x2
100ba611c:     	b.lt	0x100ba612c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x54>
100ba6120:     	sub	x8, x8, #0x1
100ba6124:     	str	x8, [x21]
100ba6128:     	b	0x100ba6150 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x78>
100ba612c:     	ldr	x9, [x21, #0x10]
100ba6130:     	cbz	x9, 0x100ba6178 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0xa0>
100ba6134:     	subs	x8, x8, #0x1
100ba6138:     	str	x8, [x21]
100ba613c:     	b.ne	0x100ba6150 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x78>
100ba6140:     	ldr	x8, [x21, #0x8]
100ba6144:     	ldr	x8, [x8, #0x30]
100ba6148:     	mov	x0, x21
100ba614c:     	blr	x8
100ba6150:     	adrp	x22, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6154:     	add	x22, x22, #0x180
100ba6158:     	ldr	x1, [x22]
100ba615c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba6160:     	ldr	x2, [x8, #0xc80]
100ba6164:     	mov	x0, x20
100ba6168:     	mov	w3, #0x8                ; =8
100ba616c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba6170:     	mov	x21, x0
100ba6174:     	str	x0, [x22, #0x80]
100ba6178:     	ldr	x9, [x20, #0x38]
100ba617c:     	add	x10, x21, #0x58
100ba6180:     	ldr	x8, [x9, #0x8]
100ba6184:     	str	x8, [x21, #0x88]
100ba6188:     	str	x10, [x9, #0x8]
100ba618c:     	cbz	x8, 0x100ba61d8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x100>
100ba6190:     	ldrb	w9, [x8, #0x45]
100ba6194:     	cmp	w9, #0x1
100ba6198:     	b.eq	0x100ba61b8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0xe0>
100ba619c:     	ldr	x9, [x8, #0x38]
100ba61a0:     	ldr	x10, [x8, #0x20]
100ba61a4:     	ldrsw	x11, [x10, #0xa8]
100ba61a8:     	add	x10, x10, x11, lsl #1
100ba61ac:     	add	x10, x10, #0xb8
100ba61b0:     	cmp	x9, x10
100ba61b4:     	b.lo	0x100ba61d8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x100>
100ba61b8:     	ldr	x9, [x21, #0x80]
100ba61bc:     	cbz	x9, 0x100ba61d8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x100>
100ba61c0:     	ldr	x8, [x8, #0x28]
100ba61c4:     	str	x8, [x9, #0x10]
100ba61c8:     	cbz	x8, 0x100ba61d8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x100>
100ba61cc:     	ldr	x9, [x8]
100ba61d0:     	add	x9, x9, #0x1
100ba61d4:     	str	x9, [x8]
100ba61d8:     	str	wzr, [x21, #0x40]
100ba61dc:     	ldr	x8, [x21]
100ba61e0:     	add	x8, x8, #0x1
100ba61e4:     	str	x8, [x21]
100ba61e8:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba61ec:     	add	x26, x26, #0x270
100ba61f0:     	ldr	x24, [x26, #0x1b0]
100ba61f4:     	mov	w0, #0x5                ; =5
100ba61f8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100ba61fc:     	mov	x22, x0
100ba6200:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba6204:     	ldr	x23, [x23, #0x3a0]
100ba6208:     	mov	x1, x24
100ba620c:     	mov	x2, x23
100ba6210:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba6214:     	ldr	x24, [x26, #0x1b8]
100ba6218:     	mov	w8, #0x7f               ; =127
100ba621c:     	str	w8, [x21, #0x28]
100ba6220:     	ldr	x2, [x26]
100ba6224:     	mov	x0, x20
100ba6228:     	mov	x1, x19
100ba622c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba6230:     	cbz	x0, 0x100ba63a0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2c8>
100ba6234:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba6238:     	ldr	x26, [x26, #0x380]
100ba623c:     	cmp	x0, x23
100ba6240:     	b.eq	0x100ba6378 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2a0>
100ba6244:     	mov	w27, #0x0               ; =0
100ba6248:     	cmp	x0, x26
100ba624c:     	b.eq	0x100ba62b8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1e0>
100ba6250:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba6254:     	ldr	x8, [x8, #0x388]
100ba6258:     	cmp	x0, x8
100ba625c:     	b.eq	0x100ba62b8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1e0>
100ba6260:     	ldr	x8, [x0, #0x8]
100ba6264:     	ldr	x9, [x8, #0x60]
100ba6268:     	cbz	x9, 0x100ba6290 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1b8>
100ba626c:     	ldr	x9, [x9, #0x48]
100ba6270:     	cbz	x9, 0x100ba6290 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1b8>
100ba6274:     	mov	x28, x0
100ba6278:     	blr	x9
100ba627c:     	sxtw	x0, w0
100ba6280:     	cmp	x0, #0x0
100ba6284:     	b.le	0x100ba62b0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1d8>
100ba6288:     	mov	w27, #0x1               ; =1
100ba628c:     	b	0x100ba62b4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1dc>
100ba6290:     	ldr	x9, [x8, #0x70]
100ba6294:     	cbz	x9, 0x100ba6354 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x27c>
100ba6298:     	ldr	x9, [x9]
100ba629c:     	cbz	x9, 0x100ba6354 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x27c>
100ba62a0:     	mov	x28, x0
100ba62a4:     	blr	x9
100ba62a8:     	cmp	x0, #0x0
100ba62ac:     	b.gt	0x100ba6288 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1b0>
100ba62b0:     	csetm	w27, ne
100ba62b4:     	mov	x0, x28
100ba62b8:     	ldr	x8, [x0]
100ba62bc:     	subs	x8, x8, #0x1
100ba62c0:     	str	x8, [x0]
100ba62c4:     	b.eq	0x100ba638c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2b4>
100ba62c8:     	cmn	w27, #0x1
100ba62cc:     	b.eq	0x100ba63a0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2c8>
100ba62d0:     	cmp	w27, #0x0
100ba62d4:     	csel	x2, x26, x23, eq
100ba62d8:     	mov	x0, x22
100ba62dc:     	mov	x1, x24
100ba62e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba62e4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba62e8:     	add	x8, x8, #0x278
100ba62ec:     	ldr	x24, [x8, #0x1b8]
100ba62f0:     	mov	w9, #0x80               ; =128
100ba62f4:     	str	w9, [x21, #0x28]
100ba62f8:     	ldr	x2, [x8]
100ba62fc:     	mov	x0, x20
100ba6300:     	mov	x1, x19
100ba6304:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba6308:     	cbz	x0, 0x100ba6664 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x58c>
100ba630c:     	cmp	x0, x23
100ba6310:     	b.eq	0x100ba6404 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x32c>
100ba6314:     	mov	w27, #0x0               ; =0
100ba6318:     	cmp	x0, x26
100ba631c:     	b.eq	0x100ba6408 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x330>
100ba6320:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba6324:     	ldr	x8, [x8, #0x388]
100ba6328:     	cmp	x0, x8
100ba632c:     	b.eq	0x100ba6408 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x330>
100ba6330:     	ldr	x8, [x0, #0x8]
100ba6334:     	ldr	x9, [x8, #0x60]
100ba6338:     	cbz	x9, 0x100ba63c0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2e8>
100ba633c:     	ldr	x9, [x9, #0x48]
100ba6340:     	cbz	x9, 0x100ba63c0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2e8>
100ba6344:     	mov	x28, x0
100ba6348:     	blr	x9
100ba634c:     	sxtw	x0, w0
100ba6350:     	b	0x100ba63f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x31c>
100ba6354:     	ldr	x8, [x8, #0x68]
100ba6358:     	cbz	x8, 0x100ba6378 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2a0>
100ba635c:     	ldr	x8, [x8]
100ba6360:     	cbz	x8, 0x100ba6378 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x2a0>
100ba6364:     	mov	x28, x0
100ba6368:     	blr	x8
100ba636c:     	cmp	x0, #0x0
100ba6370:     	b.gt	0x100ba6288 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1b0>
100ba6374:     	b	0x100ba62b0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1d8>
100ba6378:     	mov	w27, #0x1               ; =1
100ba637c:     	ldr	x8, [x0]
100ba6380:     	subs	x8, x8, #0x1
100ba6384:     	str	x8, [x0]
100ba6388:     	b.ne	0x100ba62c8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1f0>
100ba638c:     	ldr	x8, [x0, #0x8]
100ba6390:     	ldr	x8, [x8, #0x30]
100ba6394:     	blr	x8
100ba6398:     	cmn	w27, #0x1
100ba639c:     	b.ne	0x100ba62d0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x1f8>
100ba63a0:     	ldr	q0, [x20, #0x60]
100ba63a4:     	str	q0, [sp, #0x10]
100ba63a8:     	ldr	x8, [x20, #0x70]
100ba63ac:     	str	x8, [sp, #0x20]
100ba63b0:     	stp	xzr, xzr, [x20, #0x68]
100ba63b4:     	str	xzr, [x20, #0x60]
100ba63b8:     	mov	w23, #0x7f              ; =127
100ba63bc:     	b	0x100ba6680 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x5a8>
100ba63c0:     	ldr	x9, [x8, #0x70]
100ba63c4:     	cbz	x9, 0x100ba63dc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x304>
100ba63c8:     	ldr	x9, [x9]
100ba63cc:     	cbz	x9, 0x100ba63dc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x304>
100ba63d0:     	mov	x28, x0
100ba63d4:     	blr	x9
100ba63d8:     	b	0x100ba63f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x31c>
100ba63dc:     	ldr	x8, [x8, #0x68]
100ba63e0:     	cbz	x8, 0x100ba6404 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x32c>
100ba63e4:     	ldr	x8, [x8]
100ba63e8:     	cbz	x8, 0x100ba6404 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x32c>
100ba63ec:     	mov	x28, x0
100ba63f0:     	blr	x8
100ba63f4:     	cmp	x0, #0x0
100ba63f8:     	b.le	0x100ba6638 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x560>
100ba63fc:     	mov	w27, #0x1               ; =1
100ba6400:     	b	0x100ba663c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x564>
100ba6404:     	mov	w27, #0x1               ; =1
100ba6408:     	ldr	x8, [x0]
100ba640c:     	subs	x8, x8, #0x1
100ba6410:     	str	x8, [x0]
100ba6414:     	b.eq	0x100ba6650 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x578>
100ba6418:     	cmn	w27, #0x1
100ba641c:     	b.eq	0x100ba6664 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x58c>
100ba6420:     	cmp	w27, #0x0
100ba6424:     	csel	x2, x26, x23, eq
100ba6428:     	mov	x0, x22
100ba642c:     	mov	x1, x24
100ba6430:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba6434:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6438:     	add	x8, x8, #0x268
100ba643c:     	ldr	x24, [x8, #0x1d0]
100ba6440:     	ldr	x2, [x8]
100ba6444:     	mov	x0, x20
100ba6448:     	mov	x1, x19
100ba644c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba6450:     	cbz	x0, 0x100ba64c8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x3f0>
100ba6454:     	mov	x23, x0
100ba6458:     	mov	x0, x22
100ba645c:     	mov	x1, x24
100ba6460:     	mov	x2, x23
100ba6464:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba6468:     	ldr	x8, [x23]
100ba646c:     	subs	x8, x8, #0x1
100ba6470:     	str	x8, [x23]
100ba6474:     	b.ne	0x100ba6488 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x3b0>
100ba6478:     	ldr	x8, [x23, #0x8]
100ba647c:     	ldr	x8, [x8, #0x30]
100ba6480:     	mov	x0, x23
100ba6484:     	blr	x8
100ba6488:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba648c:     	ldr	x23, [x8, #0x440]
100ba6490:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba6494:     	ldr	x0, [x8, #0xc88]
100ba6498:     	ldr	x24, [x0, #0x20]
100ba649c:     	ldrb	w8, [x24, #0xa]
100ba64a0:     	cbz	w8, 0x100ba68b8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x7e0>
100ba64a4:     	ldr	w8, [x24, #0xc]
100ba64a8:     	cbz	w8, 0x100ba64e8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x410>
100ba64ac:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba64b0:     	ldr	w10, [x9, #0xdb8]
100ba64b4:     	cmp	w8, w10
100ba64b8:     	b.ne	0x100ba650c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x434>
100ba64bc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba64c0:     	ldr	x0, [x8, #0x208]
100ba64c4:     	b	0x100ba652c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x454>
100ba64c8:     	ldr	q0, [x20, #0x60]
100ba64cc:     	str	q0, [sp, #0x10]
100ba64d0:     	ldr	x8, [x20, #0x70]
100ba64d4:     	str	x8, [sp, #0x20]
100ba64d8:     	stp	xzr, xzr, [x20, #0x68]
100ba64dc:     	str	xzr, [x20, #0x60]
100ba64e0:     	mov	w23, #0x81              ; =129
100ba64e4:     	b	0x100ba6680 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x5a8>
100ba64e8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba64ec:     	ldr	w8, [x9, #0xda4]
100ba64f0:     	add	w10, w8, #0x1
100ba64f4:     	str	w10, [x9, #0xda4]
100ba64f8:     	str	w8, [x24, #0xc]
100ba64fc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba6500:     	ldr	w10, [x9, #0xdb8]
100ba6504:     	cmp	w8, w10
100ba6508:     	b.eq	0x100ba64bc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x3e4>
100ba650c:     	str	w8, [x9, #0xdb8]
100ba6510:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6514:     	add	x26, x26, #0x208
100ba6518:     	ldr	x1, [x26, #0x240]
100ba651c:     	ldr	x2, [x1, #0x18]
100ba6520:     	mov	x0, x24
100ba6524:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba6528:     	str	x0, [x26]
100ba652c:     	tbnz	x0, #0x3f, 0x100ba68f8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x820>
100ba6530:     	ldrb	w8, [x24, #0x9]
100ba6534:     	mov	w9, #0x1                ; =1
100ba6538:     	lsl	x8, x9, x8
100ba653c:     	add	x8, x24, x8
100ba6540:     	add	x26, x8, #0x20
100ba6544:     	add	x8, x26, x0, lsl #4
100ba6548:     	ldr	x1, [x8, #0x8]
100ba654c:     	cbz	x1, 0x100ba68cc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x7f4>
100ba6550:     	mov	w8, #0x82               ; =130
100ba6554:     	str	w8, [x21, #0x28]
100ba6558:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba655c:     	ldr	x2, [x8, #0x450]
100ba6560:     	mov	x0, x20
100ba6564:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba6568:     	cbz	x0, 0x100ba6618 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x540>
100ba656c:     	mov	x24, x0
100ba6570:     	mov	x0, x22
100ba6574:     	mov	x1, x23
100ba6578:     	mov	x2, x24
100ba657c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba6580:     	ldr	x8, [x24]
100ba6584:     	subs	x8, x8, #0x1
100ba6588:     	str	x8, [x24]
100ba658c:     	b.ne	0x100ba65a0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x4c8>
100ba6590:     	ldr	x8, [x24, #0x8]
100ba6594:     	ldr	x8, [x8, #0x30]
100ba6598:     	mov	x0, x24
100ba659c:     	blr	x8
100ba65a0:     	ldr	x8, [x20, #0x38]
100ba65a4:     	ldr	x9, [x8, #0x8]
100ba65a8:     	ldp	x20, x9, [x9, #0x28]
100ba65ac:     	str	x9, [x8, #0x8]
100ba65b0:     	mov	w8, #-0x1               ; =-1
100ba65b4:     	str	w8, [x20, #0x40]
100ba65b8:     	ldr	x0, [x20, #0x10]
100ba65bc:     	cbz	x0, 0x100ba65e0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x508>
100ba65c0:     	str	xzr, [x20, #0x10]
100ba65c4:     	ldr	x8, [x0]
100ba65c8:     	subs	x8, x8, #0x1
100ba65cc:     	str	x8, [x0]
100ba65d0:     	b.ne	0x100ba65e0 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x508>
100ba65d4:     	ldr	x8, [x0, #0x8]
100ba65d8:     	ldr	x8, [x8, #0x30]
100ba65dc:     	blr	x8
100ba65e0:     	ldr	x8, [x20]
100ba65e4:     	subs	x8, x8, #0x1
100ba65e8:     	str	x8, [x20]
100ba65ec:     	b.ne	0x100ba6600 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x528>
100ba65f0:     	ldr	x8, [x20, #0x8]
100ba65f4:     	ldr	x8, [x8, #0x30]
100ba65f8:     	mov	x0, x20
100ba65fc:     	blr	x8
100ba6600:     	str	xzr, [x20, #0x88]
100ba6604:     	ldr	x8, [x19]
100ba6608:     	subs	x8, x8, #0x1
100ba660c:     	str	x8, [x19]
100ba6610:     	b.ne	0x100ba6840 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x768>
100ba6614:     	b	0x100ba6830 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x758>
100ba6618:     	ldr	q0, [x20, #0x60]
100ba661c:     	str	q0, [sp, #0x10]
100ba6620:     	ldr	x8, [x20, #0x70]
100ba6624:     	str	x8, [sp, #0x20]
100ba6628:     	stp	xzr, xzr, [x20, #0x68]
100ba662c:     	str	xzr, [x20, #0x60]
100ba6630:     	mov	w23, #0x82              ; =130
100ba6634:     	b	0x100ba6680 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x5a8>
100ba6638:     	csetm	w27, ne
100ba663c:     	mov	x0, x28
100ba6640:     	ldr	x8, [x28]
100ba6644:     	subs	x8, x8, #0x1
100ba6648:     	str	x8, [x28]
100ba664c:     	b.ne	0x100ba6418 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x340>
100ba6650:     	ldr	x8, [x0, #0x8]
100ba6654:     	ldr	x8, [x8, #0x30]
100ba6658:     	blr	x8
100ba665c:     	cmn	w27, #0x1
100ba6660:     	b.ne	0x100ba6420 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x348>
100ba6664:     	ldr	q0, [x20, #0x60]
100ba6668:     	str	q0, [sp, #0x10]
100ba666c:     	ldr	x8, [x20, #0x70]
100ba6670:     	str	x8, [sp, #0x20]
100ba6674:     	stp	xzr, xzr, [x20, #0x68]
100ba6678:     	str	xzr, [x20, #0x60]
100ba667c:     	mov	w23, #0x80              ; =128
100ba6680:     	ldr	x8, [x22]
100ba6684:     	subs	x8, x8, #0x1
100ba6688:     	str	x8, [x22]
100ba668c:     	b.eq	0x100ba66cc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x5f4>
100ba6690:     	ldr	x22, [sp, #0x20]
100ba6694:     	cbz	x22, 0x100ba66e4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x60c>
100ba6698:     	ldr	x8, [x22, #0x18]
100ba669c:     	cmp	x8, x21
100ba66a0:     	b.eq	0x100ba6724 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x64c>
100ba66a4:     	mov	x0, x21
100ba66a8:     	mov	x1, x23
100ba66ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba66b0:     	str	x22, [x0, #0x10]
100ba66b4:     	ldr	x8, [x22]
100ba66b8:     	add	x8, x8, #0x1
100ba66bc:     	str	x8, [x22]
100ba66c0:     	ldr	x8, [sp, #0x20]
100ba66c4:     	cbnz	x8, 0x100ba66f8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x620>
100ba66c8:     	b	0x100ba6720 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x648>
100ba66cc:     	ldr	x8, [x22, #0x8]
100ba66d0:     	ldr	x8, [x8, #0x30]
100ba66d4:     	mov	x0, x22
100ba66d8:     	blr	x8
100ba66dc:     	ldr	x22, [sp, #0x20]
100ba66e0:     	cbnz	x22, 0x100ba6698 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x5c0>
100ba66e4:     	mov	x0, x21
100ba66e8:     	mov	x1, x23
100ba66ec:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba66f0:     	ldr	x8, [sp, #0x20]
100ba66f4:     	cbz	x8, 0x100ba6720 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x648>
100ba66f8:     	ldr	x9, [x8]
100ba66fc:     	subs	x9, x9, #0x1
100ba6700:     	str	x9, [x8]
100ba6704:     	b.ne	0x100ba6720 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x648>
100ba6708:     	ldr	x9, [x8, #0x8]
100ba670c:     	ldr	x9, [x9, #0x30]
100ba6710:     	mov	x22, x0
100ba6714:     	mov	x0, x8
100ba6718:     	blr	x9
100ba671c:     	mov	x0, x22
100ba6720:     	str	x0, [sp, #0x20]
100ba6724:     	str	x19, [sp]
100ba6728:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba672c:     	add	x1, x1, #0xb26
100ba6730:     	mov	x0, x21
100ba6734:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba6738:     	ldr	x0, [x25, #0x200]
100ba673c:     	cmp	x21, x0
100ba6740:     	b.ne	0x100ba6764 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x68c>
100ba6744:     	ldr	x8, [x0]
100ba6748:     	subs	x8, x8, #0x1
100ba674c:     	str	x8, [x0]
100ba6750:     	b.ne	0x100ba6760 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x688>
100ba6754:     	ldr	x8, [x0, #0x8]
100ba6758:     	ldr	x8, [x8, #0x30]
100ba675c:     	blr	x8
100ba6760:     	str	xzr, [x25, #0x200]
100ba6764:     	ldr	x8, [x20, #0x38]
100ba6768:     	ldr	x9, [x8, #0x8]
100ba676c:     	ldp	x21, x9, [x9, #0x28]
100ba6770:     	str	x9, [x8, #0x8]
100ba6774:     	mov	w8, #-0x1               ; =-1
100ba6778:     	str	w8, [x21, #0x40]
100ba677c:     	ldr	x0, [x21, #0x10]
100ba6780:     	cbz	x0, 0x100ba6798 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x6c0>
100ba6784:     	str	xzr, [x21, #0x10]
100ba6788:     	ldr	x8, [x0]
100ba678c:     	subs	x8, x8, #0x1
100ba6790:     	str	x8, [x0]
100ba6794:     	b.eq	0x100ba6864 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x78c>
100ba6798:     	ldr	x8, [x21]
100ba679c:     	subs	x8, x8, #0x1
100ba67a0:     	str	x8, [x21]
100ba67a4:     	b.eq	0x100ba6880 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x7a8>
100ba67a8:     	str	xzr, [x21, #0x88]
100ba67ac:     	ldr	x8, [x19]
100ba67b0:     	subs	x8, x8, #0x1
100ba67b4:     	str	x8, [x19]
100ba67b8:     	b.eq	0x100ba68a4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x7cc>
100ba67bc:     	ldr	x8, [sp, #0x20]
100ba67c0:     	ldp	x0, x21, [x20, #0x60]
100ba67c4:     	ldr	x19, [x20, #0x70]
100ba67c8:     	ldr	q0, [sp, #0x10]
100ba67cc:     	str	q0, [x20, #0x60]
100ba67d0:     	str	x8, [x20, #0x70]
100ba67d4:     	cbz	x0, 0x100ba67f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x71c>
100ba67d8:     	ldr	x8, [x0]
100ba67dc:     	subs	x8, x8, #0x1
100ba67e0:     	str	x8, [x0]
100ba67e4:     	b.ne	0x100ba67f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x71c>
100ba67e8:     	ldr	x8, [x0, #0x8]
100ba67ec:     	ldr	x8, [x8, #0x30]
100ba67f0:     	blr	x8
100ba67f4:     	cbz	x21, 0x100ba6818 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x740>
100ba67f8:     	ldr	x8, [x21]
100ba67fc:     	subs	x8, x8, #0x1
100ba6800:     	str	x8, [x21]
100ba6804:     	b.ne	0x100ba6818 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x740>
100ba6808:     	ldr	x8, [x21, #0x8]
100ba680c:     	ldr	x8, [x8, #0x30]
100ba6810:     	mov	x0, x21
100ba6814:     	blr	x8
100ba6818:     	mov	x22, #0x0               ; =0
100ba681c:     	cbz	x19, 0x100ba6840 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x768>
100ba6820:     	ldr	x8, [x19]
100ba6824:     	subs	x8, x8, #0x1
100ba6828:     	str	x8, [x19]
100ba682c:     	b.ne	0x100ba6840 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x768>
100ba6830:     	ldr	x8, [x19, #0x8]
100ba6834:     	ldr	x8, [x8, #0x30]
100ba6838:     	mov	x0, x19
100ba683c:     	blr	x8
100ba6840:     	mov	x0, x22
100ba6844:     	ldp	x29, x30, [sp, #0x80]
100ba6848:     	ldp	x20, x19, [sp, #0x70]
100ba684c:     	ldp	x22, x21, [sp, #0x60]
100ba6850:     	ldp	x24, x23, [sp, #0x50]
100ba6854:     	ldp	x26, x25, [sp, #0x40]
100ba6858:     	ldp	x28, x27, [sp, #0x30]
100ba685c:     	add	sp, sp, #0x90
100ba6860:     	ret
100ba6864:     	ldr	x8, [x0, #0x8]
100ba6868:     	ldr	x8, [x8, #0x30]
100ba686c:     	blr	x8
100ba6870:     	ldr	x8, [x21]
100ba6874:     	subs	x8, x8, #0x1
100ba6878:     	str	x8, [x21]
100ba687c:     	b.ne	0x100ba67a8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x6d0>
100ba6880:     	ldr	x8, [x21, #0x8]
100ba6884:     	ldr	x8, [x8, #0x30]
100ba6888:     	mov	x0, x21
100ba688c:     	blr	x8
100ba6890:     	str	xzr, [x21, #0x88]
100ba6894:     	ldr	x8, [x19]
100ba6898:     	subs	x8, x8, #0x1
100ba689c:     	str	x8, [x19]
100ba68a0:     	b.ne	0x100ba67bc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x6e4>
100ba68a4:     	ldr	x8, [x19, #0x8]
100ba68a8:     	ldr	x8, [x8, #0x30]
100ba68ac:     	mov	x0, x19
100ba68b0:     	blr	x8
100ba68b4:     	b	0x100ba67bc <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x6e4>
100ba68b8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba68bc:     	ldr	x1, [x8, #0x448]
100ba68c0:     	bl	0x100ba09fc <_GET_STRING_DICT_VALUE>
100ba68c4:     	mov	x1, x0
100ba68c8:     	b	0x100ba68f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x81c>
100ba68cc:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba68d0:     	add	x27, x27, #0x208
100ba68d4:     	ldr	x1, [x27, #0x240]
100ba68d8:     	ldr	x2, [x1, #0x18]
100ba68dc:     	mov	x0, x24
100ba68e0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba68e4:     	str	x0, [x27]
100ba68e8:     	tbnz	x0, #0x3f, 0x100ba68f8 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x820>
100ba68ec:     	add	x8, x26, x0, lsl #4
100ba68f0:     	ldr	x1, [x8, #0x8]
100ba68f4:     	cbnz	x1, 0x100ba6550 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x478>
100ba68f8:     	add	x1, sp, #0x10
100ba68fc:     	add	x2, sp, #0x28
100ba6900:     	mov	x0, x20
100ba6904:     	bl	0x1024b54f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1>
100ba6908:     	tbnz	w0, #0x0, 0x100ba6630 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x558>
100ba690c:     	ldr	x1, [sp, #0x28]
100ba6910:     	b	0x100ba6550 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload+0x478>

0000000100ba6914 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream>:
100ba6914:     	sub	sp, sp, #0xd0
100ba6918:     	stp	x28, x27, [sp, #0x70]
100ba691c:     	stp	x26, x25, [sp, #0x80]
100ba6920:     	stp	x24, x23, [sp, #0x90]
100ba6924:     	stp	x22, x21, [sp, #0xa0]
100ba6928:     	stp	x20, x19, [sp, #0xb0]
100ba692c:     	stp	x29, x30, [sp, #0xc0]
100ba6930:     	add	x29, sp, #0xc0
100ba6934:     	mov	x20, x0
100ba6938:     	ldp	x21, x19, [x2]
100ba693c:     	stp	xzr, xzr, [sp, #0x50]
100ba6940:     	str	xzr, [sp, #0x60]
100ba6944:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6948:     	ldr	x22, [x24, #0x210]
100ba694c:     	cbz	x22, 0x100ba698c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x78>
100ba6950:     	ldr	x8, [x22]
100ba6954:     	cmp	x8, #0x2
100ba6958:     	b.lt	0x100ba6968 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x54>
100ba695c:     	sub	x8, x8, #0x1
100ba6960:     	str	x8, [x22]
100ba6964:     	b	0x100ba698c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x78>
100ba6968:     	ldr	x9, [x22, #0x10]
100ba696c:     	cbz	x9, 0x100ba69b4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xa0>
100ba6970:     	subs	x8, x8, #0x1
100ba6974:     	str	x8, [x22]
100ba6978:     	b.ne	0x100ba698c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x78>
100ba697c:     	ldr	x8, [x22, #0x8]
100ba6980:     	ldr	x8, [x8, #0x30]
100ba6984:     	mov	x0, x22
100ba6988:     	blr	x8
100ba698c:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6990:     	add	x23, x23, #0x150
100ba6994:     	ldr	x1, [x23]
100ba6998:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba699c:     	ldr	x2, [x8, #0xc80]
100ba69a0:     	mov	x0, x20
100ba69a4:     	mov	w3, #0x10               ; =16
100ba69a8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba69ac:     	mov	x22, x0
100ba69b0:     	str	x0, [x23, #0xc0]
100ba69b4:     	ldr	x9, [x20, #0x38]
100ba69b8:     	add	x10, x22, #0x58
100ba69bc:     	ldr	x8, [x9, #0x8]
100ba69c0:     	str	x8, [x22, #0x88]
100ba69c4:     	str	x10, [x9, #0x8]
100ba69c8:     	cbz	x8, 0x100ba6a14 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x100>
100ba69cc:     	ldrb	w9, [x8, #0x45]
100ba69d0:     	cmp	w9, #0x1
100ba69d4:     	b.eq	0x100ba69f4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xe0>
100ba69d8:     	ldr	x9, [x8, #0x38]
100ba69dc:     	ldr	x10, [x8, #0x20]
100ba69e0:     	ldrsw	x11, [x10, #0xa8]
100ba69e4:     	add	x10, x10, x11, lsl #1
100ba69e8:     	add	x10, x10, #0xb8
100ba69ec:     	cmp	x9, x10
100ba69f0:     	b.lo	0x100ba6a14 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x100>
100ba69f4:     	ldr	x9, [x22, #0x80]
100ba69f8:     	cbz	x9, 0x100ba6a14 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x100>
100ba69fc:     	ldr	x8, [x8, #0x28]
100ba6a00:     	str	x8, [x9, #0x10]
100ba6a04:     	cbz	x8, 0x100ba6a14 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x100>
100ba6a08:     	ldr	x9, [x8]
100ba6a0c:     	add	x9, x9, #0x1
100ba6a10:     	str	x9, [x8]
100ba6a14:     	str	wzr, [x22, #0x40]
100ba6a18:     	ldr	x8, [x22]
100ba6a1c:     	add	x8, x8, #0x1
100ba6a20:     	str	x8, [x22]
100ba6a24:     	mov	w8, #0x86               ; =134
100ba6a28:     	str	w8, [x22, #0x28]
100ba6a2c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6a30:     	add	x8, x8, #0x458
100ba6a34:     	ldp	x2, x8, [x8]
100ba6a38:     	ldr	x3, [x8, #0x18]
100ba6a3c:     	mov	x0, x20
100ba6a40:     	mov	x1, x19
100ba6a44:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100ba6a48:     	cbz	x0, 0x100ba6b84 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x270>
100ba6a4c:     	ldr	x8, [x0]
100ba6a50:     	subs	x8, x8, #0x1
100ba6a54:     	str	x8, [x0]
100ba6a58:     	b.ne	0x100ba6a68 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x154>
100ba6a5c:     	ldr	x8, [x0, #0x8]
100ba6a60:     	ldr	x8, [x8, #0x30]
100ba6a64:     	blr	x8
100ba6a68:     	mov	w8, #0x87               ; =135
100ba6a6c:     	str	w8, [x22, #0x28]
100ba6a70:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6a74:     	add	x23, x23, #0x468
100ba6a78:     	ldp	x2, x8, [x23]
100ba6a7c:     	add	x3, x8, #0x18
100ba6a80:     	mov	x0, x20
100ba6a84:     	mov	x1, x19
100ba6a88:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba6a8c:     	cbz	x0, 0x100ba6e74 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x560>
100ba6a90:     	ldr	x8, [x0]
100ba6a94:     	subs	x8, x8, #0x1
100ba6a98:     	str	x8, [x0]
100ba6a9c:     	b.ne	0x100ba6aac <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x198>
100ba6aa0:     	ldr	x8, [x0, #0x8]
100ba6aa4:     	ldr	x8, [x8, #0x30]
100ba6aa8:     	blr	x8
100ba6aac:     	mov	w8, #0x88               ; =136
100ba6ab0:     	str	w8, [x22, #0x28]
100ba6ab4:     	ldr	x2, [x23]
100ba6ab8:     	ldr	x8, [x23, #0x10]
100ba6abc:     	add	x3, x8, #0x18
100ba6ac0:     	mov	x0, x20
100ba6ac4:     	mov	x1, x19
100ba6ac8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba6acc:     	cbz	x0, 0x100ba7098 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x784>
100ba6ad0:     	ldr	x8, [x0]
100ba6ad4:     	subs	x8, x8, #0x1
100ba6ad8:     	str	x8, [x0]
100ba6adc:     	b.ne	0x100ba6aec <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x1d8>
100ba6ae0:     	ldr	x8, [x0, #0x8]
100ba6ae4:     	ldr	x8, [x8, #0x30]
100ba6ae8:     	blr	x8
100ba6aec:     	mov	w8, #0x89               ; =137
100ba6af0:     	str	w8, [x22, #0x28]
100ba6af4:     	ldr	x2, [x23]
100ba6af8:     	ldr	x8, [x23, #0x18]
100ba6afc:     	add	x3, x8, #0x18
100ba6b00:     	mov	x0, x20
100ba6b04:     	mov	x1, x19
100ba6b08:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba6b0c:     	cbz	x0, 0x100ba70bc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x7a8>
100ba6b10:     	ldr	x8, [x0]
100ba6b14:     	subs	x8, x8, #0x1
100ba6b18:     	str	x8, [x0]
100ba6b1c:     	b.ne	0x100ba6b2c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x218>
100ba6b20:     	ldr	x8, [x0, #0x8]
100ba6b24:     	ldr	x8, [x8, #0x30]
100ba6b28:     	blr	x8
100ba6b2c:     	mov	w8, #0x8a               ; =138
100ba6b30:     	str	w8, [x22, #0x28]
100ba6b34:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6b38:     	ldr	x2, [x8, #0x488]
100ba6b3c:     	mov	x0, x20
100ba6b40:     	mov	x1, x19
100ba6b44:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba6b48:     	cbz	x0, 0x100ba70e0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x7cc>
100ba6b4c:     	ldr	x8, [x0]
100ba6b50:     	subs	x8, x8, #0x1
100ba6b54:     	str	x8, [x0]
100ba6b58:     	b.ne	0x100ba6b68 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x254>
100ba6b5c:     	ldr	x8, [x0, #0x8]
100ba6b60:     	ldr	x8, [x8, #0x30]
100ba6b64:     	blr	x8
100ba6b68:     	cbz	x19, 0x100ba7104 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x7f0>
100ba6b6c:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6b70:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6b74:     	add	x27, x27, #0x4a0
100ba6b78:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6b7c:     	add	x28, x28, #0x4c0
100ba6b80:     	b	0x100ba6bdc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x2c8>
100ba6b84:     	ldr	q0, [x20, #0x60]
100ba6b88:     	str	q0, [sp, #0x50]
100ba6b8c:     	ldr	x23, [x20, #0x70]
100ba6b90:     	str	x23, [sp, #0x60]
100ba6b94:     	stp	xzr, xzr, [x20, #0x68]
100ba6b98:     	str	xzr, [x20, #0x60]
100ba6b9c:     	mov	w1, #0x86               ; =134
100ba6ba0:     	cbz	x23, 0x100ba6e94 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x580>
100ba6ba4:     	ldr	x8, [x23, #0x18]
100ba6ba8:     	cmp	x8, x22
100ba6bac:     	b.eq	0x100ba6ed0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5bc>
100ba6bb0:     	mov	x0, x22
100ba6bb4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba6bb8:     	str	x23, [x0, #0x10]
100ba6bbc:     	ldr	x8, [x23]
100ba6bc0:     	add	x8, x8, #0x1
100ba6bc4:     	str	x8, [x23]
100ba6bc8:     	ldr	x8, [sp, #0x60]
100ba6bcc:     	cbnz	x8, 0x100ba6ea4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x590>
100ba6bd0:     	b	0x100ba6ecc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5b8>
100ba6bd4:     	ldr	x1, [x20, #0x90]
100ba6bd8:     	cbnz	x1, 0x100ba724c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x938>
100ba6bdc:     	ldr	x2, [x25, #0x498]
100ba6be0:     	mov	x0, x20
100ba6be4:     	mov	x1, x19
100ba6be8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba6bec:     	cbz	x0, 0x100ba71d0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8bc>
100ba6bf0:     	mov	x23, x0
100ba6bf4:     	mov	w8, #0x8d               ; =141
100ba6bf8:     	str	w8, [x22, #0x28]
100ba6bfc:     	ldp	x2, x8, [x27]
100ba6c00:     	ldr	x3, [x8, #0x18]
100ba6c04:     	mov	x0, x20
100ba6c08:     	mov	x1, x23
100ba6c0c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100ba6c10:     	ldr	x8, [x23]
100ba6c14:     	subs	x8, x8, #0x1
100ba6c18:     	str	x8, [x23]
100ba6c1c:     	b.ne	0x100ba6c38 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x324>
100ba6c20:     	ldr	x8, [x23, #0x8]
100ba6c24:     	ldr	x8, [x8, #0x30]
100ba6c28:     	mov	x26, x0
100ba6c2c:     	mov	x0, x23
100ba6c30:     	blr	x8
100ba6c34:     	mov	x0, x26
100ba6c38:     	cbz	x0, 0x100ba71d0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8bc>
100ba6c3c:     	ldr	x8, [x0]
100ba6c40:     	subs	x8, x8, #0x1
100ba6c44:     	str	x8, [x0]
100ba6c48:     	b.ne	0x100ba6c58 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x344>
100ba6c4c:     	ldr	x8, [x0, #0x8]
100ba6c50:     	ldr	x8, [x8, #0x30]
100ba6c54:     	blr	x8
100ba6c58:     	ldr	x2, [x25, #0x498]
100ba6c5c:     	mov	x0, x20
100ba6c60:     	mov	x1, x19
100ba6c64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba6c68:     	cbz	x0, 0x100ba71f0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8dc>
100ba6c6c:     	mov	x23, x0
100ba6c70:     	mov	w8, #0x8e               ; =142
100ba6c74:     	str	w8, [x22, #0x28]
100ba6c78:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6c7c:     	ldr	x2, [x8, #0x4b0]
100ba6c80:     	mov	x0, x20
100ba6c84:     	mov	x1, x23
100ba6c88:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba6c8c:     	ldr	x8, [x23]
100ba6c90:     	subs	x8, x8, #0x1
100ba6c94:     	str	x8, [x23]
100ba6c98:     	b.ne	0x100ba6cb4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x3a0>
100ba6c9c:     	ldr	x8, [x23, #0x8]
100ba6ca0:     	ldr	x8, [x8, #0x30]
100ba6ca4:     	mov	x26, x0
100ba6ca8:     	mov	x0, x23
100ba6cac:     	blr	x8
100ba6cb0:     	mov	x0, x26
100ba6cb4:     	cbz	x0, 0x100ba71f0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8dc>
100ba6cb8:     	ldr	x8, [x0]
100ba6cbc:     	subs	x8, x8, #0x1
100ba6cc0:     	str	x8, [x0]
100ba6cc4:     	b.ne	0x100ba6cd4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x3c0>
100ba6cc8:     	ldr	x8, [x0, #0x8]
100ba6ccc:     	ldr	x8, [x8, #0x30]
100ba6cd0:     	blr	x8
100ba6cd4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba6cd8:     	ldr	x0, [x8, #0xc88]
100ba6cdc:     	ldr	x23, [x0, #0x20]
100ba6ce0:     	ldrb	w8, [x23, #0xa]
100ba6ce4:     	cbz	w8, 0x100ba6e10 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4fc>
100ba6ce8:     	ldr	w8, [x23, #0xc]
100ba6cec:     	cbz	w8, 0x100ba6d0c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x3f8>
100ba6cf0:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
100ba6cf4:     	ldr	w9, [x10, #0xdbc]
100ba6cf8:     	cmp	w8, w9
100ba6cfc:     	b.ne	0x100ba6d30 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x41c>
100ba6d00:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6d04:     	ldr	x0, [x8, #0x218]
100ba6d08:     	b	0x100ba6d50 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x43c>
100ba6d0c:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
100ba6d10:     	ldr	w8, [x10, #0xda4]
100ba6d14:     	add	w9, w8, #0x1
100ba6d18:     	str	w9, [x10, #0xda4]
100ba6d1c:     	str	w8, [x23, #0xc]
100ba6d20:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
100ba6d24:     	ldr	w9, [x10, #0xdbc]
100ba6d28:     	cmp	w8, w9
100ba6d2c:     	b.eq	0x100ba6d00 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x3ec>
100ba6d30:     	str	w8, [x10, #0xdbc]
100ba6d34:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6d38:     	add	x26, x26, #0x218
100ba6d3c:     	ldr	x1, [x26, #0x2a0]
100ba6d40:     	ldr	x2, [x1, #0x18]
100ba6d44:     	mov	x0, x23
100ba6d48:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba6d4c:     	str	x0, [x26]
100ba6d50:     	tbnz	x0, #0x3f, 0x100ba6e58 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x544>
100ba6d54:     	ldrb	w8, [x23, #0x9]
100ba6d58:     	mov	w9, #0x1                ; =1
100ba6d5c:     	lsl	x8, x9, x8
100ba6d60:     	add	x8, x23, x8
100ba6d64:     	add	x26, x8, #0x20
100ba6d68:     	add	x8, x26, x0, lsl #4
100ba6d6c:     	ldr	x1, [x8, #0x8]
100ba6d70:     	cbz	x1, 0x100ba6e24 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x510>
100ba6d74:     	mov	w8, #0x8f               ; =143
100ba6d78:     	str	w8, [x22, #0x28]
100ba6d7c:     	ldp	x2, x8, [x28]
100ba6d80:     	ldr	x3, [x8, #0x18]
100ba6d84:     	mov	x0, x20
100ba6d88:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100ba6d8c:     	cbz	x0, 0x100ba7210 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8fc>
100ba6d90:     	ldr	x8, [x0]
100ba6d94:     	subs	x8, x8, #0x1
100ba6d98:     	str	x8, [x0]
100ba6d9c:     	b.eq	0x100ba6db8 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4a4>
100ba6da0:     	ldr	x23, [x20, #0x10]
100ba6da4:     	ldr	x8, [x23, #0x28]
100ba6da8:     	add	x8, x8, #0x160
100ba6dac:     	ldar	w8, [x8]
100ba6db0:     	cbnz	w8, 0x100ba6de4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4d0>
100ba6db4:     	b	0x100ba6dd8 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4c4>
100ba6db8:     	ldr	x8, [x0, #0x8]
100ba6dbc:     	ldr	x8, [x8, #0x30]
100ba6dc0:     	blr	x8
100ba6dc4:     	ldr	x23, [x20, #0x10]
100ba6dc8:     	ldr	x8, [x23, #0x28]
100ba6dcc:     	add	x8, x8, #0x160
100ba6dd0:     	ldar	w8, [x8]
100ba6dd4:     	cbnz	w8, 0x100ba6de4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4d0>
100ba6dd8:     	add	x8, x23, #0x78
100ba6ddc:     	ldar	w8, [x8]
100ba6de0:     	cbz	w8, 0x100ba6df4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4e0>
100ba6de4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100ba6de8:     	tbz	w0, #0x1f, 0x100ba6df4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x4e0>
100ba6dec:     	ldur	x8, [x20, #0x60]
100ba6df0:     	cbnz	x8, 0x100ba725c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x948>
100ba6df4:     	add	x8, x23, #0x68
100ba6df8:     	ldar	w8, [x8]
100ba6dfc:     	cbz	w8, 0x100ba6bd4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x2c0>
100ba6e00:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100ba6e04:     	mov	x0, x20
100ba6e08:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100ba6e0c:     	b	0x100ba6bd4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x2c0>
100ba6e10:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6e14:     	ldr	x1, [x8, #0x4b8]
100ba6e18:     	bl	0x100ba09fc <_GET_STRING_DICT_VALUE>
100ba6e1c:     	mov	x1, x0
100ba6e20:     	b	0x100ba6e54 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x540>
100ba6e24:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6e28:     	add	x8, x8, #0x218
100ba6e2c:     	ldr	x1, [x8, #0x2a0]
100ba6e30:     	ldr	x2, [x1, #0x18]
100ba6e34:     	mov	x0, x23
100ba6e38:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba6e3c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba6e40:     	add	x8, x8, #0x218
100ba6e44:     	str	x0, [x8]
100ba6e48:     	tbnz	x0, #0x3f, 0x100ba6e58 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x544>
100ba6e4c:     	add	x8, x26, x0, lsl #4
100ba6e50:     	ldr	x1, [x8, #0x8]
100ba6e54:     	cbnz	x1, 0x100ba6d74 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x460>
100ba6e58:     	add	x1, sp, #0x50
100ba6e5c:     	add	x2, sp, #0x30
100ba6e60:     	mov	x0, x20
100ba6e64:     	bl	0x1024b5588 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1>
100ba6e68:     	tbnz	w0, #0x0, 0x100ba7244 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x930>
100ba6e6c:     	ldr	x1, [sp, #0x30]
100ba6e70:     	b	0x100ba6d74 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x460>
100ba6e74:     	ldr	q0, [x20, #0x60]
100ba6e78:     	str	q0, [sp, #0x50]
100ba6e7c:     	ldr	x23, [x20, #0x70]
100ba6e80:     	str	x23, [sp, #0x60]
100ba6e84:     	stp	xzr, xzr, [x20, #0x68]
100ba6e88:     	str	xzr, [x20, #0x60]
100ba6e8c:     	mov	w1, #0x87               ; =135
100ba6e90:     	cbnz	x23, 0x100ba6ba4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x290>
100ba6e94:     	mov	x0, x22
100ba6e98:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba6e9c:     	ldr	x8, [sp, #0x60]
100ba6ea0:     	cbz	x8, 0x100ba6ecc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5b8>
100ba6ea4:     	ldr	x9, [x8]
100ba6ea8:     	subs	x9, x9, #0x1
100ba6eac:     	str	x9, [x8]
100ba6eb0:     	b.ne	0x100ba6ecc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5b8>
100ba6eb4:     	ldr	x9, [x8, #0x8]
100ba6eb8:     	ldr	x9, [x9, #0x30]
100ba6ebc:     	mov	x23, x0
100ba6ec0:     	mov	x0, x8
100ba6ec4:     	blr	x9
100ba6ec8:     	mov	x0, x23
100ba6ecc:     	str	x0, [sp, #0x60]
100ba6ed0:     	stp	x21, x19, [sp]
100ba6ed4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba6ed8:     	add	x1, x1, #0x9e6
100ba6edc:     	mov	x0, x22
100ba6ee0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba6ee4:     	ldr	x0, [x24, #0x210]
100ba6ee8:     	cmp	x22, x0
100ba6eec:     	b.ne	0x100ba6f10 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5fc>
100ba6ef0:     	ldr	x8, [x0]
100ba6ef4:     	subs	x8, x8, #0x1
100ba6ef8:     	str	x8, [x0]
100ba6efc:     	b.ne	0x100ba6f0c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x5f8>
100ba6f00:     	ldr	x8, [x0, #0x8]
100ba6f04:     	ldr	x8, [x8, #0x30]
100ba6f08:     	blr	x8
100ba6f0c:     	str	xzr, [x24, #0x210]
100ba6f10:     	ldr	x8, [x20, #0x38]
100ba6f14:     	ldr	x9, [x8, #0x8]
100ba6f18:     	ldp	x22, x9, [x9, #0x28]
100ba6f1c:     	str	x9, [x8, #0x8]
100ba6f20:     	mov	w8, #-0x1               ; =-1
100ba6f24:     	str	w8, [x22, #0x40]
100ba6f28:     	ldr	x0, [x22, #0x10]
100ba6f2c:     	cbz	x0, 0x100ba6f44 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x630>
100ba6f30:     	str	xzr, [x22, #0x10]
100ba6f34:     	ldr	x8, [x0]
100ba6f38:     	subs	x8, x8, #0x1
100ba6f3c:     	str	x8, [x0]
100ba6f40:     	b.eq	0x100ba7024 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x710>
100ba6f44:     	ldr	x8, [x22]
100ba6f48:     	subs	x8, x8, #0x1
100ba6f4c:     	str	x8, [x22]
100ba6f50:     	b.eq	0x100ba7040 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x72c>
100ba6f54:     	str	xzr, [x22, #0x88]
100ba6f58:     	ldr	x8, [x21]
100ba6f5c:     	subs	x8, x8, #0x1
100ba6f60:     	str	x8, [x21]
100ba6f64:     	b.eq	0x100ba7064 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x750>
100ba6f68:     	ldr	x8, [x19]
100ba6f6c:     	subs	x8, x8, #0x1
100ba6f70:     	str	x8, [x19]
100ba6f74:     	b.eq	0x100ba7084 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x770>
100ba6f78:     	ldr	x8, [sp, #0x60]
100ba6f7c:     	ldp	x0, x21, [x20, #0x60]
100ba6f80:     	ldr	x19, [x20, #0x70]
100ba6f84:     	ldr	q0, [sp, #0x50]
100ba6f88:     	str	q0, [x20, #0x60]
100ba6f8c:     	str	x8, [x20, #0x70]
100ba6f90:     	cbz	x0, 0x100ba6fb0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x69c>
100ba6f94:     	ldr	x8, [x0]
100ba6f98:     	subs	x8, x8, #0x1
100ba6f9c:     	str	x8, [x0]
100ba6fa0:     	b.ne	0x100ba6fb0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x69c>
100ba6fa4:     	ldr	x8, [x0, #0x8]
100ba6fa8:     	ldr	x8, [x8, #0x30]
100ba6fac:     	blr	x8
100ba6fb0:     	cbz	x21, 0x100ba6fd4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6c0>
100ba6fb4:     	ldr	x8, [x21]
100ba6fb8:     	subs	x8, x8, #0x1
100ba6fbc:     	str	x8, [x21]
100ba6fc0:     	b.ne	0x100ba6fd4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6c0>
100ba6fc4:     	ldr	x8, [x21, #0x8]
100ba6fc8:     	ldr	x8, [x8, #0x30]
100ba6fcc:     	mov	x0, x21
100ba6fd0:     	blr	x8
100ba6fd4:     	mov	x0, #0x0                ; =0
100ba6fd8:     	cbz	x19, 0x100ba7004 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6f0>
100ba6fdc:     	ldr	x8, [x19]
100ba6fe0:     	subs	x8, x8, #0x1
100ba6fe4:     	str	x8, [x19]
100ba6fe8:     	b.ne	0x100ba7004 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6f0>
100ba6fec:     	ldr	x8, [x19, #0x8]
100ba6ff0:     	ldr	x8, [x8, #0x30]
100ba6ff4:     	mov	x20, x0
100ba6ff8:     	mov	x0, x19
100ba6ffc:     	blr	x8
100ba7000:     	mov	x0, x20
100ba7004:     	ldp	x29, x30, [sp, #0xc0]
100ba7008:     	ldp	x20, x19, [sp, #0xb0]
100ba700c:     	ldp	x22, x21, [sp, #0xa0]
100ba7010:     	ldp	x24, x23, [sp, #0x90]
100ba7014:     	ldp	x26, x25, [sp, #0x80]
100ba7018:     	ldp	x28, x27, [sp, #0x70]
100ba701c:     	add	sp, sp, #0xd0
100ba7020:     	ret
100ba7024:     	ldr	x8, [x0, #0x8]
100ba7028:     	ldr	x8, [x8, #0x30]
100ba702c:     	blr	x8
100ba7030:     	ldr	x8, [x22]
100ba7034:     	subs	x8, x8, #0x1
100ba7038:     	str	x8, [x22]
100ba703c:     	b.ne	0x100ba6f54 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x640>
100ba7040:     	ldr	x8, [x22, #0x8]
100ba7044:     	ldr	x8, [x8, #0x30]
100ba7048:     	mov	x0, x22
100ba704c:     	blr	x8
100ba7050:     	str	xzr, [x22, #0x88]
100ba7054:     	ldr	x8, [x21]
100ba7058:     	subs	x8, x8, #0x1
100ba705c:     	str	x8, [x21]
100ba7060:     	b.ne	0x100ba6f68 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x654>
100ba7064:     	ldr	x8, [x21, #0x8]
100ba7068:     	ldr	x8, [x8, #0x30]
100ba706c:     	mov	x0, x21
100ba7070:     	blr	x8
100ba7074:     	ldr	x8, [x19]
100ba7078:     	subs	x8, x8, #0x1
100ba707c:     	str	x8, [x19]
100ba7080:     	b.ne	0x100ba6f78 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x664>
100ba7084:     	ldr	x8, [x19, #0x8]
100ba7088:     	ldr	x8, [x8, #0x30]
100ba708c:     	mov	x0, x19
100ba7090:     	blr	x8
100ba7094:     	b	0x100ba6f78 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x664>
100ba7098:     	ldr	q0, [x20, #0x60]
100ba709c:     	str	q0, [sp, #0x50]
100ba70a0:     	ldr	x23, [x20, #0x70]
100ba70a4:     	str	x23, [sp, #0x60]
100ba70a8:     	stp	xzr, xzr, [x20, #0x68]
100ba70ac:     	str	xzr, [x20, #0x60]
100ba70b0:     	mov	w1, #0x88               ; =136
100ba70b4:     	cbnz	x23, 0x100ba6ba4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x290>
100ba70b8:     	b	0x100ba6e94 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x580>
100ba70bc:     	ldr	q0, [x20, #0x60]
100ba70c0:     	str	q0, [sp, #0x50]
100ba70c4:     	ldr	x23, [x20, #0x70]
100ba70c8:     	str	x23, [sp, #0x60]
100ba70cc:     	stp	xzr, xzr, [x20, #0x68]
100ba70d0:     	str	xzr, [x20, #0x60]
100ba70d4:     	mov	w1, #0x89               ; =137
100ba70d8:     	cbnz	x23, 0x100ba6ba4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x290>
100ba70dc:     	b	0x100ba6e94 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x580>
100ba70e0:     	ldr	q0, [x20, #0x60]
100ba70e4:     	str	q0, [sp, #0x50]
100ba70e8:     	ldr	x23, [x20, #0x70]
100ba70ec:     	str	x23, [sp, #0x60]
100ba70f0:     	stp	xzr, xzr, [x20, #0x68]
100ba70f4:     	str	xzr, [x20, #0x60]
100ba70f8:     	mov	w1, #0x8a               ; =138
100ba70fc:     	cbnz	x23, 0x100ba6ba4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x290>
100ba7100:     	b	0x100ba6e94 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x580>
100ba7104:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7108:     	ldr	x2, [x8, #0x490]
100ba710c:     	add	x1, sp, #0x50
100ba7110:     	mov	x0, x20
100ba7114:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ba7118:     	ldr	x8, [sp, #0x50]
100ba711c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7120:     	ldr	x26, [x26, #0x388]
100ba7124:     	cmp	x8, x26
100ba7128:     	b.eq	0x100ba7148 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x834>
100ba712c:     	cbz	x8, 0x100ba7148 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x834>
100ba7130:     	add	x8, sp, #0x50
100ba7134:     	add	x1, sp, #0x50
100ba7138:     	orr	x2, x8, #0x8
100ba713c:     	add	x3, x8, #0x10
100ba7140:     	mov	x0, x20
100ba7144:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ba7148:     	ldr	x23, [sp, #0x58]
100ba714c:     	ldr	x25, [x20, #0x140]
100ba7150:     	mov	w1, #0x8d               ; =141
100ba7154:     	cmp	x25, x23
100ba7158:     	b.eq	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba715c:     	cbz	x25, 0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba7160:     	cmp	x25, x26
100ba7164:     	b.eq	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba7168:     	mov	x0, x25
100ba716c:     	mov	x8, x0
100ba7170:     	ldr	x0, [x0, #0x30]
100ba7174:     	cbz	x0, 0x100ba71a0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x88c>
100ba7178:     	cmp	x0, x23
100ba717c:     	b.ne	0x100ba716c <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x858>
100ba7180:     	str	xzr, [x8, #0x30]
100ba7184:     	ldr	x8, [x0]
100ba7188:     	subs	x8, x8, #0x1
100ba718c:     	str	x8, [x0]
100ba7190:     	b.ne	0x100ba71a0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x88c>
100ba7194:     	ldr	x8, [x0, #0x8]
100ba7198:     	ldr	x8, [x8, #0x30]
100ba719c:     	blr	x8
100ba71a0:     	ldr	x8, [x25]
100ba71a4:     	add	x8, x8, #0x1
100ba71a8:     	str	x8, [x25]
100ba71ac:     	ldr	x0, [x23, #0x30]
100ba71b0:     	str	x25, [x23, #0x30]
100ba71b4:     	cbz	x0, 0x100ba71c8 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x8b4>
100ba71b8:     	ldr	x8, [x0]
100ba71bc:     	subs	x8, x8, #0x1
100ba71c0:     	str	x8, [x0]
100ba71c4:     	b.eq	0x100ba7230 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x91c>
100ba71c8:     	mov	w1, #0x8d               ; =141
100ba71cc:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba71d0:     	ldr	q0, [x20, #0x60]
100ba71d4:     	str	q0, [sp, #0x50]
100ba71d8:     	ldr	x8, [x20, #0x70]
100ba71dc:     	str	x8, [sp, #0x60]
100ba71e0:     	stp	xzr, xzr, [x20, #0x68]
100ba71e4:     	stur	xzr, [x20, #0x60]
100ba71e8:     	mov	w1, #0x8d               ; =141
100ba71ec:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba71f0:     	ldr	q0, [x20, #0x60]
100ba71f4:     	str	q0, [sp, #0x50]
100ba71f8:     	ldr	x8, [x20, #0x70]
100ba71fc:     	str	x8, [sp, #0x60]
100ba7200:     	stp	xzr, xzr, [x20, #0x68]
100ba7204:     	stur	xzr, [x20, #0x60]
100ba7208:     	mov	w1, #0x8e               ; =142
100ba720c:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba7210:     	ldr	q0, [x20, #0x60]
100ba7214:     	str	q0, [sp, #0x50]
100ba7218:     	ldr	x8, [x20, #0x70]
100ba721c:     	str	x8, [sp, #0x60]
100ba7220:     	stp	xzr, xzr, [x20, #0x68]
100ba7224:     	stur	xzr, [x20, #0x60]
100ba7228:     	mov	w1, #0x8f               ; =143
100ba722c:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba7230:     	ldr	x8, [x0, #0x8]
100ba7234:     	ldr	x8, [x8, #0x30]
100ba7238:     	blr	x8
100ba723c:     	mov	w1, #0x8d               ; =141
100ba7240:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba7244:     	mov	w1, #0x8f               ; =143
100ba7248:     	b	0x100ba7274 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x960>
100ba724c:     	str	xzr, [x20, #0x90]
100ba7250:     	mov	x0, x20
100ba7254:     	bl	0x100ba76b4 <_SET_CURRENT_EXCEPTION_TYPE0>
100ba7258:     	ldr	x8, [x20, #0x60]
100ba725c:     	str	x8, [sp, #0x50]
100ba7260:     	ldur	q0, [x20, #0x68]
100ba7264:     	stur	q0, [sp, #0x58]
100ba7268:     	stp	xzr, xzr, [x20, #0x60]
100ba726c:     	stur	xzr, [x20, #0x70]
100ba7270:     	mov	w1, #0x8c               ; =140
100ba7274:     	ldr	q0, [sp, #0x50]
100ba7278:     	str	q0, [sp, #0x30]
100ba727c:     	ldr	x8, [sp, #0x60]
100ba7280:     	str	x8, [sp, #0x40]
100ba7284:     	stp	xzr, xzr, [sp, #0x58]
100ba7288:     	str	xzr, [sp, #0x50]
100ba728c:     	ldr	x23, [x20, #0x140]
100ba7290:     	cbz	x23, 0x100ba72a0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x98c>
100ba7294:     	ldr	x8, [x23]
100ba7298:     	add	x8, x8, #0x1
100ba729c:     	str	x8, [x23]
100ba72a0:     	ldr	x25, [sp, #0x40]
100ba72a4:     	mov	x0, x22
100ba72a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba72ac:     	cbz	x25, 0x100ba72c0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x9ac>
100ba72b0:     	str	x25, [x0, #0x10]
100ba72b4:     	ldr	x8, [x25]
100ba72b8:     	add	x8, x8, #0x1
100ba72bc:     	str	x8, [x25]
100ba72c0:     	ldr	x8, [sp, #0x40]
100ba72c4:     	cbz	x8, 0x100ba72f0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x9dc>
100ba72c8:     	ldr	x9, [x8]
100ba72cc:     	subs	x9, x9, #0x1
100ba72d0:     	str	x9, [x8]
100ba72d4:     	b.ne	0x100ba72f0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x9dc>
100ba72d8:     	ldr	x9, [x8, #0x8]
100ba72dc:     	ldr	x9, [x9, #0x30]
100ba72e0:     	mov	x25, x0
100ba72e4:     	mov	x0, x8
100ba72e8:     	blr	x9
100ba72ec:     	mov	x0, x25
100ba72f0:     	str	x0, [sp, #0x40]
100ba72f4:     	add	x1, sp, #0x30
100ba72f8:     	mov	x0, x20
100ba72fc:     	bl	0x100ba7440 <_PUBLISH_CURRENT_EXCEPTION>
100ba7300:     	ldr	x8, [x20, #0x140]
100ba7304:     	ldr	x1, [x8, #0x8]
100ba7308:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba730c:     	ldr	x8, [x8, #0xe0]
100ba7310:     	ldr	x2, [x8]
100ba7314:     	mov	x0, x20
100ba7318:     	bl	0x100ba7580 <_EXCEPTION_MATCH_BOOL>
100ba731c:     	cbz	w0, 0x100ba73a0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xa8c>
100ba7320:     	ldr	x0, [x20, #0x140]
100ba7324:     	str	x23, [x20, #0x140]
100ba7328:     	cbz	x0, 0x100ba7348 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xa34>
100ba732c:     	ldr	x8, [x0]
100ba7330:     	subs	x8, x8, #0x1
100ba7334:     	str	x8, [x0]
100ba7338:     	b.ne	0x100ba7348 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xa34>
100ba733c:     	ldr	x8, [x0, #0x8]
100ba7340:     	ldr	x8, [x8, #0x30]
100ba7344:     	blr	x8
100ba7348:     	ldr	x0, [x20, #0x38]
100ba734c:     	bl	0x100ba1114 <_popFrameStack>
100ba7350:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7354:     	ldr	x8, [x8, #0x3a0]
100ba7358:     	ldr	x9, [x8]
100ba735c:     	add	x9, x9, #0x1
100ba7360:     	str	x9, [x8]
100ba7364:     	ldr	x8, [x21]
100ba7368:     	subs	x8, x8, #0x1
100ba736c:     	str	x8, [x21]
100ba7370:     	b.ne	0x100ba7384 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xa70>
100ba7374:     	ldr	x8, [x21, #0x8]
100ba7378:     	ldr	x8, [x8, #0x30]
100ba737c:     	mov	x0, x21
100ba7380:     	blr	x8
100ba7384:     	ldr	x8, [x19]
100ba7388:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba738c:     	ldr	x0, [x0, #0x3a0]
100ba7390:     	subs	x8, x8, #0x1
100ba7394:     	str	x8, [x19]
100ba7398:     	b.ne	0x100ba7004 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6f0>
100ba739c:     	b	0x100ba6fec <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x6d8>
100ba73a0:     	add	x1, sp, #0x50
100ba73a4:     	mov	x0, x20
100ba73a8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100ba73ac:     	tbz	w0, #0x0, 0x100ba7430 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xb1c>
100ba73b0:     	mov	w1, #0x0                ; =0
100ba73b4:     	ldr	x8, [sp, #0x60]
100ba73b8:     	cbz	x8, 0x100ba73d0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xabc>
100ba73bc:     	ldr	x9, [x8, #0x18]
100ba73c0:     	cmp	x9, x22
100ba73c4:     	b.ne	0x100ba73d0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xabc>
100ba73c8:     	ldr	w8, [x8, #0x24]
100ba73cc:     	str	w8, [x22, #0x28]
100ba73d0:     	ldr	q0, [sp, #0x50]
100ba73d4:     	str	q0, [sp, #0x10]
100ba73d8:     	ldr	x8, [sp, #0x60]
100ba73dc:     	str	x8, [sp, #0x20]
100ba73e0:     	stp	xzr, xzr, [sp, #0x58]
100ba73e4:     	str	xzr, [sp, #0x50]
100ba73e8:     	ldr	x0, [x20, #0x140]
100ba73ec:     	str	x23, [x20, #0x140]
100ba73f0:     	cbz	x0, 0x100ba7418 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xb04>
100ba73f4:     	ldr	x8, [x0]
100ba73f8:     	subs	x8, x8, #0x1
100ba73fc:     	str	x8, [x0]
100ba7400:     	b.ne	0x100ba7418 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xb04>
100ba7404:     	ldr	x8, [x0, #0x8]
100ba7408:     	ldr	x8, [x8, #0x30]
100ba740c:     	mov	x23, x1
100ba7410:     	blr	x8
100ba7414:     	mov	x1, x23
100ba7418:     	ldr	q0, [sp, #0x10]
100ba741c:     	str	q0, [sp, #0x50]
100ba7420:     	ldr	x23, [sp, #0x20]
100ba7424:     	str	x23, [sp, #0x60]
100ba7428:     	cbnz	x23, 0x100ba6ba4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x290>
100ba742c:     	b	0x100ba6e94 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0x580>
100ba7430:     	mov	w1, #0x8b               ; =139
100ba7434:     	ldr	x8, [sp, #0x60]
100ba7438:     	cbnz	x8, 0x100ba73bc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xaa8>
100ba743c:     	b	0x100ba73d0 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream+0xabc>

0000000100ba7764 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check>:
100ba7764:     	sub	sp, sp, #0xc0
100ba7768:     	stp	x28, x27, [sp, #0x60]
100ba776c:     	stp	x26, x25, [sp, #0x70]
100ba7770:     	stp	x24, x23, [sp, #0x80]
100ba7774:     	stp	x22, x21, [sp, #0x90]
100ba7778:     	stp	x20, x19, [sp, #0xa0]
100ba777c:     	stp	x29, x30, [sp, #0xb0]
100ba7780:     	add	x29, sp, #0xb0
100ba7784:     	mov	x21, x0
100ba7788:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba778c:     	ldr	x8, [x8, #0x10]
100ba7790:     	ldr	x8, [x8]
100ba7794:     	str	x8, [sp, #0x58]
100ba7798:     	ldp	x20, x19, [x2]
100ba779c:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba77a0:     	ldr	x23, [x28, #0x220]
100ba77a4:     	cbz	x23, 0x100ba77e4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x80>
100ba77a8:     	ldr	x8, [x23]
100ba77ac:     	cmp	x8, #0x2
100ba77b0:     	b.lt	0x100ba77c0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x5c>
100ba77b4:     	sub	x8, x8, #0x1
100ba77b8:     	str	x8, [x23]
100ba77bc:     	b	0x100ba77e4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x80>
100ba77c0:     	ldr	x9, [x23, #0x10]
100ba77c4:     	cbz	x9, 0x100ba780c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xa8>
100ba77c8:     	subs	x8, x8, #0x1
100ba77cc:     	str	x8, [x23]
100ba77d0:     	b.ne	0x100ba77e4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x80>
100ba77d4:     	ldr	x8, [x23, #0x8]
100ba77d8:     	ldr	x8, [x8, #0x30]
100ba77dc:     	mov	x0, x23
100ba77e0:     	blr	x8
100ba77e4:     	adrp	x22, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba77e8:     	add	x22, x22, #0x160
100ba77ec:     	ldr	x1, [x22]
100ba77f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba77f4:     	ldr	x2, [x8, #0xc80]
100ba77f8:     	mov	x0, x21
100ba77fc:     	mov	w3, #0x20               ; =32
100ba7800:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba7804:     	mov	x23, x0
100ba7808:     	str	x0, [x22, #0xc0]
100ba780c:     	ldr	x9, [x21, #0x38]
100ba7810:     	add	x10, x23, #0x58
100ba7814:     	ldr	x8, [x9, #0x8]
100ba7818:     	str	x8, [x23, #0x88]
100ba781c:     	str	x10, [x9, #0x8]
100ba7820:     	cbz	x8, 0x100ba786c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x108>
100ba7824:     	ldrb	w9, [x8, #0x45]
100ba7828:     	cmp	w9, #0x1
100ba782c:     	b.eq	0x100ba784c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xe8>
100ba7830:     	ldr	x9, [x8, #0x38]
100ba7834:     	ldr	x10, [x8, #0x20]
100ba7838:     	ldrsw	x11, [x10, #0xa8]
100ba783c:     	add	x10, x10, x11, lsl #1
100ba7840:     	add	x10, x10, #0xb8
100ba7844:     	cmp	x9, x10
100ba7848:     	b.lo	0x100ba786c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x108>
100ba784c:     	ldr	x9, [x23, #0x80]
100ba7850:     	cbz	x9, 0x100ba786c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x108>
100ba7854:     	ldr	x8, [x8, #0x28]
100ba7858:     	str	x8, [x9, #0x10]
100ba785c:     	cbz	x8, 0x100ba786c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x108>
100ba7860:     	ldr	x9, [x8]
100ba7864:     	add	x9, x9, #0x1
100ba7868:     	str	x9, [x8]
100ba786c:     	str	wzr, [x23, #0x40]
100ba7870:     	ldr	x8, [x23]
100ba7874:     	add	x8, x8, #0x1
100ba7878:     	str	x8, [x23]
100ba787c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7880:     	ldr	x2, [x8, #0x4d0]
100ba7884:     	mov	x0, x21
100ba7888:     	mov	x1, x20
100ba788c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba7890:     	mov	x24, x0
100ba7894:     	cbz	x0, 0x100ba7ab0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x34c>
100ba7898:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ba789c:     	add	x8, x8, #0xf78
100ba78a0:     	ldr	x2, [x8, #0x1d0]
100ba78a4:     	mov	x0, x21
100ba78a8:     	mov	x1, x19
100ba78ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba78b0:     	cbz	x0, 0x100ba7ab8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x354>
100ba78b4:     	mov	x25, x0
100ba78b8:     	mov	w8, #0x95               ; =149
100ba78bc:     	str	w8, [x23, #0x28]
100ba78c0:     	str	x0, [sp, #0x48]
100ba78c4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba78c8:     	add	x8, x8, #0x4d8
100ba78cc:     	ldp	x9, x4, [x8]
100ba78d0:     	add	x2, sp, #0x48
100ba78d4:     	add	x3, x9, #0x18
100ba78d8:     	mov	x0, x21
100ba78dc:     	mov	x1, x24
100ba78e0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100ba78e4:     	mov	x22, x0
100ba78e8:     	ldr	x8, [x24]
100ba78ec:     	subs	x8, x8, #0x1
100ba78f0:     	str	x8, [x24]
100ba78f4:     	b.eq	0x100ba7afc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x398>
100ba78f8:     	ldr	x8, [x25]
100ba78fc:     	subs	x8, x8, #0x1
100ba7900:     	str	x8, [x25]
100ba7904:     	b.eq	0x100ba7b1c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x3b8>
100ba7908:     	cbz	x22, 0x100ba7b30 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x3cc>
100ba790c:     	mov	w8, #0x96               ; =150
100ba7910:     	str	w8, [x23, #0x28]
100ba7914:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7918:     	ldr	x2, [x8, #0x338]
100ba791c:     	mov	x0, x21
100ba7920:     	mov	x1, x20
100ba7924:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba7928:     	mov	x24, x0
100ba792c:     	cbz	x0, 0x100ba7ba4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x440>
100ba7930:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7934:     	ldr	x2, [x8, #0x4e8]
100ba7938:     	mov	x0, x21
100ba793c:     	mov	x1, x24
100ba7940:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba7944:     	mov	x26, x0
100ba7948:     	ldr	x8, [x24]
100ba794c:     	subs	x8, x8, #0x1
100ba7950:     	str	x8, [x24]
100ba7954:     	b.eq	0x100ba7b8c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x428>
100ba7958:     	cbz	x26, 0x100ba7ba0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x43c>
100ba795c:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7960:     	ldr	x2, [x27, #0x4f0]
100ba7964:     	mov	x0, x21
100ba7968:     	mov	x1, x20
100ba796c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba7970:     	cbz	x0, 0x100ba7b4c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x3e8>
100ba7974:     	mov	x24, x0
100ba7978:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba797c:     	add	x25, x25, #0x3d0
100ba7980:     	ldr	x8, [x25, #0x128]
100ba7984:     	mov	w9, #0x97               ; =151
100ba7988:     	str	w9, [x23, #0x28]
100ba798c:     	stp	x22, x8, [sp, #0x48]
100ba7990:     	ldr	x8, [x25]
100ba7994:     	ldr	x4, [x25, #0x130]
100ba7998:     	add	x2, sp, #0x48
100ba799c:     	add	x3, x8, #0x18
100ba79a0:     	mov	x0, x21
100ba79a4:     	mov	x1, x24
100ba79a8:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100ba79ac:     	ldr	x8, [x24]
100ba79b0:     	subs	x8, x8, #0x1
100ba79b4:     	str	x8, [x24]
100ba79b8:     	b.ne	0x100ba79d8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x274>
100ba79bc:     	ldr	x8, [x24, #0x8]
100ba79c0:     	ldr	x8, [x8, #0x30]
100ba79c4:     	mov	x28, x0
100ba79c8:     	mov	x0, x24
100ba79cc:     	blr	x8
100ba79d0:     	mov	x0, x28
100ba79d4:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba79d8:     	cbz	x0, 0x100ba7b4c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x3e8>
100ba79dc:     	str	x0, [sp, #0x28]
100ba79e0:     	ldr	x2, [x27, #0x4f0]
100ba79e4:     	mov	x0, x21
100ba79e8:     	mov	x1, x20
100ba79ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba79f0:     	cbz	x0, 0x100ba7e4c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x6e8>
100ba79f4:     	mov	x24, x0
100ba79f8:     	ldr	x8, [x25, #0x138]
100ba79fc:     	mov	w9, #0x98               ; =152
100ba7a00:     	str	w9, [x23, #0x28]
100ba7a04:     	stp	x22, x8, [sp, #0x48]
100ba7a08:     	ldr	x8, [x25]
100ba7a0c:     	ldr	x4, [x25, #0x130]
100ba7a10:     	add	x2, sp, #0x48
100ba7a14:     	add	x3, x8, #0x18
100ba7a18:     	mov	x0, x21
100ba7a1c:     	mov	x1, x24
100ba7a20:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100ba7a24:     	mov	x25, x0
100ba7a28:     	ldr	x8, [x24]
100ba7a2c:     	subs	x8, x8, #0x1
100ba7a30:     	str	x8, [x24]
100ba7a34:     	b.ne	0x100ba7a48 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x2e4>
100ba7a38:     	ldr	x8, [x24, #0x8]
100ba7a3c:     	ldr	x8, [x8, #0x30]
100ba7a40:     	mov	x0, x24
100ba7a44:     	blr	x8
100ba7a48:     	cbz	x25, 0x100ba7e74 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x710>
100ba7a4c:     	mov	w8, #0x96               ; =150
100ba7a50:     	str	w8, [x23, #0x28]
100ba7a54:     	ldr	x27, [sp, #0x28]
100ba7a58:     	stp	x27, x25, [sp, #0x48]
100ba7a5c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7a60:     	ldr	x3, [x8, #0x510]
100ba7a64:     	add	x2, sp, #0x48
100ba7a68:     	mov	x0, x21
100ba7a6c:     	mov	x1, x26
100ba7a70:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100ba7a74:     	mov	x24, x0
100ba7a78:     	ldr	x8, [x26]
100ba7a7c:     	subs	x8, x8, #0x1
100ba7a80:     	str	x8, [x26]
100ba7a84:     	b.eq	0x100ba7ed8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x774>
100ba7a88:     	ldr	x8, [x27]
100ba7a8c:     	subs	x8, x8, #0x1
100ba7a90:     	str	x8, [x27]
100ba7a94:     	b.eq	0x100ba7ef8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x794>
100ba7a98:     	ldr	x8, [x25]
100ba7a9c:     	subs	x8, x8, #0x1
100ba7aa0:     	str	x8, [x25]
100ba7aa4:     	b.eq	0x100ba7f18 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x7b4>
100ba7aa8:     	cbnz	x24, 0x100ba7f2c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x7c8>
100ba7aac:     	b	0x100ba7ba4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x440>
100ba7ab0:     	mov	x22, #0x0               ; =0
100ba7ab4:     	b	0x100ba7b34 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x3d0>
100ba7ab8:     	ldr	q0, [x21, #0x60]
100ba7abc:     	str	q0, [sp, #0x30]
100ba7ac0:     	ldr	x25, [x21, #0x70]
100ba7ac4:     	stp	xzr, xzr, [x21, #0x68]
100ba7ac8:     	str	xzr, [x21, #0x60]
100ba7acc:     	ldr	x8, [x24]
100ba7ad0:     	subs	x8, x8, #0x1
100ba7ad4:     	str	x8, [x24]
100ba7ad8:     	b.ne	0x100ba7aec <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x388>
100ba7adc:     	ldr	x8, [x24, #0x8]
100ba7ae0:     	ldr	x8, [x8, #0x30]
100ba7ae4:     	mov	x0, x24
100ba7ae8:     	blr	x8
100ba7aec:     	mov	x22, #0x0               ; =0
100ba7af0:     	mov	x24, #0x0               ; =0
100ba7af4:     	mov	w1, #0x95               ; =149
100ba7af8:     	b	0x100ba7bbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x458>
100ba7afc:     	ldr	x8, [x24, #0x8]
100ba7b00:     	ldr	x8, [x8, #0x30]
100ba7b04:     	mov	x0, x24
100ba7b08:     	blr	x8
100ba7b0c:     	ldr	x8, [x25]
100ba7b10:     	subs	x8, x8, #0x1
100ba7b14:     	str	x8, [x25]
100ba7b18:     	b.ne	0x100ba7908 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x1a4>
100ba7b1c:     	ldr	x8, [x25, #0x8]
100ba7b20:     	ldr	x8, [x8, #0x30]
100ba7b24:     	mov	x0, x25
100ba7b28:     	blr	x8
100ba7b2c:     	cbnz	x22, 0x100ba790c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x1a8>
100ba7b30:     	mov	x24, #0x0               ; =0
100ba7b34:     	ldr	q0, [x21, #0x60]
100ba7b38:     	str	q0, [sp, #0x30]
100ba7b3c:     	ldr	x25, [x21, #0x70]
100ba7b40:     	str	xzr, [x21, #0x70]
100ba7b44:     	mov	w1, #0x95               ; =149
100ba7b48:     	b	0x100ba7bb8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x454>
100ba7b4c:     	ldr	q0, [x21, #0x60]
100ba7b50:     	str	q0, [sp, #0x30]
100ba7b54:     	ldr	x25, [x21, #0x70]
100ba7b58:     	stp	xzr, xzr, [x21, #0x68]
100ba7b5c:     	str	xzr, [x21, #0x60]
100ba7b60:     	ldr	x8, [x26]
100ba7b64:     	subs	x8, x8, #0x1
100ba7b68:     	str	x8, [x26]
100ba7b6c:     	b.ne	0x100ba7b80 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x41c>
100ba7b70:     	ldr	x8, [x26, #0x8]
100ba7b74:     	ldr	x8, [x8, #0x30]
100ba7b78:     	mov	x0, x26
100ba7b7c:     	blr	x8
100ba7b80:     	mov	x24, #0x0               ; =0
100ba7b84:     	mov	w1, #0x97               ; =151
100ba7b88:     	b	0x100ba7bbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x458>
100ba7b8c:     	ldr	x8, [x24, #0x8]
100ba7b90:     	ldr	x8, [x8, #0x30]
100ba7b94:     	mov	x0, x24
100ba7b98:     	blr	x8
100ba7b9c:     	cbnz	x26, 0x100ba795c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x1f8>
100ba7ba0:     	mov	x24, #0x0               ; =0
100ba7ba4:     	ldr	q0, [x21, #0x60]
100ba7ba8:     	str	q0, [sp, #0x30]
100ba7bac:     	ldr	x25, [x21, #0x70]
100ba7bb0:     	str	xzr, [x21, #0x70]
100ba7bb4:     	mov	w1, #0x96               ; =150
100ba7bb8:     	stp	xzr, xzr, [x21, #0x60]
100ba7bbc:     	cbz	x25, 0x100ba7bf8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x494>
100ba7bc0:     	ldr	x8, [x25, #0x18]
100ba7bc4:     	cmp	x8, x23
100ba7bc8:     	b.eq	0x100ba7c08 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4a4>
100ba7bcc:     	mov	x0, x23
100ba7bd0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba7bd4:     	mov	x26, x0
100ba7bd8:     	str	x25, [x0, #0x10]
100ba7bdc:     	ldr	x8, [x25]
100ba7be0:     	cbnz	x8, 0x100ba7c0c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4a8>
100ba7be4:     	ldr	x8, [x25, #0x8]
100ba7be8:     	ldr	x8, [x8, #0x30]
100ba7bec:     	mov	x0, x25
100ba7bf0:     	blr	x8
100ba7bf4:     	b	0x100ba7c0c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4a8>
100ba7bf8:     	mov	x0, x23
100ba7bfc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba7c00:     	mov	x26, x0
100ba7c04:     	b	0x100ba7c0c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4a8>
100ba7c08:     	mov	x26, x25
100ba7c0c:     	stp	x22, x24, [sp, #0x10]
100ba7c10:     	stp	x20, x19, [sp]
100ba7c14:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba7c18:     	add	x1, x1, #0xc2b
100ba7c1c:     	mov	x0, x23
100ba7c20:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba7c24:     	ldr	x0, [x28, #0x220]
100ba7c28:     	cmp	x23, x0
100ba7c2c:     	b.ne	0x100ba7c50 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4ec>
100ba7c30:     	ldr	x8, [x0]
100ba7c34:     	subs	x8, x8, #0x1
100ba7c38:     	str	x8, [x0]
100ba7c3c:     	b.ne	0x100ba7c4c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x4e8>
100ba7c40:     	ldr	x8, [x0, #0x8]
100ba7c44:     	ldr	x8, [x8, #0x30]
100ba7c48:     	blr	x8
100ba7c4c:     	str	xzr, [x28, #0x220]
100ba7c50:     	ldr	x8, [x21, #0x38]
100ba7c54:     	ldr	x9, [x8, #0x8]
100ba7c58:     	ldp	x23, x9, [x9, #0x28]
100ba7c5c:     	str	x9, [x8, #0x8]
100ba7c60:     	mov	w8, #-0x1               ; =-1
100ba7c64:     	str	w8, [x23, #0x40]
100ba7c68:     	ldr	x0, [x23, #0x10]
100ba7c6c:     	cbz	x0, 0x100ba7c84 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x520>
100ba7c70:     	str	xzr, [x23, #0x10]
100ba7c74:     	ldr	x8, [x0]
100ba7c78:     	subs	x8, x8, #0x1
100ba7c7c:     	str	x8, [x0]
100ba7c80:     	b.eq	0x100ba7d1c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x5b8>
100ba7c84:     	ldr	x8, [x23]
100ba7c88:     	subs	x8, x8, #0x1
100ba7c8c:     	str	x8, [x23]
100ba7c90:     	b.ne	0x100ba7ca4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x540>
100ba7c94:     	ldr	x8, [x23, #0x8]
100ba7c98:     	ldr	x8, [x8, #0x30]
100ba7c9c:     	mov	x0, x23
100ba7ca0:     	blr	x8
100ba7ca4:     	str	xzr, [x23, #0x88]
100ba7ca8:     	cbz	x22, 0x100ba7ccc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x568>
100ba7cac:     	ldr	x8, [x22]
100ba7cb0:     	subs	x8, x8, #0x1
100ba7cb4:     	str	x8, [x22]
100ba7cb8:     	b.ne	0x100ba7ccc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x568>
100ba7cbc:     	ldr	x8, [x22, #0x8]
100ba7cc0:     	ldr	x8, [x8, #0x30]
100ba7cc4:     	mov	x0, x22
100ba7cc8:     	blr	x8
100ba7ccc:     	cbz	x24, 0x100ba7ce0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x57c>
100ba7cd0:     	ldr	x8, [x24]
100ba7cd4:     	subs	x8, x8, #0x1
100ba7cd8:     	str	x8, [x24]
100ba7cdc:     	b.eq	0x100ba7d3c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x5d8>
100ba7ce0:     	ldr	x8, [x20]
100ba7ce4:     	subs	x8, x8, #0x1
100ba7ce8:     	str	x8, [x20]
100ba7cec:     	b.eq	0x100ba7d5c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x5f8>
100ba7cf0:     	ldr	x8, [x19]
100ba7cf4:     	subs	x8, x8, #0x1
100ba7cf8:     	str	x8, [x19]
100ba7cfc:     	b.eq	0x100ba7d7c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x618>
100ba7d00:     	ldp	x0, x20, [x21, #0x60]
100ba7d04:     	ldr	x19, [x21, #0x70]
100ba7d08:     	ldr	q0, [sp, #0x30]
100ba7d0c:     	str	q0, [x21, #0x60]
100ba7d10:     	str	x26, [x21, #0x70]
100ba7d14:     	cbnz	x0, 0x100ba7da4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x640>
100ba7d18:     	b	0x100ba7dc0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x65c>
100ba7d1c:     	ldr	x8, [x0, #0x8]
100ba7d20:     	ldr	x8, [x8, #0x30]
100ba7d24:     	blr	x8
100ba7d28:     	ldr	x8, [x23]
100ba7d2c:     	subs	x8, x8, #0x1
100ba7d30:     	str	x8, [x23]
100ba7d34:     	b.ne	0x100ba7ca4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x540>
100ba7d38:     	b	0x100ba7c94 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x530>
100ba7d3c:     	ldr	x8, [x24, #0x8]
100ba7d40:     	ldr	x8, [x8, #0x30]
100ba7d44:     	mov	x0, x24
100ba7d48:     	blr	x8
100ba7d4c:     	ldr	x8, [x20]
100ba7d50:     	subs	x8, x8, #0x1
100ba7d54:     	str	x8, [x20]
100ba7d58:     	b.ne	0x100ba7cf0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x58c>
100ba7d5c:     	ldr	x8, [x20, #0x8]
100ba7d60:     	ldr	x8, [x8, #0x30]
100ba7d64:     	mov	x0, x20
100ba7d68:     	blr	x8
100ba7d6c:     	ldr	x8, [x19]
100ba7d70:     	subs	x8, x8, #0x1
100ba7d74:     	str	x8, [x19]
100ba7d78:     	b.ne	0x100ba7d00 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x59c>
100ba7d7c:     	ldr	x8, [x19, #0x8]
100ba7d80:     	ldr	x8, [x8, #0x30]
100ba7d84:     	mov	x0, x19
100ba7d88:     	blr	x8
100ba7d8c:     	ldp	x0, x20, [x21, #0x60]
100ba7d90:     	ldr	x19, [x21, #0x70]
100ba7d94:     	ldr	q0, [sp, #0x30]
100ba7d98:     	str	q0, [x21, #0x60]
100ba7d9c:     	str	x26, [x21, #0x70]
100ba7da0:     	cbz	x0, 0x100ba7dc0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x65c>
100ba7da4:     	ldr	x8, [x0]
100ba7da8:     	subs	x8, x8, #0x1
100ba7dac:     	str	x8, [x0]
100ba7db0:     	b.ne	0x100ba7dc0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x65c>
100ba7db4:     	ldr	x8, [x0, #0x8]
100ba7db8:     	ldr	x8, [x8, #0x30]
100ba7dbc:     	blr	x8
100ba7dc0:     	cbz	x20, 0x100ba7de4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x680>
100ba7dc4:     	ldr	x8, [x20]
100ba7dc8:     	subs	x8, x8, #0x1
100ba7dcc:     	str	x8, [x20]
100ba7dd0:     	b.ne	0x100ba7de4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x680>
100ba7dd4:     	ldr	x8, [x20, #0x8]
100ba7dd8:     	ldr	x8, [x8, #0x30]
100ba7ddc:     	mov	x0, x20
100ba7de0:     	blr	x8
100ba7de4:     	mov	x0, #0x0                ; =0
100ba7de8:     	cbz	x19, 0x100ba7e14 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x6b0>
100ba7dec:     	ldr	x8, [x19]
100ba7df0:     	subs	x8, x8, #0x1
100ba7df4:     	str	x8, [x19]
100ba7df8:     	b.ne	0x100ba7e14 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x6b0>
100ba7dfc:     	ldr	x8, [x19, #0x8]
100ba7e00:     	ldr	x8, [x8, #0x30]
100ba7e04:     	mov	x20, x0
100ba7e08:     	mov	x0, x19
100ba7e0c:     	blr	x8
100ba7e10:     	mov	x0, x20
100ba7e14:     	ldr	x8, [sp, #0x58]
100ba7e18:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7e1c:     	ldr	x9, [x9, #0x10]
100ba7e20:     	ldr	x9, [x9]
100ba7e24:     	cmp	x9, x8
100ba7e28:     	b.ne	0x100ba82f4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb90>
100ba7e2c:     	ldp	x29, x30, [sp, #0xb0]
100ba7e30:     	ldp	x20, x19, [sp, #0xa0]
100ba7e34:     	ldp	x22, x21, [sp, #0x90]
100ba7e38:     	ldp	x24, x23, [sp, #0x80]
100ba7e3c:     	ldp	x26, x25, [sp, #0x70]
100ba7e40:     	ldp	x28, x27, [sp, #0x60]
100ba7e44:     	add	sp, sp, #0xc0
100ba7e48:     	ret
100ba7e4c:     	ldr	q0, [x21, #0x60]
100ba7e50:     	str	q0, [sp, #0x30]
100ba7e54:     	ldr	x25, [x21, #0x70]
100ba7e58:     	stp	xzr, xzr, [x21, #0x68]
100ba7e5c:     	str	xzr, [x21, #0x60]
100ba7e60:     	ldr	x8, [x26]
100ba7e64:     	subs	x8, x8, #0x1
100ba7e68:     	str	x8, [x26]
100ba7e6c:     	b.ne	0x100ba7eac <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x748>
100ba7e70:     	b	0x100ba7e9c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x738>
100ba7e74:     	ldr	q0, [x21, #0x60]
100ba7e78:     	str	q0, [sp, #0x30]
100ba7e7c:     	ldr	x25, [x21, #0x70]
100ba7e80:     	stp	xzr, xzr, [x21, #0x68]
100ba7e84:     	str	xzr, [x21, #0x60]
100ba7e88:     	ldr	x8, [x26]
100ba7e8c:     	subs	x8, x8, #0x1
100ba7e90:     	str	x8, [x26]
100ba7e94:     	ldr	x0, [sp, #0x28]
100ba7e98:     	b.ne	0x100ba7eb0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x74c>
100ba7e9c:     	ldr	x8, [x26, #0x8]
100ba7ea0:     	ldr	x8, [x8, #0x30]
100ba7ea4:     	mov	x0, x26
100ba7ea8:     	blr	x8
100ba7eac:     	ldr	x0, [sp, #0x28]
100ba7eb0:     	ldr	x8, [x0]
100ba7eb4:     	subs	x8, x8, #0x1
100ba7eb8:     	str	x8, [x0]
100ba7ebc:     	b.ne	0x100ba7ecc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x768>
100ba7ec0:     	ldr	x8, [x0, #0x8]
100ba7ec4:     	ldr	x8, [x8, #0x30]
100ba7ec8:     	blr	x8
100ba7ecc:     	mov	x24, #0x0               ; =0
100ba7ed0:     	mov	w1, #0x98               ; =152
100ba7ed4:     	b	0x100ba7bbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x458>
100ba7ed8:     	ldr	x8, [x26, #0x8]
100ba7edc:     	ldr	x8, [x8, #0x30]
100ba7ee0:     	mov	x0, x26
100ba7ee4:     	blr	x8
100ba7ee8:     	ldr	x8, [x27]
100ba7eec:     	subs	x8, x8, #0x1
100ba7ef0:     	str	x8, [x27]
100ba7ef4:     	b.ne	0x100ba7a98 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x334>
100ba7ef8:     	mov	x0, x27
100ba7efc:     	ldr	x8, [x27, #0x8]
100ba7f00:     	ldr	x8, [x8, #0x30]
100ba7f04:     	blr	x8
100ba7f08:     	ldr	x8, [x25]
100ba7f0c:     	subs	x8, x8, #0x1
100ba7f10:     	str	x8, [x25]
100ba7f14:     	b.ne	0x100ba7aa8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x344>
100ba7f18:     	ldr	x8, [x25, #0x8]
100ba7f1c:     	ldr	x8, [x8, #0x30]
100ba7f20:     	mov	x0, x25
100ba7f24:     	blr	x8
100ba7f28:     	cbz	x24, 0x100ba7ba4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x440>
100ba7f2c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7f30:     	ldr	x25, [x25, #0x3a0]
100ba7f34:     	cmp	x24, x25
100ba7f38:     	b.eq	0x100ba7fbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x858>
100ba7f3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7f40:     	ldr	x8, [x8, #0x380]
100ba7f44:     	cmp	x24, x8
100ba7f48:     	b.eq	0x100ba8144 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x9e0>
100ba7f4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba7f50:     	ldr	x8, [x8, #0x388]
100ba7f54:     	cmp	x24, x8
100ba7f58:     	b.eq	0x100ba8144 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x9e0>
100ba7f5c:     	ldr	x8, [x24, #0x8]
100ba7f60:     	ldr	x9, [x8, #0x60]
100ba7f64:     	cbz	x9, 0x100ba7f80 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x81c>
100ba7f68:     	ldr	x9, [x9, #0x48]
100ba7f6c:     	cbz	x9, 0x100ba7f80 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x81c>
100ba7f70:     	mov	x0, x24
100ba7f74:     	blr	x9
100ba7f78:     	sxtw	x0, w0
100ba7f7c:     	b	0x100ba7fb4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x850>
100ba7f80:     	ldr	x9, [x8, #0x70]
100ba7f84:     	cbz	x9, 0x100ba7f9c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x838>
100ba7f88:     	ldr	x9, [x9]
100ba7f8c:     	cbz	x9, 0x100ba7f9c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x838>
100ba7f90:     	mov	x0, x24
100ba7f94:     	blr	x9
100ba7f98:     	b	0x100ba7fb4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x850>
100ba7f9c:     	ldr	x8, [x8, #0x68]
100ba7fa0:     	cbz	x8, 0x100ba7fbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x858>
100ba7fa4:     	ldr	x8, [x8]
100ba7fa8:     	cbz	x8, 0x100ba7fbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x858>
100ba7fac:     	mov	x0, x24
100ba7fb0:     	blr	x8
100ba7fb4:     	cmp	x0, #0x0
100ba7fb8:     	b.le	0x100ba8128 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x9c4>
100ba7fbc:     	mov	w8, #0x9f               ; =159
100ba7fc0:     	str	w8, [x23, #0x28]
100ba7fc4:     	stp	x19, x24, [sp, #0x48]
100ba7fc8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba7fcc:     	ldr	x2, [x8, #0x340]
100ba7fd0:     	add	x3, sp, #0x48
100ba7fd4:     	mov	x0, x21
100ba7fd8:     	mov	x1, x20
100ba7fdc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba7fe0:     	cbz	x0, 0x100ba80bc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x958>
100ba7fe4:     	ldr	x8, [x0]
100ba7fe8:     	subs	x8, x8, #0x1
100ba7fec:     	str	x8, [x0]
100ba7ff0:     	b.ne	0x100ba8000 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x89c>
100ba7ff4:     	ldr	x8, [x0, #0x8]
100ba7ff8:     	ldr	x8, [x8, #0x30]
100ba7ffc:     	blr	x8
100ba8000:     	ldr	x8, [x21, #0x38]
100ba8004:     	ldr	x9, [x8, #0x8]
100ba8008:     	ldp	x21, x9, [x9, #0x28]
100ba800c:     	str	x9, [x8, #0x8]
100ba8010:     	mov	w8, #-0x1               ; =-1
100ba8014:     	str	w8, [x21, #0x40]
100ba8018:     	ldr	x0, [x21, #0x10]
100ba801c:     	cbz	x0, 0x100ba8040 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x8dc>
100ba8020:     	str	xzr, [x21, #0x10]
100ba8024:     	ldr	x8, [x0]
100ba8028:     	subs	x8, x8, #0x1
100ba802c:     	str	x8, [x0]
100ba8030:     	b.ne	0x100ba8040 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x8dc>
100ba8034:     	ldr	x8, [x0, #0x8]
100ba8038:     	ldr	x8, [x8, #0x30]
100ba803c:     	blr	x8
100ba8040:     	ldr	x8, [x21]
100ba8044:     	subs	x8, x8, #0x1
100ba8048:     	str	x8, [x21]
100ba804c:     	b.ne	0x100ba8060 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x8fc>
100ba8050:     	ldr	x8, [x21, #0x8]
100ba8054:     	ldr	x8, [x8, #0x30]
100ba8058:     	mov	x0, x21
100ba805c:     	blr	x8
100ba8060:     	str	xzr, [x21, #0x88]
100ba8064:     	ldr	x8, [x25]
100ba8068:     	add	x8, x8, #0x1
100ba806c:     	str	x8, [x25]
100ba8070:     	ldr	x8, [x22]
100ba8074:     	subs	x8, x8, #0x1
100ba8078:     	str	x8, [x22]
100ba807c:     	b.eq	0x100ba80d4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x970>
100ba8080:     	ldr	x8, [x24]
100ba8084:     	subs	x8, x8, #0x1
100ba8088:     	str	x8, [x24]
100ba808c:     	b.eq	0x100ba80f4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x990>
100ba8090:     	ldr	x8, [x20]
100ba8094:     	subs	x8, x8, #0x1
100ba8098:     	str	x8, [x20]
100ba809c:     	b.eq	0x100ba8114 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x9b0>
100ba80a0:     	ldr	x8, [x19]
100ba80a4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba80a8:     	ldr	x0, [x0, #0x3a0]
100ba80ac:     	subs	x8, x8, #0x1
100ba80b0:     	str	x8, [x19]
100ba80b4:     	b.ne	0x100ba7e14 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x6b0>
100ba80b8:     	b	0x100ba7dfc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x698>
100ba80bc:     	ldr	q0, [x21, #0x60]
100ba80c0:     	str	q0, [sp, #0x30]
100ba80c4:     	ldr	x25, [x21, #0x70]
100ba80c8:     	str	xzr, [x21, #0x70]
100ba80cc:     	mov	w1, #0x9f               ; =159
100ba80d0:     	b	0x100ba7bb8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x454>
100ba80d4:     	ldr	x8, [x22, #0x8]
100ba80d8:     	ldr	x8, [x8, #0x30]
100ba80dc:     	mov	x0, x22
100ba80e0:     	blr	x8
100ba80e4:     	ldr	x8, [x24]
100ba80e8:     	subs	x8, x8, #0x1
100ba80ec:     	str	x8, [x24]
100ba80f0:     	b.ne	0x100ba8090 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x92c>
100ba80f4:     	ldr	x8, [x24, #0x8]
100ba80f8:     	ldr	x8, [x8, #0x30]
100ba80fc:     	mov	x0, x24
100ba8100:     	blr	x8
100ba8104:     	ldr	x8, [x20]
100ba8108:     	subs	x8, x8, #0x1
100ba810c:     	str	x8, [x20]
100ba8110:     	b.ne	0x100ba80a0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x93c>
100ba8114:     	ldr	x8, [x20, #0x8]
100ba8118:     	ldr	x8, [x8, #0x30]
100ba811c:     	mov	x0, x20
100ba8120:     	blr	x8
100ba8124:     	b	0x100ba80a0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x93c>
100ba8128:     	cbz	x0, 0x100ba8144 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x9e0>
100ba812c:     	ldr	q0, [x21, #0x60]
100ba8130:     	str	q0, [sp, #0x30]
100ba8134:     	ldr	x25, [x21, #0x70]
100ba8138:     	str	xzr, [x21, #0x70]
100ba813c:     	mov	w1, #0x9e               ; =158
100ba8140:     	b	0x100ba7bb8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x454>
100ba8144:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8148:     	ldr	x2, [x8, #0x340]
100ba814c:     	mov	x0, x21
100ba8150:     	mov	x1, x20
100ba8154:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba8158:     	cbz	x0, 0x100ba82dc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb78>
100ba815c:     	mov	x27, x0
100ba8160:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8164:     	add	x8, x8, #0x268
100ba8168:     	ldr	x25, [x8, #0x2b0]
100ba816c:     	mov	w0, #0x2                ; =2
100ba8170:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100ba8174:     	mov	x26, x0
100ba8178:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba817c:     	ldr	x2, [x2, #0x380]
100ba8180:     	mov	x1, x25
100ba8184:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba8188:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba818c:     	add	x8, x8, #0x268
100ba8190:     	ldr	x9, [x8, #0x1d0]
100ba8194:     	str	x9, [sp, #0x30]
100ba8198:     	ldr	x2, [x8]
100ba819c:     	mov	x0, x21
100ba81a0:     	mov	x1, x20
100ba81a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba81a8:     	cbz	x0, 0x100ba823c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xad8>
100ba81ac:     	mov	x25, x0
100ba81b0:     	mov	x0, x26
100ba81b4:     	ldr	x1, [sp, #0x30]
100ba81b8:     	mov	x2, x25
100ba81bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ba81c0:     	ldr	x8, [x25]
100ba81c4:     	subs	x8, x8, #0x1
100ba81c8:     	str	x8, [x25]
100ba81cc:     	b.ne	0x100ba81e0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xa7c>
100ba81d0:     	ldr	x8, [x25, #0x8]
100ba81d4:     	ldr	x8, [x8, #0x30]
100ba81d8:     	mov	x0, x25
100ba81dc:     	blr	x8
100ba81e0:     	mov	w8, #0xa1               ; =161
100ba81e4:     	str	w8, [x23, #0x28]
100ba81e8:     	stp	x19, x26, [sp, #0x48]
100ba81ec:     	add	x2, sp, #0x48
100ba81f0:     	mov	x0, x21
100ba81f4:     	mov	x1, x27
100ba81f8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ba81fc:     	ldr	x8, [x27]
100ba8200:     	subs	x8, x8, #0x1
100ba8204:     	str	x8, [x27]
100ba8208:     	b.eq	0x100ba8298 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb34>
100ba820c:     	ldr	x8, [x26]
100ba8210:     	subs	x8, x8, #0x1
100ba8214:     	str	x8, [x26]
100ba8218:     	b.eq	0x100ba82c0 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb5c>
100ba821c:     	cbz	x0, 0x100ba82dc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb78>
100ba8220:     	ldr	x8, [x0]
100ba8224:     	subs	x8, x8, #0x1
100ba8228:     	str	x8, [x0]
100ba822c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8230:     	ldr	x25, [x25, #0x3a0]
100ba8234:     	b.ne	0x100ba8000 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x89c>
100ba8238:     	b	0x100ba7ff4 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x890>
100ba823c:     	ldr	q0, [x21, #0x60]
100ba8240:     	str	q0, [sp, #0x30]
100ba8244:     	ldr	x25, [x21, #0x70]
100ba8248:     	stp	xzr, xzr, [x21, #0x68]
100ba824c:     	str	xzr, [x21, #0x60]
100ba8250:     	ldr	x8, [x27]
100ba8254:     	subs	x8, x8, #0x1
100ba8258:     	str	x8, [x27]
100ba825c:     	b.ne	0x100ba8270 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb0c>
100ba8260:     	ldr	x8, [x27, #0x8]
100ba8264:     	ldr	x8, [x8, #0x30]
100ba8268:     	mov	x0, x27
100ba826c:     	blr	x8
100ba8270:     	ldr	x8, [x26]
100ba8274:     	subs	x8, x8, #0x1
100ba8278:     	str	x8, [x26]
100ba827c:     	b.ne	0x100ba8290 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xb2c>
100ba8280:     	ldr	x8, [x26, #0x8]
100ba8284:     	ldr	x8, [x8, #0x30]
100ba8288:     	mov	x0, x26
100ba828c:     	blr	x8
100ba8290:     	mov	w1, #0xa5               ; =165
100ba8294:     	b	0x100ba7bbc <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x458>
100ba8298:     	ldr	x8, [x27, #0x8]
100ba829c:     	ldr	x8, [x8, #0x30]
100ba82a0:     	mov	x25, x0
100ba82a4:     	mov	x0, x27
100ba82a8:     	blr	x8
100ba82ac:     	mov	x0, x25
100ba82b0:     	ldr	x8, [x26]
100ba82b4:     	subs	x8, x8, #0x1
100ba82b8:     	str	x8, [x26]
100ba82bc:     	b.ne	0x100ba821c <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xab8>
100ba82c0:     	ldr	x8, [x26, #0x8]
100ba82c4:     	ldr	x8, [x8, #0x30]
100ba82c8:     	mov	x25, x0
100ba82cc:     	mov	x0, x26
100ba82d0:     	blr	x8
100ba82d4:     	mov	x0, x25
100ba82d8:     	cbnz	x25, 0x100ba8220 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0xabc>
100ba82dc:     	ldr	q0, [x21, #0x60]
100ba82e0:     	str	q0, [sp, #0x30]
100ba82e4:     	ldr	x25, [x21, #0x70]
100ba82e8:     	str	xzr, [x21, #0x70]
100ba82ec:     	mov	w1, #0xa1               ; =161
100ba82f0:     	b	0x100ba7bb8 <_impl_backend$services$http_route_dispatcher$$$function__6__handle_update_check+0x454>
100ba82f4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba82f8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview>:
100ba82f8:     	sub	sp, sp, #0x90
100ba82fc:     	stp	x26, x25, [sp, #0x40]
100ba8300:     	stp	x24, x23, [sp, #0x50]
100ba8304:     	stp	x22, x21, [sp, #0x60]
100ba8308:     	stp	x20, x19, [sp, #0x70]
100ba830c:     	stp	x29, x30, [sp, #0x80]
100ba8310:     	add	x29, sp, #0x80
100ba8314:     	mov	x21, x0
100ba8318:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba831c:     	ldr	x8, [x8, #0x10]
100ba8320:     	ldr	x8, [x8]
100ba8324:     	str	x8, [sp, #0x38]
100ba8328:     	ldp	x20, x19, [x2]
100ba832c:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8330:     	ldr	x22, [x26, #0x228]
100ba8334:     	cbz	x22, 0x100ba8374 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x7c>
100ba8338:     	ldr	x8, [x22]
100ba833c:     	cmp	x8, #0x2
100ba8340:     	b.lt	0x100ba8350 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x58>
100ba8344:     	sub	x8, x8, #0x1
100ba8348:     	str	x8, [x22]
100ba834c:     	b	0x100ba8374 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x7c>
100ba8350:     	ldr	x9, [x22, #0x10]
100ba8354:     	cbz	x9, 0x100ba839c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0xa4>
100ba8358:     	subs	x8, x8, #0x1
100ba835c:     	str	x8, [x22]
100ba8360:     	b.ne	0x100ba8374 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x7c>
100ba8364:     	ldr	x8, [x22, #0x8]
100ba8368:     	ldr	x8, [x8, #0x30]
100ba836c:     	mov	x0, x22
100ba8370:     	blr	x8
100ba8374:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8378:     	add	x23, x23, #0x168
100ba837c:     	ldr	x1, [x23]
100ba8380:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba8384:     	ldr	x2, [x8, #0xc80]
100ba8388:     	mov	x0, x21
100ba838c:     	mov	w3, #0x10               ; =16
100ba8390:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba8394:     	mov	x22, x0
100ba8398:     	str	x0, [x23, #0xc0]
100ba839c:     	ldr	x9, [x21, #0x38]
100ba83a0:     	add	x10, x22, #0x58
100ba83a4:     	ldr	x8, [x9, #0x8]
100ba83a8:     	str	x8, [x22, #0x88]
100ba83ac:     	str	x10, [x9, #0x8]
100ba83b0:     	cbz	x8, 0x100ba83fc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x104>
100ba83b4:     	ldrb	w9, [x8, #0x45]
100ba83b8:     	cmp	w9, #0x1
100ba83bc:     	b.eq	0x100ba83dc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0xe4>
100ba83c0:     	ldr	x9, [x8, #0x38]
100ba83c4:     	ldr	x10, [x8, #0x20]
100ba83c8:     	ldrsw	x11, [x10, #0xa8]
100ba83cc:     	add	x10, x10, x11, lsl #1
100ba83d0:     	add	x10, x10, #0xb8
100ba83d4:     	cmp	x9, x10
100ba83d8:     	b.lo	0x100ba83fc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x104>
100ba83dc:     	ldr	x9, [x22, #0x80]
100ba83e0:     	cbz	x9, 0x100ba83fc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x104>
100ba83e4:     	ldr	x8, [x8, #0x28]
100ba83e8:     	str	x8, [x9, #0x10]
100ba83ec:     	cbz	x8, 0x100ba83fc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x104>
100ba83f0:     	ldr	x9, [x8]
100ba83f4:     	add	x9, x9, #0x1
100ba83f8:     	str	x9, [x8]
100ba83fc:     	str	wzr, [x22, #0x40]
100ba8400:     	ldr	x8, [x22]
100ba8404:     	add	x8, x8, #0x1
100ba8408:     	str	x8, [x22]
100ba840c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8410:     	ldr	x2, [x8, #0x340]
100ba8414:     	mov	x0, x21
100ba8418:     	mov	x1, x20
100ba841c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba8420:     	cbz	x0, 0x100ba8658 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x360>
100ba8424:     	mov	x23, x0
100ba8428:     	mov	w24, #0xab              ; =171
100ba842c:     	str	w24, [x22, #0x28]
100ba8430:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8434:     	ldr	x2, [x8, #0x338]
100ba8438:     	mov	x0, x21
100ba843c:     	mov	x1, x20
100ba8440:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba8444:     	cbz	x0, 0x100ba85a8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x2b0>
100ba8448:     	mov	x25, x0
100ba844c:     	str	w24, [x22, #0x28]
100ba8450:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8454:     	ldr	x2, [x8, #0x520]
100ba8458:     	mov	x0, x21
100ba845c:     	mov	x1, x25
100ba8460:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba8464:     	mov	x24, x0
100ba8468:     	ldr	x8, [x25]
100ba846c:     	subs	x8, x8, #0x1
100ba8470:     	str	x8, [x25]
100ba8474:     	b.eq	0x100ba8594 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x29c>
100ba8478:     	cbz	x24, 0x100ba85a8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x2b0>
100ba847c:     	mov	w8, #0xab               ; =171
100ba8480:     	str	w8, [x22, #0x28]
100ba8484:     	stp	x19, x24, [sp, #0x28]
100ba8488:     	add	x2, sp, #0x28
100ba848c:     	mov	x0, x21
100ba8490:     	mov	x1, x23
100ba8494:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ba8498:     	mov	x25, x0
100ba849c:     	ldr	x8, [x23]
100ba84a0:     	subs	x8, x8, #0x1
100ba84a4:     	str	x8, [x23]
100ba84a8:     	b.eq	0x100ba8624 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x32c>
100ba84ac:     	ldr	x8, [x24]
100ba84b0:     	subs	x8, x8, #0x1
100ba84b4:     	str	x8, [x24]
100ba84b8:     	b.eq	0x100ba8644 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x34c>
100ba84bc:     	cbz	x25, 0x100ba8658 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x360>
100ba84c0:     	ldr	x8, [x25]
100ba84c4:     	subs	x8, x8, #0x1
100ba84c8:     	str	x8, [x25]
100ba84cc:     	b.ne	0x100ba84e0 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x1e8>
100ba84d0:     	ldr	x8, [x25, #0x8]
100ba84d4:     	ldr	x8, [x8, #0x30]
100ba84d8:     	mov	x0, x25
100ba84dc:     	blr	x8
100ba84e0:     	ldr	x8, [x21, #0x38]
100ba84e4:     	ldr	x9, [x8, #0x8]
100ba84e8:     	ldp	x21, x9, [x9, #0x28]
100ba84ec:     	str	x9, [x8, #0x8]
100ba84f0:     	mov	w8, #-0x1               ; =-1
100ba84f4:     	str	w8, [x21, #0x40]
100ba84f8:     	ldr	x0, [x21, #0x10]
100ba84fc:     	cbz	x0, 0x100ba8520 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x228>
100ba8500:     	str	xzr, [x21, #0x10]
100ba8504:     	ldr	x8, [x0]
100ba8508:     	subs	x8, x8, #0x1
100ba850c:     	str	x8, [x0]
100ba8510:     	b.ne	0x100ba8520 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x228>
100ba8514:     	ldr	x8, [x0, #0x8]
100ba8518:     	ldr	x8, [x8, #0x30]
100ba851c:     	blr	x8
100ba8520:     	ldr	x8, [x21]
100ba8524:     	subs	x8, x8, #0x1
100ba8528:     	str	x8, [x21]
100ba852c:     	b.ne	0x100ba8540 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x248>
100ba8530:     	ldr	x8, [x21, #0x8]
100ba8534:     	ldr	x8, [x8, #0x30]
100ba8538:     	mov	x0, x21
100ba853c:     	blr	x8
100ba8540:     	str	xzr, [x21, #0x88]
100ba8544:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8548:     	ldr	x8, [x8, #0x3a0]
100ba854c:     	ldr	x9, [x8]
100ba8550:     	add	x9, x9, #0x1
100ba8554:     	str	x9, [x8]
100ba8558:     	ldr	x8, [x20]
100ba855c:     	subs	x8, x8, #0x1
100ba8560:     	str	x8, [x20]
100ba8564:     	b.ne	0x100ba8578 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x280>
100ba8568:     	ldr	x8, [x20, #0x8]
100ba856c:     	ldr	x8, [x8, #0x30]
100ba8570:     	mov	x0, x20
100ba8574:     	blr	x8
100ba8578:     	ldr	x8, [x19]
100ba857c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8580:     	ldr	x0, [x0, #0x3a0]
100ba8584:     	subs	x8, x8, #0x1
100ba8588:     	str	x8, [x19]
100ba858c:     	b.ne	0x100ba883c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x544>
100ba8590:     	b	0x100ba8824 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x52c>
100ba8594:     	ldr	x8, [x25, #0x8]
100ba8598:     	ldr	x8, [x8, #0x30]
100ba859c:     	mov	x0, x25
100ba85a0:     	blr	x8
100ba85a4:     	cbnz	x24, 0x100ba847c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x184>
100ba85a8:     	ldr	q0, [x21, #0x60]
100ba85ac:     	str	q0, [sp, #0x10]
100ba85b0:     	ldr	x24, [x21, #0x70]
100ba85b4:     	stp	xzr, xzr, [x21, #0x68]
100ba85b8:     	str	xzr, [x21, #0x60]
100ba85bc:     	ldr	x8, [x23]
100ba85c0:     	subs	x8, x8, #0x1
100ba85c4:     	str	x8, [x23]
100ba85c8:     	b.ne	0x100ba85dc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x2e4>
100ba85cc:     	ldr	x8, [x23, #0x8]
100ba85d0:     	ldr	x8, [x8, #0x30]
100ba85d4:     	mov	x0, x23
100ba85d8:     	blr	x8
100ba85dc:     	cbz	x24, 0x100ba8670 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x378>
100ba85e0:     	ldr	x8, [x24, #0x18]
100ba85e4:     	cmp	x8, x22
100ba85e8:     	b.eq	0x100ba861c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x324>
100ba85ec:     	mov	x0, x22
100ba85f0:     	mov	w1, #0xab               ; =171
100ba85f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba85f8:     	mov	x23, x0
100ba85fc:     	str	x24, [x0, #0x10]
100ba8600:     	ldr	x8, [x24]
100ba8604:     	cbnz	x8, 0x100ba8680 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x388>
100ba8608:     	ldr	x8, [x24, #0x8]
100ba860c:     	ldr	x8, [x8, #0x30]
100ba8610:     	mov	x0, x24
100ba8614:     	blr	x8
100ba8618:     	b	0x100ba8680 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x388>
100ba861c:     	mov	x23, x24
100ba8620:     	b	0x100ba8680 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x388>
100ba8624:     	ldr	x8, [x23, #0x8]
100ba8628:     	ldr	x8, [x8, #0x30]
100ba862c:     	mov	x0, x23
100ba8630:     	blr	x8
100ba8634:     	ldr	x8, [x24]
100ba8638:     	subs	x8, x8, #0x1
100ba863c:     	str	x8, [x24]
100ba8640:     	b.ne	0x100ba84bc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x1c4>
100ba8644:     	ldr	x8, [x24, #0x8]
100ba8648:     	ldr	x8, [x8, #0x30]
100ba864c:     	mov	x0, x24
100ba8650:     	blr	x8
100ba8654:     	cbnz	x25, 0x100ba84c0 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x1c8>
100ba8658:     	ldr	q0, [x21, #0x60]
100ba865c:     	str	q0, [sp, #0x10]
100ba8660:     	ldr	x24, [x21, #0x70]
100ba8664:     	stp	xzr, xzr, [x21, #0x68]
100ba8668:     	str	xzr, [x21, #0x60]
100ba866c:     	cbnz	x24, 0x100ba85e0 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x2e8>
100ba8670:     	mov	x0, x22
100ba8674:     	mov	w1, #0xab               ; =171
100ba8678:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba867c:     	mov	x23, x0
100ba8680:     	stp	x20, x19, [sp]
100ba8684:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba8688:     	add	x1, x1, #0x9e6
100ba868c:     	mov	x0, x22
100ba8690:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba8694:     	ldr	x0, [x26, #0x228]
100ba8698:     	cmp	x22, x0
100ba869c:     	b.ne	0x100ba86c0 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x3c8>
100ba86a0:     	ldr	x8, [x0]
100ba86a4:     	subs	x8, x8, #0x1
100ba86a8:     	str	x8, [x0]
100ba86ac:     	b.ne	0x100ba86bc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x3c4>
100ba86b0:     	ldr	x8, [x0, #0x8]
100ba86b4:     	ldr	x8, [x8, #0x30]
100ba86b8:     	blr	x8
100ba86bc:     	str	xzr, [x26, #0x228]
100ba86c0:     	ldr	x8, [x21, #0x38]
100ba86c4:     	ldr	x9, [x8, #0x8]
100ba86c8:     	ldp	x22, x9, [x9, #0x28]
100ba86cc:     	str	x9, [x8, #0x8]
100ba86d0:     	mov	w8, #-0x1               ; =-1
100ba86d4:     	str	w8, [x22, #0x40]
100ba86d8:     	ldr	x0, [x22, #0x10]
100ba86dc:     	cbz	x0, 0x100ba86f4 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x3fc>
100ba86e0:     	str	xzr, [x22, #0x10]
100ba86e4:     	ldr	x8, [x0]
100ba86e8:     	subs	x8, x8, #0x1
100ba86ec:     	str	x8, [x0]
100ba86f0:     	b.eq	0x100ba8744 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x44c>
100ba86f4:     	ldr	x8, [x22]
100ba86f8:     	subs	x8, x8, #0x1
100ba86fc:     	str	x8, [x22]
100ba8700:     	b.eq	0x100ba8760 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x468>
100ba8704:     	str	xzr, [x22, #0x88]
100ba8708:     	ldr	x8, [x20]
100ba870c:     	subs	x8, x8, #0x1
100ba8710:     	str	x8, [x20]
100ba8714:     	b.eq	0x100ba8784 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x48c>
100ba8718:     	ldr	x8, [x19]
100ba871c:     	subs	x8, x8, #0x1
100ba8720:     	str	x8, [x19]
100ba8724:     	b.eq	0x100ba87a4 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x4ac>
100ba8728:     	ldp	x0, x20, [x21, #0x60]
100ba872c:     	ldr	x19, [x21, #0x70]
100ba8730:     	ldr	q0, [sp, #0x10]
100ba8734:     	str	q0, [x21, #0x60]
100ba8738:     	str	x23, [x21, #0x70]
100ba873c:     	cbnz	x0, 0x100ba87cc <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x4d4>
100ba8740:     	b	0x100ba87e8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x4f0>
100ba8744:     	ldr	x8, [x0, #0x8]
100ba8748:     	ldr	x8, [x8, #0x30]
100ba874c:     	blr	x8
100ba8750:     	ldr	x8, [x22]
100ba8754:     	subs	x8, x8, #0x1
100ba8758:     	str	x8, [x22]
100ba875c:     	b.ne	0x100ba8704 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x40c>
100ba8760:     	ldr	x8, [x22, #0x8]
100ba8764:     	ldr	x8, [x8, #0x30]
100ba8768:     	mov	x0, x22
100ba876c:     	blr	x8
100ba8770:     	str	xzr, [x22, #0x88]
100ba8774:     	ldr	x8, [x20]
100ba8778:     	subs	x8, x8, #0x1
100ba877c:     	str	x8, [x20]
100ba8780:     	b.ne	0x100ba8718 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x420>
100ba8784:     	ldr	x8, [x20, #0x8]
100ba8788:     	ldr	x8, [x8, #0x30]
100ba878c:     	mov	x0, x20
100ba8790:     	blr	x8
100ba8794:     	ldr	x8, [x19]
100ba8798:     	subs	x8, x8, #0x1
100ba879c:     	str	x8, [x19]
100ba87a0:     	b.ne	0x100ba8728 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x430>
100ba87a4:     	ldr	x8, [x19, #0x8]
100ba87a8:     	ldr	x8, [x8, #0x30]
100ba87ac:     	mov	x0, x19
100ba87b0:     	blr	x8
100ba87b4:     	ldp	x0, x20, [x21, #0x60]
100ba87b8:     	ldr	x19, [x21, #0x70]
100ba87bc:     	ldr	q0, [sp, #0x10]
100ba87c0:     	str	q0, [x21, #0x60]
100ba87c4:     	str	x23, [x21, #0x70]
100ba87c8:     	cbz	x0, 0x100ba87e8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x4f0>
100ba87cc:     	ldr	x8, [x0]
100ba87d0:     	subs	x8, x8, #0x1
100ba87d4:     	str	x8, [x0]
100ba87d8:     	b.ne	0x100ba87e8 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x4f0>
100ba87dc:     	ldr	x8, [x0, #0x8]
100ba87e0:     	ldr	x8, [x8, #0x30]
100ba87e4:     	blr	x8
100ba87e8:     	cbz	x20, 0x100ba880c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x514>
100ba87ec:     	ldr	x8, [x20]
100ba87f0:     	subs	x8, x8, #0x1
100ba87f4:     	str	x8, [x20]
100ba87f8:     	b.ne	0x100ba880c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x514>
100ba87fc:     	ldr	x8, [x20, #0x8]
100ba8800:     	ldr	x8, [x8, #0x30]
100ba8804:     	mov	x0, x20
100ba8808:     	blr	x8
100ba880c:     	mov	x0, #0x0                ; =0
100ba8810:     	cbz	x19, 0x100ba883c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x544>
100ba8814:     	ldr	x8, [x19]
100ba8818:     	subs	x8, x8, #0x1
100ba881c:     	str	x8, [x19]
100ba8820:     	b.ne	0x100ba883c <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x544>
100ba8824:     	ldr	x8, [x19, #0x8]
100ba8828:     	ldr	x8, [x8, #0x30]
100ba882c:     	mov	x20, x0
100ba8830:     	mov	x0, x19
100ba8834:     	blr	x8
100ba8838:     	mov	x0, x20
100ba883c:     	ldr	x8, [sp, #0x38]
100ba8840:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8844:     	ldr	x9, [x9, #0x10]
100ba8848:     	ldr	x9, [x9]
100ba884c:     	cmp	x9, x8
100ba8850:     	b.ne	0x100ba8870 <_impl_backend$services$http_route_dispatcher$$$function__7__handle_update_local_preview+0x578>
100ba8854:     	ldp	x29, x30, [sp, #0x80]
100ba8858:     	ldp	x20, x19, [sp, #0x70]
100ba885c:     	ldp	x22, x21, [sp, #0x60]
100ba8860:     	ldp	x24, x23, [sp, #0x50]
100ba8864:     	ldp	x26, x25, [sp, #0x40]
100ba8868:     	add	sp, sp, #0x90
100ba886c:     	ret
100ba8870:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba8874 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply>:
100ba8874:     	sub	sp, sp, #0x110
100ba8878:     	stp	x28, x27, [sp, #0xb0]
100ba887c:     	stp	x26, x25, [sp, #0xc0]
100ba8880:     	stp	x24, x23, [sp, #0xd0]
100ba8884:     	stp	x22, x21, [sp, #0xe0]
100ba8888:     	stp	x20, x19, [sp, #0xf0]
100ba888c:     	stp	x29, x30, [sp, #0x100]
100ba8890:     	add	x29, sp, #0x100
100ba8894:     	mov	x21, x0
100ba8898:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba889c:     	ldr	x8, [x8, #0x10]
100ba88a0:     	ldr	x8, [x8]
100ba88a4:     	stur	x8, [x29, #-0x60]
100ba88a8:     	ldp	x20, x19, [x2]
100ba88ac:     	stp	xzr, xzr, [sp, #0x40]
100ba88b0:     	str	xzr, [sp, #0x50]
100ba88b4:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba88b8:     	ldr	x22, [x27, #0x230]
100ba88bc:     	cbz	x22, 0x100ba88fc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x88>
100ba88c0:     	ldr	x8, [x22]
100ba88c4:     	cmp	x8, #0x2
100ba88c8:     	b.lt	0x100ba88d8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x64>
100ba88cc:     	sub	x8, x8, #0x1
100ba88d0:     	str	x8, [x22]
100ba88d4:     	b	0x100ba88fc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x88>
100ba88d8:     	ldr	x9, [x22, #0x10]
100ba88dc:     	cbz	x9, 0x100ba8924 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xb0>
100ba88e0:     	subs	x8, x8, #0x1
100ba88e4:     	str	x8, [x22]
100ba88e8:     	b.ne	0x100ba88fc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x88>
100ba88ec:     	ldr	x8, [x22, #0x8]
100ba88f0:     	ldr	x8, [x8, #0x30]
100ba88f4:     	mov	x0, x22
100ba88f8:     	blr	x8
100ba88fc:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8900:     	add	x23, x23, #0x158
100ba8904:     	ldr	x1, [x23]
100ba8908:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba890c:     	ldr	x2, [x8, #0xc80]
100ba8910:     	mov	x0, x21
100ba8914:     	mov	w3, #0x18               ; =24
100ba8918:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba891c:     	mov	x22, x0
100ba8920:     	str	x0, [x23, #0xd8]
100ba8924:     	ldr	x9, [x21, #0x38]
100ba8928:     	add	x10, x22, #0x58
100ba892c:     	ldr	x8, [x9, #0x8]
100ba8930:     	str	x8, [x22, #0x88]
100ba8934:     	str	x10, [x9, #0x8]
100ba8938:     	cbz	x8, 0x100ba8984 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x110>
100ba893c:     	ldrb	w9, [x8, #0x45]
100ba8940:     	cmp	w9, #0x1
100ba8944:     	b.eq	0x100ba8964 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xf0>
100ba8948:     	ldr	x9, [x8, #0x38]
100ba894c:     	ldr	x10, [x8, #0x20]
100ba8950:     	ldrsw	x11, [x10, #0xa8]
100ba8954:     	add	x10, x10, x11, lsl #1
100ba8958:     	add	x10, x10, #0xb8
100ba895c:     	cmp	x9, x10
100ba8960:     	b.lo	0x100ba8984 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x110>
100ba8964:     	ldr	x9, [x22, #0x80]
100ba8968:     	cbz	x9, 0x100ba8984 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x110>
100ba896c:     	ldr	x8, [x8, #0x28]
100ba8970:     	str	x8, [x9, #0x10]
100ba8974:     	cbz	x8, 0x100ba8984 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x110>
100ba8978:     	ldr	x9, [x8]
100ba897c:     	add	x9, x9, #0x1
100ba8980:     	str	x9, [x8]
100ba8984:     	str	wzr, [x22, #0x40]
100ba8988:     	ldr	x8, [x22]
100ba898c:     	add	x8, x8, #0x1
100ba8990:     	str	x8, [x22]
100ba8994:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8998:     	ldr	x2, [x8, #0x340]
100ba899c:     	mov	x0, x21
100ba89a0:     	mov	x1, x20
100ba89a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba89a8:     	cbz	x0, 0x100ba8ad0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x25c>
100ba89ac:     	mov	x23, x0
100ba89b0:     	mov	w24, #0xb0              ; =176
100ba89b4:     	str	w24, [x22, #0x28]
100ba89b8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba89bc:     	ldr	x2, [x8, #0x338]
100ba89c0:     	mov	x0, x21
100ba89c4:     	mov	x1, x20
100ba89c8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba89cc:     	cbz	x0, 0x100ba8a60 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x1ec>
100ba89d0:     	mov	x25, x0
100ba89d4:     	str	w24, [x22, #0x28]
100ba89d8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba89dc:     	ldr	x2, [x8, #0x528]
100ba89e0:     	mov	x0, x21
100ba89e4:     	mov	x1, x25
100ba89e8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ba89ec:     	mov	x24, x0
100ba89f0:     	ldr	x8, [x25]
100ba89f4:     	subs	x8, x8, #0x1
100ba89f8:     	str	x8, [x25]
100ba89fc:     	b.eq	0x100ba8a4c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x1d8>
100ba8a00:     	cbz	x24, 0x100ba8a60 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x1ec>
100ba8a04:     	mov	w8, #0xb0               ; =176
100ba8a08:     	str	w8, [x22, #0x28]
100ba8a0c:     	stp	x19, x24, [sp, #0x80]
100ba8a10:     	add	x2, sp, #0x80
100ba8a14:     	mov	x0, x21
100ba8a18:     	mov	x1, x23
100ba8a1c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ba8a20:     	mov	x25, x0
100ba8a24:     	ldr	x8, [x23]
100ba8a28:     	subs	x8, x8, #0x1
100ba8a2c:     	str	x8, [x23]
100ba8a30:     	b.eq	0x100ba8a9c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x228>
100ba8a34:     	ldr	x8, [x24]
100ba8a38:     	subs	x8, x8, #0x1
100ba8a3c:     	str	x8, [x24]
100ba8a40:     	b.eq	0x100ba8abc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x248>
100ba8a44:     	cbnz	x25, 0x100ba8e58 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x5e4>
100ba8a48:     	b	0x100ba8ad0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x25c>
100ba8a4c:     	ldr	x8, [x25, #0x8]
100ba8a50:     	ldr	x8, [x8, #0x30]
100ba8a54:     	mov	x0, x25
100ba8a58:     	blr	x8
100ba8a5c:     	cbnz	x24, 0x100ba8a04 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x190>
100ba8a60:     	ldr	q0, [x21, #0x60]
100ba8a64:     	str	q0, [sp, #0x40]
100ba8a68:     	ldr	x8, [x21, #0x70]
100ba8a6c:     	str	x8, [sp, #0x50]
100ba8a70:     	stp	xzr, xzr, [x21, #0x68]
100ba8a74:     	str	xzr, [x21, #0x60]
100ba8a78:     	ldr	x8, [x23]
100ba8a7c:     	subs	x8, x8, #0x1
100ba8a80:     	str	x8, [x23]
100ba8a84:     	b.ne	0x100ba8ae8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x274>
100ba8a88:     	ldr	x8, [x23, #0x8]
100ba8a8c:     	ldr	x8, [x8, #0x30]
100ba8a90:     	mov	x0, x23
100ba8a94:     	blr	x8
100ba8a98:     	b	0x100ba8ae8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x274>
100ba8a9c:     	ldr	x8, [x23, #0x8]
100ba8aa0:     	ldr	x8, [x8, #0x30]
100ba8aa4:     	mov	x0, x23
100ba8aa8:     	blr	x8
100ba8aac:     	ldr	x8, [x24]
100ba8ab0:     	subs	x8, x8, #0x1
100ba8ab4:     	str	x8, [x24]
100ba8ab8:     	b.ne	0x100ba8a44 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x1d0>
100ba8abc:     	ldr	x8, [x24, #0x8]
100ba8ac0:     	ldr	x8, [x8, #0x30]
100ba8ac4:     	mov	x0, x24
100ba8ac8:     	blr	x8
100ba8acc:     	cbnz	x25, 0x100ba8e58 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x5e4>
100ba8ad0:     	ldr	q0, [x21, #0x60]
100ba8ad4:     	str	q0, [sp, #0x40]
100ba8ad8:     	ldr	x8, [x21, #0x70]
100ba8adc:     	str	x8, [sp, #0x50]
100ba8ae0:     	stp	xzr, xzr, [x21, #0x68]
100ba8ae4:     	str	xzr, [x21, #0x60]
100ba8ae8:     	ldr	q0, [sp, #0x40]
100ba8aec:     	str	q0, [sp, #0x80]
100ba8af0:     	ldr	x8, [sp, #0x50]
100ba8af4:     	str	x8, [sp, #0x90]
100ba8af8:     	stp	xzr, xzr, [sp, #0x48]
100ba8afc:     	str	xzr, [sp, #0x40]
100ba8b00:     	ldr	x28, [x21, #0x140]
100ba8b04:     	cbz	x28, 0x100ba8b14 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x2a0>
100ba8b08:     	ldr	x8, [x28]
100ba8b0c:     	add	x8, x8, #0x1
100ba8b10:     	str	x8, [x28]
100ba8b14:     	ldr	x23, [sp, #0x90]
100ba8b18:     	mov	x0, x22
100ba8b1c:     	mov	w1, #0xb0               ; =176
100ba8b20:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba8b24:     	cbz	x23, 0x100ba8b38 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x2c4>
100ba8b28:     	str	x23, [x0, #0x10]
100ba8b2c:     	ldr	x8, [x23]
100ba8b30:     	add	x8, x8, #0x1
100ba8b34:     	str	x8, [x23]
100ba8b38:     	ldr	x8, [sp, #0x90]
100ba8b3c:     	cbz	x8, 0x100ba8b68 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x2f4>
100ba8b40:     	ldr	x9, [x8]
100ba8b44:     	subs	x9, x9, #0x1
100ba8b48:     	str	x9, [x8]
100ba8b4c:     	b.ne	0x100ba8b68 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x2f4>
100ba8b50:     	ldr	x9, [x8, #0x8]
100ba8b54:     	ldr	x9, [x9, #0x30]
100ba8b58:     	mov	x23, x0
100ba8b5c:     	mov	x0, x8
100ba8b60:     	blr	x9
100ba8b64:     	mov	x0, x23
100ba8b68:     	str	x0, [sp, #0x90]
100ba8b6c:     	add	x1, sp, #0x80
100ba8b70:     	mov	x0, x21
100ba8b74:     	bl	0x100ba7440 <_PUBLISH_CURRENT_EXCEPTION>
100ba8b78:     	ldr	x8, [x21, #0x140]
100ba8b7c:     	ldr	x23, [x8, #0x8]
100ba8b80:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba8b84:     	ldr	x0, [x8, #0xc88]
100ba8b88:     	ldr	x24, [x0, #0x20]
100ba8b8c:     	ldrb	w8, [x24, #0xa]
100ba8b90:     	cbz	w8, 0x100ba92c4 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa50>
100ba8b94:     	ldr	w8, [x24, #0xc]
100ba8b98:     	cbz	w8, 0x100ba8bbc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x348>
100ba8b9c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba8ba0:     	ldr	w10, [x9, #0xdc0]
100ba8ba4:     	cmp	w8, w10
100ba8ba8:     	b.ne	0x100ba8be0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x36c>
100ba8bac:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8bb0:     	ldr	x0, [x8, #0x238]
100ba8bb4:     	tbz	x0, #0x3f, 0x100ba8c04 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x390>
100ba8bb8:     	b	0x100ba9304 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa90>
100ba8bbc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba8bc0:     	ldr	w8, [x9, #0xda4]
100ba8bc4:     	add	w10, w8, #0x1
100ba8bc8:     	str	w10, [x9, #0xda4]
100ba8bcc:     	str	w8, [x24, #0xc]
100ba8bd0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100ba8bd4:     	ldr	w10, [x9, #0xdc0]
100ba8bd8:     	cmp	w8, w10
100ba8bdc:     	b.eq	0x100ba8bac <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x338>
100ba8be0:     	str	w8, [x9, #0xdc0]
100ba8be4:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8be8:     	add	x25, x25, #0x238
100ba8bec:     	ldr	x1, [x25, #0x2f8]
100ba8bf0:     	ldr	x2, [x1, #0x18]
100ba8bf4:     	mov	x0, x24
100ba8bf8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba8bfc:     	str	x0, [x25]
100ba8c00:     	tbnz	x0, #0x3f, 0x100ba9304 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa90>
100ba8c04:     	ldrb	w8, [x24, #0x9]
100ba8c08:     	mov	w9, #0x1                ; =1
100ba8c0c:     	lsl	x8, x9, x8
100ba8c10:     	add	x8, x24, x8
100ba8c14:     	add	x25, x8, #0x20
100ba8c18:     	add	x8, x25, x0, lsl #4
100ba8c1c:     	ldr	x1, [x8, #0x8]
100ba8c20:     	cbz	x1, 0x100ba92d8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa64>
100ba8c24:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8c28:     	ldr	x2, [x8, #0x538]
100ba8c2c:     	mov	x0, x21
100ba8c30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba8c34:     	cbz	x0, 0x100ba8c6c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x3f8>
100ba8c38:     	mov	x24, x0
100ba8c3c:     	mov	x0, x21
100ba8c40:     	mov	x1, x23
100ba8c44:     	mov	x2, x24
100ba8c48:     	bl	0x100ba7580 <_EXCEPTION_MATCH_BOOL>
100ba8c4c:     	mov	x23, x0
100ba8c50:     	ldr	x8, [x24]
100ba8c54:     	subs	x8, x8, #0x1
100ba8c58:     	str	x8, [x24]
100ba8c5c:     	b.eq	0x100ba8d00 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x48c>
100ba8c60:     	cbz	w23, 0x100ba8d14 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x4a0>
100ba8c64:     	cmn	w23, #0x1
100ba8c68:     	b.ne	0x100ba8df0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x57c>
100ba8c6c:     	ldr	q0, [x21, #0x60]
100ba8c70:     	str	q0, [sp, #0x40]
100ba8c74:     	ldr	x8, [x21, #0x70]
100ba8c78:     	str	x8, [sp, #0x50]
100ba8c7c:     	stp	xzr, xzr, [x21, #0x68]
100ba8c80:     	str	xzr, [x21, #0x60]
100ba8c84:     	mov	w1, #0xb1               ; =177
100ba8c88:     	ldr	q0, [sp, #0x40]
100ba8c8c:     	str	q0, [sp, #0x20]
100ba8c90:     	ldr	x8, [sp, #0x50]
100ba8c94:     	str	x8, [sp, #0x30]
100ba8c98:     	stp	xzr, xzr, [sp, #0x48]
100ba8c9c:     	str	xzr, [sp, #0x40]
100ba8ca0:     	ldr	x0, [x21, #0x140]
100ba8ca4:     	str	x28, [x21, #0x140]
100ba8ca8:     	cbz	x0, 0x100ba8cbc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x448>
100ba8cac:     	ldr	x8, [x0]
100ba8cb0:     	subs	x8, x8, #0x1
100ba8cb4:     	str	x8, [x0]
100ba8cb8:     	b.eq	0x100ba8f2c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x6b8>
100ba8cbc:     	ldr	q0, [sp, #0x20]
100ba8cc0:     	str	q0, [sp, #0x40]
100ba8cc4:     	ldr	x23, [sp, #0x30]
100ba8cc8:     	str	x23, [sp, #0x50]
100ba8ccc:     	cbz	x23, 0x100ba8f54 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x6e0>
100ba8cd0:     	ldr	x8, [x23, #0x18]
100ba8cd4:     	cmp	x8, x22
100ba8cd8:     	b.eq	0x100ba8f90 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x71c>
100ba8cdc:     	mov	x0, x22
100ba8ce0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba8ce4:     	str	x23, [x0, #0x10]
100ba8ce8:     	ldr	x8, [x23]
100ba8cec:     	add	x8, x8, #0x1
100ba8cf0:     	str	x8, [x23]
100ba8cf4:     	ldr	x8, [sp, #0x50]
100ba8cf8:     	cbnz	x8, 0x100ba8f64 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x6f0>
100ba8cfc:     	b	0x100ba8f8c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x718>
100ba8d00:     	ldr	x8, [x24, #0x8]
100ba8d04:     	ldr	x8, [x8, #0x30]
100ba8d08:     	mov	x0, x24
100ba8d0c:     	blr	x8
100ba8d10:     	cbnz	w23, 0x100ba8c64 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x3f0>
100ba8d14:     	ldr	x8, [x21, #0x140]
100ba8d18:     	ldr	x1, [x8, #0x8]
100ba8d1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8d20:     	ldr	x8, [x8, #0xe0]
100ba8d24:     	ldr	x2, [x8]
100ba8d28:     	mov	x0, x21
100ba8d2c:     	bl	0x100ba7580 <_EXCEPTION_MATCH_BOOL>
100ba8d30:     	cbz	w0, 0x100ba9174 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x900>
100ba8d34:     	ldr	x23, [x21, #0x140]
100ba8d38:     	ldr	x8, [x23]
100ba8d3c:     	add	x8, x8, #0x1
100ba8d40:     	str	x8, [x23]
100ba8d44:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8d48:     	ldr	x2, [x8, #0x348]
100ba8d4c:     	mov	x0, x21
100ba8d50:     	mov	x1, x20
100ba8d54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba8d58:     	cbz	x0, 0x100ba9238 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x9c4>
100ba8d5c:     	mov	x24, x0
100ba8d60:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8d64:     	ldr	x26, [x8, #0x550]
100ba8d68:     	mov	x0, x23
100ba8d6c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100ba8d70:     	cbz	x0, 0x100ba91c8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x954>
100ba8d74:     	mov	x25, x0
100ba8d78:     	mov	w8, #0xb4               ; =180
100ba8d7c:     	str	w8, [x22, #0x28]
100ba8d80:     	stp	x19, x26, [sp, #0x60]
100ba8d84:     	str	x0, [sp, #0x70]
100ba8d88:     	add	x2, sp, #0x60
100ba8d8c:     	mov	x0, x21
100ba8d90:     	mov	x1, x24
100ba8d94:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100ba8d98:     	mov	x26, x0
100ba8d9c:     	ldr	x8, [x24]
100ba8da0:     	subs	x8, x8, #0x1
100ba8da4:     	str	x8, [x24]
100ba8da8:     	b.eq	0x100ba9204 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x990>
100ba8dac:     	ldr	x8, [x25]
100ba8db0:     	subs	x8, x8, #0x1
100ba8db4:     	str	x8, [x25]
100ba8db8:     	b.eq	0x100ba9224 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x9b0>
100ba8dbc:     	cbz	x26, 0x100ba9238 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x9c4>
100ba8dc0:     	ldr	x8, [x26]
100ba8dc4:     	subs	x8, x8, #0x1
100ba8dc8:     	str	x8, [x26]
100ba8dcc:     	b.eq	0x100ba92a0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa2c>
100ba8dd0:     	ldr	x8, [x23]
100ba8dd4:     	subs	x8, x8, #0x1
100ba8dd8:     	str	x8, [x23]
100ba8ddc:     	b.eq	0x100ba8e3c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x5c8>
100ba8de0:     	ldr	x25, [x21, #0x140]
100ba8de4:     	str	x28, [x21, #0x140]
100ba8de8:     	cbnz	x25, 0x100ba8e58 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x5e4>
100ba8dec:     	b	0x100ba8e78 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x604>
100ba8df0:     	mov	w8, #0xb2               ; =178
100ba8df4:     	str	w8, [x22, #0x28]
100ba8df8:     	str	x19, [sp, #0x60]
100ba8dfc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba8e00:     	add	x8, x8, #0x348
100ba8e04:     	add	x9, x8, #0x1f8
100ba8e08:     	ldr	q0, [x9]
100ba8e0c:     	stur	q0, [sp, #0x68]
100ba8e10:     	ldr	x2, [x8]
100ba8e14:     	add	x3, sp, #0x60
100ba8e18:     	mov	x0, x21
100ba8e1c:     	mov	x1, x20
100ba8e20:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100ba8e24:     	cbz	x0, 0x100ba91a8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x934>
100ba8e28:     	mov	x23, x0
100ba8e2c:     	ldr	x8, [x0]
100ba8e30:     	subs	x8, x8, #0x1
100ba8e34:     	str	x8, [x0]
100ba8e38:     	b.ne	0x100ba8de0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x56c>
100ba8e3c:     	ldr	x8, [x23, #0x8]
100ba8e40:     	ldr	x8, [x8, #0x30]
100ba8e44:     	mov	x0, x23
100ba8e48:     	blr	x8
100ba8e4c:     	ldr	x25, [x21, #0x140]
100ba8e50:     	str	x28, [x21, #0x140]
100ba8e54:     	cbz	x25, 0x100ba8e78 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x604>
100ba8e58:     	ldr	x8, [x25]
100ba8e5c:     	subs	x8, x8, #0x1
100ba8e60:     	str	x8, [x25]
100ba8e64:     	b.ne	0x100ba8e78 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x604>
100ba8e68:     	ldr	x8, [x25, #0x8]
100ba8e6c:     	ldr	x8, [x8, #0x30]
100ba8e70:     	mov	x0, x25
100ba8e74:     	blr	x8
100ba8e78:     	ldr	x8, [x21, #0x38]
100ba8e7c:     	ldr	x9, [x8, #0x8]
100ba8e80:     	ldp	x21, x9, [x9, #0x28]
100ba8e84:     	str	x9, [x8, #0x8]
100ba8e88:     	mov	w8, #-0x1               ; =-1
100ba8e8c:     	str	w8, [x21, #0x40]
100ba8e90:     	ldr	x0, [x21, #0x10]
100ba8e94:     	cbz	x0, 0x100ba8eb8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x644>
100ba8e98:     	str	xzr, [x21, #0x10]
100ba8e9c:     	ldr	x8, [x0]
100ba8ea0:     	subs	x8, x8, #0x1
100ba8ea4:     	str	x8, [x0]
100ba8ea8:     	b.ne	0x100ba8eb8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x644>
100ba8eac:     	ldr	x8, [x0, #0x8]
100ba8eb0:     	ldr	x8, [x8, #0x30]
100ba8eb4:     	blr	x8
100ba8eb8:     	ldr	x8, [x21]
100ba8ebc:     	subs	x8, x8, #0x1
100ba8ec0:     	str	x8, [x21]
100ba8ec4:     	b.ne	0x100ba8ed8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x664>
100ba8ec8:     	ldr	x8, [x21, #0x8]
100ba8ecc:     	ldr	x8, [x8, #0x30]
100ba8ed0:     	mov	x0, x21
100ba8ed4:     	blr	x8
100ba8ed8:     	str	xzr, [x21, #0x88]
100ba8edc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8ee0:     	ldr	x8, [x8, #0x3a0]
100ba8ee4:     	ldr	x9, [x8]
100ba8ee8:     	add	x9, x9, #0x1
100ba8eec:     	str	x9, [x8]
100ba8ef0:     	ldr	x8, [x20]
100ba8ef4:     	subs	x8, x8, #0x1
100ba8ef8:     	str	x8, [x20]
100ba8efc:     	b.ne	0x100ba8f10 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x69c>
100ba8f00:     	ldr	x8, [x20, #0x8]
100ba8f04:     	ldr	x8, [x8, #0x30]
100ba8f08:     	mov	x0, x20
100ba8f0c:     	blr	x8
100ba8f10:     	ldr	x8, [x19]
100ba8f14:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba8f18:     	ldr	x0, [x0, #0x3a0]
100ba8f1c:     	subs	x8, x8, #0x1
100ba8f20:     	str	x8, [x19]
100ba8f24:     	b.ne	0x100ba90c8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x854>
100ba8f28:     	b	0x100ba90b0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x83c>
100ba8f2c:     	ldr	x8, [x0, #0x8]
100ba8f30:     	ldr	x8, [x8, #0x30]
100ba8f34:     	mov	x23, x1
100ba8f38:     	blr	x8
100ba8f3c:     	mov	x1, x23
100ba8f40:     	ldr	q0, [sp, #0x20]
100ba8f44:     	str	q0, [sp, #0x40]
100ba8f48:     	ldr	x23, [sp, #0x30]
100ba8f4c:     	str	x23, [sp, #0x50]
100ba8f50:     	cbnz	x23, 0x100ba8cd0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x45c>
100ba8f54:     	mov	x0, x22
100ba8f58:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba8f5c:     	ldr	x8, [sp, #0x50]
100ba8f60:     	cbz	x8, 0x100ba8f8c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x718>
100ba8f64:     	ldr	x9, [x8]
100ba8f68:     	subs	x9, x9, #0x1
100ba8f6c:     	str	x9, [x8]
100ba8f70:     	b.ne	0x100ba8f8c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x718>
100ba8f74:     	ldr	x9, [x8, #0x8]
100ba8f78:     	ldr	x9, [x9, #0x30]
100ba8f7c:     	mov	x23, x0
100ba8f80:     	mov	x0, x8
100ba8f84:     	blr	x9
100ba8f88:     	mov	x0, x23
100ba8f8c:     	str	x0, [sp, #0x50]
100ba8f90:     	stp	x19, xzr, [sp, #0x8]
100ba8f94:     	str	x20, [sp]
100ba8f98:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba8f9c:     	add	x1, x1, #0x97d
100ba8fa0:     	mov	x0, x22
100ba8fa4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba8fa8:     	ldr	x0, [x27, #0x230]
100ba8fac:     	cmp	x22, x0
100ba8fb0:     	b.ne	0x100ba8fd4 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x760>
100ba8fb4:     	ldr	x8, [x0]
100ba8fb8:     	subs	x8, x8, #0x1
100ba8fbc:     	str	x8, [x0]
100ba8fc0:     	b.ne	0x100ba8fd0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x75c>
100ba8fc4:     	ldr	x8, [x0, #0x8]
100ba8fc8:     	ldr	x8, [x8, #0x30]
100ba8fcc:     	blr	x8
100ba8fd0:     	str	xzr, [x27, #0x230]
100ba8fd4:     	ldr	x8, [x21, #0x38]
100ba8fd8:     	ldr	x9, [x8, #0x8]
100ba8fdc:     	ldp	x22, x9, [x9, #0x28]
100ba8fe0:     	str	x9, [x8, #0x8]
100ba8fe4:     	mov	w8, #-0x1               ; =-1
100ba8fe8:     	str	w8, [x22, #0x40]
100ba8fec:     	ldr	x0, [x22, #0x10]
100ba8ff0:     	cbz	x0, 0x100ba9008 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x794>
100ba8ff4:     	str	xzr, [x22, #0x10]
100ba8ff8:     	ldr	x8, [x0]
100ba8ffc:     	subs	x8, x8, #0x1
100ba9000:     	str	x8, [x0]
100ba9004:     	b.eq	0x100ba9100 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x88c>
100ba9008:     	ldr	x8, [x22]
100ba900c:     	subs	x8, x8, #0x1
100ba9010:     	str	x8, [x22]
100ba9014:     	b.eq	0x100ba911c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x8a8>
100ba9018:     	str	xzr, [x22, #0x88]
100ba901c:     	ldr	x8, [x20]
100ba9020:     	subs	x8, x8, #0x1
100ba9024:     	str	x8, [x20]
100ba9028:     	b.eq	0x100ba9140 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x8cc>
100ba902c:     	ldr	x8, [x19]
100ba9030:     	subs	x8, x8, #0x1
100ba9034:     	str	x8, [x19]
100ba9038:     	b.eq	0x100ba9160 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x8ec>
100ba903c:     	ldr	x8, [sp, #0x50]
100ba9040:     	ldp	x0, x20, [x21, #0x60]
100ba9044:     	ldr	x19, [x21, #0x70]
100ba9048:     	ldr	q0, [sp, #0x40]
100ba904c:     	str	q0, [x21, #0x60]
100ba9050:     	str	x8, [x21, #0x70]
100ba9054:     	cbz	x0, 0x100ba9074 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x800>
100ba9058:     	ldr	x8, [x0]
100ba905c:     	subs	x8, x8, #0x1
100ba9060:     	str	x8, [x0]
100ba9064:     	b.ne	0x100ba9074 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x800>
100ba9068:     	ldr	x8, [x0, #0x8]
100ba906c:     	ldr	x8, [x8, #0x30]
100ba9070:     	blr	x8
100ba9074:     	cbz	x20, 0x100ba9098 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x824>
100ba9078:     	ldr	x8, [x20]
100ba907c:     	subs	x8, x8, #0x1
100ba9080:     	str	x8, [x20]
100ba9084:     	b.ne	0x100ba9098 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x824>
100ba9088:     	ldr	x8, [x20, #0x8]
100ba908c:     	ldr	x8, [x8, #0x30]
100ba9090:     	mov	x0, x20
100ba9094:     	blr	x8
100ba9098:     	mov	x0, #0x0                ; =0
100ba909c:     	cbz	x19, 0x100ba90c8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x854>
100ba90a0:     	ldr	x8, [x19]
100ba90a4:     	subs	x8, x8, #0x1
100ba90a8:     	str	x8, [x19]
100ba90ac:     	b.ne	0x100ba90c8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x854>
100ba90b0:     	ldr	x8, [x19, #0x8]
100ba90b4:     	ldr	x8, [x8, #0x30]
100ba90b8:     	mov	x20, x0
100ba90bc:     	mov	x0, x19
100ba90c0:     	blr	x8
100ba90c4:     	mov	x0, x20
100ba90c8:     	ldur	x8, [x29, #-0x60]
100ba90cc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba90d0:     	ldr	x9, [x9, #0x10]
100ba90d4:     	ldr	x9, [x9]
100ba90d8:     	cmp	x9, x8
100ba90dc:     	b.ne	0x100ba9330 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xabc>
100ba90e0:     	ldp	x29, x30, [sp, #0x100]
100ba90e4:     	ldp	x20, x19, [sp, #0xf0]
100ba90e8:     	ldp	x22, x21, [sp, #0xe0]
100ba90ec:     	ldp	x24, x23, [sp, #0xd0]
100ba90f0:     	ldp	x26, x25, [sp, #0xc0]
100ba90f4:     	ldp	x28, x27, [sp, #0xb0]
100ba90f8:     	add	sp, sp, #0x110
100ba90fc:     	ret
100ba9100:     	ldr	x8, [x0, #0x8]
100ba9104:     	ldr	x8, [x8, #0x30]
100ba9108:     	blr	x8
100ba910c:     	ldr	x8, [x22]
100ba9110:     	subs	x8, x8, #0x1
100ba9114:     	str	x8, [x22]
100ba9118:     	b.ne	0x100ba9018 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x7a4>
100ba911c:     	ldr	x8, [x22, #0x8]
100ba9120:     	ldr	x8, [x8, #0x30]
100ba9124:     	mov	x0, x22
100ba9128:     	blr	x8
100ba912c:     	str	xzr, [x22, #0x88]
100ba9130:     	ldr	x8, [x20]
100ba9134:     	subs	x8, x8, #0x1
100ba9138:     	str	x8, [x20]
100ba913c:     	b.ne	0x100ba902c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x7b8>
100ba9140:     	ldr	x8, [x20, #0x8]
100ba9144:     	ldr	x8, [x8, #0x30]
100ba9148:     	mov	x0, x20
100ba914c:     	blr	x8
100ba9150:     	ldr	x8, [x19]
100ba9154:     	subs	x8, x8, #0x1
100ba9158:     	str	x8, [x19]
100ba915c:     	b.ne	0x100ba903c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x7c8>
100ba9160:     	ldr	x8, [x19, #0x8]
100ba9164:     	ldr	x8, [x8, #0x30]
100ba9168:     	mov	x0, x19
100ba916c:     	blr	x8
100ba9170:     	b	0x100ba903c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x7c8>
100ba9174:     	add	x1, sp, #0x40
100ba9178:     	mov	x0, x21
100ba917c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100ba9180:     	tbz	w0, #0x0, 0x100ba9320 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xaac>
100ba9184:     	mov	w1, #0x0                ; =0
100ba9188:     	ldr	x8, [sp, #0x50]
100ba918c:     	cbz	x8, 0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba9190:     	ldr	x9, [x8, #0x18]
100ba9194:     	cmp	x9, x22
100ba9198:     	b.ne	0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba919c:     	ldr	w8, [x8, #0x24]
100ba91a0:     	str	w8, [x22, #0x28]
100ba91a4:     	b	0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba91a8:     	ldr	q0, [x21, #0x60]
100ba91ac:     	str	q0, [sp, #0x40]
100ba91b0:     	ldr	x8, [x21, #0x70]
100ba91b4:     	str	x8, [sp, #0x50]
100ba91b8:     	stp	xzr, xzr, [x21, #0x68]
100ba91bc:     	str	xzr, [x21, #0x60]
100ba91c0:     	mov	w1, #0xb2               ; =178
100ba91c4:     	b	0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba91c8:     	ldr	q0, [x21, #0x60]
100ba91cc:     	str	q0, [sp, #0x40]
100ba91d0:     	ldr	x8, [x21, #0x70]
100ba91d4:     	str	x8, [sp, #0x50]
100ba91d8:     	stp	xzr, xzr, [x21, #0x68]
100ba91dc:     	str	xzr, [x21, #0x60]
100ba91e0:     	ldr	x8, [x24]
100ba91e4:     	subs	x8, x8, #0x1
100ba91e8:     	str	x8, [x24]
100ba91ec:     	b.ne	0x100ba9250 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x9dc>
100ba91f0:     	ldr	x8, [x24, #0x8]
100ba91f4:     	ldr	x8, [x8, #0x30]
100ba91f8:     	mov	x0, x24
100ba91fc:     	blr	x8
100ba9200:     	b	0x100ba9250 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x9dc>
100ba9204:     	ldr	x8, [x24, #0x8]
100ba9208:     	ldr	x8, [x8, #0x30]
100ba920c:     	mov	x0, x24
100ba9210:     	blr	x8
100ba9214:     	ldr	x8, [x25]
100ba9218:     	subs	x8, x8, #0x1
100ba921c:     	str	x8, [x25]
100ba9220:     	b.ne	0x100ba8dbc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x548>
100ba9224:     	ldr	x8, [x25, #0x8]
100ba9228:     	ldr	x8, [x8, #0x30]
100ba922c:     	mov	x0, x25
100ba9230:     	blr	x8
100ba9234:     	cbnz	x26, 0x100ba8dc0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x54c>
100ba9238:     	ldr	q0, [x21, #0x60]
100ba923c:     	str	q0, [sp, #0x40]
100ba9240:     	ldr	x8, [x21, #0x70]
100ba9244:     	str	x8, [sp, #0x50]
100ba9248:     	stp	xzr, xzr, [x21, #0x68]
100ba924c:     	str	xzr, [x21, #0x60]
100ba9250:     	ldr	q0, [sp, #0x40]
100ba9254:     	str	q0, [sp, #0x60]
100ba9258:     	ldr	x8, [sp, #0x50]
100ba925c:     	str	x8, [sp, #0x70]
100ba9260:     	stp	xzr, xzr, [sp, #0x48]
100ba9264:     	str	xzr, [sp, #0x40]
100ba9268:     	ldr	x8, [x23]
100ba926c:     	subs	x8, x8, #0x1
100ba9270:     	str	x8, [x23]
100ba9274:     	b.ne	0x100ba9288 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa14>
100ba9278:     	ldr	x8, [x23, #0x8]
100ba927c:     	ldr	x8, [x8, #0x30]
100ba9280:     	mov	x0, x23
100ba9284:     	blr	x8
100ba9288:     	ldr	q0, [sp, #0x60]
100ba928c:     	str	q0, [sp, #0x40]
100ba9290:     	ldr	x8, [sp, #0x70]
100ba9294:     	str	x8, [sp, #0x50]
100ba9298:     	mov	w1, #0xb4               ; =180
100ba929c:     	b	0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba92a0:     	ldr	x8, [x26, #0x8]
100ba92a4:     	ldr	x8, [x8, #0x30]
100ba92a8:     	mov	x0, x26
100ba92ac:     	blr	x8
100ba92b0:     	ldr	x8, [x23]
100ba92b4:     	subs	x8, x8, #0x1
100ba92b8:     	str	x8, [x23]
100ba92bc:     	b.ne	0x100ba8de0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x56c>
100ba92c0:     	b	0x100ba8e3c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x5c8>
100ba92c4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba92c8:     	ldr	x1, [x8, #0x530]
100ba92cc:     	bl	0x100ba09fc <_GET_STRING_DICT_VALUE>
100ba92d0:     	mov	x1, x0
100ba92d4:     	b	0x100ba9300 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa8c>
100ba92d8:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba92dc:     	add	x26, x26, #0x238
100ba92e0:     	ldr	x1, [x26, #0x2f8]
100ba92e4:     	ldr	x2, [x1, #0x18]
100ba92e8:     	mov	x0, x24
100ba92ec:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ba92f0:     	str	x0, [x26]
100ba92f4:     	tbnz	x0, #0x3f, 0x100ba9304 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0xa90>
100ba92f8:     	add	x8, x25, x0, lsl #4
100ba92fc:     	ldr	x1, [x8, #0x8]
100ba9300:     	cbnz	x1, 0x100ba8c24 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x3b0>
100ba9304:     	add	x1, sp, #0x40
100ba9308:     	add	x2, sp, #0x60
100ba930c:     	mov	x0, x21
100ba9310:     	bl	0x1024b564c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1>
100ba9314:     	tbnz	w0, #0x0, 0x100ba8c84 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x410>
100ba9318:     	ldr	x1, [sp, #0x60]
100ba931c:     	b	0x100ba8c24 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x3b0>
100ba9320:     	mov	w1, #0xaf               ; =175
100ba9324:     	ldr	x8, [sp, #0x50]
100ba9328:     	cbnz	x8, 0x100ba9190 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x91c>
100ba932c:     	b	0x100ba8c88 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply+0x414>
100ba9330:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba9334 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head>:
100ba9334:     	sub	sp, sp, #0xa0
100ba9338:     	stp	x26, x25, [sp, #0x50]
100ba933c:     	stp	x24, x23, [sp, #0x60]
100ba9340:     	stp	x22, x21, [sp, #0x70]
100ba9344:     	stp	x20, x19, [sp, #0x80]
100ba9348:     	stp	x29, x30, [sp, #0x90]
100ba934c:     	add	x29, sp, #0x90
100ba9350:     	mov	x22, x0
100ba9354:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9358:     	ldr	x8, [x8, #0x10]
100ba935c:     	ldr	x8, [x8]
100ba9360:     	str	x8, [sp, #0x48]
100ba9364:     	ldp	x21, x20, [x2]
100ba9368:     	ldr	x19, [x2, #0x10]
100ba936c:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9370:     	ldr	x23, [x26, #0x240]
100ba9374:     	cbz	x23, 0x100ba93b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x80>
100ba9378:     	ldr	x8, [x23]
100ba937c:     	cmp	x8, #0x2
100ba9380:     	b.lt	0x100ba9390 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x5c>
100ba9384:     	sub	x8, x8, #0x1
100ba9388:     	str	x8, [x23]
100ba938c:     	b	0x100ba93b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x80>
100ba9390:     	ldr	x9, [x23, #0x10]
100ba9394:     	cbz	x9, 0x100ba93dc <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0xa8>
100ba9398:     	subs	x8, x8, #0x1
100ba939c:     	str	x8, [x23]
100ba93a0:     	b.ne	0x100ba93b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x80>
100ba93a4:     	ldr	x8, [x23, #0x8]
100ba93a8:     	ldr	x8, [x8, #0x30]
100ba93ac:     	mov	x0, x23
100ba93b0:     	blr	x8
100ba93b4:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba93b8:     	add	x24, x24, #0x198
100ba93bc:     	ldr	x1, [x24]
100ba93c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba93c4:     	ldr	x2, [x8, #0xc80]
100ba93c8:     	mov	x0, x22
100ba93cc:     	mov	w3, #0x18               ; =24
100ba93d0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba93d4:     	mov	x23, x0
100ba93d8:     	str	x0, [x24, #0xa8]
100ba93dc:     	ldr	x9, [x22, #0x38]
100ba93e0:     	add	x10, x23, #0x58
100ba93e4:     	ldr	x8, [x9, #0x8]
100ba93e8:     	str	x8, [x23, #0x88]
100ba93ec:     	str	x10, [x9, #0x8]
100ba93f0:     	cbz	x8, 0x100ba943c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x108>
100ba93f4:     	ldrb	w9, [x8, #0x45]
100ba93f8:     	cmp	w9, #0x1
100ba93fc:     	b.eq	0x100ba941c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0xe8>
100ba9400:     	ldr	x9, [x8, #0x38]
100ba9404:     	ldr	x10, [x8, #0x20]
100ba9408:     	ldrsw	x11, [x10, #0xa8]
100ba940c:     	add	x10, x10, x11, lsl #1
100ba9410:     	add	x10, x10, #0xb8
100ba9414:     	cmp	x9, x10
100ba9418:     	b.lo	0x100ba943c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x108>
100ba941c:     	ldr	x9, [x23, #0x80]
100ba9420:     	cbz	x9, 0x100ba943c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x108>
100ba9424:     	ldr	x8, [x8, #0x28]
100ba9428:     	str	x8, [x9, #0x10]
100ba942c:     	cbz	x8, 0x100ba943c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x108>
100ba9430:     	ldr	x9, [x8]
100ba9434:     	add	x9, x9, #0x1
100ba9438:     	str	x9, [x8]
100ba943c:     	str	wzr, [x23, #0x40]
100ba9440:     	ldr	x8, [x23]
100ba9444:     	add	x8, x8, #0x1
100ba9448:     	str	x8, [x23]
100ba944c:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9450:     	ldr	x2, [x25, #0x380]
100ba9454:     	mov	x0, x22
100ba9458:     	mov	x1, x21
100ba945c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba9460:     	cbz	x0, 0x100ba9648 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x314>
100ba9464:     	ldr	x8, [x0]
100ba9468:     	subs	x8, x8, #0x1
100ba946c:     	str	x8, [x0]
100ba9470:     	b.eq	0x100ba94cc <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x198>
100ba9474:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9478:     	ldr	x8, [x8, #0x388]
100ba947c:     	cmp	x0, x8
100ba9480:     	b.eq	0x100ba94ec <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x1b8>
100ba9484:     	ldr	x2, [x25, #0x380]
100ba9488:     	mov	x0, x22
100ba948c:     	mov	x1, x21
100ba9490:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba9494:     	cbz	x0, 0x100ba9648 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x314>
100ba9498:     	mov	x24, x0
100ba949c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba94a0:     	ldr	x2, [x8, #0x3a0]
100ba94a4:     	mov	x0, x22
100ba94a8:     	mov	x1, x24
100ba94ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba94b0:     	mov	x25, x0
100ba94b4:     	ldr	x8, [x24]
100ba94b8:     	subs	x8, x8, #0x1
100ba94bc:     	str	x8, [x24]
100ba94c0:     	b.eq	0x100ba9504 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x1d0>
100ba94c4:     	cbnz	x25, 0x100ba9518 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x1e4>
100ba94c8:     	b	0x100ba9648 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x314>
100ba94cc:     	ldr	x8, [x0, #0x8]
100ba94d0:     	ldr	x8, [x8, #0x30]
100ba94d4:     	mov	x24, x0
100ba94d8:     	blr	x8
100ba94dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba94e0:     	ldr	x8, [x8, #0x388]
100ba94e4:     	cmp	x24, x8
100ba94e8:     	b.ne	0x100ba9484 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x150>
100ba94ec:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba94f0:     	ldr	x24, [x24, #0x380]
100ba94f4:     	ldr	x8, [x24]
100ba94f8:     	add	x8, x8, #0x1
100ba94fc:     	str	x8, [x24]
100ba9500:     	b	0x100ba9554 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x220>
100ba9504:     	ldr	x8, [x24, #0x8]
100ba9508:     	ldr	x8, [x8, #0x30]
100ba950c:     	mov	x0, x24
100ba9510:     	blr	x8
100ba9514:     	cbz	x25, 0x100ba9648 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x314>
100ba9518:     	mov	w8, #0xb8               ; =184
100ba951c:     	str	w8, [x23, #0x28]
100ba9520:     	stp	x20, x19, [sp, #0x38]
100ba9524:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9528:     	ldr	x2, [x8, #0x558]
100ba952c:     	add	x3, sp, #0x38
100ba9530:     	mov	x0, x22
100ba9534:     	mov	x1, x25
100ba9538:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba953c:     	mov	x24, x0
100ba9540:     	ldr	x8, [x25]
100ba9544:     	subs	x8, x8, #0x1
100ba9548:     	str	x8, [x25]
100ba954c:     	b.eq	0x100ba9634 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x300>
100ba9550:     	cbz	x24, 0x100ba9648 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x314>
100ba9554:     	ldr	x8, [x22, #0x38]
100ba9558:     	ldr	x9, [x8, #0x8]
100ba955c:     	ldp	x22, x9, [x9, #0x28]
100ba9560:     	str	x9, [x8, #0x8]
100ba9564:     	mov	w8, #-0x1               ; =-1
100ba9568:     	str	w8, [x22, #0x40]
100ba956c:     	ldr	x0, [x22, #0x10]
100ba9570:     	cbz	x0, 0x100ba9588 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x254>
100ba9574:     	str	xzr, [x22, #0x10]
100ba9578:     	ldr	x8, [x0]
100ba957c:     	subs	x8, x8, #0x1
100ba9580:     	str	x8, [x0]
100ba9584:     	b.eq	0x100ba95c0 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x28c>
100ba9588:     	ldr	x8, [x22]
100ba958c:     	subs	x8, x8, #0x1
100ba9590:     	str	x8, [x22]
100ba9594:     	b.eq	0x100ba95dc <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x2a8>
100ba9598:     	str	xzr, [x22, #0x88]
100ba959c:     	ldr	x8, [x21]
100ba95a0:     	subs	x8, x8, #0x1
100ba95a4:     	str	x8, [x21]
100ba95a8:     	b.eq	0x100ba9600 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x2cc>
100ba95ac:     	ldr	x8, [x20]
100ba95b0:     	subs	x8, x8, #0x1
100ba95b4:     	str	x8, [x20]
100ba95b8:     	b.ne	0x100ba987c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x548>
100ba95bc:     	b	0x100ba9620 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x2ec>
100ba95c0:     	ldr	x8, [x0, #0x8]
100ba95c4:     	ldr	x8, [x8, #0x30]
100ba95c8:     	blr	x8
100ba95cc:     	ldr	x8, [x22]
100ba95d0:     	subs	x8, x8, #0x1
100ba95d4:     	str	x8, [x22]
100ba95d8:     	b.ne	0x100ba9598 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x264>
100ba95dc:     	ldr	x8, [x22, #0x8]
100ba95e0:     	ldr	x8, [x8, #0x30]
100ba95e4:     	mov	x0, x22
100ba95e8:     	blr	x8
100ba95ec:     	str	xzr, [x22, #0x88]
100ba95f0:     	ldr	x8, [x21]
100ba95f4:     	subs	x8, x8, #0x1
100ba95f8:     	str	x8, [x21]
100ba95fc:     	b.ne	0x100ba95ac <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x278>
100ba9600:     	ldr	x8, [x21, #0x8]
100ba9604:     	ldr	x8, [x8, #0x30]
100ba9608:     	mov	x0, x21
100ba960c:     	blr	x8
100ba9610:     	ldr	x8, [x20]
100ba9614:     	subs	x8, x8, #0x1
100ba9618:     	str	x8, [x20]
100ba961c:     	b.ne	0x100ba987c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x548>
100ba9620:     	ldr	x8, [x20, #0x8]
100ba9624:     	ldr	x8, [x8, #0x30]
100ba9628:     	mov	x0, x20
100ba962c:     	blr	x8
100ba9630:     	b	0x100ba987c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x548>
100ba9634:     	ldr	x8, [x25, #0x8]
100ba9638:     	ldr	x8, [x8, #0x30]
100ba963c:     	mov	x0, x25
100ba9640:     	blr	x8
100ba9644:     	cbnz	x24, 0x100ba9554 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x220>
100ba9648:     	ldr	q0, [x22, #0x60]
100ba964c:     	str	q0, [sp, #0x20]
100ba9650:     	ldr	x25, [x22, #0x70]
100ba9654:     	stp	xzr, xzr, [x22, #0x68]
100ba9658:     	str	xzr, [x22, #0x60]
100ba965c:     	cbz	x25, 0x100ba969c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x368>
100ba9660:     	ldr	x8, [x25, #0x18]
100ba9664:     	cmp	x8, x23
100ba9668:     	b.eq	0x100ba96b0 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x37c>
100ba966c:     	mov	x0, x23
100ba9670:     	mov	w1, #0xb8               ; =184
100ba9674:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba9678:     	mov	x24, x0
100ba967c:     	str	x25, [x0, #0x10]
100ba9680:     	ldr	x8, [x25]
100ba9684:     	cbnz	x8, 0x100ba96b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x380>
100ba9688:     	ldr	x8, [x25, #0x8]
100ba968c:     	ldr	x8, [x8, #0x30]
100ba9690:     	mov	x0, x25
100ba9694:     	blr	x8
100ba9698:     	b	0x100ba96b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x380>
100ba969c:     	mov	x0, x23
100ba96a0:     	mov	w1, #0xb8               ; =184
100ba96a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba96a8:     	mov	x24, x0
100ba96ac:     	b	0x100ba96b4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x380>
100ba96b0:     	mov	x24, x25
100ba96b4:     	stp	x20, x19, [sp, #0x8]
100ba96b8:     	str	x21, [sp]
100ba96bc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ba96c0:     	add	x1, x1, #0x97d
100ba96c4:     	mov	x0, x23
100ba96c8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba96cc:     	ldr	x0, [x26, #0x240]
100ba96d0:     	cmp	x23, x0
100ba96d4:     	b.ne	0x100ba96f8 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x3c4>
100ba96d8:     	ldr	x8, [x0]
100ba96dc:     	subs	x8, x8, #0x1
100ba96e0:     	str	x8, [x0]
100ba96e4:     	b.ne	0x100ba96f4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x3c0>
100ba96e8:     	ldr	x8, [x0, #0x8]
100ba96ec:     	ldr	x8, [x8, #0x30]
100ba96f0:     	blr	x8
100ba96f4:     	str	xzr, [x26, #0x240]
100ba96f8:     	ldr	x8, [x22, #0x38]
100ba96fc:     	ldr	x9, [x8, #0x8]
100ba9700:     	ldp	x23, x9, [x9, #0x28]
100ba9704:     	str	x9, [x8, #0x8]
100ba9708:     	mov	w8, #-0x1               ; =-1
100ba970c:     	str	w8, [x23, #0x40]
100ba9710:     	ldr	x0, [x23, #0x10]
100ba9714:     	cbz	x0, 0x100ba972c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x3f8>
100ba9718:     	str	xzr, [x23, #0x10]
100ba971c:     	ldr	x8, [x0]
100ba9720:     	subs	x8, x8, #0x1
100ba9724:     	str	x8, [x0]
100ba9728:     	b.eq	0x100ba978c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x458>
100ba972c:     	ldr	x8, [x23]
100ba9730:     	subs	x8, x8, #0x1
100ba9734:     	str	x8, [x23]
100ba9738:     	b.eq	0x100ba97a8 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x474>
100ba973c:     	str	xzr, [x23, #0x88]
100ba9740:     	ldr	x8, [x21]
100ba9744:     	subs	x8, x8, #0x1
100ba9748:     	str	x8, [x21]
100ba974c:     	b.eq	0x100ba97cc <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x498>
100ba9750:     	ldr	x8, [x20]
100ba9754:     	subs	x8, x8, #0x1
100ba9758:     	str	x8, [x20]
100ba975c:     	b.eq	0x100ba97ec <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x4b8>
100ba9760:     	ldr	x8, [x19]
100ba9764:     	subs	x8, x8, #0x1
100ba9768:     	str	x8, [x19]
100ba976c:     	b.eq	0x100ba980c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x4d8>
100ba9770:     	ldp	x0, x20, [x22, #0x60]
100ba9774:     	ldr	x19, [x22, #0x70]
100ba9778:     	ldr	q0, [sp, #0x20]
100ba977c:     	str	q0, [x22, #0x60]
100ba9780:     	str	x24, [x22, #0x70]
100ba9784:     	cbnz	x0, 0x100ba9834 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x500>
100ba9788:     	b	0x100ba9850 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x51c>
100ba978c:     	ldr	x8, [x0, #0x8]
100ba9790:     	ldr	x8, [x8, #0x30]
100ba9794:     	blr	x8
100ba9798:     	ldr	x8, [x23]
100ba979c:     	subs	x8, x8, #0x1
100ba97a0:     	str	x8, [x23]
100ba97a4:     	b.ne	0x100ba973c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x408>
100ba97a8:     	ldr	x8, [x23, #0x8]
100ba97ac:     	ldr	x8, [x8, #0x30]
100ba97b0:     	mov	x0, x23
100ba97b4:     	blr	x8
100ba97b8:     	str	xzr, [x23, #0x88]
100ba97bc:     	ldr	x8, [x21]
100ba97c0:     	subs	x8, x8, #0x1
100ba97c4:     	str	x8, [x21]
100ba97c8:     	b.ne	0x100ba9750 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x41c>
100ba97cc:     	ldr	x8, [x21, #0x8]
100ba97d0:     	ldr	x8, [x8, #0x30]
100ba97d4:     	mov	x0, x21
100ba97d8:     	blr	x8
100ba97dc:     	ldr	x8, [x20]
100ba97e0:     	subs	x8, x8, #0x1
100ba97e4:     	str	x8, [x20]
100ba97e8:     	b.ne	0x100ba9760 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x42c>
100ba97ec:     	ldr	x8, [x20, #0x8]
100ba97f0:     	ldr	x8, [x8, #0x30]
100ba97f4:     	mov	x0, x20
100ba97f8:     	blr	x8
100ba97fc:     	ldr	x8, [x19]
100ba9800:     	subs	x8, x8, #0x1
100ba9804:     	str	x8, [x19]
100ba9808:     	b.ne	0x100ba9770 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x43c>
100ba980c:     	ldr	x8, [x19, #0x8]
100ba9810:     	ldr	x8, [x8, #0x30]
100ba9814:     	mov	x0, x19
100ba9818:     	blr	x8
100ba981c:     	ldp	x0, x20, [x22, #0x60]
100ba9820:     	ldr	x19, [x22, #0x70]
100ba9824:     	ldr	q0, [sp, #0x20]
100ba9828:     	str	q0, [x22, #0x60]
100ba982c:     	str	x24, [x22, #0x70]
100ba9830:     	cbz	x0, 0x100ba9850 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x51c>
100ba9834:     	ldr	x8, [x0]
100ba9838:     	subs	x8, x8, #0x1
100ba983c:     	str	x8, [x0]
100ba9840:     	b.ne	0x100ba9850 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x51c>
100ba9844:     	ldr	x8, [x0, #0x8]
100ba9848:     	ldr	x8, [x8, #0x30]
100ba984c:     	blr	x8
100ba9850:     	cbz	x20, 0x100ba9874 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x540>
100ba9854:     	ldr	x8, [x20]
100ba9858:     	subs	x8, x8, #0x1
100ba985c:     	str	x8, [x20]
100ba9860:     	b.ne	0x100ba9874 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x540>
100ba9864:     	ldr	x8, [x20, #0x8]
100ba9868:     	ldr	x8, [x8, #0x30]
100ba986c:     	mov	x0, x20
100ba9870:     	blr	x8
100ba9874:     	mov	x24, #0x0               ; =0
100ba9878:     	cbz	x19, 0x100ba989c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x568>
100ba987c:     	ldr	x8, [x19]
100ba9880:     	subs	x8, x8, #0x1
100ba9884:     	str	x8, [x19]
100ba9888:     	b.ne	0x100ba989c <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x568>
100ba988c:     	ldr	x8, [x19, #0x8]
100ba9890:     	ldr	x8, [x8, #0x30]
100ba9894:     	mov	x0, x19
100ba9898:     	blr	x8
100ba989c:     	ldr	x8, [sp, #0x48]
100ba98a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba98a4:     	ldr	x9, [x9, #0x10]
100ba98a8:     	ldr	x9, [x9]
100ba98ac:     	cmp	x9, x8
100ba98b0:     	b.ne	0x100ba98d4 <_impl_backend$services$http_route_dispatcher$$$function__9_handle_head+0x5a0>
100ba98b4:     	mov	x0, x24
100ba98b8:     	ldp	x29, x30, [sp, #0x90]
100ba98bc:     	ldp	x20, x19, [sp, #0x80]
100ba98c0:     	ldp	x22, x21, [sp, #0x70]
100ba98c4:     	ldp	x24, x23, [sp, #0x60]
100ba98c8:     	ldp	x26, x25, [sp, #0x50]
100ba98cc:     	add	sp, sp, #0xa0
100ba98d0:     	ret
100ba98d4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100ba98d8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get>:
100ba98d8:     	sub	sp, sp, #0x1d0
100ba98dc:     	stp	x28, x27, [sp, #0x170]
100ba98e0:     	stp	x26, x25, [sp, #0x180]
100ba98e4:     	stp	x24, x23, [sp, #0x190]
100ba98e8:     	stp	x22, x21, [sp, #0x1a0]
100ba98ec:     	stp	x20, x19, [sp, #0x1b0]
100ba98f0:     	stp	x29, x30, [sp, #0x1c0]
100ba98f4:     	add	x29, sp, #0x1c0
100ba98f8:     	mov	x22, x0
100ba98fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9900:     	ldr	x8, [x8, #0x10]
100ba9904:     	ldr	x8, [x8]
100ba9908:     	stur	x8, [x29, #-0x60]
100ba990c:     	ldp	x23, x24, [x2]
100ba9910:     	ldr	x19, [x2, #0x10]
100ba9914:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9918:     	ldr	x25, [x8, #0x248]
100ba991c:     	cbz	x25, 0x100ba995c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x84>
100ba9920:     	ldr	x8, [x25]
100ba9924:     	cmp	x8, #0x2
100ba9928:     	b.lt	0x100ba9938 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x60>
100ba992c:     	sub	x8, x8, #0x1
100ba9930:     	str	x8, [x25]
100ba9934:     	b	0x100ba995c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x84>
100ba9938:     	ldr	x9, [x25, #0x10]
100ba993c:     	cbz	x9, 0x100ba9984 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xac>
100ba9940:     	subs	x8, x8, #0x1
100ba9944:     	str	x8, [x25]
100ba9948:     	b.ne	0x100ba995c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x84>
100ba994c:     	ldr	x8, [x25, #0x8]
100ba9950:     	ldr	x8, [x8, #0x30]
100ba9954:     	mov	x0, x25
100ba9958:     	blr	x8
100ba995c:     	adrp	x20, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9960:     	add	x20, x20, #0x190
100ba9964:     	ldr	x1, [x20]
100ba9968:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ba996c:     	ldr	x2, [x8, #0xc80]
100ba9970:     	mov	x0, x22
100ba9974:     	mov	w3, #0xa8               ; =168
100ba9978:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ba997c:     	mov	x25, x0
100ba9980:     	str	x0, [x20, #0xb8]
100ba9984:     	ldr	x9, [x22, #0x38]
100ba9988:     	add	x10, x25, #0x58
100ba998c:     	ldr	x8, [x9, #0x8]
100ba9990:     	str	x8, [x25, #0x88]
100ba9994:     	str	x10, [x9, #0x8]
100ba9998:     	cbz	x8, 0x100ba99e4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x10c>
100ba999c:     	ldrb	w9, [x8, #0x45]
100ba99a0:     	cmp	w9, #0x1
100ba99a4:     	b.eq	0x100ba99c4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xec>
100ba99a8:     	ldr	x9, [x8, #0x38]
100ba99ac:     	ldr	x10, [x8, #0x20]
100ba99b0:     	ldrsw	x11, [x10, #0xa8]
100ba99b4:     	add	x10, x10, x11, lsl #1
100ba99b8:     	add	x10, x10, #0xb8
100ba99bc:     	cmp	x9, x10
100ba99c0:     	b.lo	0x100ba99e4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x10c>
100ba99c4:     	ldr	x9, [x25, #0x80]
100ba99c8:     	cbz	x9, 0x100ba99e4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x10c>
100ba99cc:     	ldr	x8, [x8, #0x28]
100ba99d0:     	str	x8, [x9, #0x10]
100ba99d4:     	cbz	x8, 0x100ba99e4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x10c>
100ba99d8:     	ldr	x9, [x8]
100ba99dc:     	add	x9, x9, #0x1
100ba99e0:     	str	x9, [x8]
100ba99e4:     	str	wzr, [x25, #0x40]
100ba99e8:     	ldr	x8, [x25]
100ba99ec:     	add	x8, x8, #0x1
100ba99f0:     	str	x8, [x25]
100ba99f4:     	adrp	x21, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba99f8:     	ldr	x2, [x21, #0x380]
100ba99fc:     	mov	x0, x22
100ba9a00:     	mov	x1, x23
100ba9a04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba9a08:     	stp	x24, x23, [x29, #-0x80]
100ba9a0c:     	stp	x19, x22, [x29, #-0x90]
100ba9a10:     	cbz	x0, 0x100ba9aa0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1c8>
100ba9a14:     	ldr	x8, [x0]
100ba9a18:     	subs	x8, x8, #0x1
100ba9a1c:     	str	x8, [x0]
100ba9a20:     	b.eq	0x100ba9a38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x160>
100ba9a24:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9a28:     	ldr	x28, [x28, #0x388]
100ba9a2c:     	cmp	x0, x28
100ba9a30:     	b.ne	0x100ba9a58 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x180>
100ba9a34:     	b	0x100baa298 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9c0>
100ba9a38:     	ldr	x8, [x0, #0x8]
100ba9a3c:     	ldr	x8, [x8, #0x30]
100ba9a40:     	mov	x20, x0
100ba9a44:     	blr	x8
100ba9a48:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9a4c:     	ldr	x28, [x28, #0x388]
100ba9a50:     	cmp	x20, x28
100ba9a54:     	b.eq	0x100baa298 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9c0>
100ba9a58:     	ldr	x2, [x21, #0x380]
100ba9a5c:     	mov	x0, x22
100ba9a60:     	mov	x1, x23
100ba9a64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba9a68:     	cbz	x0, 0x100ba9aa0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1c8>
100ba9a6c:     	mov	x20, x0
100ba9a70:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9a74:     	ldr	x2, [x8, #0x3a0]
100ba9a78:     	mov	x0, x22
100ba9a7c:     	mov	x1, x20
100ba9a80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ba9a84:     	mov	x21, x0
100ba9a88:     	ldr	x8, [x20]
100ba9a8c:     	subs	x8, x8, #0x1
100ba9a90:     	str	x8, [x20]
100ba9a94:     	b.eq	0x100ba9ac8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1f0>
100ba9a98:     	cbnz	x21, 0x100ba9adc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x204>
100ba9a9c:     	b	0x100ba9b7c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a4>
100ba9aa0:     	mov	x14, #0x0               ; =0
100ba9aa4:     	mov	x2, #0x0                ; =0
100ba9aa8:     	mov	x15, #0x0               ; =0
100ba9aac:     	mov	x27, #0x0               ; =0
100ba9ab0:     	mov	x13, #0x0               ; =0
100ba9ab4:     	mov	x26, #0x0               ; =0
100ba9ab8:     	mov	x24, #0x0               ; =0
100ba9abc:     	mov	x16, #0x0               ; =0
100ba9ac0:     	mov	x17, #0x0               ; =0
100ba9ac4:     	b	0x100ba9ba4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2cc>
100ba9ac8:     	ldr	x8, [x20, #0x8]
100ba9acc:     	ldr	x8, [x8, #0x30]
100ba9ad0:     	mov	x0, x20
100ba9ad4:     	blr	x8
100ba9ad8:     	cbz	x21, 0x100ba9b7c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a4>
100ba9adc:     	mov	w8, #0xbb               ; =187
100ba9ae0:     	str	w8, [x25, #0x28]
100ba9ae4:     	stp	x24, x19, [x29, #-0x70]
100ba9ae8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9aec:     	ldr	x2, [x8, #0x558]
100ba9af0:     	sub	x3, x29, #0x70
100ba9af4:     	mov	x0, x22
100ba9af8:     	mov	x1, x21
100ba9afc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100ba9b00:     	mov	x20, x0
100ba9b04:     	ldr	x8, [x21]
100ba9b08:     	subs	x8, x8, #0x1
100ba9b0c:     	str	x8, [x21]
100ba9b10:     	b.eq	0x100ba9b68 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x290>
100ba9b14:     	cbz	x20, 0x100ba9b7c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a4>
100ba9b18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9b1c:     	ldr	x8, [x8, #0x3a0]
100ba9b20:     	cmp	x20, x8
100ba9b24:     	b.eq	0x100baa280 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9a8>
100ba9b28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ba9b2c:     	ldr	x8, [x8, #0x380]
100ba9b30:     	mov	w21, #0x1               ; =1
100ba9b34:     	cmp	x20, x8
100ba9b38:     	b.eq	0x100baa284 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9ac>
100ba9b3c:     	cmp	x20, x28
100ba9b40:     	b.eq	0x100baa284 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9ac>
100ba9b44:     	ldr	x8, [x20, #0x8]
100ba9b48:     	ldr	x9, [x8, #0x60]
100ba9b4c:     	cbz	x9, 0x100baa244 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x96c>
100ba9b50:     	ldr	x9, [x9, #0x48]
100ba9b54:     	cbz	x9, 0x100baa244 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x96c>
100ba9b58:     	mov	x0, x20
100ba9b5c:     	blr	x9
100ba9b60:     	sxtw	x0, w0
100ba9b64:     	b	0x100baa278 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9a0>
100ba9b68:     	ldr	x8, [x21, #0x8]
100ba9b6c:     	ldr	x8, [x8, #0x30]
100ba9b70:     	mov	x0, x21
100ba9b74:     	blr	x8
100ba9b78:     	cbnz	x20, 0x100ba9b18 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x240>
100ba9b7c:     	mov	x14, #0x0               ; =0
100ba9b80:     	mov	x2, #0x0                ; =0
100ba9b84:     	mov	x15, #0x0               ; =0
100ba9b88:     	mov	x27, #0x0               ; =0
100ba9b8c:     	mov	x13, #0x0               ; =0
100ba9b90:     	mov	x26, #0x0               ; =0
100ba9b94:     	mov	x24, #0x0               ; =0
100ba9b98:     	mov	x16, #0x0               ; =0
100ba9b9c:     	mov	x17, #0x0               ; =0
100ba9ba0:     	mov	x0, #0x0                ; =0
100ba9ba4:     	mov	x3, #0x0                ; =0
100ba9ba8:     	mov	x5, #0x0                ; =0
100ba9bac:     	mov	x11, #0x0               ; =0
100ba9bb0:     	mov	x23, #0x0               ; =0
100ba9bb4:     	mov	x12, #0x0               ; =0
100ba9bb8:     	mov	x10, #0x0               ; =0
100ba9bbc:     	mov	x6, #0x0                ; =0
100ba9bc0:     	mov	x9, #0x0                ; =0
100ba9bc4:     	ldr	q0, [x22, #0x60]
100ba9bc8:     	str	q0, [sp, #0xc0]
100ba9bcc:     	ldr	x4, [x22, #0x70]
100ba9bd0:     	stp	xzr, xzr, [x22, #0x68]
100ba9bd4:     	str	xzr, [x22, #0x60]
100ba9bd8:     	mov	w1, #0xbb               ; =187
100ba9bdc:     	stur	x26, [x29, #-0xa0]
100ba9be0:     	str	x13, [sp, #0xe0]
100ba9be4:     	stp	x15, x14, [x29, #-0xc8]
100ba9be8:     	stp	x17, x2, [x29, #-0xb0]
100ba9bec:     	stp	x11, x0, [x29, #-0xd8]
100ba9bf0:     	stur	x24, [x29, #-0x98]
100ba9bf4:     	stur	x16, [x29, #-0xb8]
100ba9bf8:     	cbz	x4, 0x100ba9c9c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x3c4>
100ba9bfc:     	ldr	x8, [x4, #0x18]
100ba9c00:     	cmp	x8, x25
100ba9c04:     	b.eq	0x100ba9d18 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x440>
100ba9c08:     	str	x3, [sp, #0xb8]
100ba9c0c:     	str	x27, [sp, #0xd8]
100ba9c10:     	mov	x26, x13
100ba9c14:     	mov	x21, x12
100ba9c18:     	mov	x22, x11
100ba9c1c:     	mov	x27, x5
100ba9c20:     	mov	x20, x10
100ba9c24:     	mov	x19, x6
100ba9c28:     	mov	x24, x9
100ba9c2c:     	mov	x28, x25
100ba9c30:     	mov	x0, x25
100ba9c34:     	mov	x25, x4
100ba9c38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba9c3c:     	str	x0, [sp, #0xd0]
100ba9c40:     	str	x25, [x0, #0x10]
100ba9c44:     	ldr	x8, [x25]
100ba9c48:     	cbnz	x8, 0x100ba9c5c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x384>
100ba9c4c:     	ldr	x8, [x25, #0x8]
100ba9c50:     	ldr	x8, [x8, #0x30]
100ba9c54:     	mov	x0, x25
100ba9c58:     	blr	x8
100ba9c5c:     	mov	x9, x24
100ba9c60:     	mov	x6, x19
100ba9c64:     	mov	x10, x20
100ba9c68:     	mov	x5, x27
100ba9c6c:     	mov	x11, x22
100ba9c70:     	mov	x12, x21
100ba9c74:     	mov	x13, x26
100ba9c78:     	ldp	x2, x26, [x29, #-0xa8]
100ba9c7c:     	ldp	x15, x14, [x29, #-0xc8]
100ba9c80:     	mov	x25, x28
100ba9c84:     	ldr	x27, [sp, #0xd8]
100ba9c88:     	ldur	x24, [x29, #-0x98]
100ba9c8c:     	ldp	x16, x17, [x29, #-0xb8]
100ba9c90:     	ldur	x0, [x29, #-0xd0]
100ba9c94:     	ldr	x3, [sp, #0xb8]
100ba9c98:     	b	0x100ba9d1c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x444>
100ba9c9c:     	stp	x10, x3, [sp, #0xb0]
100ba9ca0:     	mov	x28, x14
100ba9ca4:     	str	x12, [sp, #0xa8]
100ba9ca8:     	str	x27, [sp, #0xd8]
100ba9cac:     	mov	x27, x15
100ba9cb0:     	mov	x19, x16
100ba9cb4:     	mov	x22, x23
100ba9cb8:     	mov	x23, x17
100ba9cbc:     	mov	x26, x0
100ba9cc0:     	mov	x0, x25
100ba9cc4:     	mov	x21, x9
100ba9cc8:     	mov	x20, x5
100ba9ccc:     	mov	x24, x6
100ba9cd0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ba9cd4:     	mov	x6, x24
100ba9cd8:     	mov	x5, x20
100ba9cdc:     	mov	x9, x21
100ba9ce0:     	str	x0, [sp, #0xd0]
100ba9ce4:     	mov	x0, x26
100ba9ce8:     	mov	x17, x23
100ba9cec:     	mov	x23, x22
100ba9cf0:     	mov	x16, x19
100ba9cf4:     	mov	x15, x27
100ba9cf8:     	ldp	x27, x13, [sp, #0xd8]
100ba9cfc:     	ldp	x12, x10, [sp, #0xa8]
100ba9d00:     	ldp	x26, x24, [x29, #-0xa0]
100ba9d04:     	mov	x14, x28
100ba9d08:     	ldr	x3, [sp, #0xb8]
100ba9d0c:     	ldur	x2, [x29, #-0xa8]
100ba9d10:     	ldur	x11, [x29, #-0xd8]
100ba9d14:     	b	0x100ba9d1c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x444>
100ba9d18:     	str	x4, [sp, #0xd0]
100ba9d1c:     	stp	x2, x14, [sp, #0x98]
100ba9d20:     	stp	x27, x15, [sp, #0x88]
100ba9d24:     	mov	x22, x27
100ba9d28:     	stp	x26, x13, [sp, #0x78]
100ba9d2c:     	stp	x16, x24, [sp, #0x68]
100ba9d30:     	stp	x0, x17, [sp, #0x58]
100ba9d34:     	mov	x28, x3
100ba9d38:     	stp	x5, x3, [sp, #0x48]
100ba9d3c:     	str	x5, [sp, #0xd8]
100ba9d40:     	stp	x23, x11, [sp, #0x38]
100ba9d44:     	mov	x27, x23
100ba9d48:     	mov	x21, x12
100ba9d4c:     	stp	x10, x12, [sp, #0x28]
100ba9d50:     	mov	x20, x10
100ba9d54:     	mov	x19, x6
100ba9d58:     	stp	x9, x6, [sp, #0x18]
100ba9d5c:     	mov	x24, x9
100ba9d60:     	ldur	x8, [x29, #-0x90]
100ba9d64:     	str	x8, [sp, #0x10]
100ba9d68:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100ba9d6c:     	add	x1, x1, #0x314
100ba9d70:     	ldur	x8, [x29, #-0x80]
100ba9d74:     	str	x8, [sp, #0x8]
100ba9d78:     	ldur	x8, [x29, #-0x78]
100ba9d7c:     	str	x8, [sp]
100ba9d80:     	mov	x0, x25
100ba9d84:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ba9d88:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100ba9d8c:     	ldr	x0, [x23, #0x248]
100ba9d90:     	cmp	x25, x0
100ba9d94:     	b.ne	0x100ba9db8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x4e0>
100ba9d98:     	ldr	x8, [x0]
100ba9d9c:     	subs	x8, x8, #0x1
100ba9da0:     	str	x8, [x0]
100ba9da4:     	b.ne	0x100ba9db4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x4dc>
100ba9da8:     	ldr	x8, [x0, #0x8]
100ba9dac:     	ldr	x8, [x8, #0x30]
100ba9db0:     	blr	x8
100ba9db4:     	str	xzr, [x23, #0x248]
100ba9db8:     	ldur	x8, [x29, #-0x88]
100ba9dbc:     	ldr	x8, [x8, #0x38]
100ba9dc0:     	ldr	x9, [x8, #0x8]
100ba9dc4:     	ldp	x26, x9, [x9, #0x28]
100ba9dc8:     	str	x9, [x8, #0x8]
100ba9dcc:     	mov	w8, #-0x1               ; =-1
100ba9dd0:     	str	w8, [x26, #0x40]
100ba9dd4:     	ldr	x0, [x26, #0x10]
100ba9dd8:     	cbz	x0, 0x100ba9df0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x518>
100ba9ddc:     	str	xzr, [x26, #0x10]
100ba9de0:     	ldr	x8, [x0]
100ba9de4:     	subs	x8, x8, #0x1
100ba9de8:     	str	x8, [x0]
100ba9dec:     	b.eq	0x100baa198 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x8c0>
100ba9df0:     	ldr	x8, [x26]
100ba9df4:     	subs	x8, x8, #0x1
100ba9df8:     	str	x8, [x26]
100ba9dfc:     	b.ne	0x100ba9e10 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x538>
100ba9e00:     	ldr	x8, [x26, #0x8]
100ba9e04:     	ldr	x8, [x8, #0x30]
100ba9e08:     	mov	x0, x26
100ba9e0c:     	blr	x8
100ba9e10:     	str	xzr, [x26, #0x88]
100ba9e14:     	cbz	x24, 0x100ba9e38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x560>
100ba9e18:     	ldr	x8, [x24]
100ba9e1c:     	subs	x8, x8, #0x1
100ba9e20:     	str	x8, [x24]
100ba9e24:     	b.ne	0x100ba9e38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x560>
100ba9e28:     	ldr	x8, [x24, #0x8]
100ba9e2c:     	ldr	x8, [x8, #0x30]
100ba9e30:     	mov	x0, x24
100ba9e34:     	blr	x8
100ba9e38:     	ldur	x24, [x29, #-0xa0]
100ba9e3c:     	cbz	x19, 0x100ba9e60 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x588>
100ba9e40:     	ldr	x8, [x19]
100ba9e44:     	subs	x8, x8, #0x1
100ba9e48:     	str	x8, [x19]
100ba9e4c:     	b.ne	0x100ba9e60 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x588>
100ba9e50:     	ldr	x8, [x19, #0x8]
100ba9e54:     	ldr	x8, [x8, #0x30]
100ba9e58:     	mov	x0, x19
100ba9e5c:     	blr	x8
100ba9e60:     	ldur	x19, [x29, #-0x90]
100ba9e64:     	cbz	x20, 0x100ba9e88 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x5b0>
100ba9e68:     	ldr	x8, [x20]
100ba9e6c:     	subs	x8, x8, #0x1
100ba9e70:     	str	x8, [x20]
100ba9e74:     	b.ne	0x100ba9e88 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x5b0>
100ba9e78:     	ldr	x8, [x20, #0x8]
100ba9e7c:     	ldr	x8, [x8, #0x30]
100ba9e80:     	mov	x0, x20
100ba9e84:     	blr	x8
100ba9e88:     	cbz	x21, 0x100ba9eac <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x5d4>
100ba9e8c:     	ldr	x8, [x21]
100ba9e90:     	subs	x8, x8, #0x1
100ba9e94:     	str	x8, [x21]
100ba9e98:     	b.ne	0x100ba9eac <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x5d4>
100ba9e9c:     	ldr	x8, [x21, #0x8]
100ba9ea0:     	ldr	x8, [x8, #0x30]
100ba9ea4:     	mov	x0, x21
100ba9ea8:     	blr	x8
100ba9eac:     	ldr	x23, [sp, #0xd8]
100ba9eb0:     	mov	x26, x22
100ba9eb4:     	cbz	x27, 0x100ba9ed8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x600>
100ba9eb8:     	ldr	x8, [x27]
100ba9ebc:     	subs	x8, x8, #0x1
100ba9ec0:     	str	x8, [x27]
100ba9ec4:     	b.ne	0x100ba9ed8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x600>
100ba9ec8:     	ldr	x8, [x27, #0x8]
100ba9ecc:     	ldr	x8, [x8, #0x30]
100ba9ed0:     	mov	x0, x27
100ba9ed4:     	blr	x8
100ba9ed8:     	ldur	x0, [x29, #-0xd8]
100ba9edc:     	ldr	x21, [sp, #0xe0]
100ba9ee0:     	ldur	x25, [x29, #-0xc0]
100ba9ee4:     	cbz	x0, 0x100ba9f04 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x62c>
100ba9ee8:     	ldr	x8, [x0]
100ba9eec:     	subs	x8, x8, #0x1
100ba9ef0:     	str	x8, [x0]
100ba9ef4:     	b.ne	0x100ba9f04 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x62c>
100ba9ef8:     	ldr	x8, [x0, #0x8]
100ba9efc:     	ldr	x8, [x8, #0x30]
100ba9f00:     	blr	x8
100ba9f04:     	ldur	x22, [x29, #-0x88]
100ba9f08:     	ldur	x20, [x29, #-0x98]
100ba9f0c:     	cbz	x23, 0x100ba9f30 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x658>
100ba9f10:     	ldr	x8, [x23]
100ba9f14:     	subs	x8, x8, #0x1
100ba9f18:     	str	x8, [x23]
100ba9f1c:     	b.ne	0x100ba9f30 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x658>
100ba9f20:     	ldr	x8, [x23, #0x8]
100ba9f24:     	ldr	x8, [x8, #0x30]
100ba9f28:     	mov	x0, x23
100ba9f2c:     	blr	x8
100ba9f30:     	cbz	x28, 0x100ba9f54 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x67c>
100ba9f34:     	ldr	x8, [x28]
100ba9f38:     	subs	x8, x8, #0x1
100ba9f3c:     	str	x8, [x28]
100ba9f40:     	b.ne	0x100ba9f54 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x67c>
100ba9f44:     	ldr	x8, [x28, #0x8]
100ba9f48:     	ldr	x8, [x8, #0x30]
100ba9f4c:     	mov	x0, x28
100ba9f50:     	blr	x8
100ba9f54:     	ldur	x0, [x29, #-0xd0]
100ba9f58:     	cbz	x0, 0x100ba9f78 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6a0>
100ba9f5c:     	ldr	x8, [x0]
100ba9f60:     	subs	x8, x8, #0x1
100ba9f64:     	str	x8, [x0]
100ba9f68:     	b.ne	0x100ba9f78 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6a0>
100ba9f6c:     	ldr	x8, [x0, #0x8]
100ba9f70:     	ldr	x8, [x8, #0x30]
100ba9f74:     	blr	x8
100ba9f78:     	ldur	x0, [x29, #-0xb0]
100ba9f7c:     	cbz	x0, 0x100ba9f9c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6c4>
100ba9f80:     	ldr	x8, [x0]
100ba9f84:     	subs	x8, x8, #0x1
100ba9f88:     	str	x8, [x0]
100ba9f8c:     	b.ne	0x100ba9f9c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6c4>
100ba9f90:     	ldr	x8, [x0, #0x8]
100ba9f94:     	ldr	x8, [x8, #0x30]
100ba9f98:     	blr	x8
100ba9f9c:     	ldur	x0, [x29, #-0xb8]
100ba9fa0:     	cbz	x0, 0x100ba9fc0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6e8>
100ba9fa4:     	ldr	x8, [x0]
100ba9fa8:     	subs	x8, x8, #0x1
100ba9fac:     	str	x8, [x0]
100ba9fb0:     	b.ne	0x100ba9fc0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x6e8>
100ba9fb4:     	ldr	x8, [x0, #0x8]
100ba9fb8:     	ldr	x8, [x8, #0x30]
100ba9fbc:     	blr	x8
100ba9fc0:     	cbz	x20, 0x100ba9fe4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x70c>
100ba9fc4:     	ldr	x8, [x20]
100ba9fc8:     	subs	x8, x8, #0x1
100ba9fcc:     	str	x8, [x20]
100ba9fd0:     	b.ne	0x100ba9fe4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x70c>
100ba9fd4:     	ldr	x8, [x20, #0x8]
100ba9fd8:     	ldr	x8, [x8, #0x30]
100ba9fdc:     	mov	x0, x20
100ba9fe0:     	blr	x8
100ba9fe4:     	ldur	x23, [x29, #-0x78]
100ba9fe8:     	cbz	x24, 0x100baa00c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x734>
100ba9fec:     	ldr	x8, [x24]
100ba9ff0:     	subs	x8, x8, #0x1
100ba9ff4:     	str	x8, [x24]
100ba9ff8:     	b.ne	0x100baa00c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x734>
100ba9ffc:     	ldr	x8, [x24, #0x8]
100baa000:     	ldr	x8, [x8, #0x30]
100baa004:     	mov	x0, x24
100baa008:     	blr	x8
100baa00c:     	ldur	x20, [x29, #-0x80]
100baa010:     	cbz	x21, 0x100baa034 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x75c>
100baa014:     	ldr	x8, [x21]
100baa018:     	subs	x8, x8, #0x1
100baa01c:     	str	x8, [x21]
100baa020:     	b.ne	0x100baa034 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x75c>
100baa024:     	ldr	x8, [x21, #0x8]
100baa028:     	ldr	x8, [x8, #0x30]
100baa02c:     	mov	x0, x21
100baa030:     	blr	x8
100baa034:     	cbz	x26, 0x100baa058 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x780>
100baa038:     	ldr	x8, [x26]
100baa03c:     	subs	x8, x8, #0x1
100baa040:     	str	x8, [x26]
100baa044:     	b.ne	0x100baa058 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x780>
100baa048:     	ldr	x8, [x26, #0x8]
100baa04c:     	ldr	x8, [x8, #0x30]
100baa050:     	mov	x0, x26
100baa054:     	blr	x8
100baa058:     	ldur	x0, [x29, #-0xc8]
100baa05c:     	ldur	x21, [x29, #-0xa8]
100baa060:     	cbz	x0, 0x100baa080 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7a8>
100baa064:     	ldr	x8, [x0]
100baa068:     	subs	x8, x8, #0x1
100baa06c:     	str	x8, [x0]
100baa070:     	b.ne	0x100baa080 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7a8>
100baa074:     	ldr	x8, [x0, #0x8]
100baa078:     	ldr	x8, [x8, #0x30]
100baa07c:     	blr	x8
100baa080:     	cbz	x21, 0x100baa094 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7bc>
100baa084:     	ldr	x8, [x21]
100baa088:     	subs	x8, x8, #0x1
100baa08c:     	str	x8, [x21]
100baa090:     	b.eq	0x100baa1b8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x8e0>
100baa094:     	cbz	x25, 0x100baa0a8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7d0>
100baa098:     	ldr	x8, [x25]
100baa09c:     	subs	x8, x8, #0x1
100baa0a0:     	str	x8, [x25]
100baa0a4:     	b.eq	0x100baa1d0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x8f8>
100baa0a8:     	ldr	x8, [x23]
100baa0ac:     	subs	x8, x8, #0x1
100baa0b0:     	str	x8, [x23]
100baa0b4:     	b.eq	0x100baa1f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x918>
100baa0b8:     	ldr	x8, [x20]
100baa0bc:     	subs	x8, x8, #0x1
100baa0c0:     	str	x8, [x20]
100baa0c4:     	b.eq	0x100baa210 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x938>
100baa0c8:     	ldr	x8, [x19]
100baa0cc:     	subs	x8, x8, #0x1
100baa0d0:     	str	x8, [x19]
100baa0d4:     	b.eq	0x100baa230 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x958>
100baa0d8:     	ldp	x0, x20, [x22, #0x60]
100baa0dc:     	ldr	x19, [x22, #0x70]
100baa0e0:     	ldr	q0, [sp, #0xc0]
100baa0e4:     	str	q0, [x22, #0x60]
100baa0e8:     	ldr	x8, [sp, #0xd0]
100baa0ec:     	str	x8, [x22, #0x70]
100baa0f0:     	cbz	x0, 0x100baa110 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x838>
100baa0f4:     	ldr	x8, [x0]
100baa0f8:     	subs	x8, x8, #0x1
100baa0fc:     	str	x8, [x0]
100baa100:     	b.ne	0x100baa110 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x838>
100baa104:     	ldr	x8, [x0, #0x8]
100baa108:     	ldr	x8, [x8, #0x30]
100baa10c:     	blr	x8
100baa110:     	cbz	x20, 0x100baa134 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x85c>
100baa114:     	ldr	x8, [x20]
100baa118:     	subs	x8, x8, #0x1
100baa11c:     	str	x8, [x20]
100baa120:     	b.ne	0x100baa134 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x85c>
100baa124:     	ldr	x8, [x20, #0x8]
100baa128:     	ldr	x8, [x8, #0x30]
100baa12c:     	mov	x0, x20
100baa130:     	blr	x8
100baa134:     	mov	x21, #0x0               ; =0
100baa138:     	cbz	x19, 0x100baa15c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x884>
100baa13c:     	ldr	x8, [x19]
100baa140:     	subs	x8, x8, #0x1
100baa144:     	str	x8, [x19]
100baa148:     	b.ne	0x100baa15c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x884>
100baa14c:     	ldr	x8, [x19, #0x8]
100baa150:     	ldr	x8, [x8, #0x30]
100baa154:     	mov	x0, x19
100baa158:     	blr	x8
100baa15c:     	ldur	x8, [x29, #-0x60]
100baa160:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baa164:     	ldr	x9, [x9, #0x10]
100baa168:     	ldr	x9, [x9]
100baa16c:     	cmp	x9, x8
100baa170:     	b.ne	0x100baba78 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x21a0>
100baa174:     	mov	x0, x21
100baa178:     	ldp	x29, x30, [sp, #0x1c0]
100baa17c:     	ldp	x20, x19, [sp, #0x1b0]
100baa180:     	ldp	x22, x21, [sp, #0x1a0]
100baa184:     	ldp	x24, x23, [sp, #0x190]
100baa188:     	ldp	x26, x25, [sp, #0x180]
100baa18c:     	ldp	x28, x27, [sp, #0x170]
100baa190:     	add	sp, sp, #0x1d0
100baa194:     	ret
100baa198:     	ldr	x8, [x0, #0x8]
100baa19c:     	ldr	x8, [x8, #0x30]
100baa1a0:     	blr	x8
100baa1a4:     	ldr	x8, [x26]
100baa1a8:     	subs	x8, x8, #0x1
100baa1ac:     	str	x8, [x26]
100baa1b0:     	b.ne	0x100ba9e10 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x538>
100baa1b4:     	b	0x100ba9e00 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x528>
100baa1b8:     	ldr	x8, [x21, #0x8]
100baa1bc:     	ldr	x8, [x8, #0x30]
100baa1c0:     	mov	x0, x21
100baa1c4:     	blr	x8
100baa1c8:     	cbnz	x25, 0x100baa098 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7c0>
100baa1cc:     	b	0x100baa0a8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7d0>
100baa1d0:     	ldr	x8, [x25, #0x8]
100baa1d4:     	ldr	x8, [x8, #0x30]
100baa1d8:     	mov	x0, x25
100baa1dc:     	blr	x8
100baa1e0:     	ldr	x8, [x23]
100baa1e4:     	subs	x8, x8, #0x1
100baa1e8:     	str	x8, [x23]
100baa1ec:     	b.ne	0x100baa0b8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7e0>
100baa1f0:     	ldr	x8, [x23, #0x8]
100baa1f4:     	ldr	x8, [x8, #0x30]
100baa1f8:     	mov	x0, x23
100baa1fc:     	blr	x8
100baa200:     	ldr	x8, [x20]
100baa204:     	subs	x8, x8, #0x1
100baa208:     	str	x8, [x20]
100baa20c:     	b.ne	0x100baa0c8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x7f0>
100baa210:     	ldr	x8, [x20, #0x8]
100baa214:     	ldr	x8, [x8, #0x30]
100baa218:     	mov	x0, x20
100baa21c:     	blr	x8
100baa220:     	ldr	x8, [x19]
100baa224:     	subs	x8, x8, #0x1
100baa228:     	str	x8, [x19]
100baa22c:     	b.ne	0x100baa0d8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x800>
100baa230:     	ldr	x8, [x19, #0x8]
100baa234:     	ldr	x8, [x8, #0x30]
100baa238:     	mov	x0, x19
100baa23c:     	blr	x8
100baa240:     	b	0x100baa0d8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x800>
100baa244:     	ldr	x9, [x8, #0x70]
100baa248:     	cbz	x9, 0x100baa260 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x988>
100baa24c:     	ldr	x9, [x9]
100baa250:     	cbz	x9, 0x100baa260 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x988>
100baa254:     	mov	x0, x20
100baa258:     	blr	x9
100baa25c:     	b	0x100baa278 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9a0>
100baa260:     	ldr	x8, [x8, #0x68]
100baa264:     	cbz	x8, 0x100baa280 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9a8>
100baa268:     	ldr	x8, [x8]
100baa26c:     	cbz	x8, 0x100baa280 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9a8>
100baa270:     	mov	x0, x20
100baa274:     	blr	x8
100baa278:     	cmp	x0, #0x0
100baa27c:     	b.le	0x100baa750 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xe78>
100baa280:     	mov	w21, #0x0               ; =0
100baa284:     	ldr	x8, [x20]
100baa288:     	subs	x8, x8, #0x1
100baa28c:     	str	x8, [x20]
100baa290:     	b.eq	0x100baa568 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xc90>
100baa294:     	cbz	w21, 0x100baa57c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xca4>
100baa298:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa29c:     	ldr	x1, [x8, #0x560]
100baa2a0:     	mov	x0, x19
100baa2a4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100baa2a8:     	cmp	w0, #0x1
100baa2ac:     	b.eq	0x100baa31c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xa44>
100baa2b0:     	cmn	w0, #0x1
100baa2b4:     	b.ne	0x100baa3f8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xb20>
100baa2b8:     	mov	x14, #0x0               ; =0
100baa2bc:     	mov	x2, #0x0                ; =0
100baa2c0:     	mov	x15, #0x0               ; =0
100baa2c4:     	mov	x27, #0x0               ; =0
100baa2c8:     	mov	x13, #0x0               ; =0
100baa2cc:     	mov	x26, #0x0               ; =0
100baa2d0:     	mov	x24, #0x0               ; =0
100baa2d4:     	mov	x16, #0x0               ; =0
100baa2d8:     	mov	x17, #0x0               ; =0
100baa2dc:     	mov	x0, #0x0                ; =0
100baa2e0:     	mov	x3, #0x0                ; =0
100baa2e4:     	mov	x5, #0x0                ; =0
100baa2e8:     	mov	x11, #0x0               ; =0
100baa2ec:     	mov	x23, #0x0               ; =0
100baa2f0:     	mov	x12, #0x0               ; =0
100baa2f4:     	mov	x10, #0x0               ; =0
100baa2f8:     	mov	x6, #0x0                ; =0
100baa2fc:     	mov	x9, #0x0                ; =0
100baa300:     	ldr	q0, [x22, #0x60]
100baa304:     	str	q0, [sp, #0xc0]
100baa308:     	ldr	x4, [x22, #0x70]
100baa30c:     	stp	xzr, xzr, [x22, #0x68]
100baa310:     	str	xzr, [x22, #0x60]
100baa314:     	mov	w1, #0xbd               ; =189
100baa318:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baa31c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa320:     	ldr	x2, [x8, #0x340]
100baa324:     	mov	x0, x22
100baa328:     	mov	x1, x23
100baa32c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baa330:     	cbz	x0, 0x100baa4e0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xc08>
100baa334:     	mov	x20, x0
100baa338:     	mov	w21, #0xbe              ; =190
100baa33c:     	str	w21, [x25, #0x28]
100baa340:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa344:     	ldr	x2, [x8, #0x568]
100baa348:     	mov	x0, x22
100baa34c:     	mov	x1, x23
100baa350:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baa354:     	cbz	x0, 0x100baa5c8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xcf0>
100baa358:     	mov	x23, x0
100baa35c:     	str	w21, [x25, #0x28]
100baa360:     	stp	x24, x0, [x29, #-0x70]
100baa364:     	sub	x2, x29, #0x70
100baa368:     	mov	x0, x22
100baa36c:     	mov	x1, x20
100baa370:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100baa374:     	mov	x21, x0
100baa378:     	ldr	x8, [x20]
100baa37c:     	subs	x8, x8, #0x1
100baa380:     	str	x8, [x20]
100baa384:     	b.eq	0x100baa65c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xd84>
100baa388:     	ldr	x8, [x23]
100baa38c:     	subs	x8, x8, #0x1
100baa390:     	str	x8, [x23]
100baa394:     	b.eq	0x100baa67c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xda4>
100baa398:     	cbz	x21, 0x100baa690 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xdb8>
100baa39c:     	stur	xzr, [x29, #-0xc0]
100baa3a0:     	mov	x26, #0x0               ; =0
100baa3a4:     	mov	x13, #0x0               ; =0
100baa3a8:     	mov	x27, #0x0               ; =0
100baa3ac:     	str	xzr, [sp, #0xe0]
100baa3b0:     	mov	x20, #0x0               ; =0
100baa3b4:     	mov	x28, #0x0               ; =0
100baa3b8:     	mov	x14, #0x0               ; =0
100baa3bc:     	mov	x15, #0x0               ; =0
100baa3c0:     	mov	x16, #0x0               ; =0
100baa3c4:     	str	xzr, [sp, #0xb8]
100baa3c8:     	mov	x17, #0x0               ; =0
100baa3cc:     	mov	x25, #0x0               ; =0
100baa3d0:     	mov	x23, #0x0               ; =0
100baa3d4:     	mov	x11, #0x0               ; =0
100baa3d8:     	mov	x9, #0x0                ; =0
100baa3dc:     	mov	x6, #0x0                ; =0
100baa3e0:     	mov	x10, #0x0               ; =0
100baa3e4:     	ldr	x8, [x21]
100baa3e8:     	subs	x8, x8, #0x1
100baa3ec:     	str	x8, [x21]
100baa3f0:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100baa3f4:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100baa3f8:     	mov	w8, #0xc1               ; =193
100baa3fc:     	str	w8, [x25, #0x28]
100baa400:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa404:     	ldr	x2, [x8, #0x2f8]
100baa408:     	mov	x0, x22
100baa40c:     	mov	x1, x23
100baa410:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baa414:     	cbz	x0, 0x100baa508 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xc30>
100baa418:     	mov	x1, x0
100baa41c:     	cmp	x0, x28
100baa420:     	stur	x0, [x29, #-0x98]
100baa424:     	b.eq	0x100baa654 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xd7c>
100baa428:     	mov	w8, #0xc3               ; =195
100baa42c:     	str	w8, [x25, #0x28]
100baa430:     	stp	x24, x19, [x29, #-0x70]
100baa434:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa438:     	ldr	x2, [x8, #0x558]
100baa43c:     	sub	x3, x29, #0x70
100baa440:     	mov	x0, x22
100baa444:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baa448:     	cbz	x0, 0x100baa6f4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xe1c>
100baa44c:     	cmp	x0, x28
100baa450:     	b.eq	0x100baa7dc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xf04>
100baa454:     	mov	w8, #0xc5               ; =197
100baa458:     	str	w8, [x25, #0x28]
100baa45c:     	stp	x24, x0, [x29, #-0x70]
100baa460:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa464:     	ldr	x2, [x8, #0x350]
100baa468:     	sub	x3, x29, #0x70
100baa46c:     	mov	x24, x0
100baa470:     	mov	x0, x22
100baa474:     	mov	x1, x23
100baa478:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baa47c:     	mov	x6, x24
100baa480:     	cbz	x0, 0x100baadc0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x14e8>
100baa484:     	mov	x21, x0
100baa488:     	stur	xzr, [x29, #-0xc0]
100baa48c:     	mov	x26, #0x0               ; =0
100baa490:     	mov	x13, #0x0               ; =0
100baa494:     	mov	x27, #0x0               ; =0
100baa498:     	str	xzr, [sp, #0xe0]
100baa49c:     	mov	x20, #0x0               ; =0
100baa4a0:     	mov	x28, #0x0               ; =0
100baa4a4:     	mov	x14, #0x0               ; =0
100baa4a8:     	mov	x15, #0x0               ; =0
100baa4ac:     	mov	x16, #0x0               ; =0
100baa4b0:     	str	xzr, [sp, #0xb8]
100baa4b4:     	mov	x17, #0x0               ; =0
100baa4b8:     	mov	x25, #0x0               ; =0
100baa4bc:     	mov	x23, #0x0               ; =0
100baa4c0:     	mov	x11, #0x0               ; =0
100baa4c4:     	mov	x9, #0x0                ; =0
100baa4c8:     	ldr	x8, [x0]
100baa4cc:     	subs	x8, x8, #0x1
100baa4d0:     	str	x8, [x0]
100baa4d4:     	ldur	x10, [x29, #-0x98]
100baa4d8:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100baa4dc:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100baa4e0:     	mov	x14, #0x0               ; =0
100baa4e4:     	mov	x2, #0x0                ; =0
100baa4e8:     	mov	x15, #0x0               ; =0
100baa4ec:     	mov	x27, #0x0               ; =0
100baa4f0:     	mov	x13, #0x0               ; =0
100baa4f4:     	mov	x26, #0x0               ; =0
100baa4f8:     	mov	x24, #0x0               ; =0
100baa4fc:     	mov	x16, #0x0               ; =0
100baa500:     	mov	x17, #0x0               ; =0
100baa504:     	b	0x100baa6b8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xde0>
100baa508:     	mov	x14, #0x0               ; =0
100baa50c:     	mov	x2, #0x0                ; =0
100baa510:     	mov	x15, #0x0               ; =0
100baa514:     	mov	x27, #0x0               ; =0
100baa518:     	mov	x13, #0x0               ; =0
100baa51c:     	mov	x26, #0x0               ; =0
100baa520:     	mov	x24, #0x0               ; =0
100baa524:     	mov	x16, #0x0               ; =0
100baa528:     	mov	x17, #0x0               ; =0
100baa52c:     	mov	x3, #0x0                ; =0
100baa530:     	mov	x5, #0x0                ; =0
100baa534:     	mov	x11, #0x0               ; =0
100baa538:     	mov	x23, #0x0               ; =0
100baa53c:     	mov	x12, #0x0               ; =0
100baa540:     	mov	x10, #0x0               ; =0
100baa544:     	mov	x6, #0x0                ; =0
100baa548:     	mov	x9, #0x0                ; =0
100baa54c:     	ldr	q0, [x22, #0x60]
100baa550:     	str	q0, [sp, #0xc0]
100baa554:     	ldr	x4, [x22, #0x70]
100baa558:     	stp	xzr, xzr, [x22, #0x68]
100baa55c:     	str	xzr, [x22, #0x60]
100baa560:     	mov	w1, #0xc1               ; =193
100baa564:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baa568:     	ldr	x8, [x20, #0x8]
100baa56c:     	ldr	x8, [x8, #0x30]
100baa570:     	mov	x0, x20
100baa574:     	blr	x8
100baa578:     	cbnz	w21, 0x100baa298 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9c0>
100baa57c:     	stur	xzr, [x29, #-0xc0]
100baa580:     	mov	x26, #0x0               ; =0
100baa584:     	mov	x13, #0x0               ; =0
100baa588:     	mov	x27, #0x0               ; =0
100baa58c:     	str	xzr, [sp, #0xe0]
100baa590:     	mov	x20, #0x0               ; =0
100baa594:     	mov	x28, #0x0               ; =0
100baa598:     	mov	x14, #0x0               ; =0
100baa59c:     	mov	x15, #0x0               ; =0
100baa5a0:     	mov	x16, #0x0               ; =0
100baa5a4:     	str	xzr, [sp, #0xb8]
100baa5a8:     	mov	x17, #0x0               ; =0
100baa5ac:     	mov	x25, #0x0               ; =0
100baa5b0:     	mov	x23, #0x0               ; =0
100baa5b4:     	mov	x11, #0x0               ; =0
100baa5b8:     	mov	x9, #0x0                ; =0
100baa5bc:     	mov	x6, #0x0                ; =0
100baa5c0:     	mov	x10, #0x0               ; =0
100baa5c4:     	b	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100baa5c8:     	ldr	q0, [x22, #0x60]
100baa5cc:     	str	q0, [sp, #0xc0]
100baa5d0:     	ldr	x4, [x22, #0x70]
100baa5d4:     	stp	xzr, xzr, [x22, #0x68]
100baa5d8:     	str	xzr, [x22, #0x60]
100baa5dc:     	ldr	x8, [x20]
100baa5e0:     	subs	x8, x8, #0x1
100baa5e4:     	str	x8, [x20]
100baa5e8:     	b.ne	0x100baa604 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xd2c>
100baa5ec:     	ldr	x8, [x20, #0x8]
100baa5f0:     	ldr	x8, [x8, #0x30]
100baa5f4:     	mov	x0, x20
100baa5f8:     	mov	x20, x4
100baa5fc:     	blr	x8
100baa600:     	mov	x4, x20
100baa604:     	mov	x14, #0x0               ; =0
100baa608:     	mov	x2, #0x0                ; =0
100baa60c:     	mov	x15, #0x0               ; =0
100baa610:     	mov	x27, #0x0               ; =0
100baa614:     	mov	x13, #0x0               ; =0
100baa618:     	mov	x26, #0x0               ; =0
100baa61c:     	mov	x24, #0x0               ; =0
100baa620:     	mov	x16, #0x0               ; =0
100baa624:     	mov	x17, #0x0               ; =0
100baa628:     	mov	x0, #0x0                ; =0
100baa62c:     	mov	x3, #0x0                ; =0
100baa630:     	mov	x5, #0x0                ; =0
100baa634:     	mov	x11, #0x0               ; =0
100baa638:     	mov	x23, #0x0               ; =0
100baa63c:     	mov	x12, #0x0               ; =0
100baa640:     	mov	x10, #0x0               ; =0
100baa644:     	mov	x6, #0x0                ; =0
100baa648:     	mov	x9, #0x0                ; =0
100baa64c:     	mov	w1, #0xbe               ; =190
100baa650:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baa654:     	stur	xzr, [x29, #-0xa0]
100baa658:     	b	0x100baa7e0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xf08>
100baa65c:     	ldr	x8, [x20, #0x8]
100baa660:     	ldr	x8, [x8, #0x30]
100baa664:     	mov	x0, x20
100baa668:     	blr	x8
100baa66c:     	ldr	x8, [x23]
100baa670:     	subs	x8, x8, #0x1
100baa674:     	str	x8, [x23]
100baa678:     	b.ne	0x100baa398 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xac0>
100baa67c:     	ldr	x8, [x23, #0x8]
100baa680:     	ldr	x8, [x8, #0x30]
100baa684:     	mov	x0, x23
100baa688:     	blr	x8
100baa68c:     	cbnz	x21, 0x100baa39c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xac4>
100baa690:     	mov	x14, #0x0               ; =0
100baa694:     	mov	x2, #0x0                ; =0
100baa698:     	mov	x15, #0x0               ; =0
100baa69c:     	mov	x27, #0x0               ; =0
100baa6a0:     	mov	x13, #0x0               ; =0
100baa6a4:     	mov	x26, #0x0               ; =0
100baa6a8:     	mov	x24, #0x0               ; =0
100baa6ac:     	mov	x16, #0x0               ; =0
100baa6b0:     	mov	x17, #0x0               ; =0
100baa6b4:     	mov	x0, #0x0                ; =0
100baa6b8:     	mov	x3, #0x0                ; =0
100baa6bc:     	mov	x5, #0x0                ; =0
100baa6c0:     	mov	x11, #0x0               ; =0
100baa6c4:     	mov	x23, #0x0               ; =0
100baa6c8:     	mov	x12, #0x0               ; =0
100baa6cc:     	mov	x10, #0x0               ; =0
100baa6d0:     	mov	x6, #0x0                ; =0
100baa6d4:     	mov	x9, #0x0                ; =0
100baa6d8:     	ldr	q0, [x22, #0x60]
100baa6dc:     	str	q0, [sp, #0xc0]
100baa6e0:     	ldr	x4, [x22, #0x70]
100baa6e4:     	stp	xzr, xzr, [x22, #0x68]
100baa6e8:     	str	xzr, [x22, #0x60]
100baa6ec:     	mov	w1, #0xbe               ; =190
100baa6f0:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baa6f4:     	mov	x14, #0x0               ; =0
100baa6f8:     	mov	x2, #0x0                ; =0
100baa6fc:     	mov	x15, #0x0               ; =0
100baa700:     	mov	x27, #0x0               ; =0
100baa704:     	mov	x13, #0x0               ; =0
100baa708:     	mov	x26, #0x0               ; =0
100baa70c:     	mov	x24, #0x0               ; =0
100baa710:     	mov	x16, #0x0               ; =0
100baa714:     	mov	x17, #0x0               ; =0
100baa718:     	mov	x3, #0x0                ; =0
100baa71c:     	mov	x5, #0x0                ; =0
100baa720:     	mov	x11, #0x0               ; =0
100baa724:     	mov	x23, #0x0               ; =0
100baa728:     	mov	x12, #0x0               ; =0
100baa72c:     	mov	x10, #0x0               ; =0
100baa730:     	mov	x6, #0x0                ; =0
100baa734:     	ldr	q0, [x22, #0x60]
100baa738:     	str	q0, [sp, #0xc0]
100baa73c:     	ldr	x4, [x22, #0x70]
100baa740:     	stp	xzr, xzr, [x22, #0x68]
100baa744:     	str	xzr, [x22, #0x60]
100baa748:     	mov	w1, #0xc3               ; =195
100baa74c:     	b	0x100baae14 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x153c>
100baa750:     	cbz	x0, 0x100baa284 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x9ac>
100baa754:     	ldr	q0, [x22, #0x60]
100baa758:     	str	q0, [sp, #0xc0]
100baa75c:     	ldr	x4, [x22, #0x70]
100baa760:     	stp	xzr, xzr, [x22, #0x68]
100baa764:     	str	xzr, [x22, #0x60]
100baa768:     	ldr	x8, [x20]
100baa76c:     	subs	x8, x8, #0x1
100baa770:     	str	x8, [x20]
100baa774:     	b.ne	0x100baa790 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xeb8>
100baa778:     	ldr	x8, [x20, #0x8]
100baa77c:     	ldr	x8, [x8, #0x30]
100baa780:     	mov	x0, x20
100baa784:     	mov	x20, x4
100baa788:     	blr	x8
100baa78c:     	mov	x4, x20
100baa790:     	mov	x14, #0x0               ; =0
100baa794:     	mov	x2, #0x0                ; =0
100baa798:     	mov	x15, #0x0               ; =0
100baa79c:     	mov	x27, #0x0               ; =0
100baa7a0:     	mov	x13, #0x0               ; =0
100baa7a4:     	mov	x26, #0x0               ; =0
100baa7a8:     	mov	x24, #0x0               ; =0
100baa7ac:     	mov	x16, #0x0               ; =0
100baa7b0:     	mov	x17, #0x0               ; =0
100baa7b4:     	mov	x0, #0x0                ; =0
100baa7b8:     	mov	x3, #0x0                ; =0
100baa7bc:     	mov	x5, #0x0                ; =0
100baa7c0:     	mov	x11, #0x0               ; =0
100baa7c4:     	mov	x23, #0x0               ; =0
100baa7c8:     	mov	x12, #0x0               ; =0
100baa7cc:     	mov	x10, #0x0               ; =0
100baa7d0:     	mov	x6, #0x0                ; =0
100baa7d4:     	mov	x9, #0x0                ; =0
100baa7d8:     	b	0x100ba9bd8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x300>
100baa7dc:     	stur	x28, [x29, #-0xa0]
100baa7e0:     	mov	w8, #0xc8               ; =200
100baa7e4:     	str	w8, [x25, #0x28]
100baa7e8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa7ec:     	ldr	x2, [x8, #0x2d0]
100baa7f0:     	mov	x0, x22
100baa7f4:     	mov	x1, x23
100baa7f8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baa7fc:     	cbz	x0, 0x100baad5c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1484>
100baa800:     	cmp	x0, x28
100baa804:     	str	x0, [sp, #0xb0]
100baa808:     	b.eq	0x100baadb8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x14e0>
100baa80c:     	mov	x1, x0
100baa810:     	mov	w8, #0xca               ; =202
100baa814:     	str	w8, [x25, #0x28]
100baa818:     	stp	x24, x19, [x29, #-0x70]
100baa81c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa820:     	ldr	x2, [x8, #0x558]
100baa824:     	sub	x3, x29, #0x70
100baa828:     	mov	x0, x22
100baa82c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baa830:     	cbz	x0, 0x100baae1c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1544>
100baa834:     	cmp	x0, x28
100baa838:     	b.eq	0x100baae70 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1598>
100baa83c:     	mov	w8, #0xcc               ; =204
100baa840:     	str	w8, [x25, #0x28]
100baa844:     	stp	x24, x0, [x29, #-0x70]
100baa848:     	mov	x28, x0
100baa84c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baa850:     	ldr	x2, [x8, #0x350]
100baa854:     	sub	x3, x29, #0x70
100baa858:     	mov	x0, x22
100baa85c:     	mov	x1, x23
100baa860:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baa864:     	cbz	x0, 0x100baaff0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1718>
100baa868:     	mov	x21, x0
100baa86c:     	stur	xzr, [x29, #-0xc0]
100baa870:     	mov	x26, #0x0               ; =0
100baa874:     	mov	x13, #0x0               ; =0
100baa878:     	mov	x27, #0x0               ; =0
100baa87c:     	str	xzr, [sp, #0xe0]
100baa880:     	mov	x20, #0x0               ; =0
100baa884:     	mov	x14, #0x0               ; =0
100baa888:     	mov	x15, #0x0               ; =0
100baa88c:     	mov	x16, #0x0               ; =0
100baa890:     	str	xzr, [sp, #0xb8]
100baa894:     	mov	x17, #0x0               ; =0
100baa898:     	mov	x25, #0x0               ; =0
100baa89c:     	mov	x23, #0x0               ; =0
100baa8a0:     	ldr	x8, [x0]
100baa8a4:     	subs	x8, x8, #0x1
100baa8a8:     	str	x8, [x0]
100baa8ac:     	ldp	x6, x10, [x29, #-0xa0]
100baa8b0:     	ldr	x9, [sp, #0xb0]
100baa8b4:     	mov	x11, x28
100baa8b8:     	mov	x28, #0x0               ; =0
100baa8bc:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100baa8c0:     	str	x11, [sp, #0xa8]
100baa8c4:     	stur	x15, [x29, #-0xb0]
100baa8c8:     	stur	x20, [x29, #-0xa0]
100baa8cc:     	stp	x23, x27, [sp, #0xd0]
100baa8d0:     	stur	x28, [x29, #-0x98]
100baa8d4:     	stur	x26, [x29, #-0xa8]
100baa8d8:     	ldr	x8, [x21, #0x8]
100baa8dc:     	ldr	x8, [x8, #0x30]
100baa8e0:     	mov	x20, x9
100baa8e4:     	mov	x27, x13
100baa8e8:     	mov	x24, x14
100baa8ec:     	mov	x28, x16
100baa8f0:     	mov	x0, x21
100baa8f4:     	mov	x21, x10
100baa8f8:     	mov	x23, x17
100baa8fc:     	mov	x26, x6
100baa900:     	blr	x8
100baa904:     	mov	x6, x26
100baa908:     	mov	x17, x23
100baa90c:     	mov	x16, x28
100baa910:     	ldp	x15, x26, [x29, #-0xb0]
100baa914:     	mov	x14, x24
100baa918:     	mov	x13, x27
100baa91c:     	ldp	x23, x27, [sp, #0xd0]
100baa920:     	ldr	x11, [sp, #0xa8]
100baa924:     	ldp	x8, x28, [x29, #-0xa0]
100baa928:     	mov	x9, x20
100baa92c:     	mov	x20, x8
100baa930:     	mov	x10, x21
100baa934:     	stp	x25, x16, [x29, #-0xd8]
100baa938:     	stp	x14, x15, [x29, #-0xb8]
100baa93c:     	stur	x13, [x29, #-0xc8]
100baa940:     	stp	x11, x9, [sp, #0xa8]
100baa944:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baa948:     	ldr	x21, [x21, #0x3a0]
100baa94c:     	ldr	x8, [x21]
100baa950:     	add	x8, x8, #0x1
100baa954:     	str	x8, [x21]
100baa958:     	ldr	x8, [x22, #0x38]
100baa95c:     	ldr	x9, [x8, #0x8]
100baa960:     	ldp	x22, x9, [x9, #0x28]
100baa964:     	str	x9, [x8, #0x8]
100baa968:     	mov	w8, #-0x1               ; =-1
100baa96c:     	str	w8, [x22, #0x40]
100baa970:     	ldr	x0, [x22, #0x10]
100baa974:     	cbz	x0, 0x100baa9e0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1108>
100baa978:     	str	xzr, [x22, #0x10]
100baa97c:     	ldr	x8, [x0]
100baa980:     	subs	x8, x8, #0x1
100baa984:     	str	x8, [x0]
100baa988:     	b.ne	0x100baa9e0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1108>
100baa98c:     	ldr	x8, [x0, #0x8]
100baa990:     	ldr	x8, [x8, #0x30]
100baa994:     	stur	x28, [x29, #-0x98]
100baa998:     	mov	x28, x26
100baa99c:     	mov	x26, x23
100baa9a0:     	mov	x23, x19
100baa9a4:     	mov	x19, x6
100baa9a8:     	mov	x24, x10
100baa9ac:     	mov	x25, x20
100baa9b0:     	mov	x20, x27
100baa9b4:     	mov	x27, x17
100baa9b8:     	blr	x8
100baa9bc:     	mov	x17, x27
100baa9c0:     	mov	x27, x20
100baa9c4:     	mov	x20, x25
100baa9c8:     	mov	x10, x24
100baa9cc:     	mov	x6, x19
100baa9d0:     	mov	x19, x23
100baa9d4:     	mov	x23, x26
100baa9d8:     	mov	x26, x28
100baa9dc:     	ldur	x28, [x29, #-0x98]
100baa9e0:     	ldr	x8, [x22]
100baa9e4:     	subs	x8, x8, #0x1
100baa9e8:     	str	x8, [x22]
100baa9ec:     	b.ne	0x100baaa48 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1170>
100baa9f0:     	ldr	x8, [x22, #0x8]
100baa9f4:     	ldr	x8, [x8, #0x30]
100baa9f8:     	mov	x0, x22
100baa9fc:     	stur	x28, [x29, #-0x98]
100baaa00:     	mov	x28, x26
100baaa04:     	mov	x26, x23
100baaa08:     	mov	x23, x19
100baaa0c:     	mov	x19, x6
100baaa10:     	mov	x24, x10
100baaa14:     	mov	x25, x20
100baaa18:     	mov	x20, x27
100baaa1c:     	mov	x27, x17
100baaa20:     	blr	x8
100baaa24:     	mov	x17, x27
100baaa28:     	mov	x27, x20
100baaa2c:     	mov	x20, x25
100baaa30:     	mov	x10, x24
100baaa34:     	mov	x6, x19
100baaa38:     	mov	x19, x23
100baaa3c:     	mov	x23, x26
100baaa40:     	mov	x26, x28
100baaa44:     	ldur	x28, [x29, #-0x98]
100baaa48:     	str	xzr, [x22, #0x88]
100baaa4c:     	ldr	x0, [sp, #0xb0]
100baaa50:     	mov	x22, x17
100baaa54:     	cbz	x10, 0x100baaa90 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x11b8>
100baaa58:     	ldr	x8, [x10]
100baaa5c:     	subs	x8, x8, #0x1
100baaa60:     	str	x8, [x10]
100baaa64:     	b.ne	0x100baaa90 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x11b8>
100baaa68:     	ldr	x8, [x10, #0x8]
100baaa6c:     	ldr	x8, [x8, #0x30]
100baaa70:     	mov	x0, x10
100baaa74:     	mov	x24, x20
100baaa78:     	mov	x20, x6
100baaa7c:     	blr	x8
100baaa80:     	mov	x6, x20
100baaa84:     	mov	x20, x24
100baaa88:     	mov	x17, x22
100baaa8c:     	ldr	x0, [sp, #0xb0]
100baaa90:     	cbz	x6, 0x100baaabc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x11e4>
100baaa94:     	ldr	x8, [x6]
100baaa98:     	subs	x8, x8, #0x1
100baaa9c:     	str	x8, [x6]
100baaaa0:     	b.ne	0x100baaabc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x11e4>
100baaaa4:     	ldr	x8, [x6, #0x8]
100baaaa8:     	ldr	x8, [x8, #0x30]
100baaaac:     	mov	x0, x6
100baaab0:     	blr	x8
100baaab4:     	mov	x17, x22
100baaab8:     	ldr	x0, [sp, #0xb0]
100baaabc:     	cbz	x0, 0x100baaae0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1208>
100baaac0:     	ldr	x8, [x0]
100baaac4:     	subs	x8, x8, #0x1
100baaac8:     	str	x8, [x0]
100baaacc:     	b.ne	0x100baaae0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1208>
100baaad0:     	ldr	x8, [x0, #0x8]
100baaad4:     	ldr	x8, [x8, #0x30]
100baaad8:     	blr	x8
100baaadc:     	mov	x17, x22
100baaae0:     	ldr	x0, [sp, #0xa8]
100baaae4:     	cbz	x0, 0x100baab08 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1230>
100baaae8:     	ldr	x8, [x0]
100baaaec:     	subs	x8, x8, #0x1
100baaaf0:     	str	x8, [x0]
100baaaf4:     	b.ne	0x100baab08 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1230>
100baaaf8:     	ldr	x8, [x0, #0x8]
100baaafc:     	ldr	x8, [x8, #0x30]
100baab00:     	blr	x8
100baab04:     	mov	x17, x22
100baab08:     	cbz	x23, 0x100baab30 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1258>
100baab0c:     	ldr	x8, [x23]
100baab10:     	subs	x8, x8, #0x1
100baab14:     	str	x8, [x23]
100baab18:     	b.ne	0x100baab30 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1258>
100baab1c:     	ldr	x8, [x23, #0x8]
100baab20:     	ldr	x8, [x8, #0x30]
100baab24:     	mov	x0, x23
100baab28:     	blr	x8
100baab2c:     	mov	x17, x22
100baab30:     	ldur	x0, [x29, #-0xd8]
100baab34:     	cbz	x0, 0x100baab58 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1280>
100baab38:     	ldr	x8, [x0]
100baab3c:     	subs	x8, x8, #0x1
100baab40:     	str	x8, [x0]
100baab44:     	b.ne	0x100baab58 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1280>
100baab48:     	ldr	x8, [x0, #0x8]
100baab4c:     	ldr	x8, [x8, #0x30]
100baab50:     	blr	x8
100baab54:     	mov	x17, x22
100baab58:     	ldr	x23, [sp, #0xe0]
100baab5c:     	ldur	x24, [x29, #-0xc0]
100baab60:     	cbz	x17, 0x100baab84 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12ac>
100baab64:     	ldr	x8, [x17]
100baab68:     	subs	x8, x8, #0x1
100baab6c:     	str	x8, [x17]
100baab70:     	b.ne	0x100baab84 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12ac>
100baab74:     	ldr	x8, [x17, #0x8]
100baab78:     	ldr	x8, [x8, #0x30]
100baab7c:     	mov	x0, x17
100baab80:     	blr	x8
100baab84:     	ldr	x0, [sp, #0xb8]
100baab88:     	cbz	x0, 0x100baaba8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12d0>
100baab8c:     	ldr	x8, [x0]
100baab90:     	subs	x8, x8, #0x1
100baab94:     	str	x8, [x0]
100baab98:     	b.ne	0x100baaba8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12d0>
100baab9c:     	ldr	x8, [x0, #0x8]
100baaba0:     	ldr	x8, [x8, #0x30]
100baaba4:     	blr	x8
100baaba8:     	ldur	x0, [x29, #-0xd0]
100baabac:     	cbz	x0, 0x100baabcc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12f4>
100baabb0:     	ldr	x8, [x0]
100baabb4:     	subs	x8, x8, #0x1
100baabb8:     	str	x8, [x0]
100baabbc:     	b.ne	0x100baabcc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x12f4>
100baabc0:     	ldr	x8, [x0, #0x8]
100baabc4:     	ldr	x8, [x8, #0x30]
100baabc8:     	blr	x8
100baabcc:     	ldur	x0, [x29, #-0xb0]
100baabd0:     	cbz	x0, 0x100baabf0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1318>
100baabd4:     	ldr	x8, [x0]
100baabd8:     	subs	x8, x8, #0x1
100baabdc:     	str	x8, [x0]
100baabe0:     	b.ne	0x100baabf0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1318>
100baabe4:     	ldr	x8, [x0, #0x8]
100baabe8:     	ldr	x8, [x8, #0x30]
100baabec:     	blr	x8
100baabf0:     	ldur	x0, [x29, #-0xb8]
100baabf4:     	cbz	x0, 0x100baac14 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x133c>
100baabf8:     	ldr	x8, [x0]
100baabfc:     	subs	x8, x8, #0x1
100baac00:     	str	x8, [x0]
100baac04:     	b.ne	0x100baac14 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x133c>
100baac08:     	ldr	x8, [x0, #0x8]
100baac0c:     	ldr	x8, [x8, #0x30]
100baac10:     	blr	x8
100baac14:     	cbz	x28, 0x100baac38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1360>
100baac18:     	ldr	x8, [x28]
100baac1c:     	subs	x8, x8, #0x1
100baac20:     	str	x8, [x28]
100baac24:     	b.ne	0x100baac38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1360>
100baac28:     	ldr	x8, [x28, #0x8]
100baac2c:     	ldr	x8, [x8, #0x30]
100baac30:     	mov	x0, x28
100baac34:     	blr	x8
100baac38:     	ldur	x22, [x29, #-0x78]
100baac3c:     	cbz	x20, 0x100baac60 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1388>
100baac40:     	ldr	x8, [x20]
100baac44:     	subs	x8, x8, #0x1
100baac48:     	str	x8, [x20]
100baac4c:     	b.ne	0x100baac60 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1388>
100baac50:     	ldr	x8, [x20, #0x8]
100baac54:     	ldr	x8, [x8, #0x30]
100baac58:     	mov	x0, x20
100baac5c:     	blr	x8
100baac60:     	ldur	x20, [x29, #-0x80]
100baac64:     	cbz	x23, 0x100baac88 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13b0>
100baac68:     	ldr	x8, [x23]
100baac6c:     	subs	x8, x8, #0x1
100baac70:     	str	x8, [x23]
100baac74:     	b.ne	0x100baac88 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13b0>
100baac78:     	ldr	x8, [x23, #0x8]
100baac7c:     	ldr	x8, [x8, #0x30]
100baac80:     	mov	x0, x23
100baac84:     	blr	x8
100baac88:     	cbz	x27, 0x100baacac <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13d4>
100baac8c:     	ldr	x8, [x27]
100baac90:     	subs	x8, x8, #0x1
100baac94:     	str	x8, [x27]
100baac98:     	b.ne	0x100baacac <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13d4>
100baac9c:     	ldr	x8, [x27, #0x8]
100baaca0:     	ldr	x8, [x8, #0x30]
100baaca4:     	mov	x0, x27
100baaca8:     	blr	x8
100baacac:     	ldur	x0, [x29, #-0xc8]
100baacb0:     	cbz	x0, 0x100baacd0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13f8>
100baacb4:     	ldr	x8, [x0]
100baacb8:     	subs	x8, x8, #0x1
100baacbc:     	str	x8, [x0]
100baacc0:     	b.ne	0x100baacd0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x13f8>
100baacc4:     	ldr	x8, [x0, #0x8]
100baacc8:     	ldr	x8, [x8, #0x30]
100baaccc:     	blr	x8
100baacd0:     	cbz	x26, 0x100baacf4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x141c>
100baacd4:     	ldr	x8, [x26]
100baacd8:     	subs	x8, x8, #0x1
100baacdc:     	str	x8, [x26]
100baace0:     	b.ne	0x100baacf4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x141c>
100baace4:     	ldr	x8, [x26, #0x8]
100baace8:     	ldr	x8, [x8, #0x30]
100baacec:     	mov	x0, x26
100baacf0:     	blr	x8
100baacf4:     	cbz	x24, 0x100baad18 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1440>
100baacf8:     	ldr	x8, [x24]
100baacfc:     	subs	x8, x8, #0x1
100baad00:     	str	x8, [x24]
100baad04:     	b.ne	0x100baad18 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1440>
100baad08:     	ldr	x8, [x24, #0x8]
100baad0c:     	ldr	x8, [x8, #0x30]
100baad10:     	mov	x0, x24
100baad14:     	blr	x8
100baad18:     	ldr	x8, [x22]
100baad1c:     	subs	x8, x8, #0x1
100baad20:     	str	x8, [x22]
100baad24:     	b.ne	0x100baad38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1460>
100baad28:     	ldr	x8, [x22, #0x8]
100baad2c:     	ldr	x8, [x8, #0x30]
100baad30:     	mov	x0, x22
100baad34:     	blr	x8
100baad38:     	ldr	x8, [x20]
100baad3c:     	subs	x8, x8, #0x1
100baad40:     	str	x8, [x20]
100baad44:     	b.ne	0x100baa13c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x864>
100baad48:     	ldr	x8, [x20, #0x8]
100baad4c:     	ldr	x8, [x8, #0x30]
100baad50:     	mov	x0, x20
100baad54:     	blr	x8
100baad58:     	b	0x100baa13c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x864>
100baad5c:     	mov	x14, #0x0               ; =0
100baad60:     	mov	x2, #0x0                ; =0
100baad64:     	mov	x15, #0x0               ; =0
100baad68:     	mov	x27, #0x0               ; =0
100baad6c:     	mov	x13, #0x0               ; =0
100baad70:     	mov	x26, #0x0               ; =0
100baad74:     	mov	x24, #0x0               ; =0
100baad78:     	mov	x16, #0x0               ; =0
100baad7c:     	mov	x17, #0x0               ; =0
100baad80:     	mov	x3, #0x0                ; =0
100baad84:     	mov	x5, #0x0                ; =0
100baad88:     	mov	x11, #0x0               ; =0
100baad8c:     	mov	x23, #0x0               ; =0
100baad90:     	mov	x12, #0x0               ; =0
100baad94:     	mov	x10, #0x0               ; =0
100baad98:     	ldr	q0, [x22, #0x60]
100baad9c:     	str	q0, [sp, #0xc0]
100baada0:     	ldr	x4, [x22, #0x70]
100baada4:     	stp	xzr, xzr, [x22, #0x68]
100baada8:     	str	xzr, [x22, #0x60]
100baadac:     	mov	w1, #0xc8               ; =200
100baadb0:     	ldp	x6, x9, [x29, #-0xa0]
100baadb4:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baadb8:     	mov	x21, #0x0               ; =0
100baadbc:     	b	0x100baae74 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x159c>
100baadc0:     	mov	x14, #0x0               ; =0
100baadc4:     	mov	x2, #0x0                ; =0
100baadc8:     	mov	x15, #0x0               ; =0
100baadcc:     	mov	x27, #0x0               ; =0
100baadd0:     	mov	x13, #0x0               ; =0
100baadd4:     	mov	x26, #0x0               ; =0
100baadd8:     	mov	x24, #0x0               ; =0
100baaddc:     	mov	x16, #0x0               ; =0
100baade0:     	mov	x17, #0x0               ; =0
100baade4:     	mov	x3, #0x0                ; =0
100baade8:     	mov	x5, #0x0                ; =0
100baadec:     	mov	x11, #0x0               ; =0
100baadf0:     	mov	x23, #0x0               ; =0
100baadf4:     	mov	x12, #0x0               ; =0
100baadf8:     	mov	x10, #0x0               ; =0
100baadfc:     	ldr	q0, [x22, #0x60]
100baae00:     	str	q0, [sp, #0xc0]
100baae04:     	ldr	x4, [x22, #0x70]
100baae08:     	stp	xzr, xzr, [x22, #0x68]
100baae0c:     	str	xzr, [x22, #0x60]
100baae10:     	mov	w1, #0xc5               ; =197
100baae14:     	ldur	x9, [x29, #-0x98]
100baae18:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baae1c:     	mov	x14, #0x0               ; =0
100baae20:     	mov	x2, #0x0                ; =0
100baae24:     	mov	x15, #0x0               ; =0
100baae28:     	mov	x27, #0x0               ; =0
100baae2c:     	mov	x13, #0x0               ; =0
100baae30:     	mov	x26, #0x0               ; =0
100baae34:     	mov	x24, #0x0               ; =0
100baae38:     	mov	x16, #0x0               ; =0
100baae3c:     	mov	x17, #0x0               ; =0
100baae40:     	mov	x3, #0x0                ; =0
100baae44:     	mov	x5, #0x0                ; =0
100baae48:     	mov	x11, #0x0               ; =0
100baae4c:     	mov	x23, #0x0               ; =0
100baae50:     	mov	x12, #0x0               ; =0
100baae54:     	ldr	q0, [x22, #0x60]
100baae58:     	str	q0, [sp, #0xc0]
100baae5c:     	ldr	x4, [x22, #0x70]
100baae60:     	stp	xzr, xzr, [x22, #0x68]
100baae64:     	str	xzr, [x22, #0x60]
100baae68:     	mov	w1, #0xca               ; =202
100baae6c:     	b	0x100baafdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1704>
100baae70:     	mov	x21, x28
100baae74:     	mov	w8, #0xd0               ; =208
100baae78:     	str	w8, [x25, #0x28]
100baae7c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baae80:     	ldr	x2, [x8, #0x2d8]
100baae84:     	mov	x0, x22
100baae88:     	mov	x1, x23
100baae8c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baae90:     	cbz	x0, 0x100baaf8c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x16b4>
100baae94:     	mov	x1, x0
100baae98:     	cmp	x0, x28
100baae9c:     	str	x0, [sp, #0xd0]
100baaea0:     	b.eq	0x100baafe8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1710>
100baaea4:     	mov	w8, #0xd3               ; =211
100baaea8:     	str	w8, [x25, #0x28]
100baaeac:     	stp	x24, x19, [x29, #-0x70]
100baaeb0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baaeb4:     	ldr	x2, [x8, #0x558]
100baaeb8:     	sub	x3, x29, #0x70
100baaebc:     	mov	x0, x22
100baaec0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baaec4:     	cbz	x0, 0x100bab04c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1774>
100baaec8:     	ldr	x9, [sp, #0xb0]
100baaecc:     	cmp	x9, x28
100baaed0:     	b.eq	0x100baaefc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1624>
100baaed4:     	ldr	x8, [x21]
100baaed8:     	subs	x8, x8, #0x1
100baaedc:     	str	x8, [x21]
100baaee0:     	b.ne	0x100baaefc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1624>
100baaee4:     	ldr	x8, [x21, #0x8]
100baaee8:     	ldr	x8, [x8, #0x30]
100baaeec:     	mov	x27, x0
100baaef0:     	mov	x0, x21
100baaef4:     	blr	x8
100baaef8:     	mov	x0, x27
100baaefc:     	cmp	x0, x28
100baaf00:     	b.eq	0x100bab0a8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x17d0>
100baaf04:     	mov	w8, #0xd8               ; =216
100baaf08:     	str	w8, [x25, #0x28]
100baaf0c:     	stp	x24, x0, [x29, #-0x70]
100baaf10:     	mov	x28, x0
100baaf14:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baaf18:     	ldr	x2, [x8, #0x350]
100baaf1c:     	sub	x3, x29, #0x70
100baaf20:     	mov	x0, x22
100baaf24:     	mov	x1, x23
100baaf28:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baaf2c:     	cbz	x0, 0x100bab1f8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1920>
100baaf30:     	mov	x21, x0
100baaf34:     	stur	xzr, [x29, #-0xc0]
100baaf38:     	mov	x26, #0x0               ; =0
100baaf3c:     	mov	x13, #0x0               ; =0
100baaf40:     	mov	x27, #0x0               ; =0
100baaf44:     	str	xzr, [sp, #0xe0]
100baaf48:     	mov	x20, #0x0               ; =0
100baaf4c:     	mov	x14, #0x0               ; =0
100baaf50:     	mov	x15, #0x0               ; =0
100baaf54:     	mov	x16, #0x0               ; =0
100baaf58:     	str	xzr, [sp, #0xb8]
100baaf5c:     	mov	x17, #0x0               ; =0
100baaf60:     	mov	x25, #0x0               ; =0
100baaf64:     	ldr	x8, [x0]
100baaf68:     	subs	x8, x8, #0x1
100baaf6c:     	str	x8, [x0]
100baaf70:     	ldp	x6, x10, [x29, #-0xa0]
100baaf74:     	ldr	x9, [sp, #0xb0]
100baaf78:     	mov	x11, x28
100baaf7c:     	mov	x28, #0x0               ; =0
100baaf80:     	ldr	x23, [sp, #0xd0]
100baaf84:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100baaf88:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100baaf8c:     	mov	x14, #0x0               ; =0
100baaf90:     	mov	x2, #0x0                ; =0
100baaf94:     	mov	x15, #0x0               ; =0
100baaf98:     	mov	x27, #0x0               ; =0
100baaf9c:     	mov	x13, #0x0               ; =0
100baafa0:     	mov	x26, #0x0               ; =0
100baafa4:     	mov	x24, #0x0               ; =0
100baafa8:     	mov	x16, #0x0               ; =0
100baafac:     	mov	x17, #0x0               ; =0
100baafb0:     	mov	x3, #0x0                ; =0
100baafb4:     	mov	x5, #0x0                ; =0
100baafb8:     	mov	x11, #0x0               ; =0
100baafbc:     	mov	x23, #0x0               ; =0
100baafc0:     	ldr	q0, [x22, #0x60]
100baafc4:     	str	q0, [sp, #0xc0]
100baafc8:     	ldr	x4, [x22, #0x70]
100baafcc:     	stp	xzr, xzr, [x22, #0x68]
100baafd0:     	str	xzr, [x22, #0x60]
100baafd4:     	mov	w1, #0xd0               ; =208
100baafd8:     	mov	x12, x21
100baafdc:     	ldp	x6, x9, [x29, #-0xa0]
100baafe0:     	ldr	x10, [sp, #0xb0]
100baafe4:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baafe8:     	str	x21, [sp, #0xa8]
100baafec:     	b	0x100bab0ac <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x17d4>
100baaff0:     	mov	x14, #0x0               ; =0
100baaff4:     	mov	x15, #0x0               ; =0
100baaff8:     	mov	x27, #0x0               ; =0
100baaffc:     	mov	x13, #0x0               ; =0
100bab000:     	mov	x26, #0x0               ; =0
100bab004:     	mov	x24, #0x0               ; =0
100bab008:     	mov	x16, #0x0               ; =0
100bab00c:     	mov	x17, #0x0               ; =0
100bab010:     	mov	x3, #0x0                ; =0
100bab014:     	mov	x5, #0x0                ; =0
100bab018:     	mov	x11, #0x0               ; =0
100bab01c:     	mov	x23, #0x0               ; =0
100bab020:     	ldr	q0, [x22, #0x60]
100bab024:     	str	q0, [sp, #0xc0]
100bab028:     	ldr	x4, [x22, #0x70]
100bab02c:     	stp	xzr, xzr, [x22, #0x68]
100bab030:     	str	xzr, [x22, #0x60]
100bab034:     	mov	w1, #0xcc               ; =204
100bab038:     	ldp	x6, x9, [x29, #-0xa0]
100bab03c:     	ldr	x10, [sp, #0xb0]
100bab040:     	mov	x12, x28
100bab044:     	mov	x2, #0x0                ; =0
100bab048:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab04c:     	mov	x14, #0x0               ; =0
100bab050:     	mov	x2, #0x0                ; =0
100bab054:     	mov	x15, #0x0               ; =0
100bab058:     	mov	x27, #0x0               ; =0
100bab05c:     	mov	x13, #0x0               ; =0
100bab060:     	mov	x26, #0x0               ; =0
100bab064:     	mov	x24, #0x0               ; =0
100bab068:     	mov	x16, #0x0               ; =0
100bab06c:     	mov	x17, #0x0               ; =0
100bab070:     	mov	x3, #0x0                ; =0
100bab074:     	mov	x5, #0x0                ; =0
100bab078:     	mov	x11, #0x0               ; =0
100bab07c:     	ldr	q0, [x22, #0x60]
100bab080:     	str	q0, [sp, #0xc0]
100bab084:     	ldr	x4, [x22, #0x70]
100bab088:     	stp	xzr, xzr, [x22, #0x68]
100bab08c:     	str	xzr, [x22, #0x60]
100bab090:     	mov	w1, #0xd3               ; =211
100bab094:     	mov	x12, x21
100bab098:     	ldp	x6, x9, [x29, #-0xa0]
100bab09c:     	ldr	x10, [sp, #0xb0]
100bab0a0:     	ldr	x23, [sp, #0xd0]
100bab0a4:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab0a8:     	str	x28, [sp, #0xa8]
100bab0ac:     	mov	w8, #0xdb               ; =219
100bab0b0:     	str	w8, [x25, #0x28]
100bab0b4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab0b8:     	ldr	x2, [x8, #0x298]
100bab0bc:     	mov	x0, x22
100bab0c0:     	mov	x1, x23
100bab0c4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bab0c8:     	cbz	x0, 0x100bab190 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x18b8>
100bab0cc:     	cmp	x0, x28
100bab0d0:     	stur	x0, [x29, #-0xd8]
100bab0d4:     	b.eq	0x100bab1e8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1910>
100bab0d8:     	mov	x1, x0
100bab0dc:     	mov	w8, #0xdd               ; =221
100bab0e0:     	mov	x20, x25
100bab0e4:     	str	w8, [x25, #0x28]
100bab0e8:     	stp	x24, x19, [x29, #-0x70]
100bab0ec:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab0f0:     	ldr	x2, [x8, #0x558]
100bab0f4:     	sub	x3, x29, #0x70
100bab0f8:     	mov	x0, x22
100bab0fc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab100:     	cbz	x0, 0x100bab254 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x197c>
100bab104:     	cmp	x0, x28
100bab108:     	b.eq	0x100bab2b0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x19d8>
100bab10c:     	mov	w8, #0xdf               ; =223
100bab110:     	str	w8, [x20, #0x28]
100bab114:     	stp	x24, x0, [x29, #-0x70]
100bab118:     	mov	x28, x0
100bab11c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab120:     	ldr	x2, [x8, #0x350]
100bab124:     	sub	x3, x29, #0x70
100bab128:     	mov	x0, x22
100bab12c:     	mov	x1, x23
100bab130:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab134:     	cbz	x0, 0x100bab478 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1ba0>
100bab138:     	mov	x21, x0
100bab13c:     	stur	xzr, [x29, #-0xc0]
100bab140:     	mov	x26, #0x0               ; =0
100bab144:     	mov	x13, #0x0               ; =0
100bab148:     	mov	x27, #0x0               ; =0
100bab14c:     	str	xzr, [sp, #0xe0]
100bab150:     	mov	x20, #0x0               ; =0
100bab154:     	mov	x14, #0x0               ; =0
100bab158:     	mov	x15, #0x0               ; =0
100bab15c:     	mov	x16, #0x0               ; =0
100bab160:     	str	xzr, [sp, #0xb8]
100bab164:     	ldr	x8, [x0]
100bab168:     	subs	x8, x8, #0x1
100bab16c:     	str	x8, [x0]
100bab170:     	ldp	x6, x10, [x29, #-0xa0]
100bab174:     	ldp	x11, x9, [sp, #0xa8]
100bab178:     	ldur	x25, [x29, #-0xd8]
100bab17c:     	ldr	x23, [sp, #0xd0]
100bab180:     	mov	x17, x28
100bab184:     	mov	x28, #0x0               ; =0
100bab188:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bab18c:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bab190:     	mov	x14, #0x0               ; =0
100bab194:     	mov	x2, #0x0                ; =0
100bab198:     	mov	x15, #0x0               ; =0
100bab19c:     	mov	x27, #0x0               ; =0
100bab1a0:     	mov	x13, #0x0               ; =0
100bab1a4:     	mov	x26, #0x0               ; =0
100bab1a8:     	mov	x24, #0x0               ; =0
100bab1ac:     	mov	x16, #0x0               ; =0
100bab1b0:     	mov	x17, #0x0               ; =0
100bab1b4:     	mov	x3, #0x0                ; =0
100bab1b8:     	mov	x5, #0x0                ; =0
100bab1bc:     	mov	x11, #0x0               ; =0
100bab1c0:     	ldr	q0, [x22, #0x60]
100bab1c4:     	str	q0, [sp, #0xc0]
100bab1c8:     	ldr	x4, [x22, #0x70]
100bab1cc:     	stp	xzr, xzr, [x22, #0x68]
100bab1d0:     	str	xzr, [x22, #0x60]
100bab1d4:     	mov	w1, #0xdb               ; =219
100bab1d8:     	ldp	x6, x9, [x29, #-0xa0]
100bab1dc:     	ldp	x12, x10, [sp, #0xa8]
100bab1e0:     	ldr	x23, [sp, #0xd0]
100bab1e4:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab1e8:     	mov	x20, x25
100bab1ec:     	ldr	x27, [sp, #0xd0]
100bab1f0:     	str	xzr, [sp, #0xd8]
100bab1f4:     	b	0x100bab2b8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x19e0>
100bab1f8:     	mov	x14, #0x0               ; =0
100bab1fc:     	mov	x15, #0x0               ; =0
100bab200:     	mov	x27, #0x0               ; =0
100bab204:     	mov	x13, #0x0               ; =0
100bab208:     	mov	x26, #0x0               ; =0
100bab20c:     	mov	x24, #0x0               ; =0
100bab210:     	mov	x16, #0x0               ; =0
100bab214:     	mov	x17, #0x0               ; =0
100bab218:     	mov	x3, #0x0                ; =0
100bab21c:     	mov	x5, #0x0                ; =0
100bab220:     	mov	x11, #0x0               ; =0
100bab224:     	ldr	q0, [x22, #0x60]
100bab228:     	str	q0, [sp, #0xc0]
100bab22c:     	ldr	x4, [x22, #0x70]
100bab230:     	stp	xzr, xzr, [x22, #0x68]
100bab234:     	str	xzr, [x22, #0x60]
100bab238:     	mov	w1, #0xd8               ; =216
100bab23c:     	ldp	x6, x9, [x29, #-0xa0]
100bab240:     	ldr	x10, [sp, #0xb0]
100bab244:     	mov	x12, x28
100bab248:     	mov	x2, #0x0                ; =0
100bab24c:     	ldr	x23, [sp, #0xd0]
100bab250:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab254:     	mov	x14, #0x0               ; =0
100bab258:     	mov	x2, #0x0                ; =0
100bab25c:     	mov	x15, #0x0               ; =0
100bab260:     	mov	x27, #0x0               ; =0
100bab264:     	mov	x13, #0x0               ; =0
100bab268:     	mov	x26, #0x0               ; =0
100bab26c:     	mov	x24, #0x0               ; =0
100bab270:     	mov	x16, #0x0               ; =0
100bab274:     	mov	x17, #0x0               ; =0
100bab278:     	mov	x3, #0x0                ; =0
100bab27c:     	mov	x5, #0x0                ; =0
100bab280:     	ldr	q0, [x22, #0x60]
100bab284:     	str	q0, [sp, #0xc0]
100bab288:     	ldr	x4, [x22, #0x70]
100bab28c:     	stp	xzr, xzr, [x22, #0x68]
100bab290:     	str	xzr, [x22, #0x60]
100bab294:     	mov	w1, #0xdd               ; =221
100bab298:     	ldp	x6, x9, [x29, #-0xa0]
100bab29c:     	ldp	x12, x10, [sp, #0xa8]
100bab2a0:     	ldur	x11, [x29, #-0xd8]
100bab2a4:     	mov	x25, x20
100bab2a8:     	ldr	x23, [sp, #0xd0]
100bab2ac:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab2b0:     	ldr	x27, [sp, #0xd0]
100bab2b4:     	str	x28, [sp, #0xd8]
100bab2b8:     	mov	w21, #0xe2              ; =226
100bab2bc:     	mov	x25, x20
100bab2c0:     	str	w21, [x20, #0x28]
100bab2c4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab2c8:     	ldr	x2, [x8, #0x280]
100bab2cc:     	mov	x0, x22
100bab2d0:     	mov	x1, x23
100bab2d4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bab2d8:     	cbz	x0, 0x100bab3cc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1af4>
100bab2dc:     	mov	x20, x0
100bab2e0:     	stur	x25, [x29, #-0xb0]
100bab2e4:     	str	w21, [x25, #0x28]
100bab2e8:     	stp	x24, x19, [x29, #-0x70]
100bab2ec:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab2f0:     	ldr	x2, [x25, #0x558]
100bab2f4:     	sub	x3, x29, #0x70
100bab2f8:     	mov	x0, x22
100bab2fc:     	mov	x1, x20
100bab300:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab304:     	mov	x26, x0
100bab308:     	ldr	x8, [x20]
100bab30c:     	subs	x8, x8, #0x1
100bab310:     	str	x8, [x20]
100bab314:     	b.ne	0x100bab328 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1a50>
100bab318:     	ldr	x8, [x20, #0x8]
100bab31c:     	ldr	x8, [x8, #0x30]
100bab320:     	mov	x0, x20
100bab324:     	blr	x8
100bab328:     	ldur	x9, [x29, #-0x98]
100bab32c:     	ldp	x12, x10, [sp, #0xa8]
100bab330:     	mov	x20, x27
100bab334:     	ldur	x11, [x29, #-0xd8]
100bab338:     	cbz	x26, 0x100bab424 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1b4c>
100bab33c:     	cmp	x26, x28
100bab340:     	b.eq	0x100bab4d4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1bfc>
100bab344:     	mov	w8, #0xe7               ; =231
100bab348:     	ldur	x9, [x29, #-0xb0]
100bab34c:     	str	w8, [x9, #0x28]
100bab350:     	stp	x24, x26, [x29, #-0x70]
100bab354:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab358:     	ldr	x2, [x8, #0x350]
100bab35c:     	sub	x3, x29, #0x70
100bab360:     	mov	x0, x22
100bab364:     	mov	x1, x23
100bab368:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab36c:     	mov	x3, x26
100bab370:     	cbz	x0, 0x100bab5d8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1d00>
100bab374:     	mov	x21, x0
100bab378:     	str	x3, [sp, #0xb8]
100bab37c:     	stur	xzr, [x29, #-0xc0]
100bab380:     	mov	x26, #0x0               ; =0
100bab384:     	mov	x13, #0x0               ; =0
100bab388:     	mov	x27, #0x0               ; =0
100bab38c:     	str	xzr, [sp, #0xe0]
100bab390:     	mov	x28, #0x0               ; =0
100bab394:     	mov	x14, #0x0               ; =0
100bab398:     	mov	x15, #0x0               ; =0
100bab39c:     	mov	x16, #0x0               ; =0
100bab3a0:     	ldr	x8, [x0]
100bab3a4:     	subs	x8, x8, #0x1
100bab3a8:     	str	x8, [x0]
100bab3ac:     	ldp	x6, x10, [x29, #-0xa0]
100bab3b0:     	ldp	x11, x9, [sp, #0xa8]
100bab3b4:     	ldur	x25, [x29, #-0xd8]
100bab3b8:     	mov	x23, x20
100bab3bc:     	mov	x20, #0x0               ; =0
100bab3c0:     	ldr	x17, [sp, #0xd8]
100bab3c4:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bab3c8:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bab3cc:     	mov	x14, #0x0               ; =0
100bab3d0:     	mov	x2, #0x0                ; =0
100bab3d4:     	mov	x15, #0x0               ; =0
100bab3d8:     	mov	x13, #0x0               ; =0
100bab3dc:     	mov	x26, #0x0               ; =0
100bab3e0:     	mov	x24, #0x0               ; =0
100bab3e4:     	mov	x16, #0x0               ; =0
100bab3e8:     	mov	x17, #0x0               ; =0
100bab3ec:     	mov	x3, #0x0                ; =0
100bab3f0:     	ldr	q0, [x22, #0x60]
100bab3f4:     	str	q0, [sp, #0xc0]
100bab3f8:     	ldr	x4, [x22, #0x70]
100bab3fc:     	stp	xzr, xzr, [x22, #0x68]
100bab400:     	str	xzr, [x22, #0x60]
100bab404:     	mov	w1, #0xe2               ; =226
100bab408:     	ldp	x6, x9, [x29, #-0xa0]
100bab40c:     	ldp	x12, x10, [sp, #0xa8]
100bab410:     	mov	x23, x27
100bab414:     	mov	x27, #0x0               ; =0
100bab418:     	ldr	x5, [sp, #0xd8]
100bab41c:     	ldur	x11, [x29, #-0xd8]
100bab420:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab424:     	mov	x14, #0x0               ; =0
100bab428:     	mov	x2, #0x0                ; =0
100bab42c:     	mov	x15, #0x0               ; =0
100bab430:     	mov	x27, #0x0               ; =0
100bab434:     	mov	x13, #0x0               ; =0
100bab438:     	mov	x24, #0x0               ; =0
100bab43c:     	mov	x16, #0x0               ; =0
100bab440:     	mov	x17, #0x0               ; =0
100bab444:     	mov	x0, #0x0                ; =0
100bab448:     	mov	x3, #0x0                ; =0
100bab44c:     	ldr	q0, [x22, #0x60]
100bab450:     	str	q0, [sp, #0xc0]
100bab454:     	ldr	x4, [x22, #0x70]
100bab458:     	stp	xzr, xzr, [x22, #0x68]
100bab45c:     	str	xzr, [x22, #0x60]
100bab460:     	mov	w1, #0xe2               ; =226
100bab464:     	ldur	x6, [x29, #-0xa0]
100bab468:     	ldr	x5, [sp, #0xd8]
100bab46c:     	ldur	x25, [x29, #-0xb0]
100bab470:     	mov	x23, x20
100bab474:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab478:     	mov	x14, #0x0               ; =0
100bab47c:     	mov	x2, #0x0                ; =0
100bab480:     	mov	x15, #0x0               ; =0
100bab484:     	mov	x27, #0x0               ; =0
100bab488:     	mov	x13, #0x0               ; =0
100bab48c:     	mov	x26, #0x0               ; =0
100bab490:     	mov	x24, #0x0               ; =0
100bab494:     	mov	x16, #0x0               ; =0
100bab498:     	mov	x17, #0x0               ; =0
100bab49c:     	mov	x3, #0x0                ; =0
100bab4a0:     	ldr	q0, [x22, #0x60]
100bab4a4:     	str	q0, [sp, #0xc0]
100bab4a8:     	ldr	x4, [x22, #0x70]
100bab4ac:     	stp	xzr, xzr, [x22, #0x68]
100bab4b0:     	str	xzr, [x22, #0x60]
100bab4b4:     	mov	w1, #0xdf               ; =223
100bab4b8:     	ldp	x6, x9, [x29, #-0xa0]
100bab4bc:     	ldp	x12, x10, [sp, #0xa8]
100bab4c0:     	ldur	x11, [x29, #-0xd8]
100bab4c4:     	mov	x25, x20
100bab4c8:     	ldr	x23, [sp, #0xd0]
100bab4cc:     	mov	x5, x28
100bab4d0:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab4d4:     	mov	w26, #0xeb              ; =235
100bab4d8:     	ldur	x21, [x29, #-0xb0]
100bab4dc:     	str	w26, [x21, #0x28]
100bab4e0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab4e4:     	ldr	x2, [x8, #0x2a0]
100bab4e8:     	mov	x0, x22
100bab4ec:     	mov	x1, x23
100bab4f0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bab4f4:     	cbz	x0, 0x100bab630 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1d58>
100bab4f8:     	mov	x20, x0
100bab4fc:     	str	w26, [x21, #0x28]
100bab500:     	stp	x24, x19, [x29, #-0x70]
100bab504:     	ldr	x2, [x25, #0x558]
100bab508:     	sub	x3, x29, #0x70
100bab50c:     	mov	x0, x22
100bab510:     	mov	x1, x20
100bab514:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab518:     	mov	x23, x0
100bab51c:     	ldr	x8, [x20]
100bab520:     	subs	x8, x8, #0x1
100bab524:     	str	x8, [x20]
100bab528:     	b.ne	0x100bab53c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1c64>
100bab52c:     	ldr	x8, [x20, #0x8]
100bab530:     	ldr	x8, [x8, #0x30]
100bab534:     	mov	x0, x20
100bab538:     	blr	x8
100bab53c:     	cbz	x23, 0x100bab68c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1db4>
100bab540:     	cmp	x23, x28
100bab544:     	b.eq	0x100bab6dc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1e04>
100bab548:     	mov	w8, #0xf1               ; =241
100bab54c:     	ldur	x9, [x29, #-0xb0]
100bab550:     	str	w8, [x9, #0x28]
100bab554:     	ldp	x0, x8, [x29, #-0x88]
100bab558:     	stp	x8, x23, [x29, #-0x70]
100bab55c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab560:     	ldr	x2, [x8, #0x350]
100bab564:     	sub	x3, x29, #0x70
100bab568:     	ldur	x1, [x29, #-0x78]
100bab56c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab570:     	cbz	x0, 0x100bab7e4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1f0c>
100bab574:     	mov	x21, x0
100bab578:     	stur	xzr, [x29, #-0xc0]
100bab57c:     	mov	x26, #0x0               ; =0
100bab580:     	mov	x13, #0x0               ; =0
100bab584:     	mov	x27, #0x0               ; =0
100bab588:     	str	xzr, [sp, #0xe0]
100bab58c:     	mov	x20, #0x0               ; =0
100bab590:     	mov	x28, #0x0               ; =0
100bab594:     	mov	x14, #0x0               ; =0
100bab598:     	mov	x15, #0x0               ; =0
100bab59c:     	ldr	x8, [x0]
100bab5a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab5a4:     	ldr	x9, [x9, #0x388]
100bab5a8:     	str	x9, [sp, #0xb8]
100bab5ac:     	subs	x8, x8, #0x1
100bab5b0:     	str	x8, [x0]
100bab5b4:     	ldp	x6, x10, [x29, #-0xa0]
100bab5b8:     	ldp	x19, x22, [x29, #-0x90]
100bab5bc:     	ldp	x11, x9, [sp, #0xa8]
100bab5c0:     	ldp	x8, x17, [sp, #0xd0]
100bab5c4:     	ldur	x25, [x29, #-0xd8]
100bab5c8:     	mov	x16, x23
100bab5cc:     	mov	x23, x8
100bab5d0:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bab5d4:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bab5d8:     	mov	x14, #0x0               ; =0
100bab5dc:     	mov	x2, #0x0                ; =0
100bab5e0:     	mov	x15, #0x0               ; =0
100bab5e4:     	mov	x27, #0x0               ; =0
100bab5e8:     	mov	x13, #0x0               ; =0
100bab5ec:     	mov	x26, #0x0               ; =0
100bab5f0:     	mov	x24, #0x0               ; =0
100bab5f4:     	mov	x16, #0x0               ; =0
100bab5f8:     	mov	x17, #0x0               ; =0
100bab5fc:     	ldr	q0, [x22, #0x60]
100bab600:     	str	q0, [sp, #0xc0]
100bab604:     	ldr	x4, [x22, #0x70]
100bab608:     	stp	xzr, xzr, [x22, #0x68]
100bab60c:     	str	xzr, [x22, #0x60]
100bab610:     	mov	w1, #0xe7               ; =231
100bab614:     	ldp	x6, x9, [x29, #-0xa0]
100bab618:     	ldp	x12, x10, [sp, #0xa8]
100bab61c:     	ldur	x11, [x29, #-0xd8]
100bab620:     	ldur	x25, [x29, #-0xb0]
100bab624:     	mov	x23, x20
100bab628:     	ldr	x5, [sp, #0xd8]
100bab62c:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab630:     	mov	x14, #0x0               ; =0
100bab634:     	mov	x2, #0x0                ; =0
100bab638:     	mov	x15, #0x0               ; =0
100bab63c:     	mov	x27, #0x0               ; =0
100bab640:     	mov	x13, #0x0               ; =0
100bab644:     	mov	x26, #0x0               ; =0
100bab648:     	mov	x24, #0x0               ; =0
100bab64c:     	mov	x16, #0x0               ; =0
100bab650:     	mov	x17, #0x0               ; =0
100bab654:     	ldr	q0, [x22, #0x60]
100bab658:     	str	q0, [sp, #0xc0]
100bab65c:     	ldr	x4, [x22, #0x70]
100bab660:     	stp	xzr, xzr, [x22, #0x68]
100bab664:     	str	xzr, [x22, #0x60]
100bab668:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab66c:     	ldr	x3, [x3, #0x388]
100bab670:     	mov	w1, #0xeb               ; =235
100bab674:     	ldp	x6, x9, [x29, #-0xa0]
100bab678:     	ldp	x12, x10, [sp, #0xa8]
100bab67c:     	ldp	x23, x5, [sp, #0xd0]
100bab680:     	ldur	x11, [x29, #-0xd8]
100bab684:     	mov	x25, x21
100bab688:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab68c:     	mov	x14, #0x0               ; =0
100bab690:     	mov	x2, #0x0                ; =0
100bab694:     	mov	x15, #0x0               ; =0
100bab698:     	mov	x27, #0x0               ; =0
100bab69c:     	mov	x13, #0x0               ; =0
100bab6a0:     	mov	x26, #0x0               ; =0
100bab6a4:     	mov	x24, #0x0               ; =0
100bab6a8:     	mov	x16, #0x0               ; =0
100bab6ac:     	mov	x17, #0x0               ; =0
100bab6b0:     	mov	x0, #0x0                ; =0
100bab6b4:     	ldur	x22, [x29, #-0x88]
100bab6b8:     	ldr	q0, [x22, #0x60]
100bab6bc:     	str	q0, [sp, #0xc0]
100bab6c0:     	ldr	x4, [x22, #0x70]
100bab6c4:     	stp	xzr, xzr, [x22, #0x68]
100bab6c8:     	str	xzr, [x22, #0x60]
100bab6cc:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab6d0:     	ldr	x3, [x3, #0x388]
100bab6d4:     	mov	w1, #0xeb               ; =235
100bab6d8:     	b	0x100bab898 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1fc0>
100bab6dc:     	mov	w20, #0xf4              ; =244
100bab6e0:     	ldur	x8, [x29, #-0xb0]
100bab6e4:     	str	w20, [x8, #0x28]
100bab6e8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab6ec:     	ldr	x2, [x8, #0x2a8]
100bab6f0:     	ldur	x0, [x29, #-0x88]
100bab6f4:     	ldur	x1, [x29, #-0x78]
100bab6f8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bab6fc:     	cbz	x0, 0x100bab84c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1f74>
100bab700:     	mov	x21, x0
100bab704:     	ldur	x8, [x29, #-0xb0]
100bab708:     	str	w20, [x8, #0x28]
100bab70c:     	ldp	x0, x9, [x29, #-0x88]
100bab710:     	ldur	x8, [x29, #-0x90]
100bab714:     	stp	x9, x8, [x29, #-0x70]
100bab718:     	ldr	x2, [x25, #0x558]
100bab71c:     	sub	x3, x29, #0x70
100bab720:     	mov	x1, x21
100bab724:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab728:     	mov	x23, x0
100bab72c:     	ldr	x8, [x21]
100bab730:     	subs	x8, x8, #0x1
100bab734:     	str	x8, [x21]
100bab738:     	b.ne	0x100bab74c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1e74>
100bab73c:     	ldr	x8, [x21, #0x8]
100bab740:     	ldr	x8, [x8, #0x30]
100bab744:     	mov	x0, x21
100bab748:     	blr	x8
100bab74c:     	cbz	x23, 0x100bab84c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1f74>
100bab750:     	cmp	x23, x28
100bab754:     	b.eq	0x100bab8b0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1fd8>
100bab758:     	mov	w8, #0xf9               ; =249
100bab75c:     	ldur	x9, [x29, #-0xb0]
100bab760:     	str	w8, [x9, #0x28]
100bab764:     	ldp	x0, x8, [x29, #-0x88]
100bab768:     	stp	x8, x23, [x29, #-0x70]
100bab76c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab770:     	ldr	x2, [x8, #0x350]
100bab774:     	sub	x3, x29, #0x70
100bab778:     	ldur	x1, [x29, #-0x78]
100bab77c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab780:     	cbz	x0, 0x100bab9c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x20e8>
100bab784:     	mov	x21, x0
100bab788:     	stur	xzr, [x29, #-0xc0]
100bab78c:     	mov	x26, #0x0               ; =0
100bab790:     	mov	x13, #0x0               ; =0
100bab794:     	mov	x27, #0x0               ; =0
100bab798:     	str	xzr, [sp, #0xe0]
100bab79c:     	mov	x20, #0x0               ; =0
100bab7a0:     	mov	x28, #0x0               ; =0
100bab7a4:     	mov	x14, #0x0               ; =0
100bab7a8:     	ldr	x8, [x0]
100bab7ac:     	adrp	x16, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab7b0:     	ldr	x16, [x16, #0x388]
100bab7b4:     	str	x16, [sp, #0xb8]
100bab7b8:     	subs	x8, x8, #0x1
100bab7bc:     	str	x8, [x0]
100bab7c0:     	ldp	x6, x10, [x29, #-0xa0]
100bab7c4:     	ldp	x19, x22, [x29, #-0x90]
100bab7c8:     	ldp	x11, x9, [sp, #0xa8]
100bab7cc:     	ldp	x8, x17, [sp, #0xd0]
100bab7d0:     	ldur	x25, [x29, #-0xd8]
100bab7d4:     	mov	x15, x23
100bab7d8:     	mov	x23, x8
100bab7dc:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bab7e0:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bab7e4:     	mov	x14, #0x0               ; =0
100bab7e8:     	mov	x2, #0x0                ; =0
100bab7ec:     	mov	x15, #0x0               ; =0
100bab7f0:     	mov	x27, #0x0               ; =0
100bab7f4:     	mov	x13, #0x0               ; =0
100bab7f8:     	mov	x26, #0x0               ; =0
100bab7fc:     	mov	x24, #0x0               ; =0
100bab800:     	mov	x16, #0x0               ; =0
100bab804:     	mov	x17, #0x0               ; =0
100bab808:     	ldur	x22, [x29, #-0x88]
100bab80c:     	ldr	q0, [x22, #0x60]
100bab810:     	str	q0, [sp, #0xc0]
100bab814:     	ldr	x4, [x22, #0x70]
100bab818:     	stp	xzr, xzr, [x22, #0x68]
100bab81c:     	str	xzr, [x22, #0x60]
100bab820:     	mov	w1, #0xf1               ; =241
100bab824:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab828:     	ldr	x3, [x3, #0x388]
100bab82c:     	ldp	x6, x9, [x29, #-0xa0]
100bab830:     	ldp	x12, x10, [sp, #0xa8]
100bab834:     	ldp	x8, x5, [sp, #0xd0]
100bab838:     	ldur	x11, [x29, #-0xd8]
100bab83c:     	ldur	x25, [x29, #-0xb0]
100bab840:     	mov	x0, x23
100bab844:     	mov	x23, x8
100bab848:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab84c:     	mov	x14, #0x0               ; =0
100bab850:     	mov	x2, #0x0                ; =0
100bab854:     	mov	x15, #0x0               ; =0
100bab858:     	mov	x27, #0x0               ; =0
100bab85c:     	mov	x13, #0x0               ; =0
100bab860:     	mov	x26, #0x0               ; =0
100bab864:     	mov	x24, #0x0               ; =0
100bab868:     	mov	x16, #0x0               ; =0
100bab86c:     	mov	x17, #0x0               ; =0
100bab870:     	ldur	x22, [x29, #-0x88]
100bab874:     	ldr	q0, [x22, #0x60]
100bab878:     	str	q0, [sp, #0xc0]
100bab87c:     	ldr	x4, [x22, #0x70]
100bab880:     	stp	xzr, xzr, [x22, #0x68]
100bab884:     	str	xzr, [x22, #0x60]
100bab888:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab88c:     	ldr	x0, [x0, #0x388]
100bab890:     	mov	w1, #0xf4               ; =244
100bab894:     	mov	x3, x0
100bab898:     	ldp	x6, x9, [x29, #-0xa0]
100bab89c:     	ldp	x12, x10, [sp, #0xa8]
100bab8a0:     	ldp	x23, x5, [sp, #0xd0]
100bab8a4:     	ldur	x11, [x29, #-0xd8]
100bab8a8:     	ldur	x25, [x29, #-0xb0]
100bab8ac:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bab8b0:     	mov	w21, #0xfc              ; =252
100bab8b4:     	ldur	x8, [x29, #-0xb0]
100bab8b8:     	str	w21, [x8, #0x28]
100bab8bc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab8c0:     	ldr	x2, [x8, #0x2b0]
100bab8c4:     	ldur	x0, [x29, #-0x88]
100bab8c8:     	ldur	x1, [x29, #-0x78]
100bab8cc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bab8d0:     	cbz	x0, 0x100baba28 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2150>
100bab8d4:     	mov	x20, x0
100bab8d8:     	ldur	x8, [x29, #-0xb0]
100bab8dc:     	str	w21, [x8, #0x28]
100bab8e0:     	ldp	x0, x9, [x29, #-0x88]
100bab8e4:     	ldur	x8, [x29, #-0x90]
100bab8e8:     	stp	x9, x8, [x29, #-0x70]
100bab8ec:     	ldr	x2, [x25, #0x558]
100bab8f0:     	sub	x3, x29, #0x70
100bab8f4:     	mov	x1, x20
100bab8f8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab8fc:     	stur	x0, [x29, #-0xb8]
100bab900:     	ldr	x8, [x20]
100bab904:     	subs	x8, x8, #0x1
100bab908:     	str	x8, [x20]
100bab90c:     	b.ne	0x100bab920 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2048>
100bab910:     	ldr	x8, [x20, #0x8]
100bab914:     	ldr	x8, [x8, #0x30]
100bab918:     	mov	x0, x20
100bab91c:     	blr	x8
100bab920:     	ldur	x8, [x29, #-0xb8]
100bab924:     	cbz	x8, 0x100baba28 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2150>
100bab928:     	ldur	x8, [x29, #-0xb8]
100bab92c:     	cmp	x8, x28
100bab930:     	b.eq	0x100baba7c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x21a4>
100bab934:     	mov	w8, #0x101              ; =257
100bab938:     	ldur	x9, [x29, #-0xb0]
100bab93c:     	str	w8, [x9, #0x28]
100bab940:     	ldp	x0, x9, [x29, #-0x88]
100bab944:     	ldur	x8, [x29, #-0xb8]
100bab948:     	stp	x9, x8, [x29, #-0x70]
100bab94c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bab950:     	ldr	x2, [x8, #0x350]
100bab954:     	sub	x3, x29, #0x70
100bab958:     	ldur	x1, [x29, #-0x78]
100bab95c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bab960:     	cbz	x0, 0x100babb80 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x22a8>
100bab964:     	mov	x21, x0
100bab968:     	stur	xzr, [x29, #-0xc0]
100bab96c:     	mov	x26, #0x0               ; =0
100bab970:     	mov	x13, #0x0               ; =0
100bab974:     	mov	x27, #0x0               ; =0
100bab978:     	str	xzr, [sp, #0xe0]
100bab97c:     	mov	x20, #0x0               ; =0
100bab980:     	mov	x28, #0x0               ; =0
100bab984:     	ldr	x8, [x0]
100bab988:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab98c:     	ldr	x15, [x15, #0x388]
100bab990:     	mov	x16, x15
100bab994:     	str	x15, [sp, #0xb8]
100bab998:     	subs	x8, x8, #0x1
100bab99c:     	str	x8, [x0]
100bab9a0:     	ldp	x6, x10, [x29, #-0xa0]
100bab9a4:     	ldp	x19, x22, [x29, #-0x90]
100bab9a8:     	ldp	x11, x9, [sp, #0xa8]
100bab9ac:     	ldp	x23, x17, [sp, #0xd0]
100bab9b0:     	ldur	x25, [x29, #-0xd8]
100bab9b4:     	ldur	x14, [x29, #-0xb8]
100bab9b8:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bab9bc:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bab9c0:     	mov	x14, #0x0               ; =0
100bab9c4:     	mov	x2, #0x0                ; =0
100bab9c8:     	mov	x15, #0x0               ; =0
100bab9cc:     	mov	x27, #0x0               ; =0
100bab9d0:     	mov	x13, #0x0               ; =0
100bab9d4:     	mov	x26, #0x0               ; =0
100bab9d8:     	mov	x24, #0x0               ; =0
100bab9dc:     	mov	x16, #0x0               ; =0
100bab9e0:     	ldur	x22, [x29, #-0x88]
100bab9e4:     	ldr	q0, [x22, #0x60]
100bab9e8:     	str	q0, [sp, #0xc0]
100bab9ec:     	ldr	x4, [x22, #0x70]
100bab9f0:     	stp	xzr, xzr, [x22, #0x68]
100bab9f4:     	str	xzr, [x22, #0x60]
100bab9f8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bab9fc:     	ldr	x0, [x0, #0x388]
100baba00:     	mov	w1, #0xf9               ; =249
100baba04:     	mov	x3, x0
100baba08:     	ldp	x6, x9, [x29, #-0xa0]
100baba0c:     	ldp	x12, x10, [sp, #0xa8]
100baba10:     	ldp	x8, x5, [sp, #0xd0]
100baba14:     	ldur	x11, [x29, #-0xd8]
100baba18:     	ldur	x25, [x29, #-0xb0]
100baba1c:     	mov	x17, x23
100baba20:     	mov	x23, x8
100baba24:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100baba28:     	mov	x14, #0x0               ; =0
100baba2c:     	mov	x2, #0x0                ; =0
100baba30:     	mov	x15, #0x0               ; =0
100baba34:     	mov	x27, #0x0               ; =0
100baba38:     	mov	x13, #0x0               ; =0
100baba3c:     	mov	x26, #0x0               ; =0
100baba40:     	mov	x24, #0x0               ; =0
100baba44:     	mov	x16, #0x0               ; =0
100baba48:     	ldur	x22, [x29, #-0x88]
100baba4c:     	ldr	q0, [x22, #0x60]
100baba50:     	str	q0, [sp, #0xc0]
100baba54:     	ldr	x4, [x22, #0x70]
100baba58:     	stp	xzr, xzr, [x22, #0x68]
100baba5c:     	str	xzr, [x22, #0x60]
100baba60:     	adrp	x17, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baba64:     	ldr	x17, [x17, #0x388]
100baba68:     	mov	w1, #0xfc               ; =252
100baba6c:     	mov	x0, x17
100baba70:     	mov	x3, x17
100baba74:     	b	0x100bab898 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1fc0>
100baba78:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100baba7c:     	mov	w21, #0x104             ; =260
100baba80:     	ldur	x8, [x29, #-0xb0]
100baba84:     	str	w21, [x8, #0x28]
100baba88:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baba8c:     	ldr	x2, [x8, #0x320]
100baba90:     	ldur	x0, [x29, #-0x88]
100baba94:     	ldur	x1, [x29, #-0x78]
100baba98:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baba9c:     	cbz	x0, 0x100babbe0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2308>
100babaa0:     	mov	x20, x0
100babaa4:     	ldur	x8, [x29, #-0xb0]
100babaa8:     	str	w21, [x8, #0x28]
100babaac:     	ldp	x0, x9, [x29, #-0x88]
100babab0:     	ldur	x8, [x29, #-0x90]
100babab4:     	stp	x9, x8, [x29, #-0x70]
100babab8:     	ldr	x2, [x25, #0x558]
100bababc:     	sub	x3, x29, #0x70
100babac0:     	mov	x1, x20
100babac4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babac8:     	mov	x24, x0
100babacc:     	ldr	x8, [x20]
100babad0:     	subs	x8, x8, #0x1
100babad4:     	str	x8, [x20]
100babad8:     	b.ne	0x100babaec <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2214>
100babadc:     	ldr	x8, [x20, #0x8]
100babae0:     	ldr	x8, [x8, #0x30]
100babae4:     	mov	x0, x20
100babae8:     	blr	x8
100babaec:     	cbz	x24, 0x100babc00 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2328>
100babaf0:     	cmp	x24, x28
100babaf4:     	b.eq	0x100babc4c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2374>
100babaf8:     	mov	w8, #0x109              ; =265
100babafc:     	ldur	x9, [x29, #-0xb0]
100babb00:     	str	w8, [x9, #0x28]
100babb04:     	ldp	x0, x8, [x29, #-0x88]
100babb08:     	stp	x8, x24, [x29, #-0x70]
100babb0c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babb10:     	ldr	x2, [x8, #0x350]
100babb14:     	sub	x3, x29, #0x70
100babb18:     	ldur	x1, [x29, #-0x78]
100babb1c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babb20:     	cbz	x0, 0x100babcfc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2424>
100babb24:     	mov	x21, x0
100babb28:     	stur	xzr, [x29, #-0xc0]
100babb2c:     	mov	x26, #0x0               ; =0
100babb30:     	mov	x13, #0x0               ; =0
100babb34:     	mov	x27, #0x0               ; =0
100babb38:     	str	xzr, [sp, #0xe0]
100babb3c:     	mov	x20, #0x0               ; =0
100babb40:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babb44:     	ldr	x14, [x14, #0x388]
100babb48:     	ldr	x8, [x0]
100babb4c:     	mov	x15, x14
100babb50:     	mov	x16, x14
100babb54:     	str	x14, [sp, #0xb8]
100babb58:     	subs	x8, x8, #0x1
100babb5c:     	str	x8, [x0]
100babb60:     	ldp	x6, x10, [x29, #-0xa0]
100babb64:     	ldp	x19, x22, [x29, #-0x90]
100babb68:     	ldp	x11, x9, [sp, #0xa8]
100babb6c:     	ldp	x23, x17, [sp, #0xd0]
100babb70:     	ldur	x25, [x29, #-0xd8]
100babb74:     	mov	x28, x24
100babb78:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100babb7c:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100babb80:     	mov	x14, #0x0               ; =0
100babb84:     	mov	x2, #0x0                ; =0
100babb88:     	mov	x15, #0x0               ; =0
100babb8c:     	mov	x27, #0x0               ; =0
100babb90:     	mov	x13, #0x0               ; =0
100babb94:     	mov	x26, #0x0               ; =0
100babb98:     	mov	x24, #0x0               ; =0
100babb9c:     	ldur	x22, [x29, #-0x88]
100babba0:     	ldr	q0, [x22, #0x60]
100babba4:     	str	q0, [sp, #0xc0]
100babba8:     	ldr	x4, [x22, #0x70]
100babbac:     	stp	xzr, xzr, [x22, #0x68]
100babbb0:     	str	xzr, [x22, #0x60]
100babbb4:     	adrp	x17, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babbb8:     	ldr	x17, [x17, #0x388]
100babbbc:     	mov	w1, #0x101              ; =257
100babbc0:     	mov	x0, x17
100babbc4:     	mov	x3, x17
100babbc8:     	ldp	x6, x9, [x29, #-0xa0]
100babbcc:     	ldp	x12, x10, [sp, #0xa8]
100babbd0:     	ldp	x23, x5, [sp, #0xd0]
100babbd4:     	ldur	x11, [x29, #-0xd8]
100babbd8:     	ldp	x16, x25, [x29, #-0xb8]
100babbdc:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100babbe0:     	mov	x14, #0x0               ; =0
100babbe4:     	mov	x2, #0x0                ; =0
100babbe8:     	mov	x15, #0x0               ; =0
100babbec:     	mov	x27, #0x0               ; =0
100babbf0:     	mov	x13, #0x0               ; =0
100babbf4:     	mov	x26, #0x0               ; =0
100babbf8:     	mov	x24, #0x0               ; =0
100babbfc:     	b	0x100babc18 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2340>
100babc00:     	mov	x14, #0x0               ; =0
100babc04:     	mov	x2, #0x0                ; =0
100babc08:     	mov	x15, #0x0               ; =0
100babc0c:     	mov	x27, #0x0               ; =0
100babc10:     	mov	x13, #0x0               ; =0
100babc14:     	mov	x26, #0x0               ; =0
100babc18:     	ldur	x22, [x29, #-0x88]
100babc1c:     	ldr	q0, [x22, #0x60]
100babc20:     	str	q0, [sp, #0xc0]
100babc24:     	ldr	x4, [x22, #0x70]
100babc28:     	str	xzr, [x22, #0x70]
100babc2c:     	adrp	x16, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babc30:     	ldr	x16, [x16, #0x388]
100babc34:     	stp	xzr, xzr, [x22, #0x60]
100babc38:     	mov	w1, #0x104              ; =260
100babc3c:     	mov	x17, x16
100babc40:     	mov	x0, x16
100babc44:     	mov	x3, x16
100babc48:     	b	0x100bab898 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1fc0>
100babc4c:     	mov	w8, #0x10c              ; =268
100babc50:     	ldur	x9, [x29, #-0xb0]
100babc54:     	str	w8, [x9, #0x28]
100babc58:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babc5c:     	ldr	x2, [x8, #0x2e0]
100babc60:     	ldur	x0, [x29, #-0x88]
100babc64:     	ldur	x1, [x29, #-0x78]
100babc68:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100babc6c:     	mov	x26, x0
100babc70:     	cbz	x0, 0x100babd3c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2464>
100babc74:     	cmp	x26, x28
100babc78:     	b.eq	0x100babd74 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x249c>
100babc7c:     	mov	w8, #0x10e              ; =270
100babc80:     	ldur	x9, [x29, #-0xb0]
100babc84:     	str	w8, [x9, #0x28]
100babc88:     	ldp	x0, x9, [x29, #-0x88]
100babc8c:     	ldur	x8, [x29, #-0x90]
100babc90:     	stp	x9, x8, [x29, #-0x70]
100babc94:     	ldr	x2, [x25, #0x558]
100babc98:     	sub	x3, x29, #0x70
100babc9c:     	mov	x1, x26
100babca0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babca4:     	str	x0, [sp, #0xe0]
100babca8:     	cbz	x0, 0x100babd7c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x24a4>
100babcac:     	ldr	x8, [sp, #0xe0]
100babcb0:     	cmp	x8, x28
100babcb4:     	b.eq	0x100babdc8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x24f0>
100babcb8:     	mov	w8, #0x113              ; =275
100babcbc:     	ldur	x9, [x29, #-0xb0]
100babcc0:     	str	w8, [x9, #0x28]
100babcc4:     	ldp	x0, x9, [x29, #-0x88]
100babcc8:     	ldr	x8, [sp, #0xe0]
100babccc:     	stp	x9, x8, [x29, #-0x70]
100babcd0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babcd4:     	ldr	x2, [x8, #0x350]
100babcd8:     	sub	x3, x29, #0x70
100babcdc:     	ldur	x1, [x29, #-0x78]
100babce0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babce4:     	cbz	x0, 0x100babf04 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x262c>
100babce8:     	mov	x21, x0
100babcec:     	stur	xzr, [x29, #-0xc0]
100babcf0:     	mov	x13, #0x0               ; =0
100babcf4:     	mov	x27, #0x0               ; =0
100babcf8:     	b	0x100babe80 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x25a8>
100babcfc:     	mov	x14, #0x0               ; =0
100babd00:     	mov	x2, #0x0                ; =0
100babd04:     	mov	x15, #0x0               ; =0
100babd08:     	mov	x27, #0x0               ; =0
100babd0c:     	mov	x13, #0x0               ; =0
100babd10:     	mov	x26, #0x0               ; =0
100babd14:     	ldur	x22, [x29, #-0x88]
100babd18:     	ldr	q0, [x22, #0x60]
100babd1c:     	str	q0, [sp, #0xc0]
100babd20:     	ldr	x4, [x22, #0x70]
100babd24:     	str	xzr, [x22, #0x70]
100babd28:     	adrp	x16, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babd2c:     	ldr	x16, [x16, #0x388]
100babd30:     	stp	xzr, xzr, [x22, #0x60]
100babd34:     	mov	w1, #0x109              ; =265
100babd38:     	b	0x100babc3c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2364>
100babd3c:     	mov	x14, #0x0               ; =0
100babd40:     	mov	x2, #0x0                ; =0
100babd44:     	mov	x15, #0x0               ; =0
100babd48:     	mov	x27, #0x0               ; =0
100babd4c:     	mov	x13, #0x0               ; =0
100babd50:     	ldur	x22, [x29, #-0x88]
100babd54:     	ldr	q0, [x22, #0x60]
100babd58:     	str	q0, [sp, #0xc0]
100babd5c:     	ldr	x4, [x22, #0x70]
100babd60:     	str	xzr, [x22, #0x70]
100babd64:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babd68:     	ldr	x24, [x24, #0x388]
100babd6c:     	mov	w1, #0x10c              ; =268
100babd70:     	b	0x100babdb0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x24d8>
100babd74:     	str	xzr, [sp, #0xe0]
100babd78:     	b	0x100babdcc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x24f4>
100babd7c:     	mov	x14, #0x0               ; =0
100babd80:     	mov	x2, #0x0                ; =0
100babd84:     	mov	x15, #0x0               ; =0
100babd88:     	mov	x27, #0x0               ; =0
100babd8c:     	mov	x13, #0x0               ; =0
100babd90:     	ldur	x22, [x29, #-0x88]
100babd94:     	ldr	q0, [x22, #0x60]
100babd98:     	str	q0, [sp, #0xc0]
100babd9c:     	ldr	x4, [x22, #0x70]
100babda0:     	str	xzr, [x22, #0x70]
100babda4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babda8:     	ldr	x24, [x24, #0x388]
100babdac:     	mov	w1, #0x10e              ; =270
100babdb0:     	stp	xzr, xzr, [x22, #0x60]
100babdb4:     	mov	x16, x24
100babdb8:     	mov	x17, x24
100babdbc:     	mov	x0, x24
100babdc0:     	mov	x3, x24
100babdc4:     	b	0x100bab898 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1fc0>
100babdc8:     	str	x28, [sp, #0xe0]
100babdcc:     	mov	w21, #0x116             ; =278
100babdd0:     	ldur	x8, [x29, #-0xb0]
100babdd4:     	str	w21, [x8, #0x28]
100babdd8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babddc:     	ldr	x2, [x8, #0x2b8]
100babde0:     	ldur	x0, [x29, #-0x88]
100babde4:     	ldur	x1, [x29, #-0x78]
100babde8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100babdec:     	cbz	x0, 0x100babec0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x25e8>
100babdf0:     	mov	x20, x0
100babdf4:     	ldur	x8, [x29, #-0xb0]
100babdf8:     	str	w21, [x8, #0x28]
100babdfc:     	ldp	x0, x9, [x29, #-0x88]
100babe00:     	ldur	x8, [x29, #-0x90]
100babe04:     	stp	x9, x8, [x29, #-0x70]
100babe08:     	ldr	x2, [x25, #0x558]
100babe0c:     	sub	x3, x29, #0x70
100babe10:     	mov	x1, x20
100babe14:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babe18:     	mov	x27, x0
100babe1c:     	ldr	x8, [x20]
100babe20:     	subs	x8, x8, #0x1
100babe24:     	str	x8, [x20]
100babe28:     	b.ne	0x100babe3c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2564>
100babe2c:     	ldr	x8, [x20, #0x8]
100babe30:     	ldr	x8, [x8, #0x30]
100babe34:     	mov	x0, x20
100babe38:     	blr	x8
100babe3c:     	cbz	x27, 0x100babed4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x25fc>
100babe40:     	cmp	x27, x28
100babe44:     	b.eq	0x100babf38 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2660>
100babe48:     	mov	w8, #0x11b              ; =283
100babe4c:     	ldur	x9, [x29, #-0xb0]
100babe50:     	str	w8, [x9, #0x28]
100babe54:     	ldp	x0, x8, [x29, #-0x88]
100babe58:     	stp	x8, x27, [x29, #-0x70]
100babe5c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babe60:     	ldr	x2, [x8, #0x350]
100babe64:     	sub	x3, x29, #0x70
100babe68:     	ldur	x1, [x29, #-0x78]
100babe6c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100babe70:     	cbz	x0, 0x100babf88 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26b0>
100babe74:     	mov	x21, x0
100babe78:     	stur	xzr, [x29, #-0xc0]
100babe7c:     	mov	x13, #0x0               ; =0
100babe80:     	ldr	x8, [x21]
100babe84:     	mov	x14, x28
100babe88:     	mov	x15, x28
100babe8c:     	mov	x16, x28
100babe90:     	str	x28, [sp, #0xb8]
100babe94:     	subs	x8, x8, #0x1
100babe98:     	str	x8, [x21]
100babe9c:     	ldp	x6, x10, [x29, #-0xa0]
100babea0:     	ldp	x19, x22, [x29, #-0x90]
100babea4:     	ldp	x11, x9, [sp, #0xa8]
100babea8:     	ldp	x23, x17, [sp, #0xd0]
100babeac:     	ldur	x25, [x29, #-0xd8]
100babeb0:     	mov	x20, x26
100babeb4:     	mov	x26, #0x0               ; =0
100babeb8:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100babebc:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100babec0:     	mov	x14, #0x0               ; =0
100babec4:     	mov	x2, #0x0                ; =0
100babec8:     	mov	x15, #0x0               ; =0
100babecc:     	mov	x27, #0x0               ; =0
100babed0:     	b	0x100babee0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2608>
100babed4:     	mov	x14, #0x0               ; =0
100babed8:     	mov	x2, #0x0                ; =0
100babedc:     	mov	x15, #0x0               ; =0
100babee0:     	ldur	x22, [x29, #-0x88]
100babee4:     	ldr	q0, [x22, #0x60]
100babee8:     	str	q0, [sp, #0xc0]
100babeec:     	ldr	x4, [x22, #0x70]
100babef0:     	str	xzr, [x22, #0x70]
100babef4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babef8:     	ldr	x24, [x24, #0x388]
100babefc:     	mov	w1, #0x116              ; =278
100babf00:     	b	0x100babfb4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26dc>
100babf04:     	mov	x14, #0x0               ; =0
100babf08:     	mov	x2, #0x0                ; =0
100babf0c:     	mov	x15, #0x0               ; =0
100babf10:     	mov	x27, #0x0               ; =0
100babf14:     	ldur	x22, [x29, #-0x88]
100babf18:     	ldr	q0, [x22, #0x60]
100babf1c:     	str	q0, [sp, #0xc0]
100babf20:     	ldr	x4, [x22, #0x70]
100babf24:     	str	xzr, [x22, #0x70]
100babf28:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babf2c:     	ldr	x24, [x24, #0x388]
100babf30:     	mov	w1, #0x113              ; =275
100babf34:     	b	0x100babfb4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26dc>
100babf38:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babf3c:     	ldr	x1, [x8, #0x570]
100babf40:     	ldur	x0, [x29, #-0x90]
100babf44:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100babf48:     	cmp	w0, #0x1
100babf4c:     	b.eq	0x100babfe4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x270c>
100babf50:     	cmn	w0, #0x1
100babf54:     	b.ne	0x100bac038 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2760>
100babf58:     	mov	x14, #0x0               ; =0
100babf5c:     	mov	x2, #0x0                ; =0
100babf60:     	mov	x15, #0x0               ; =0
100babf64:     	ldur	x22, [x29, #-0x88]
100babf68:     	ldr	q0, [x22, #0x60]
100babf6c:     	str	q0, [sp, #0xc0]
100babf70:     	ldr	x4, [x22, #0x70]
100babf74:     	str	xzr, [x22, #0x70]
100babf78:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babf7c:     	ldr	x27, [x27, #0x388]
100babf80:     	mov	w1, #0x11e              ; =286
100babf84:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100babf88:     	mov	x14, #0x0               ; =0
100babf8c:     	mov	x2, #0x0                ; =0
100babf90:     	mov	x15, #0x0               ; =0
100babf94:     	ldur	x22, [x29, #-0x88]
100babf98:     	ldr	q0, [x22, #0x60]
100babf9c:     	str	q0, [sp, #0xc0]
100babfa0:     	ldr	x4, [x22, #0x70]
100babfa4:     	str	xzr, [x22, #0x70]
100babfa8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100babfac:     	ldr	x24, [x24, #0x388]
100babfb0:     	mov	w1, #0x11b              ; =283
100babfb4:     	stp	xzr, xzr, [x22, #0x60]
100babfb8:     	mov	x16, x24
100babfbc:     	mov	x17, x24
100babfc0:     	mov	x0, x24
100babfc4:     	mov	x3, x24
100babfc8:     	ldp	x6, x9, [x29, #-0xa0]
100babfcc:     	ldp	x12, x10, [sp, #0xa8]
100babfd0:     	ldp	x23, x5, [sp, #0xd0]
100babfd4:     	ldur	x11, [x29, #-0xd8]
100babfd8:     	ldr	x13, [sp, #0xe0]
100babfdc:     	ldur	x25, [x29, #-0xb0]
100babfe0:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100babfe4:     	mov	w8, #0x11f              ; =287
100babfe8:     	ldur	x9, [x29, #-0xb0]
100babfec:     	str	w8, [x9, #0x28]
100babff0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100babff4:     	ldr	x2, [x8, #0x578]
100babff8:     	ldp	x0, x3, [x29, #-0x88]
100babffc:     	ldur	x1, [x29, #-0x78]
100bac000:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bac004:     	cbnz	x0, 0x100bac150 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2878>
100bac008:     	mov	x14, #0x0               ; =0
100bac00c:     	mov	x2, #0x0                ; =0
100bac010:     	mov	x15, #0x0               ; =0
100bac014:     	ldur	x22, [x29, #-0x88]
100bac018:     	ldr	q0, [x22, #0x60]
100bac01c:     	str	q0, [sp, #0xc0]
100bac020:     	ldr	x4, [x22, #0x70]
100bac024:     	str	xzr, [x22, #0x70]
100bac028:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac02c:     	ldr	x27, [x27, #0x388]
100bac030:     	mov	w1, #0x11f              ; =287
100bac034:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100bac038:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac03c:     	ldr	x1, [x8, #0x580]
100bac040:     	ldur	x0, [x29, #-0x90]
100bac044:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100bac048:     	cmp	w0, #0x1
100bac04c:     	b.eq	0x100bac088 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x27b0>
100bac050:     	cmn	w0, #0x1
100bac054:     	b.ne	0x100bac0dc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2804>
100bac058:     	mov	x14, #0x0               ; =0
100bac05c:     	mov	x2, #0x0                ; =0
100bac060:     	mov	x15, #0x0               ; =0
100bac064:     	ldur	x22, [x29, #-0x88]
100bac068:     	ldr	q0, [x22, #0x60]
100bac06c:     	str	q0, [sp, #0xc0]
100bac070:     	ldr	x4, [x22, #0x70]
100bac074:     	str	xzr, [x22, #0x70]
100bac078:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac07c:     	ldr	x27, [x27, #0x388]
100bac080:     	mov	w1, #0x121              ; =289
100bac084:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100bac088:     	mov	w8, #0x122              ; =290
100bac08c:     	ldur	x9, [x29, #-0xb0]
100bac090:     	str	w8, [x9, #0x28]
100bac094:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac098:     	ldr	x2, [x8, #0x588]
100bac09c:     	ldp	x0, x3, [x29, #-0x88]
100bac0a0:     	ldur	x1, [x29, #-0x78]
100bac0a4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bac0a8:     	cbnz	x0, 0x100bac150 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2878>
100bac0ac:     	mov	x14, #0x0               ; =0
100bac0b0:     	mov	x2, #0x0                ; =0
100bac0b4:     	mov	x15, #0x0               ; =0
100bac0b8:     	ldur	x22, [x29, #-0x88]
100bac0bc:     	ldr	q0, [x22, #0x60]
100bac0c0:     	str	q0, [sp, #0xc0]
100bac0c4:     	ldr	x4, [x22, #0x70]
100bac0c8:     	str	xzr, [x22, #0x70]
100bac0cc:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac0d0:     	ldr	x27, [x27, #0x388]
100bac0d4:     	mov	w1, #0x122              ; =290
100bac0d8:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100bac0dc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac0e0:     	ldr	x1, [x8, #0x590]
100bac0e4:     	ldur	x0, [x29, #-0x90]
100bac0e8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100bac0ec:     	cmp	w0, #0x1
100bac0f0:     	b.eq	0x100bac12c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2854>
100bac0f4:     	cmn	w0, #0x1
100bac0f8:     	b.ne	0x100bac188 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x28b0>
100bac0fc:     	mov	x14, #0x0               ; =0
100bac100:     	mov	x2, #0x0                ; =0
100bac104:     	mov	x15, #0x0               ; =0
100bac108:     	ldur	x22, [x29, #-0x88]
100bac10c:     	ldr	q0, [x22, #0x60]
100bac110:     	str	q0, [sp, #0xc0]
100bac114:     	ldr	x4, [x22, #0x70]
100bac118:     	str	xzr, [x22, #0x70]
100bac11c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac120:     	ldr	x27, [x27, #0x388]
100bac124:     	mov	w1, #0x124              ; =292
100bac128:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100bac12c:     	mov	w8, #0x125              ; =293
100bac130:     	ldur	x9, [x29, #-0xb0]
100bac134:     	str	w8, [x9, #0x28]
100bac138:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac13c:     	ldr	x2, [x8, #0x598]
100bac140:     	ldp	x0, x3, [x29, #-0x88]
100bac144:     	ldur	x1, [x29, #-0x78]
100bac148:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bac14c:     	cbz	x0, 0x100bac2c4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x29ec>
100bac150:     	mov	x21, x0
100bac154:     	stp	xzr, xzr, [x29, #-0xc8]
100bac158:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac15c:     	ldr	x27, [x27, #0x388]
100bac160:     	mov	x28, x27
100bac164:     	stp	x27, x27, [x29, #-0xb8]
100bac168:     	stur	x27, [x29, #-0xd0]
100bac16c:     	str	x27, [sp, #0xb8]
100bac170:     	ldp	x6, x10, [x29, #-0xa0]
100bac174:     	ldp	x19, x22, [x29, #-0x90]
100bac178:     	ldp	x23, x17, [sp, #0xd0]
100bac17c:     	mov	x20, x26
100bac180:     	mov	x26, #0x0               ; =0
100bac184:     	b	0x100baa958 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1080>
100bac188:     	mov	w21, #0x127             ; =295
100bac18c:     	ldur	x8, [x29, #-0xb0]
100bac190:     	str	w21, [x8, #0x28]
100bac194:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac198:     	ldr	x2, [x8, #0x328]
100bac19c:     	ldur	x0, [x29, #-0x88]
100bac1a0:     	ldur	x1, [x29, #-0x78]
100bac1a4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bac1a8:     	cbz	x0, 0x100bac294 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x29bc>
100bac1ac:     	mov	x20, x0
100bac1b0:     	ldur	x8, [x29, #-0xb0]
100bac1b4:     	str	w21, [x8, #0x28]
100bac1b8:     	ldp	x0, x9, [x29, #-0x88]
100bac1bc:     	ldur	x8, [x29, #-0x90]
100bac1c0:     	stp	x9, x8, [x29, #-0x70]
100bac1c4:     	ldr	x2, [x25, #0x558]
100bac1c8:     	sub	x3, x29, #0x70
100bac1cc:     	mov	x1, x20
100bac1d0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac1d4:     	stur	x0, [x29, #-0xc8]
100bac1d8:     	ldr	x8, [x20]
100bac1dc:     	subs	x8, x8, #0x1
100bac1e0:     	str	x8, [x20]
100bac1e4:     	b.ne	0x100bac1f8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2920>
100bac1e8:     	ldr	x8, [x20, #0x8]
100bac1ec:     	ldr	x8, [x8, #0x30]
100bac1f0:     	mov	x0, x20
100bac1f4:     	blr	x8
100bac1f8:     	ldur	x8, [x29, #-0xc8]
100bac1fc:     	cbz	x8, 0x100bac294 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x29bc>
100bac200:     	ldur	x8, [x29, #-0xc8]
100bac204:     	cmp	x8, x28
100bac208:     	b.eq	0x100bac30c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a34>
100bac20c:     	mov	w8, #0x12c              ; =300
100bac210:     	ldur	x9, [x29, #-0xb0]
100bac214:     	str	w8, [x9, #0x28]
100bac218:     	ldp	x0, x9, [x29, #-0x88]
100bac21c:     	ldur	x8, [x29, #-0xc8]
100bac220:     	stp	x9, x8, [x29, #-0x70]
100bac224:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac228:     	ldr	x2, [x8, #0x350]
100bac22c:     	sub	x3, x29, #0x70
100bac230:     	ldur	x1, [x29, #-0x78]
100bac234:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac238:     	cbz	x0, 0x100bac418 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2b40>
100bac23c:     	mov	x21, x0
100bac240:     	stur	xzr, [x29, #-0xc0]
100bac244:     	ldr	x8, [x0]
100bac248:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac24c:     	ldr	x27, [x27, #0x388]
100bac250:     	mov	x28, x27
100bac254:     	mov	x14, x27
100bac258:     	mov	x15, x27
100bac25c:     	mov	x16, x27
100bac260:     	str	x27, [sp, #0xb8]
100bac264:     	subs	x8, x8, #0x1
100bac268:     	str	x8, [x0]
100bac26c:     	ldp	x6, x10, [x29, #-0xa0]
100bac270:     	ldp	x19, x22, [x29, #-0x90]
100bac274:     	ldp	x11, x9, [sp, #0xa8]
100bac278:     	ldp	x23, x17, [sp, #0xd0]
100bac27c:     	ldur	x25, [x29, #-0xd8]
100bac280:     	mov	x20, x26
100bac284:     	mov	x26, #0x0               ; =0
100bac288:     	ldur	x13, [x29, #-0xc8]
100bac28c:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bac290:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bac294:     	mov	x14, #0x0               ; =0
100bac298:     	mov	x2, #0x0                ; =0
100bac29c:     	mov	x15, #0x0               ; =0
100bac2a0:     	ldur	x22, [x29, #-0x88]
100bac2a4:     	ldr	q0, [x22, #0x60]
100bac2a8:     	str	q0, [sp, #0xc0]
100bac2ac:     	ldr	x4, [x22, #0x70]
100bac2b0:     	str	xzr, [x22, #0x70]
100bac2b4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac2b8:     	ldr	x27, [x27, #0x388]
100bac2bc:     	mov	w1, #0x127              ; =295
100bac2c0:     	b	0x100bac2f0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2a18>
100bac2c4:     	mov	x14, #0x0               ; =0
100bac2c8:     	mov	x2, #0x0                ; =0
100bac2cc:     	mov	x15, #0x0               ; =0
100bac2d0:     	ldur	x22, [x29, #-0x88]
100bac2d4:     	ldr	q0, [x22, #0x60]
100bac2d8:     	str	q0, [sp, #0xc0]
100bac2dc:     	ldr	x4, [x22, #0x70]
100bac2e0:     	str	xzr, [x22, #0x70]
100bac2e4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac2e8:     	ldr	x27, [x27, #0x388]
100bac2ec:     	mov	w1, #0x125              ; =293
100bac2f0:     	mov	x24, x27
100bac2f4:     	stp	xzr, xzr, [x22, #0x60]
100bac2f8:     	mov	x16, x27
100bac2fc:     	mov	x17, x27
100bac300:     	mov	x0, x27
100bac304:     	mov	x3, x27
100bac308:     	b	0x100babfc8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26f0>
100bac30c:     	mov	w21, #0x12f             ; =303
100bac310:     	ldur	x8, [x29, #-0xb0]
100bac314:     	str	w21, [x8, #0x28]
100bac318:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac31c:     	ldr	x2, [x8, #0x318]
100bac320:     	ldur	x0, [x29, #-0x88]
100bac324:     	ldur	x1, [x29, #-0x78]
100bac328:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bac32c:     	cbz	x0, 0x100bac478 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2ba0>
100bac330:     	mov	x20, x0
100bac334:     	ldur	x8, [x29, #-0xb0]
100bac338:     	str	w21, [x8, #0x28]
100bac33c:     	ldp	x0, x9, [x29, #-0x88]
100bac340:     	ldur	x8, [x29, #-0x90]
100bac344:     	stp	x9, x8, [x29, #-0x70]
100bac348:     	ldr	x2, [x25, #0x558]
100bac34c:     	sub	x3, x29, #0x70
100bac350:     	mov	x1, x20
100bac354:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac358:     	stur	x0, [x29, #-0xa8]
100bac35c:     	ldr	x8, [x20]
100bac360:     	subs	x8, x8, #0x1
100bac364:     	str	x8, [x20]
100bac368:     	b.ne	0x100bac37c <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2aa4>
100bac36c:     	ldr	x8, [x20, #0x8]
100bac370:     	ldr	x8, [x8, #0x30]
100bac374:     	mov	x0, x20
100bac378:     	blr	x8
100bac37c:     	ldur	x8, [x29, #-0xa8]
100bac380:     	cbz	x8, 0x100bac478 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2ba0>
100bac384:     	ldur	x8, [x29, #-0xa8]
100bac388:     	cmp	x8, x28
100bac38c:     	b.eq	0x100bac4c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2be8>
100bac390:     	mov	w8, #0x134              ; =308
100bac394:     	ldur	x9, [x29, #-0xb0]
100bac398:     	str	w8, [x9, #0x28]
100bac39c:     	ldp	x0, x9, [x29, #-0x88]
100bac3a0:     	ldur	x8, [x29, #-0xa8]
100bac3a4:     	stp	x9, x8, [x29, #-0x70]
100bac3a8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac3ac:     	ldr	x2, [x8, #0x350]
100bac3b0:     	sub	x3, x29, #0x70
100bac3b4:     	ldur	x1, [x29, #-0x78]
100bac3b8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac3bc:     	cbz	x0, 0x100bac5cc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2cf4>
100bac3c0:     	mov	x21, x0
100bac3c4:     	stur	xzr, [x29, #-0xc0]
100bac3c8:     	ldr	x8, [x0]
100bac3cc:     	adrp	x13, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac3d0:     	ldr	x13, [x13, #0x388]
100bac3d4:     	mov	x27, x13
100bac3d8:     	mov	x28, x13
100bac3dc:     	mov	x14, x13
100bac3e0:     	mov	x15, x13
100bac3e4:     	mov	x16, x13
100bac3e8:     	str	x13, [sp, #0xb8]
100bac3ec:     	subs	x8, x8, #0x1
100bac3f0:     	str	x8, [x0]
100bac3f4:     	ldp	x6, x10, [x29, #-0xa0]
100bac3f8:     	ldp	x19, x22, [x29, #-0x90]
100bac3fc:     	ldp	x11, x9, [sp, #0xa8]
100bac400:     	ldp	x23, x17, [sp, #0xd0]
100bac404:     	ldur	x25, [x29, #-0xd8]
100bac408:     	mov	x20, x26
100bac40c:     	ldur	x26, [x29, #-0xa8]
100bac410:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bac414:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bac418:     	mov	x14, #0x0               ; =0
100bac41c:     	mov	x2, #0x0                ; =0
100bac420:     	ldur	x22, [x29, #-0x88]
100bac424:     	ldr	q0, [x22, #0x60]
100bac428:     	str	q0, [sp, #0xc0]
100bac42c:     	ldr	x4, [x22, #0x70]
100bac430:     	str	xzr, [x22, #0x70]
100bac434:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac438:     	ldr	x27, [x27, #0x388]
100bac43c:     	mov	w1, #0x12c              ; =300
100bac440:     	mov	x24, x27
100bac444:     	stp	xzr, xzr, [x22, #0x60]
100bac448:     	mov	x16, x27
100bac44c:     	mov	x17, x27
100bac450:     	mov	x0, x27
100bac454:     	mov	x3, x27
100bac458:     	ldp	x6, x9, [x29, #-0xa0]
100bac45c:     	ldp	x12, x10, [sp, #0xa8]
100bac460:     	ldp	x23, x5, [sp, #0xd0]
100bac464:     	ldur	x11, [x29, #-0xd8]
100bac468:     	ldr	x13, [sp, #0xe0]
100bac46c:     	ldur	x25, [x29, #-0xb0]
100bac470:     	ldur	x15, [x29, #-0xc8]
100bac474:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bac478:     	mov	x14, #0x0               ; =0
100bac47c:     	mov	x2, #0x0                ; =0
100bac480:     	ldur	x22, [x29, #-0x88]
100bac484:     	ldr	q0, [x22, #0x60]
100bac488:     	str	q0, [sp, #0xc0]
100bac48c:     	ldr	x4, [x22, #0x70]
100bac490:     	str	xzr, [x22, #0x70]
100bac494:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac498:     	ldr	x15, [x15, #0x388]
100bac49c:     	mov	w1, #0x12f              ; =303
100bac4a0:     	mov	x27, x15
100bac4a4:     	mov	x24, x15
100bac4a8:     	stp	xzr, xzr, [x22, #0x60]
100bac4ac:     	mov	x16, x15
100bac4b0:     	mov	x17, x15
100bac4b4:     	mov	x0, x15
100bac4b8:     	mov	x3, x15
100bac4bc:     	b	0x100babfc8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26f0>
100bac4c0:     	mov	w21, #0x137             ; =311
100bac4c4:     	ldur	x8, [x29, #-0xb0]
100bac4c8:     	str	w21, [x8, #0x28]
100bac4cc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac4d0:     	ldr	x2, [x8, #0x310]
100bac4d4:     	ldur	x0, [x29, #-0x88]
100bac4d8:     	ldur	x1, [x29, #-0x78]
100bac4dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bac4e0:     	cbz	x0, 0x100bac628 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2d50>
100bac4e4:     	mov	x20, x0
100bac4e8:     	ldur	x8, [x29, #-0xb0]
100bac4ec:     	str	w21, [x8, #0x28]
100bac4f0:     	ldp	x0, x9, [x29, #-0x88]
100bac4f4:     	ldur	x8, [x29, #-0x90]
100bac4f8:     	stp	x9, x8, [x29, #-0x70]
100bac4fc:     	ldr	x2, [x25, #0x558]
100bac500:     	sub	x3, x29, #0x70
100bac504:     	mov	x1, x20
100bac508:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac50c:     	stur	x0, [x29, #-0xc0]
100bac510:     	ldr	x8, [x20]
100bac514:     	subs	x8, x8, #0x1
100bac518:     	str	x8, [x20]
100bac51c:     	b.ne	0x100bac530 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2c58>
100bac520:     	ldr	x8, [x20, #0x8]
100bac524:     	ldr	x8, [x8, #0x30]
100bac528:     	mov	x0, x20
100bac52c:     	blr	x8
100bac530:     	ldur	x8, [x29, #-0xc0]
100bac534:     	cbz	x8, 0x100bac628 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2d50>
100bac538:     	ldur	x8, [x29, #-0xc0]
100bac53c:     	cmp	x8, x28
100bac540:     	b.eq	0x100bac670 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2d98>
100bac544:     	mov	w8, #0x13c              ; =316
100bac548:     	ldur	x9, [x29, #-0xb0]
100bac54c:     	str	w8, [x9, #0x28]
100bac550:     	ldp	x0, x9, [x29, #-0x88]
100bac554:     	ldur	x8, [x29, #-0xc0]
100bac558:     	stp	x9, x8, [x29, #-0x70]
100bac55c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac560:     	ldr	x2, [x8, #0x350]
100bac564:     	sub	x3, x29, #0x70
100bac568:     	ldur	x1, [x29, #-0x78]
100bac56c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bac570:     	cbz	x0, 0x100bac6d4 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x2dfc>
100bac574:     	mov	x21, x0
100bac578:     	adrp	x12, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac57c:     	ldr	x12, [x12, #0x388]
100bac580:     	ldr	x8, [x0]
100bac584:     	mov	x13, x12
100bac588:     	mov	x27, x12
100bac58c:     	mov	x28, x12
100bac590:     	mov	x14, x12
100bac594:     	mov	x15, x12
100bac598:     	mov	x16, x12
100bac59c:     	str	x12, [sp, #0xb8]
100bac5a0:     	subs	x8, x8, #0x1
100bac5a4:     	str	x8, [x0]
100bac5a8:     	ldp	x6, x10, [x29, #-0xa0]
100bac5ac:     	ldp	x19, x22, [x29, #-0x90]
100bac5b0:     	ldp	x11, x9, [sp, #0xa8]
100bac5b4:     	ldp	x23, x17, [sp, #0xd0]
100bac5b8:     	ldur	x25, [x29, #-0xd8]
100bac5bc:     	mov	x20, x26
100bac5c0:     	mov	x26, x12
100bac5c4:     	b.ne	0x100baa934 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x105c>
100bac5c8:     	b	0x100baa8c0 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0xfe8>
100bac5cc:     	mov	x14, #0x0               ; =0
100bac5d0:     	ldur	x22, [x29, #-0x88]
100bac5d4:     	ldr	q0, [x22, #0x60]
100bac5d8:     	str	q0, [sp, #0xc0]
100bac5dc:     	ldr	x4, [x22, #0x70]
100bac5e0:     	str	xzr, [x22, #0x70]
100bac5e4:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac5e8:     	ldr	x15, [x15, #0x388]
100bac5ec:     	mov	w1, #0x134              ; =308
100bac5f0:     	mov	x27, x15
100bac5f4:     	mov	x24, x15
100bac5f8:     	stp	xzr, xzr, [x22, #0x60]
100bac5fc:     	mov	x16, x15
100bac600:     	mov	x17, x15
100bac604:     	mov	x0, x15
100bac608:     	mov	x3, x15
100bac60c:     	ldp	x6, x9, [x29, #-0xa0]
100bac610:     	ldp	x12, x10, [sp, #0xa8]
100bac614:     	ldp	x23, x5, [sp, #0xd0]
100bac618:     	ldur	x11, [x29, #-0xd8]
100bac61c:     	ldr	x13, [sp, #0xe0]
100bac620:     	ldp	x25, x2, [x29, #-0xb0]
100bac624:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>
100bac628:     	mov	x14, #0x0               ; =0
100bac62c:     	ldur	x22, [x29, #-0x88]
100bac630:     	ldr	q0, [x22, #0x60]
100bac634:     	str	q0, [sp, #0xc0]
100bac638:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac63c:     	ldr	x2, [x2, #0x388]
100bac640:     	ldr	x4, [x22, #0x70]
100bac644:     	stp	xzr, xzr, [x22, #0x68]
100bac648:     	mov	w1, #0x137              ; =311
100bac64c:     	mov	x15, x2
100bac650:     	mov	x27, x2
100bac654:     	mov	x24, x2
100bac658:     	str	xzr, [x22, #0x60]
100bac65c:     	mov	x16, x2
100bac660:     	mov	x17, x2
100bac664:     	mov	x0, x2
100bac668:     	mov	x3, x2
100bac66c:     	b	0x100babfc8 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x26f0>
100bac670:     	ldur	x8, [x29, #-0x88]
100bac674:     	ldr	x0, [x8, #0x38]
100bac678:     	bl	0x100ba1114 <_popFrameStack>
100bac67c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac680:     	ldr	x21, [x21, #0x380]
100bac684:     	ldr	x8, [x21]
100bac688:     	add	x8, x8, #0x1
100bac68c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac690:     	ldr	x9, [x9, #0x388]
100bac694:     	stp	x9, x9, [x29, #-0xd0]
100bac698:     	mov	x27, x9
100bac69c:     	mov	x28, x9
100bac6a0:     	str	x8, [x21]
100bac6a4:     	stp	x9, x9, [x29, #-0xb8]
100bac6a8:     	stur	x9, [x29, #-0xc0]
100bac6ac:     	str	x9, [sp, #0xb8]
100bac6b0:     	ldp	x6, x10, [x29, #-0xa0]
100bac6b4:     	ldur	x19, [x29, #-0x90]
100bac6b8:     	ldp	x23, x17, [sp, #0xd0]
100bac6bc:     	mov	x20, x26
100bac6c0:     	mov	x26, x9
100bac6c4:     	ldr	x0, [sp, #0xb0]
100bac6c8:     	mov	x22, x17
100bac6cc:     	cbnz	x10, 0x100baaa58 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x1180>
100bac6d0:     	b	0x100baaa90 <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x11b8>
100bac6d4:     	ldur	x22, [x29, #-0x88]
100bac6d8:     	ldr	q0, [x22, #0x60]
100bac6dc:     	str	q0, [sp, #0xc0]
100bac6e0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac6e4:     	ldr	x2, [x2, #0x388]
100bac6e8:     	ldr	x4, [x22, #0x70]
100bac6ec:     	stp	xzr, xzr, [x22, #0x68]
100bac6f0:     	mov	w1, #0x13c              ; =316
100bac6f4:     	mov	x15, x2
100bac6f8:     	mov	x27, x2
100bac6fc:     	mov	x24, x2
100bac700:     	str	xzr, [x22, #0x60]
100bac704:     	mov	x16, x2
100bac708:     	mov	x17, x2
100bac70c:     	mov	x0, x2
100bac710:     	mov	x3, x2
100bac714:     	ldp	x6, x9, [x29, #-0xa0]
100bac718:     	ldp	x12, x10, [sp, #0xa8]
100bac71c:     	ldp	x23, x5, [sp, #0xd0]
100bac720:     	ldur	x11, [x29, #-0xd8]
100bac724:     	ldr	x13, [sp, #0xe0]
100bac728:     	ldur	x14, [x29, #-0xc0]
100bac72c:     	ldur	x25, [x29, #-0xb0]
100bac730:     	b	0x100ba9bdc <_impl_backend$services$http_route_dispatcher$$$function__10_handle_get+0x304>

0000000100bac734 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post>:
100bac734:     	stp	x28, x27, [sp, #-0x60]!
100bac738:     	stp	x26, x25, [sp, #0x10]
100bac73c:     	stp	x24, x23, [sp, #0x20]
100bac740:     	stp	x22, x21, [sp, #0x30]
100bac744:     	stp	x20, x19, [sp, #0x40]
100bac748:     	stp	x29, x30, [sp, #0x50]
100bac74c:     	add	x29, sp, #0x50
100bac750:     	sub	sp, sp, #0x270
100bac754:     	mov	x22, x0
100bac758:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bac75c:     	ldr	x8, [x8, #0x10]
100bac760:     	ldr	x8, [x8]
100bac764:     	stur	x8, [x29, #-0x60]
100bac768:     	ldp	x27, x28, [x2]
100bac76c:     	ldr	x19, [x2, #0x10]
100bac770:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac774:     	ldr	x25, [x24, #0x250]
100bac778:     	cbz	x25, 0x100bac7b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x84>
100bac77c:     	ldr	x8, [x25]
100bac780:     	cmp	x8, #0x2
100bac784:     	b.lt	0x100bac794 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x60>
100bac788:     	sub	x8, x8, #0x1
100bac78c:     	str	x8, [x25]
100bac790:     	b	0x100bac7b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x84>
100bac794:     	ldr	x9, [x25, #0x10]
100bac798:     	cbz	x9, 0x100bac7e0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xac>
100bac79c:     	subs	x8, x8, #0x1
100bac7a0:     	str	x8, [x25]
100bac7a4:     	b.ne	0x100bac7b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x84>
100bac7a8:     	ldr	x8, [x25, #0x8]
100bac7ac:     	ldr	x8, [x8, #0x30]
100bac7b0:     	mov	x0, x25
100bac7b4:     	blr	x8
100bac7b8:     	adrp	x20, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac7bc:     	add	x20, x20, #0x1a8
100bac7c0:     	ldr	x1, [x20]
100bac7c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bac7c8:     	ldr	x2, [x8, #0xc80]
100bac7cc:     	mov	x0, x22
100bac7d0:     	mov	w3, #0x118              ; =280
100bac7d4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100bac7d8:     	mov	x25, x0
100bac7dc:     	str	x0, [x20, #0xa8]
100bac7e0:     	ldr	x9, [x22, #0x38]
100bac7e4:     	add	x10, x25, #0x58
100bac7e8:     	ldr	x8, [x9, #0x8]
100bac7ec:     	str	x8, [x25, #0x88]
100bac7f0:     	str	x10, [x9, #0x8]
100bac7f4:     	cbz	x8, 0x100bac840 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10c>
100bac7f8:     	ldrb	w9, [x8, #0x45]
100bac7fc:     	cmp	w9, #0x1
100bac800:     	b.eq	0x100bac820 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xec>
100bac804:     	ldr	x9, [x8, #0x38]
100bac808:     	ldr	x10, [x8, #0x20]
100bac80c:     	ldrsw	x11, [x10, #0xa8]
100bac810:     	add	x10, x10, x11, lsl #1
100bac814:     	add	x10, x10, #0xb8
100bac818:     	cmp	x9, x10
100bac81c:     	b.lo	0x100bac840 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10c>
100bac820:     	ldr	x9, [x25, #0x80]
100bac824:     	cbz	x9, 0x100bac840 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10c>
100bac828:     	ldr	x8, [x8, #0x28]
100bac82c:     	str	x8, [x9, #0x10]
100bac830:     	cbz	x8, 0x100bac840 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10c>
100bac834:     	ldr	x9, [x8]
100bac838:     	add	x9, x9, #0x1
100bac83c:     	str	x9, [x8]
100bac840:     	str	wzr, [x25, #0x40]
100bac844:     	ldr	x8, [x25]
100bac848:     	add	x8, x8, #0x1
100bac84c:     	str	x8, [x25]
100bac850:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac854:     	ldr	x2, [x23, #0x378]
100bac858:     	mov	x0, x22
100bac85c:     	mov	x1, x27
100bac860:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bac864:     	mov	x21, x0
100bac868:     	stp	x27, x28, [x29, #-0x88]
100bac86c:     	stp	x19, x22, [x29, #-0xe0]
100bac870:     	cbz	x0, 0x100bac8a4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x170>
100bac874:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100bac878:     	ldr	x2, [x26, #0x5a0]
100bac87c:     	mov	x0, x22
100bac880:     	mov	x1, x21
100bac884:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bac888:     	mov	x20, x0
100bac88c:     	ldr	x8, [x21]
100bac890:     	subs	x8, x8, #0x1
100bac894:     	str	x8, [x21]
100bac898:     	b.eq	0x100bac8ec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1b8>
100bac89c:     	cbnz	x20, 0x100bac900 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1cc>
100bac8a0:     	b	0x100bac930 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1fc>
100bac8a4:     	mov	x14, #0x0               ; =0
100bac8a8:     	mov	x15, #0x0               ; =0
100bac8ac:     	mov	x26, #0x0               ; =0
100bac8b0:     	mov	x3, #0x0                ; =0
100bac8b4:     	mov	x5, #0x0                ; =0
100bac8b8:     	mov	x6, #0x0                ; =0
100bac8bc:     	mov	x16, #0x0               ; =0
100bac8c0:     	mov	x2, #0x0                ; =0
100bac8c4:     	stp	xzr, xzr, [x29, #-0xb0]
100bac8c8:     	stp	xzr, xzr, [x29, #-0xc0]
100bac8cc:     	mov	x4, #0x0                ; =0
100bac8d0:     	mov	x7, #0x0                ; =0
100bac8d4:     	mov	x17, #0x0               ; =0
100bac8d8:     	mov	x8, #0x0                ; =0
100bac8dc:     	stp	xzr, xzr, [x29, #-0xd0]
100bac8e0:     	stp	xzr, xzr, [x29, #-0x98]
100bac8e4:     	mov	x13, #0x0               ; =0
100bac8e8:     	b	0x100bac97c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x248>
100bac8ec:     	ldr	x8, [x21, #0x8]
100bac8f0:     	ldr	x8, [x8, #0x30]
100bac8f4:     	mov	x0, x21
100bac8f8:     	blr	x8
100bac8fc:     	cbz	x20, 0x100bac930 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1fc>
100bac900:     	mov	x0, x19
100bac904:     	mov	x1, x20
100bac908:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100bac90c:     	mov	x21, x0
100bac910:     	ldr	x8, [x20]
100bac914:     	subs	x8, x8, #0x1
100bac918:     	str	x8, [x20]
100bac91c:     	b.eq	0x100bad248 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xb14>
100bac920:     	cmp	w21, #0x1
100bac924:     	b.eq	0x100bad260 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xb2c>
100bac928:     	cmn	w21, #0x1
100bac92c:     	b.ne	0x100bad388 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xc54>
100bac930:     	mov	x14, #0x0               ; =0
100bac934:     	mov	x15, #0x0               ; =0
100bac938:     	mov	x26, #0x0               ; =0
100bac93c:     	mov	x3, #0x0                ; =0
100bac940:     	mov	x5, #0x0                ; =0
100bac944:     	mov	x6, #0x0                ; =0
100bac948:     	mov	x16, #0x0               ; =0
100bac94c:     	mov	x0, #0x0                ; =0
100bac950:     	mov	x2, #0x0                ; =0
100bac954:     	stp	xzr, xzr, [x29, #-0xb0]
100bac958:     	stp	xzr, xzr, [x29, #-0xc0]
100bac95c:     	mov	x4, #0x0                ; =0
100bac960:     	mov	x7, #0x0                ; =0
100bac964:     	mov	x17, #0x0               ; =0
100bac968:     	mov	x8, #0x0                ; =0
100bac96c:     	stp	xzr, xzr, [x29, #-0xd0]
100bac970:     	stp	xzr, xzr, [x29, #-0x98]
100bac974:     	mov	x13, #0x0               ; =0
100bac978:     	mov	x21, #0x0               ; =0
100bac97c:     	mov	x23, #0x0               ; =0
100bac980:     	mov	x12, #0x0               ; =0
100bac984:     	mov	x27, #0x0               ; =0
100bac988:     	mov	x10, #0x0               ; =0
100bac98c:     	mov	x11, #0x0               ; =0
100bac990:     	str	xzr, [sp, #0x170]
100bac994:     	mov	x9, #0x0                ; =0
100bac998:     	ldr	x1, [x22, #0x60]
100bac99c:     	str	x1, [sp, #0x160]
100bac9a0:     	ldp	x1, x30, [x22, #0x68]
100bac9a4:     	str	x1, [sp, #0x158]
100bac9a8:     	str	xzr, [x22, #0x60]
100bac9ac:     	stp	xzr, xzr, [x22, #0x68]
100bac9b0:     	mov	w1, #0x142              ; =322
100bac9b4:     	stp	x14, x13, [sp, #0x1a8]
100bac9b8:     	stp	x15, x16, [sp, #0x198]
100bac9bc:     	stp	x2, x0, [x29, #-0xf8]
100bac9c0:     	stur	x8, [x29, #-0xa0]
100bac9c4:     	stur	x3, [x29, #-0x100]
100bac9c8:     	stp	x5, x4, [sp, #0x188]
100bac9cc:     	str	x6, [sp, #0x1b8]
100bac9d0:     	str	x7, [sp, #0x180]
100bac9d4:     	stur	x21, [x29, #-0xe8]
100bac9d8:     	cbz	x30, 0x100baca88 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x354>
100bac9dc:     	ldr	x8, [x30, #0x18]
100bac9e0:     	cmp	x8, x25
100bac9e4:     	b.eq	0x100bacb04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3d0>
100bac9e8:     	stp	x17, x26, [sp, #0x148]
100bac9ec:     	mov	x28, x24
100bac9f0:     	mov	x20, x12
100bac9f4:     	mov	x22, x23
100bac9f8:     	mov	x23, x27
100bac9fc:     	mov	x26, x11
100baca00:     	mov	x21, x10
100baca04:     	ldr	x19, [sp, #0x170]
100baca08:     	mov	x27, x9
100baca0c:     	mov	x24, x25
100baca10:     	mov	x0, x25
100baca14:     	mov	x25, x30
100baca18:     	bl	0x102443930 <_MAKE_TRACEBACK>
100baca1c:     	str	x0, [sp, #0x168]
100baca20:     	str	x25, [x0, #0x10]
100baca24:     	ldr	x8, [x25]
100baca28:     	cbnz	x8, 0x100baca3c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x308>
100baca2c:     	ldr	x8, [x25, #0x8]
100baca30:     	ldr	x8, [x8, #0x30]
100baca34:     	mov	x0, x25
100baca38:     	blr	x8
100baca3c:     	mov	x9, x27
100baca40:     	mov	x1, x19
100baca44:     	mov	x10, x21
100baca48:     	mov	x11, x26
100baca4c:     	mov	x27, x23
100baca50:     	mov	x23, x22
100baca54:     	mov	x12, x20
100baca58:     	ldp	x14, x13, [sp, #0x1a8]
100baca5c:     	mov	x25, x24
100baca60:     	mov	x24, x28
100baca64:     	ldp	x15, x16, [sp, #0x198]
100baca68:     	ldp	x17, x26, [sp, #0x148]
100baca6c:     	ldp	x2, x0, [x29, #-0xf8]
100baca70:     	ldur	x3, [x29, #-0x100]
100baca74:     	ldp	x5, x4, [sp, #0x188]
100baca78:     	ldr	x6, [sp, #0x1b8]
100baca7c:     	ldr	x7, [sp, #0x180]
100baca80:     	ldur	x21, [x29, #-0xe8]
100baca84:     	b	0x100bacb0c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3d8>
100baca88:     	mov	x19, x10
100baca8c:     	stp	x17, x26, [sp, #0x148]
100baca90:     	str	x23, [sp, #0x140]
100baca94:     	mov	x23, x15
100baca98:     	mov	x21, x11
100baca9c:     	mov	x22, x12
100bacaa0:     	mov	x0, x25
100bacaa4:     	mov	x26, x5
100bacaa8:     	mov	x28, x7
100bacaac:     	mov	x24, x27
100bacab0:     	mov	x27, x4
100bacab4:     	mov	x20, x9
100bacab8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bacabc:     	mov	x9, x20
100bacac0:     	mov	x4, x27
100bacac4:     	mov	x27, x24
100bacac8:     	mov	x7, x28
100bacacc:     	mov	x5, x26
100bacad0:     	str	x0, [sp, #0x168]
100bacad4:     	mov	x12, x22
100bacad8:     	mov	x11, x21
100bacadc:     	ldp	x0, x21, [x29, #-0xf0]
100bacae0:     	mov	x15, x23
100bacae4:     	ldp	x23, x17, [sp, #0x140]
100bacae8:     	ldp	x13, x6, [sp, #0x1b0]
100bacaec:     	ldp	x16, x14, [sp, #0x1a0]
100bacaf0:     	ldr	x26, [sp, #0x150]
100bacaf4:     	ldp	x3, x2, [x29, #-0x100]
100bacaf8:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100bacafc:     	mov	x10, x19
100bacb00:     	b	0x100bacb08 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3d4>
100bacb04:     	str	x30, [sp, #0x168]
100bacb08:     	ldr	x1, [sp, #0x170]
100bacb0c:     	stp	x15, x14, [sp, #0x108]
100bacb10:     	mov	x28, x26
100bacb14:     	stp	x3, x26, [sp, #0xf8]
100bacb18:     	stp	x6, x5, [sp, #0xe8]
100bacb1c:     	stp	x0, x16, [sp, #0xd8]
100bacb20:     	str	x2, [sp, #0xd0]
100bacb24:     	ldur	x8, [x29, #-0xa8]
100bacb28:     	str	x8, [sp, #0xc8]
100bacb2c:     	ldur	x8, [x29, #-0xb0]
100bacb30:     	str	x8, [sp, #0xc0]
100bacb34:     	ldur	x8, [x29, #-0xb8]
100bacb38:     	str	x8, [sp, #0xb8]
100bacb3c:     	ldur	x8, [x29, #-0xc0]
100bacb40:     	stp	x4, x8, [sp, #0xa8]
100bacb44:     	stp	x17, x7, [sp, #0x98]
100bacb48:     	mov	x20, x17
100bacb4c:     	ldur	x8, [x29, #-0xa0]
100bacb50:     	str	x8, [sp, #0x90]
100bacb54:     	ldur	x8, [x29, #-0xc8]
100bacb58:     	str	x8, [sp, #0x88]
100bacb5c:     	ldur	x8, [x29, #-0xd0]
100bacb60:     	stp	xzr, x8, [sp, #0x78]
100bacb64:     	ldur	x8, [x29, #-0x98]
100bacb68:     	str	x8, [sp, #0x70]
100bacb6c:     	ldur	x8, [x29, #-0x90]
100bacb70:     	stp	x13, x8, [sp, #0x60]
100bacb74:     	stp	xzr, x21, [sp, #0x50]
100bacb78:     	mov	x22, x23
100bacb7c:     	stp	x12, x23, [sp, #0x40]
100bacb80:     	str	x12, [sp, #0x178]
100bacb84:     	mov	x23, x27
100bacb88:     	stp	x10, x27, [sp, #0x30]
100bacb8c:     	mov	x21, x10
100bacb90:     	mov	x26, x11
100bacb94:     	stp	x1, x11, [sp, #0x20]
100bacb98:     	mov	x19, x1
100bacb9c:     	mov	x27, x9
100bacba0:     	str	x9, [sp, #0x18]
100bacba4:     	ldur	x8, [x29, #-0xe0]
100bacba8:     	str	x8, [sp, #0x10]
100bacbac:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100bacbb0:     	add	x1, x1, #0x816
100bacbb4:     	ldur	x8, [x29, #-0x80]
100bacbb8:     	str	x8, [sp, #0x8]
100bacbbc:     	ldur	x8, [x29, #-0x88]
100bacbc0:     	str	x8, [sp]
100bacbc4:     	mov	x0, x25
100bacbc8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100bacbcc:     	ldr	x0, [x24, #0x250]
100bacbd0:     	cmp	x25, x0
100bacbd4:     	b.ne	0x100bacbf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4c4>
100bacbd8:     	ldr	x8, [x0]
100bacbdc:     	subs	x8, x8, #0x1
100bacbe0:     	str	x8, [x0]
100bacbe4:     	b.ne	0x100bacbf4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4c0>
100bacbe8:     	ldr	x8, [x0, #0x8]
100bacbec:     	ldr	x8, [x8, #0x30]
100bacbf0:     	blr	x8
100bacbf4:     	str	xzr, [x24, #0x250]
100bacbf8:     	ldur	x8, [x29, #-0xd8]
100bacbfc:     	ldr	x8, [x8, #0x38]
100bacc00:     	ldr	x9, [x8, #0x8]
100bacc04:     	ldp	x24, x9, [x9, #0x28]
100bacc08:     	str	x9, [x8, #0x8]
100bacc0c:     	mov	w8, #-0x1               ; =-1
100bacc10:     	str	w8, [x24, #0x40]
100bacc14:     	ldr	x0, [x24, #0x10]
100bacc18:     	cbz	x0, 0x100bacc30 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4fc>
100bacc1c:     	str	xzr, [x24, #0x10]
100bacc20:     	ldr	x8, [x0]
100bacc24:     	subs	x8, x8, #0x1
100bacc28:     	str	x8, [x0]
100bacc2c:     	b.eq	0x100bad19c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa68>
100bacc30:     	ldr	x8, [x24]
100bacc34:     	subs	x8, x8, #0x1
100bacc38:     	str	x8, [x24]
100bacc3c:     	b.ne	0x100bacc50 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x51c>
100bacc40:     	ldr	x8, [x24, #0x8]
100bacc44:     	ldr	x8, [x8, #0x30]
100bacc48:     	mov	x0, x24
100bacc4c:     	blr	x8
100bacc50:     	str	xzr, [x24, #0x88]
100bacc54:     	cbz	x27, 0x100bacc78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x544>
100bacc58:     	ldr	x8, [x27]
100bacc5c:     	subs	x8, x8, #0x1
100bacc60:     	str	x8, [x27]
100bacc64:     	b.ne	0x100bacc78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x544>
100bacc68:     	ldr	x8, [x27, #0x8]
100bacc6c:     	ldr	x8, [x8, #0x30]
100bacc70:     	mov	x0, x27
100bacc74:     	blr	x8
100bacc78:     	ldr	x24, [sp, #0x1a8]
100bacc7c:     	mov	x27, x20
100bacc80:     	cbz	x19, 0x100bacca4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x570>
100bacc84:     	ldr	x8, [x19]
100bacc88:     	subs	x8, x8, #0x1
100bacc8c:     	str	x8, [x19]
100bacc90:     	b.ne	0x100bacca4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x570>
100bacc94:     	ldr	x8, [x19, #0x8]
100bacc98:     	ldr	x8, [x8, #0x30]
100bacc9c:     	mov	x0, x19
100bacca0:     	blr	x8
100bacca4:     	ldur	x19, [x29, #-0xe0]
100bacca8:     	cbz	x26, 0x100bacccc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x598>
100baccac:     	ldr	x8, [x26]
100baccb0:     	subs	x8, x8, #0x1
100baccb4:     	str	x8, [x26]
100baccb8:     	b.ne	0x100bacccc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x598>
100baccbc:     	ldr	x8, [x26, #0x8]
100baccc0:     	ldr	x8, [x8, #0x30]
100baccc4:     	mov	x0, x26
100baccc8:     	blr	x8
100bacccc:     	mov	x20, x23
100baccd0:     	cbz	x21, 0x100baccf4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c0>
100baccd4:     	ldr	x8, [x21]
100baccd8:     	subs	x8, x8, #0x1
100baccdc:     	str	x8, [x21]
100bacce0:     	b.ne	0x100baccf4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c0>
100bacce4:     	ldr	x8, [x21, #0x8]
100bacce8:     	ldr	x8, [x8, #0x30]
100baccec:     	mov	x0, x21
100baccf0:     	blr	x8
100baccf4:     	mov	x21, x22
100baccf8:     	ldr	x23, [sp, #0x1a0]
100baccfc:     	cbz	x20, 0x100bacd20 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5ec>
100bacd00:     	ldr	x8, [x20]
100bacd04:     	subs	x8, x8, #0x1
100bacd08:     	str	x8, [x20]
100bacd0c:     	b.ne	0x100bacd20 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5ec>
100bacd10:     	ldr	x8, [x20, #0x8]
100bacd14:     	ldr	x8, [x8, #0x30]
100bacd18:     	mov	x0, x20
100bacd1c:     	blr	x8
100bacd20:     	ldur	x22, [x29, #-0xd8]
100bacd24:     	ldr	x0, [sp, #0x178]
100bacd28:     	cbz	x0, 0x100bacd48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x614>
100bacd2c:     	ldr	x8, [x0]
100bacd30:     	subs	x8, x8, #0x1
100bacd34:     	str	x8, [x0]
100bacd38:     	b.ne	0x100bacd48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x614>
100bacd3c:     	ldr	x8, [x0, #0x8]
100bacd40:     	ldr	x8, [x8, #0x30]
100bacd44:     	blr	x8
100bacd48:     	ldur	x20, [x29, #-0xa0]
100bacd4c:     	cbz	x21, 0x100bacd70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x63c>
100bacd50:     	ldr	x8, [x21]
100bacd54:     	subs	x8, x8, #0x1
100bacd58:     	str	x8, [x21]
100bacd5c:     	b.ne	0x100bacd70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x63c>
100bacd60:     	ldr	x8, [x21, #0x8]
100bacd64:     	ldr	x8, [x8, #0x30]
100bacd68:     	mov	x0, x21
100bacd6c:     	blr	x8
100bacd70:     	ldur	x0, [x29, #-0xe8]
100bacd74:     	cbz	x0, 0x100bacd94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x660>
100bacd78:     	ldr	x8, [x0]
100bacd7c:     	subs	x8, x8, #0x1
100bacd80:     	str	x8, [x0]
100bacd84:     	b.ne	0x100bacd94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x660>
100bacd88:     	ldr	x8, [x0, #0x8]
100bacd8c:     	ldr	x8, [x8, #0x30]
100bacd90:     	blr	x8
100bacd94:     	ldr	x0, [sp, #0x1b0]
100bacd98:     	ldr	x21, [sp, #0x198]
100bacd9c:     	cbz	x0, 0x100bacdbc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x688>
100bacda0:     	ldr	x8, [x0]
100bacda4:     	subs	x8, x8, #0x1
100bacda8:     	str	x8, [x0]
100bacdac:     	b.ne	0x100bacdbc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x688>
100bacdb0:     	ldr	x8, [x0, #0x8]
100bacdb4:     	ldr	x8, [x8, #0x30]
100bacdb8:     	blr	x8
100bacdbc:     	ldur	x0, [x29, #-0x90]
100bacdc0:     	cbz	x0, 0x100bacde0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6ac>
100bacdc4:     	ldr	x8, [x0]
100bacdc8:     	subs	x8, x8, #0x1
100bacdcc:     	str	x8, [x0]
100bacdd0:     	b.ne	0x100bacde0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6ac>
100bacdd4:     	ldr	x8, [x0, #0x8]
100bacdd8:     	ldr	x8, [x8, #0x30]
100bacddc:     	blr	x8
100bacde0:     	ldur	x0, [x29, #-0x98]
100bacde4:     	cbz	x0, 0x100bace04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6d0>
100bacde8:     	ldr	x8, [x0]
100bacdec:     	subs	x8, x8, #0x1
100bacdf0:     	str	x8, [x0]
100bacdf4:     	b.ne	0x100bace04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6d0>
100bacdf8:     	ldr	x8, [x0, #0x8]
100bacdfc:     	ldr	x8, [x8, #0x30]
100bace00:     	blr	x8
100bace04:     	ldur	x0, [x29, #-0xd0]
100bace08:     	cbz	x0, 0x100bace28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6f4>
100bace0c:     	ldr	x8, [x0]
100bace10:     	subs	x8, x8, #0x1
100bace14:     	str	x8, [x0]
100bace18:     	b.ne	0x100bace28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x6f4>
100bace1c:     	ldr	x8, [x0, #0x8]
100bace20:     	ldr	x8, [x8, #0x30]
100bace24:     	blr	x8
100bace28:     	ldur	x0, [x29, #-0xc8]
100bace2c:     	cbz	x0, 0x100bace4c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x718>
100bace30:     	ldr	x8, [x0]
100bace34:     	subs	x8, x8, #0x1
100bace38:     	str	x8, [x0]
100bace3c:     	b.ne	0x100bace4c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x718>
100bace40:     	ldr	x8, [x0, #0x8]
100bace44:     	ldr	x8, [x8, #0x30]
100bace48:     	blr	x8
100bace4c:     	cbz	x20, 0x100bace70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x73c>
100bace50:     	ldr	x8, [x20]
100bace54:     	subs	x8, x8, #0x1
100bace58:     	str	x8, [x20]
100bace5c:     	b.ne	0x100bace70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x73c>
100bace60:     	ldr	x8, [x20, #0x8]
100bace64:     	ldr	x8, [x8, #0x30]
100bace68:     	mov	x0, x20
100bace6c:     	blr	x8
100bace70:     	cbz	x27, 0x100bace94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x760>
100bace74:     	ldr	x8, [x27]
100bace78:     	subs	x8, x8, #0x1
100bace7c:     	str	x8, [x27]
100bace80:     	b.ne	0x100bace94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x760>
100bace84:     	ldr	x8, [x27, #0x8]
100bace88:     	ldr	x8, [x8, #0x30]
100bace8c:     	mov	x0, x27
100bace90:     	blr	x8
100bace94:     	ldr	x20, [sp, #0x190]
100bace98:     	ldr	x0, [sp, #0x180]
100bace9c:     	cbz	x0, 0x100bacebc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x788>
100bacea0:     	ldr	x8, [x0]
100bacea4:     	subs	x8, x8, #0x1
100bacea8:     	str	x8, [x0]
100baceac:     	b.ne	0x100bacebc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x788>
100baceb0:     	ldr	x8, [x0, #0x8]
100baceb4:     	ldr	x8, [x8, #0x30]
100baceb8:     	blr	x8
100bacebc:     	ldp	x27, x26, [x29, #-0xf8]
100bacec0:     	cbz	x20, 0x100bacee4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7b0>
100bacec4:     	ldr	x8, [x20]
100bacec8:     	subs	x8, x8, #0x1
100bacecc:     	str	x8, [x20]
100baced0:     	b.ne	0x100bacee4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7b0>
100baced4:     	ldr	x8, [x20, #0x8]
100baced8:     	ldr	x8, [x8, #0x30]
100bacedc:     	mov	x0, x20
100bacee0:     	blr	x8
100bacee4:     	ldur	x20, [x29, #-0x88]
100bacee8:     	ldur	x0, [x29, #-0xc0]
100baceec:     	cbz	x0, 0x100bacf0c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7d8>
100bacef0:     	ldr	x8, [x0]
100bacef4:     	subs	x8, x8, #0x1
100bacef8:     	str	x8, [x0]
100bacefc:     	b.ne	0x100bacf0c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7d8>
100bacf00:     	ldr	x8, [x0, #0x8]
100bacf04:     	ldr	x8, [x8, #0x30]
100bacf08:     	blr	x8
100bacf0c:     	ldur	x0, [x29, #-0xb8]
100bacf10:     	cbz	x0, 0x100bacf30 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7fc>
100bacf14:     	ldr	x8, [x0]
100bacf18:     	subs	x8, x8, #0x1
100bacf1c:     	str	x8, [x0]
100bacf20:     	b.ne	0x100bacf30 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x7fc>
100bacf24:     	ldr	x8, [x0, #0x8]
100bacf28:     	ldr	x8, [x8, #0x30]
100bacf2c:     	blr	x8
100bacf30:     	ldur	x0, [x29, #-0xb0]
100bacf34:     	cbz	x0, 0x100bacf54 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x820>
100bacf38:     	ldr	x8, [x0]
100bacf3c:     	subs	x8, x8, #0x1
100bacf40:     	str	x8, [x0]
100bacf44:     	b.ne	0x100bacf54 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x820>
100bacf48:     	ldr	x8, [x0, #0x8]
100bacf4c:     	ldr	x8, [x8, #0x30]
100bacf50:     	blr	x8
100bacf54:     	ldur	x0, [x29, #-0xa8]
100bacf58:     	cbz	x0, 0x100bacf78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x844>
100bacf5c:     	ldr	x8, [x0]
100bacf60:     	subs	x8, x8, #0x1
100bacf64:     	str	x8, [x0]
100bacf68:     	b.ne	0x100bacf78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x844>
100bacf6c:     	ldr	x8, [x0, #0x8]
100bacf70:     	ldr	x8, [x8, #0x30]
100bacf74:     	blr	x8
100bacf78:     	cbz	x27, 0x100bacf9c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x868>
100bacf7c:     	ldr	x8, [x27]
100bacf80:     	subs	x8, x8, #0x1
100bacf84:     	str	x8, [x27]
100bacf88:     	b.ne	0x100bacf9c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x868>
100bacf8c:     	ldr	x8, [x27, #0x8]
100bacf90:     	ldr	x8, [x8, #0x30]
100bacf94:     	mov	x0, x27
100bacf98:     	blr	x8
100bacf9c:     	cbz	x26, 0x100bacfc0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x88c>
100bacfa0:     	ldr	x8, [x26]
100bacfa4:     	subs	x8, x8, #0x1
100bacfa8:     	str	x8, [x26]
100bacfac:     	b.ne	0x100bacfc0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x88c>
100bacfb0:     	ldr	x8, [x26, #0x8]
100bacfb4:     	ldr	x8, [x8, #0x30]
100bacfb8:     	mov	x0, x26
100bacfbc:     	blr	x8
100bacfc0:     	ldur	x26, [x29, #-0x100]
100bacfc4:     	ldr	x27, [sp, #0x188]
100bacfc8:     	cbz	x23, 0x100bacfec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x8b8>
100bacfcc:     	ldr	x8, [x23]
100bacfd0:     	subs	x8, x8, #0x1
100bacfd4:     	str	x8, [x23]
100bacfd8:     	b.ne	0x100bacfec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x8b8>
100bacfdc:     	ldr	x8, [x23, #0x8]
100bacfe0:     	ldr	x8, [x8, #0x30]
100bacfe4:     	mov	x0, x23
100bacfe8:     	blr	x8
100bacfec:     	ldr	x0, [sp, #0x1b8]
100bacff0:     	cbz	x0, 0x100bad010 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x8dc>
100bacff4:     	ldr	x8, [x0]
100bacff8:     	subs	x8, x8, #0x1
100bacffc:     	str	x8, [x0]
100bad000:     	b.ne	0x100bad010 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x8dc>
100bad004:     	ldr	x8, [x0, #0x8]
100bad008:     	ldr	x8, [x8, #0x30]
100bad00c:     	blr	x8
100bad010:     	cbz	x27, 0x100bad034 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x900>
100bad014:     	ldr	x8, [x27]
100bad018:     	subs	x8, x8, #0x1
100bad01c:     	str	x8, [x27]
100bad020:     	b.ne	0x100bad034 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x900>
100bad024:     	ldr	x8, [x27, #0x8]
100bad028:     	ldr	x8, [x8, #0x30]
100bad02c:     	mov	x0, x27
100bad030:     	blr	x8
100bad034:     	cbz	x26, 0x100bad058 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x924>
100bad038:     	ldr	x8, [x26]
100bad03c:     	subs	x8, x8, #0x1
100bad040:     	str	x8, [x26]
100bad044:     	b.ne	0x100bad058 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x924>
100bad048:     	ldr	x8, [x26, #0x8]
100bad04c:     	ldr	x8, [x8, #0x30]
100bad050:     	mov	x0, x26
100bad054:     	blr	x8
100bad058:     	cbz	x28, 0x100bad07c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x948>
100bad05c:     	ldr	x8, [x28]
100bad060:     	subs	x8, x8, #0x1
100bad064:     	str	x8, [x28]
100bad068:     	b.ne	0x100bad07c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x948>
100bad06c:     	ldr	x8, [x28, #0x8]
100bad070:     	ldr	x8, [x8, #0x30]
100bad074:     	mov	x0, x28
100bad078:     	blr	x8
100bad07c:     	cbz	x21, 0x100bad090 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x95c>
100bad080:     	ldr	x8, [x21]
100bad084:     	subs	x8, x8, #0x1
100bad088:     	str	x8, [x21]
100bad08c:     	b.eq	0x100bad1bc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa88>
100bad090:     	cbz	x24, 0x100bad0a4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x970>
100bad094:     	ldr	x8, [x24]
100bad098:     	subs	x8, x8, #0x1
100bad09c:     	str	x8, [x24]
100bad0a0:     	b.eq	0x100bad1d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xaa0>
100bad0a4:     	ldr	x8, [x20]
100bad0a8:     	subs	x8, x8, #0x1
100bad0ac:     	str	x8, [x20]
100bad0b0:     	b.eq	0x100bad1f4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xac0>
100bad0b4:     	ldur	x0, [x29, #-0x80]
100bad0b8:     	ldr	x8, [x0]
100bad0bc:     	subs	x8, x8, #0x1
100bad0c0:     	str	x8, [x0]
100bad0c4:     	b.eq	0x100bad218 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xae4>
100bad0c8:     	ldr	x8, [x19]
100bad0cc:     	subs	x8, x8, #0x1
100bad0d0:     	str	x8, [x19]
100bad0d4:     	b.eq	0x100bad234 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xb00>
100bad0d8:     	ldp	x0, x20, [x22, #0x60]
100bad0dc:     	ldr	x19, [x22, #0x70]
100bad0e0:     	ldp	x8, x9, [sp, #0x158]
100bad0e4:     	stp	x9, x8, [x22, #0x60]
100bad0e8:     	ldr	x8, [sp, #0x168]
100bad0ec:     	str	x8, [x22, #0x70]
100bad0f0:     	cbz	x0, 0x100bad110 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x9dc>
100bad0f4:     	ldr	x8, [x0]
100bad0f8:     	subs	x8, x8, #0x1
100bad0fc:     	str	x8, [x0]
100bad100:     	b.ne	0x100bad110 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x9dc>
100bad104:     	ldr	x8, [x0, #0x8]
100bad108:     	ldr	x8, [x8, #0x30]
100bad10c:     	blr	x8
100bad110:     	cbz	x20, 0x100bad134 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa00>
100bad114:     	ldr	x8, [x20]
100bad118:     	subs	x8, x8, #0x1
100bad11c:     	str	x8, [x20]
100bad120:     	b.ne	0x100bad134 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa00>
100bad124:     	ldr	x8, [x20, #0x8]
100bad128:     	ldr	x8, [x8, #0x30]
100bad12c:     	mov	x0, x20
100bad130:     	blr	x8
100bad134:     	mov	x0, #0x0                ; =0
100bad138:     	cbz	x19, 0x100bad164 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa30>
100bad13c:     	ldr	x8, [x19]
100bad140:     	subs	x8, x8, #0x1
100bad144:     	str	x8, [x19]
100bad148:     	b.ne	0x100bad164 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa30>
100bad14c:     	ldr	x8, [x19, #0x8]
100bad150:     	ldr	x8, [x8, #0x30]
100bad154:     	mov	x20, x0
100bad158:     	mov	x0, x19
100bad15c:     	blr	x8
100bad160:     	mov	x0, x20
100bad164:     	ldur	x8, [x29, #-0x60]
100bad168:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bad16c:     	ldr	x9, [x9, #0x10]
100bad170:     	ldr	x9, [x9]
100bad174:     	cmp	x9, x8
100bad178:     	b.ne	0x100baf354 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2c20>
100bad17c:     	add	sp, sp, #0x270
100bad180:     	ldp	x29, x30, [sp, #0x50]
100bad184:     	ldp	x20, x19, [sp, #0x40]
100bad188:     	ldp	x22, x21, [sp, #0x30]
100bad18c:     	ldp	x24, x23, [sp, #0x20]
100bad190:     	ldp	x26, x25, [sp, #0x10]
100bad194:     	ldp	x28, x27, [sp], #0x60
100bad198:     	ret
100bad19c:     	ldr	x8, [x0, #0x8]
100bad1a0:     	ldr	x8, [x8, #0x30]
100bad1a4:     	blr	x8
100bad1a8:     	ldr	x8, [x24]
100bad1ac:     	subs	x8, x8, #0x1
100bad1b0:     	str	x8, [x24]
100bad1b4:     	b.ne	0x100bacc50 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x51c>
100bad1b8:     	b	0x100bacc40 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x50c>
100bad1bc:     	ldr	x8, [x21, #0x8]
100bad1c0:     	ldr	x8, [x8, #0x30]
100bad1c4:     	mov	x0, x21
100bad1c8:     	blr	x8
100bad1cc:     	cbnz	x24, 0x100bad094 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x960>
100bad1d0:     	b	0x100bad0a4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x970>
100bad1d4:     	ldr	x8, [x24, #0x8]
100bad1d8:     	ldr	x8, [x8, #0x30]
100bad1dc:     	mov	x0, x24
100bad1e0:     	blr	x8
100bad1e4:     	ldr	x8, [x20]
100bad1e8:     	subs	x8, x8, #0x1
100bad1ec:     	str	x8, [x20]
100bad1f0:     	b.ne	0x100bad0b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x980>
100bad1f4:     	ldr	x8, [x20, #0x8]
100bad1f8:     	ldr	x8, [x8, #0x30]
100bad1fc:     	mov	x0, x20
100bad200:     	blr	x8
100bad204:     	ldur	x0, [x29, #-0x80]
100bad208:     	ldr	x8, [x0]
100bad20c:     	subs	x8, x8, #0x1
100bad210:     	str	x8, [x0]
100bad214:     	b.ne	0x100bad0c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x994>
100bad218:     	ldr	x8, [x0, #0x8]
100bad21c:     	ldr	x8, [x8, #0x30]
100bad220:     	blr	x8
100bad224:     	ldr	x8, [x19]
100bad228:     	subs	x8, x8, #0x1
100bad22c:     	str	x8, [x19]
100bad230:     	b.ne	0x100bad0d8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x9a4>
100bad234:     	ldr	x8, [x19, #0x8]
100bad238:     	ldr	x8, [x8, #0x30]
100bad23c:     	mov	x0, x19
100bad240:     	blr	x8
100bad244:     	b	0x100bad0d8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x9a4>
100bad248:     	ldr	x8, [x20, #0x8]
100bad24c:     	ldr	x8, [x8, #0x30]
100bad250:     	mov	x0, x20
100bad254:     	blr	x8
100bad258:     	cmp	w21, #0x1
100bad25c:     	b.ne	0x100bac928 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1f4>
100bad260:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad264:     	ldr	x2, [x8, #0x350]
100bad268:     	mov	x0, x22
100bad26c:     	mov	x1, x27
100bad270:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad274:     	cbz	x0, 0x100bae074 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1940>
100bad278:     	mov	x20, x0
100bad27c:     	ldr	x2, [x23, #0x378]
100bad280:     	mov	x0, x22
100bad284:     	mov	x1, x27
100bad288:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad28c:     	cbz	x0, 0x100bad488 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd54>
100bad290:     	mov	x23, x0
100bad294:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad298:     	ldr	x2, [x8, #0x5a8]
100bad29c:     	mov	x0, x22
100bad2a0:     	mov	x1, x23
100bad2a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad2a8:     	mov	x21, x0
100bad2ac:     	ldr	x8, [x23]
100bad2b0:     	subs	x8, x8, #0x1
100bad2b4:     	str	x8, [x23]
100bad2b8:     	b.ne	0x100bad2cc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xb98>
100bad2bc:     	ldr	x8, [x23, #0x8]
100bad2c0:     	ldr	x8, [x8, #0x30]
100bad2c4:     	mov	x0, x23
100bad2c8:     	blr	x8
100bad2cc:     	cbz	x21, 0x100bad488 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd54>
100bad2d0:     	mov	w23, #0x143             ; =323
100bad2d4:     	str	w23, [x25, #0x28]
100bad2d8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad2dc:     	ldr	x2, [x8, #0x358]
100bad2e0:     	mov	x0, x22
100bad2e4:     	mov	x1, x27
100bad2e8:     	mov	x3, x28
100bad2ec:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bad2f0:     	mov	x8, x25
100bad2f4:     	cbz	x0, 0x100bad720 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xfec>
100bad2f8:     	mov	x25, x0
100bad2fc:     	mov	x26, x8
100bad300:     	str	w23, [x8, #0x28]
100bad304:     	stp	x28, x0, [x29, #-0x78]
100bad308:     	sub	x2, x29, #0x78
100bad30c:     	mov	x0, x22
100bad310:     	mov	x1, x21
100bad314:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100bad318:     	mov	x23, x0
100bad31c:     	ldr	x8, [x21]
100bad320:     	subs	x8, x8, #0x1
100bad324:     	str	x8, [x21]
100bad328:     	b.eq	0x100bad788 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1054>
100bad32c:     	ldr	x8, [x25]
100bad330:     	subs	x8, x8, #0x1
100bad334:     	str	x8, [x25]
100bad338:     	b.eq	0x100bad7a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1074>
100bad33c:     	cbz	x23, 0x100bad7bc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1088>
100bad340:     	mov	w8, #0x143              ; =323
100bad344:     	mov	x25, x26
100bad348:     	str	w8, [x26, #0x28]
100bad34c:     	stp	x28, x23, [x29, #-0x78]
100bad350:     	sub	x2, x29, #0x78
100bad354:     	mov	x0, x22
100bad358:     	mov	x1, x20
100bad35c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100bad360:     	ldr	x8, [x20]
100bad364:     	subs	x8, x8, #0x1
100bad368:     	str	x8, [x20]
100bad36c:     	b.eq	0x100bad9a0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x126c>
100bad370:     	ldr	x8, [x23]
100bad374:     	subs	x8, x8, #0x1
100bad378:     	str	x8, [x23]
100bad37c:     	b.eq	0x100bad9c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1294>
100bad380:     	cbnz	x0, 0x100bad9e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x12b0>
100bad384:     	b	0x100bae074 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1940>
100bad388:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad38c:     	ldr	x2, [x23, #0x380]
100bad390:     	mov	x0, x22
100bad394:     	mov	x1, x27
100bad398:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad39c:     	cbz	x0, 0x100bad4c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd94>
100bad3a0:     	ldr	x8, [x0]
100bad3a4:     	subs	x8, x8, #0x1
100bad3a8:     	str	x8, [x0]
100bad3ac:     	b.ne	0x100bad3c4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xc90>
100bad3b0:     	ldr	x8, [x0, #0x8]
100bad3b4:     	ldr	x8, [x8, #0x30]
100bad3b8:     	mov	x20, x0
100bad3bc:     	blr	x8
100bad3c0:     	mov	x0, x20
100bad3c4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bad3c8:     	ldr	x28, [x28, #0x388]
100bad3cc:     	cmp	x0, x28
100bad3d0:     	b.eq	0x100bad514 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xde0>
100bad3d4:     	ldr	x2, [x23, #0x380]
100bad3d8:     	mov	x0, x22
100bad3dc:     	mov	x1, x27
100bad3e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad3e4:     	mov	x21, x0
100bad3e8:     	cbz	x0, 0x100bad61c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xee8>
100bad3ec:     	ldr	x2, [x26, #0x5a0]
100bad3f0:     	mov	x0, x22
100bad3f4:     	mov	x1, x21
100bad3f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad3fc:     	mov	x20, x0
100bad400:     	ldr	x8, [x21]
100bad404:     	subs	x8, x8, #0x1
100bad408:     	str	x8, [x21]
100bad40c:     	b.ne	0x100bad420 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xcec>
100bad410:     	ldr	x8, [x21, #0x8]
100bad414:     	ldr	x8, [x8, #0x30]
100bad418:     	mov	x0, x21
100bad41c:     	blr	x8
100bad420:     	cbz	x20, 0x100bad464 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd30>
100bad424:     	mov	x0, x19
100bad428:     	mov	x1, x20
100bad42c:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100bad430:     	mov	x21, x0
100bad434:     	ldr	x8, [x20]
100bad438:     	subs	x8, x8, #0x1
100bad43c:     	str	x8, [x20]
100bad440:     	b.ne	0x100bad454 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd20>
100bad444:     	ldr	x8, [x20, #0x8]
100bad448:     	ldr	x8, [x8, #0x30]
100bad44c:     	mov	x0, x20
100bad450:     	blr	x8
100bad454:     	cmp	w21, #0x1
100bad458:     	b.eq	0x100bad854 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1120>
100bad45c:     	cmn	w21, #0x1
100bad460:     	b.ne	0x100bad514 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xde0>
100bad464:     	mov	x14, #0x0               ; =0
100bad468:     	mov	x15, #0x0               ; =0
100bad46c:     	mov	x26, #0x0               ; =0
100bad470:     	mov	x3, #0x0                ; =0
100bad474:     	mov	x5, #0x0                ; =0
100bad478:     	mov	x6, #0x0                ; =0
100bad47c:     	mov	x16, #0x0               ; =0
100bad480:     	mov	x0, #0x0                ; =0
100bad484:     	b	0x100bad4e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xdb0>
100bad488:     	ldp	x9, x8, [x22, #0x60]
100bad48c:     	stp	x8, x9, [sp, #0x158]
100bad490:     	ldr	x30, [x22, #0x70]
100bad494:     	stp	xzr, xzr, [x22, #0x68]
100bad498:     	str	xzr, [x22, #0x60]
100bad49c:     	ldr	x8, [x20]
100bad4a0:     	subs	x8, x8, #0x1
100bad4a4:     	str	x8, [x20]
100bad4a8:     	b.ne	0x100bad7e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10b0>
100bad4ac:     	ldr	x8, [x20, #0x8]
100bad4b0:     	ldr	x8, [x8, #0x30]
100bad4b4:     	mov	x0, x20
100bad4b8:     	mov	x20, x30
100bad4bc:     	blr	x8
100bad4c0:     	mov	x30, x20
100bad4c4:     	b	0x100bad7e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10b0>
100bad4c8:     	mov	x14, #0x0               ; =0
100bad4cc:     	mov	x15, #0x0               ; =0
100bad4d0:     	mov	x26, #0x0               ; =0
100bad4d4:     	mov	x3, #0x0                ; =0
100bad4d8:     	mov	x5, #0x0                ; =0
100bad4dc:     	mov	x6, #0x0                ; =0
100bad4e0:     	mov	x16, #0x0               ; =0
100bad4e4:     	mov	x2, #0x0                ; =0
100bad4e8:     	stp	xzr, xzr, [x29, #-0xb0]
100bad4ec:     	stp	xzr, xzr, [x29, #-0xc0]
100bad4f0:     	mov	x4, #0x0                ; =0
100bad4f4:     	mov	x7, #0x0                ; =0
100bad4f8:     	mov	x17, #0x0               ; =0
100bad4fc:     	mov	x8, #0x0                ; =0
100bad500:     	stp	xzr, xzr, [x29, #-0xd0]
100bad504:     	stp	xzr, xzr, [x29, #-0x98]
100bad508:     	mov	x13, #0x0               ; =0
100bad50c:     	mov	x21, #0x0               ; =0
100bad510:     	b	0x100bad660 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xf2c>
100bad514:     	mov	w8, #0x148              ; =328
100bad518:     	str	w8, [x25, #0x28]
100bad51c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad520:     	ldr	x2, [x8, #0x2e8]
100bad524:     	mov	x0, x22
100bad528:     	mov	x1, x27
100bad52c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bad530:     	cbz	x0, 0x100bad69c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xf68>
100bad534:     	mov	x1, x0
100bad538:     	cmp	x0, x28
100bad53c:     	str	x0, [sp, #0x168]
100bad540:     	b.eq	0x100bad780 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x104c>
100bad544:     	mov	w8, #0x14a              ; =330
100bad548:     	str	w8, [x25, #0x28]
100bad54c:     	ldur	x8, [x29, #-0x80]
100bad550:     	stp	x8, x19, [x29, #-0x78]
100bad554:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad558:     	ldr	x2, [x8, #0x5a8]
100bad55c:     	sub	x3, x29, #0x78
100bad560:     	mov	x0, x22
100bad564:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bad568:     	cbz	x0, 0x100bad91c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x11e8>
100bad56c:     	cmp	x0, x28
100bad570:     	b.eq	0x100bae0f8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x19c4>
100bad574:     	mov	w8, #0x14c              ; =332
100bad578:     	str	w8, [x25, #0x28]
100bad57c:     	ldur	x28, [x29, #-0x80]
100bad580:     	stp	x28, x0, [x29, #-0x78]
100bad584:     	mov	x20, x25
100bad588:     	mov	x25, x0
100bad58c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad590:     	ldr	x2, [x8, #0x350]
100bad594:     	sub	x3, x29, #0x78
100bad598:     	mov	x0, x22
100bad59c:     	mov	x1, x27
100bad5a0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bad5a4:     	cbz	x0, 0x100bae330 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1bfc>
100bad5a8:     	mov	x24, #0x0               ; =0
100bad5ac:     	str	xzr, [sp, #0x198]
100bad5b0:     	str	xzr, [sp, #0x150]
100bad5b4:     	stur	xzr, [x29, #-0x100]
100bad5b8:     	str	xzr, [sp, #0x188]
100bad5bc:     	str	xzr, [sp, #0x1b8]
100bad5c0:     	mov	x26, #0x0               ; =0
100bad5c4:     	stp	xzr, xzr, [x29, #-0xf8]
100bad5c8:     	mov	x9, #0x0                ; =0
100bad5cc:     	stp	xzr, xzr, [x29, #-0xb8]
100bad5d0:     	stur	xzr, [x29, #-0xc0]
100bad5d4:     	str	xzr, [sp, #0x190]
100bad5d8:     	str	xzr, [sp, #0x180]
100bad5dc:     	str	xzr, [sp, #0x148]
100bad5e0:     	stp	xzr, xzr, [x29, #-0xa0]
100bad5e4:     	stp	xzr, xzr, [x29, #-0xd0]
100bad5e8:     	stur	xzr, [x29, #-0x90]
100bad5ec:     	mov	x21, #0x0               ; =0
100bad5f0:     	stur	xzr, [x29, #-0xe8]
100bad5f4:     	mov	x23, #0x0               ; =0
100bad5f8:     	str	xzr, [sp, #0x178]
100bad5fc:     	mov	x20, #0x0               ; =0
100bad600:     	stp	xzr, xzr, [sp, #0x130]
100bad604:     	ldr	x8, [x0]
100bad608:     	subs	x8, x8, #0x1
100bad60c:     	str	x8, [x0]
100bad610:     	mov	x27, x25
100bad614:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100bad618:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100bad61c:     	mov	x14, #0x0               ; =0
100bad620:     	mov	x15, #0x0               ; =0
100bad624:     	mov	x26, #0x0               ; =0
100bad628:     	mov	x3, #0x0                ; =0
100bad62c:     	mov	x5, #0x0                ; =0
100bad630:     	mov	x6, #0x0                ; =0
100bad634:     	mov	x16, #0x0               ; =0
100bad638:     	mov	x2, #0x0                ; =0
100bad63c:     	stp	xzr, xzr, [x29, #-0xb0]
100bad640:     	stp	xzr, xzr, [x29, #-0xc0]
100bad644:     	mov	x4, #0x0                ; =0
100bad648:     	mov	x7, #0x0                ; =0
100bad64c:     	mov	x17, #0x0               ; =0
100bad650:     	mov	x8, #0x0                ; =0
100bad654:     	stp	xzr, xzr, [x29, #-0xd0]
100bad658:     	stp	xzr, xzr, [x29, #-0x98]
100bad65c:     	mov	x13, #0x0               ; =0
100bad660:     	mov	x23, #0x0               ; =0
100bad664:     	mov	x12, #0x0               ; =0
100bad668:     	mov	x27, #0x0               ; =0
100bad66c:     	mov	x10, #0x0               ; =0
100bad670:     	mov	x11, #0x0               ; =0
100bad674:     	str	xzr, [sp, #0x170]
100bad678:     	mov	x9, #0x0                ; =0
100bad67c:     	ldr	x1, [x22, #0x60]
100bad680:     	str	x1, [sp, #0x160]
100bad684:     	ldp	x1, x30, [x22, #0x68]
100bad688:     	str	x1, [sp, #0x158]
100bad68c:     	str	xzr, [x22, #0x60]
100bad690:     	stp	xzr, xzr, [x22, #0x68]
100bad694:     	mov	w1, #0x145              ; =325
100bad698:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bad69c:     	mov	x14, #0x0               ; =0
100bad6a0:     	mov	x15, #0x0               ; =0
100bad6a4:     	mov	x26, #0x0               ; =0
100bad6a8:     	mov	x3, #0x0                ; =0
100bad6ac:     	mov	x5, #0x0                ; =0
100bad6b0:     	mov	x6, #0x0                ; =0
100bad6b4:     	mov	x16, #0x0               ; =0
100bad6b8:     	mov	x2, #0x0                ; =0
100bad6bc:     	stp	xzr, xzr, [x29, #-0xb0]
100bad6c0:     	stp	xzr, xzr, [x29, #-0xc0]
100bad6c4:     	mov	x4, #0x0                ; =0
100bad6c8:     	mov	x7, #0x0                ; =0
100bad6cc:     	mov	x17, #0x0               ; =0
100bad6d0:     	mov	x8, #0x0                ; =0
100bad6d4:     	stp	xzr, xzr, [x29, #-0xd0]
100bad6d8:     	stp	xzr, xzr, [x29, #-0x98]
100bad6dc:     	mov	x13, #0x0               ; =0
100bad6e0:     	mov	x21, #0x0               ; =0
100bad6e4:     	mov	x23, #0x0               ; =0
100bad6e8:     	mov	x12, #0x0               ; =0
100bad6ec:     	mov	x27, #0x0               ; =0
100bad6f0:     	mov	x10, #0x0               ; =0
100bad6f4:     	mov	x11, #0x0               ; =0
100bad6f8:     	str	xzr, [sp, #0x170]
100bad6fc:     	mov	x9, #0x0                ; =0
100bad700:     	ldr	x1, [x22, #0x60]
100bad704:     	str	x1, [sp, #0x160]
100bad708:     	ldp	x1, x30, [x22, #0x68]
100bad70c:     	str	x1, [sp, #0x158]
100bad710:     	str	xzr, [x22, #0x60]
100bad714:     	stp	xzr, xzr, [x22, #0x68]
100bad718:     	mov	w1, #0x148              ; =328
100bad71c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bad720:     	mov	x25, x8
100bad724:     	ldp	x9, x8, [x22, #0x60]
100bad728:     	stp	x8, x9, [sp, #0x158]
100bad72c:     	ldr	x30, [x22, #0x70]
100bad730:     	stp	xzr, xzr, [x22, #0x68]
100bad734:     	str	xzr, [x22, #0x60]
100bad738:     	ldr	x8, [x20]
100bad73c:     	subs	x8, x8, #0x1
100bad740:     	str	x8, [x20]
100bad744:     	b.ne	0x100bad760 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x102c>
100bad748:     	ldr	x8, [x20, #0x8]
100bad74c:     	ldr	x8, [x8, #0x30]
100bad750:     	mov	x0, x20
100bad754:     	mov	x20, x30
100bad758:     	blr	x8
100bad75c:     	mov	x30, x20
100bad760:     	ldr	x8, [x21]
100bad764:     	subs	x8, x8, #0x1
100bad768:     	str	x8, [x21]
100bad76c:     	b.ne	0x100bad7e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x10b0>
100bad770:     	ldr	x8, [x21, #0x8]
100bad774:     	ldr	x8, [x8, #0x30]
100bad778:     	mov	x0, x21
100bad77c:     	b	0x100bad4b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd84>
100bad780:     	str	xzr, [sp, #0x170]
100bad784:     	b	0x100bae0fc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x19c8>
100bad788:     	ldr	x8, [x21, #0x8]
100bad78c:     	ldr	x8, [x8, #0x30]
100bad790:     	mov	x0, x21
100bad794:     	blr	x8
100bad798:     	ldr	x8, [x25]
100bad79c:     	subs	x8, x8, #0x1
100bad7a0:     	str	x8, [x25]
100bad7a4:     	b.ne	0x100bad33c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xc08>
100bad7a8:     	ldr	x8, [x25, #0x8]
100bad7ac:     	ldr	x8, [x8, #0x30]
100bad7b0:     	mov	x0, x25
100bad7b4:     	blr	x8
100bad7b8:     	cbnz	x23, 0x100bad340 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xc0c>
100bad7bc:     	ldp	x9, x8, [x22, #0x60]
100bad7c0:     	stp	x8, x9, [sp, #0x158]
100bad7c4:     	ldr	x30, [x22, #0x70]
100bad7c8:     	stp	xzr, xzr, [x22, #0x68]
100bad7cc:     	str	xzr, [x22, #0x60]
100bad7d0:     	ldr	x8, [x20]
100bad7d4:     	subs	x8, x8, #0x1
100bad7d8:     	str	x8, [x20]
100bad7dc:     	mov	x25, x26
100bad7e0:     	b.eq	0x100bad4ac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xd78>
100bad7e4:     	mov	x14, #0x0               ; =0
100bad7e8:     	mov	x15, #0x0               ; =0
100bad7ec:     	mov	x26, #0x0               ; =0
100bad7f0:     	mov	x3, #0x0                ; =0
100bad7f4:     	mov	x5, #0x0                ; =0
100bad7f8:     	mov	x6, #0x0                ; =0
100bad7fc:     	mov	x16, #0x0               ; =0
100bad800:     	mov	x0, #0x0                ; =0
100bad804:     	mov	x2, #0x0                ; =0
100bad808:     	stp	xzr, xzr, [x29, #-0xb0]
100bad80c:     	stp	xzr, xzr, [x29, #-0xc0]
100bad810:     	mov	x4, #0x0                ; =0
100bad814:     	mov	x7, #0x0                ; =0
100bad818:     	mov	x17, #0x0               ; =0
100bad81c:     	mov	x8, #0x0                ; =0
100bad820:     	stp	xzr, xzr, [x29, #-0xd0]
100bad824:     	stp	xzr, xzr, [x29, #-0x98]
100bad828:     	mov	x13, #0x0               ; =0
100bad82c:     	mov	x21, #0x0               ; =0
100bad830:     	mov	x23, #0x0               ; =0
100bad834:     	mov	x12, #0x0               ; =0
100bad838:     	mov	x27, #0x0               ; =0
100bad83c:     	mov	x10, #0x0               ; =0
100bad840:     	mov	x11, #0x0               ; =0
100bad844:     	str	xzr, [sp, #0x170]
100bad848:     	mov	x9, #0x0                ; =0
100bad84c:     	mov	w1, #0x143              ; =323
100bad850:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bad854:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad858:     	ldr	x2, [x8, #0x350]
100bad85c:     	mov	x0, x22
100bad860:     	mov	x1, x27
100bad864:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad868:     	cbz	x0, 0x100bae664 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1f30>
100bad86c:     	mov	x20, x0
100bad870:     	ldr	x2, [x23, #0x380]
100bad874:     	mov	x0, x22
100bad878:     	mov	x1, x27
100bad87c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bad880:     	cbz	x0, 0x100bae284 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1b50>
100bad884:     	mov	x23, x0
100bad888:     	mov	w8, #0x146              ; =326
100bad88c:     	str	w8, [x25, #0x28]
100bad890:     	ldur	x28, [x29, #-0x80]
100bad894:     	stp	x28, x19, [x29, #-0x78]
100bad898:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bad89c:     	ldr	x2, [x8, #0x5a8]
100bad8a0:     	sub	x3, x29, #0x78
100bad8a4:     	mov	x0, x22
100bad8a8:     	mov	x1, x23
100bad8ac:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bad8b0:     	mov	x21, x0
100bad8b4:     	ldr	x8, [x23]
100bad8b8:     	subs	x8, x8, #0x1
100bad8bc:     	str	x8, [x23]
100bad8c0:     	b.ne	0x100bad8d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x11a0>
100bad8c4:     	ldr	x8, [x23, #0x8]
100bad8c8:     	ldr	x8, [x8, #0x30]
100bad8cc:     	mov	x0, x23
100bad8d0:     	blr	x8
100bad8d4:     	cbz	x21, 0x100bae284 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1b50>
100bad8d8:     	mov	w8, #0x146              ; =326
100bad8dc:     	str	w8, [x25, #0x28]
100bad8e0:     	stp	x28, x21, [x29, #-0x78]
100bad8e4:     	sub	x2, x29, #0x78
100bad8e8:     	mov	x0, x22
100bad8ec:     	mov	x1, x20
100bad8f0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100bad8f4:     	ldr	x8, [x20]
100bad8f8:     	subs	x8, x8, #0x1
100bad8fc:     	str	x8, [x20]
100bad900:     	b.eq	0x100bae620 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1eec>
100bad904:     	ldr	x8, [x21]
100bad908:     	subs	x8, x8, #0x1
100bad90c:     	str	x8, [x21]
100bad910:     	b.eq	0x100bae648 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1f14>
100bad914:     	cbnz	x0, 0x100bad9e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x12b0>
100bad918:     	b	0x100bae664 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1f30>
100bad91c:     	mov	x14, #0x0               ; =0
100bad920:     	mov	x15, #0x0               ; =0
100bad924:     	mov	x26, #0x0               ; =0
100bad928:     	mov	x3, #0x0                ; =0
100bad92c:     	mov	x5, #0x0                ; =0
100bad930:     	mov	x6, #0x0                ; =0
100bad934:     	mov	x16, #0x0               ; =0
100bad938:     	mov	x2, #0x0                ; =0
100bad93c:     	stp	xzr, xzr, [x29, #-0xb0]
100bad940:     	stp	xzr, xzr, [x29, #-0xc0]
100bad944:     	mov	x4, #0x0                ; =0
100bad948:     	mov	x7, #0x0                ; =0
100bad94c:     	mov	x17, #0x0               ; =0
100bad950:     	mov	x8, #0x0                ; =0
100bad954:     	stp	xzr, xzr, [x29, #-0xd0]
100bad958:     	stp	xzr, xzr, [x29, #-0x98]
100bad95c:     	mov	x13, #0x0               ; =0
100bad960:     	mov	x21, #0x0               ; =0
100bad964:     	mov	x23, #0x0               ; =0
100bad968:     	mov	x12, #0x0               ; =0
100bad96c:     	mov	x27, #0x0               ; =0
100bad970:     	mov	x10, #0x0               ; =0
100bad974:     	mov	x11, #0x0               ; =0
100bad978:     	str	xzr, [sp, #0x170]
100bad97c:     	ldr	x9, [x22, #0x60]
100bad980:     	str	x9, [sp, #0x160]
100bad984:     	ldp	x9, x30, [x22, #0x68]
100bad988:     	str	x9, [sp, #0x158]
100bad98c:     	str	xzr, [x22, #0x60]
100bad990:     	stp	xzr, xzr, [x22, #0x68]
100bad994:     	mov	w1, #0x14a              ; =330
100bad998:     	ldr	x9, [sp, #0x168]
100bad99c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bad9a0:     	ldr	x8, [x20, #0x8]
100bad9a4:     	ldr	x8, [x8, #0x30]
100bad9a8:     	mov	x21, x0
100bad9ac:     	mov	x0, x20
100bad9b0:     	blr	x8
100bad9b4:     	mov	x0, x21
100bad9b8:     	ldr	x8, [x23]
100bad9bc:     	subs	x8, x8, #0x1
100bad9c0:     	str	x8, [x23]
100bad9c4:     	b.ne	0x100bad380 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xc4c>
100bad9c8:     	ldr	x8, [x23, #0x8]
100bad9cc:     	ldr	x8, [x8, #0x30]
100bad9d0:     	mov	x20, x0
100bad9d4:     	mov	x0, x23
100bad9d8:     	blr	x8
100bad9dc:     	mov	x0, x20
100bad9e0:     	cbz	x20, 0x100bae074 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1940>
100bad9e4:     	mov	x24, #0x0               ; =0
100bad9e8:     	str	xzr, [sp, #0x198]
100bad9ec:     	str	xzr, [sp, #0x150]
100bad9f0:     	stur	xzr, [x29, #-0x100]
100bad9f4:     	str	xzr, [sp, #0x188]
100bad9f8:     	str	xzr, [sp, #0x1b8]
100bad9fc:     	mov	x26, #0x0               ; =0
100bada00:     	stp	xzr, xzr, [x29, #-0xf8]
100bada04:     	mov	x9, #0x0                ; =0
100bada08:     	stp	xzr, xzr, [x29, #-0xb8]
100bada0c:     	stur	xzr, [x29, #-0xc0]
100bada10:     	str	xzr, [sp, #0x190]
100bada14:     	str	xzr, [sp, #0x180]
100bada18:     	str	xzr, [sp, #0x148]
100bada1c:     	stp	xzr, xzr, [x29, #-0xa0]
100bada20:     	stp	xzr, xzr, [x29, #-0xd0]
100bada24:     	stur	xzr, [x29, #-0x90]
100bada28:     	mov	x21, #0x0               ; =0
100bada2c:     	stur	xzr, [x29, #-0xe8]
100bada30:     	mov	x23, #0x0               ; =0
100bada34:     	str	xzr, [sp, #0x178]
100bada38:     	mov	x20, #0x0               ; =0
100bada3c:     	stp	xzr, xzr, [sp, #0x130]
100bada40:     	mov	x27, #0x0               ; =0
100bada44:     	str	xzr, [sp, #0x168]
100bada48:     	ldr	x8, [x0]
100bada4c:     	subs	x8, x8, #0x1
100bada50:     	str	x8, [x0]
100bada54:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100bada58:     	ldr	x8, [x0, #0x8]
100bada5c:     	ldr	x8, [x8, #0x30]
100bada60:     	mov	x25, x9
100bada64:     	blr	x8
100bada68:     	mov	x9, x25
100bada6c:     	stur	x9, [x29, #-0xa8]
100bada70:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bada74:     	ldr	x0, [x0, #0x3a0]
100bada78:     	ldr	x8, [x0]
100bada7c:     	add	x8, x8, #0x1
100bada80:     	str	x8, [x0]
100bada84:     	ldr	x8, [x22, #0x38]
100bada88:     	ldr	x9, [x8, #0x8]
100bada8c:     	ldp	x22, x9, [x9, #0x28]
100bada90:     	str	x9, [x8, #0x8]
100bada94:     	mov	w8, #-0x1               ; =-1
100bada98:     	str	w8, [x22, #0x40]
100bada9c:     	ldr	x8, [x22, #0x10]
100badaa0:     	cbz	x8, 0x100badad8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x13a4>
100badaa4:     	str	xzr, [x22, #0x10]
100badaa8:     	ldr	x9, [x8]
100badaac:     	subs	x9, x9, #0x1
100badab0:     	str	x9, [x8]
100badab4:     	b.ne	0x100badad8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x13a4>
100badab8:     	ldr	x9, [x8, #0x8]
100badabc:     	ldr	x9, [x9, #0x30]
100badac0:     	mov	x25, x24
100badac4:     	mov	x24, x0
100badac8:     	mov	x0, x8
100badacc:     	blr	x9
100badad0:     	mov	x0, x24
100badad4:     	mov	x24, x25
100badad8:     	ldr	x8, [x22]
100badadc:     	subs	x8, x8, #0x1
100badae0:     	str	x8, [x22]
100badae4:     	ldr	x9, [sp, #0x168]
100badae8:     	b.ne	0x100badb10 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x13dc>
100badaec:     	ldr	x8, [x22, #0x8]
100badaf0:     	ldr	x8, [x8, #0x30]
100badaf4:     	mov	x25, x24
100badaf8:     	mov	x24, x0
100badafc:     	mov	x0, x22
100badb00:     	blr	x8
100badb04:     	ldr	x9, [sp, #0x168]
100badb08:     	mov	x0, x24
100badb0c:     	mov	x24, x25
100badb10:     	str	xzr, [x22, #0x88]
100badb14:     	mov	x22, x0
100badb18:     	cbz	x9, 0x100badb40 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x140c>
100badb1c:     	ldr	x8, [x9]
100badb20:     	subs	x8, x8, #0x1
100badb24:     	str	x8, [x9]
100badb28:     	b.ne	0x100badb40 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x140c>
100badb2c:     	ldr	x8, [x9, #0x8]
100badb30:     	ldr	x8, [x8, #0x30]
100badb34:     	mov	x0, x9
100badb38:     	blr	x8
100badb3c:     	mov	x0, x22
100badb40:     	cbz	x27, 0x100badb68 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1434>
100badb44:     	ldr	x8, [x27]
100badb48:     	subs	x8, x8, #0x1
100badb4c:     	str	x8, [x27]
100badb50:     	b.ne	0x100badb68 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1434>
100badb54:     	ldr	x8, [x27, #0x8]
100badb58:     	ldr	x8, [x8, #0x30]
100badb5c:     	mov	x0, x27
100badb60:     	blr	x8
100badb64:     	mov	x0, x22
100badb68:     	ldr	x9, [sp, #0x138]
100badb6c:     	cbz	x9, 0x100badb94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1460>
100badb70:     	ldr	x8, [x9]
100badb74:     	subs	x8, x8, #0x1
100badb78:     	str	x8, [x9]
100badb7c:     	b.ne	0x100badb94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1460>
100badb80:     	ldr	x8, [x9, #0x8]
100badb84:     	ldr	x8, [x8, #0x30]
100badb88:     	mov	x0, x9
100badb8c:     	blr	x8
100badb90:     	mov	x0, x22
100badb94:     	ldr	x9, [sp, #0x130]
100badb98:     	ldr	x25, [sp, #0x148]
100badb9c:     	ldur	x27, [x29, #-0xf0]
100badba0:     	cbz	x9, 0x100badbc8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1494>
100badba4:     	ldr	x8, [x9]
100badba8:     	subs	x8, x8, #0x1
100badbac:     	str	x8, [x9]
100badbb0:     	b.ne	0x100badbc8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1494>
100badbb4:     	ldr	x8, [x9, #0x8]
100badbb8:     	ldr	x8, [x8, #0x30]
100badbbc:     	mov	x0, x9
100badbc0:     	blr	x8
100badbc4:     	mov	x0, x22
100badbc8:     	cbz	x20, 0x100badbf0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x14bc>
100badbcc:     	ldr	x8, [x20]
100badbd0:     	subs	x8, x8, #0x1
100badbd4:     	str	x8, [x20]
100badbd8:     	b.ne	0x100badbf0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x14bc>
100badbdc:     	ldr	x8, [x20, #0x8]
100badbe0:     	ldr	x8, [x8, #0x30]
100badbe4:     	mov	x0, x20
100badbe8:     	blr	x8
100badbec:     	mov	x0, x22
100badbf0:     	ldr	x9, [sp, #0x178]
100badbf4:     	cbz	x9, 0x100badc1c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x14e8>
100badbf8:     	ldr	x8, [x9]
100badbfc:     	subs	x8, x8, #0x1
100badc00:     	str	x8, [x9]
100badc04:     	b.ne	0x100badc1c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x14e8>
100badc08:     	ldr	x8, [x9, #0x8]
100badc0c:     	ldr	x8, [x8, #0x30]
100badc10:     	mov	x0, x9
100badc14:     	blr	x8
100badc18:     	mov	x0, x22
100badc1c:     	ldur	x20, [x29, #-0xa0]
100badc20:     	cbz	x23, 0x100badc48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1514>
100badc24:     	ldr	x8, [x23]
100badc28:     	subs	x8, x8, #0x1
100badc2c:     	str	x8, [x23]
100badc30:     	b.ne	0x100badc48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1514>
100badc34:     	ldr	x8, [x23, #0x8]
100badc38:     	ldr	x8, [x8, #0x30]
100badc3c:     	mov	x0, x23
100badc40:     	blr	x8
100badc44:     	mov	x0, x22
100badc48:     	ldur	x9, [x29, #-0xe8]
100badc4c:     	cbz	x9, 0x100badc74 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1540>
100badc50:     	ldr	x8, [x9]
100badc54:     	subs	x8, x8, #0x1
100badc58:     	str	x8, [x9]
100badc5c:     	b.ne	0x100badc74 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1540>
100badc60:     	ldr	x8, [x9, #0x8]
100badc64:     	ldr	x8, [x8, #0x30]
100badc68:     	mov	x0, x9
100badc6c:     	blr	x8
100badc70:     	mov	x0, x22
100badc74:     	cbz	x21, 0x100badc9c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1568>
100badc78:     	ldr	x8, [x21]
100badc7c:     	subs	x8, x8, #0x1
100badc80:     	str	x8, [x21]
100badc84:     	b.ne	0x100badc9c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1568>
100badc88:     	ldr	x8, [x21, #0x8]
100badc8c:     	ldr	x8, [x8, #0x30]
100badc90:     	mov	x0, x21
100badc94:     	blr	x8
100badc98:     	mov	x0, x22
100badc9c:     	ldur	x9, [x29, #-0x90]
100badca0:     	cbz	x9, 0x100badcc8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1594>
100badca4:     	ldr	x8, [x9]
100badca8:     	subs	x8, x8, #0x1
100badcac:     	str	x8, [x9]
100badcb0:     	b.ne	0x100badcc8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1594>
100badcb4:     	ldr	x8, [x9, #0x8]
100badcb8:     	ldr	x8, [x8, #0x30]
100badcbc:     	mov	x0, x9
100badcc0:     	blr	x8
100badcc4:     	mov	x0, x22
100badcc8:     	ldr	x21, [sp, #0x198]
100badccc:     	ldur	x9, [x29, #-0x98]
100badcd0:     	cbz	x9, 0x100badcf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x15c4>
100badcd4:     	ldr	x8, [x9]
100badcd8:     	subs	x8, x8, #0x1
100badcdc:     	str	x8, [x9]
100badce0:     	b.ne	0x100badcf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x15c4>
100badce4:     	ldr	x8, [x9, #0x8]
100badce8:     	ldr	x8, [x8, #0x30]
100badcec:     	mov	x0, x9
100badcf0:     	blr	x8
100badcf4:     	mov	x0, x22
100badcf8:     	ldur	x9, [x29, #-0xd0]
100badcfc:     	cbz	x9, 0x100badd24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x15f0>
100badd00:     	ldr	x8, [x9]
100badd04:     	subs	x8, x8, #0x1
100badd08:     	str	x8, [x9]
100badd0c:     	b.ne	0x100badd24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x15f0>
100badd10:     	ldr	x8, [x9, #0x8]
100badd14:     	ldr	x8, [x8, #0x30]
100badd18:     	mov	x0, x9
100badd1c:     	blr	x8
100badd20:     	mov	x0, x22
100badd24:     	ldur	x9, [x29, #-0xc8]
100badd28:     	cbz	x9, 0x100badd50 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x161c>
100badd2c:     	ldr	x8, [x9]
100badd30:     	subs	x8, x8, #0x1
100badd34:     	str	x8, [x9]
100badd38:     	b.ne	0x100badd50 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x161c>
100badd3c:     	ldr	x8, [x9, #0x8]
100badd40:     	ldr	x8, [x8, #0x30]
100badd44:     	mov	x0, x9
100badd48:     	blr	x8
100badd4c:     	mov	x0, x22
100badd50:     	cbz	x20, 0x100badd78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1644>
100badd54:     	ldr	x8, [x20]
100badd58:     	subs	x8, x8, #0x1
100badd5c:     	str	x8, [x20]
100badd60:     	b.ne	0x100badd78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1644>
100badd64:     	ldr	x8, [x20, #0x8]
100badd68:     	ldr	x8, [x8, #0x30]
100badd6c:     	mov	x0, x20
100badd70:     	blr	x8
100badd74:     	mov	x0, x22
100badd78:     	cbz	x25, 0x100badda0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x166c>
100badd7c:     	ldr	x8, [x25]
100badd80:     	subs	x8, x8, #0x1
100badd84:     	str	x8, [x25]
100badd88:     	b.ne	0x100badda0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x166c>
100badd8c:     	ldr	x8, [x25, #0x8]
100badd90:     	ldr	x8, [x8, #0x30]
100badd94:     	mov	x0, x25
100badd98:     	blr	x8
100badd9c:     	mov	x0, x22
100badda0:     	ldr	x20, [sp, #0x190]
100badda4:     	ldr	x9, [sp, #0x180]
100badda8:     	cbz	x9, 0x100baddd0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x169c>
100baddac:     	ldr	x8, [x9]
100baddb0:     	subs	x8, x8, #0x1
100baddb4:     	str	x8, [x9]
100baddb8:     	b.ne	0x100baddd0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x169c>
100baddbc:     	ldr	x8, [x9, #0x8]
100baddc0:     	ldr	x8, [x8, #0x30]
100baddc4:     	mov	x0, x9
100baddc8:     	blr	x8
100baddcc:     	mov	x0, x22
100baddd0:     	cbz	x20, 0x100baddf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x16c4>
100baddd4:     	ldr	x8, [x20]
100baddd8:     	subs	x8, x8, #0x1
100badddc:     	str	x8, [x20]
100badde0:     	b.ne	0x100baddf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x16c4>
100badde4:     	ldr	x8, [x20, #0x8]
100badde8:     	ldr	x8, [x8, #0x30]
100baddec:     	mov	x0, x20
100baddf0:     	blr	x8
100baddf4:     	mov	x0, x22
100baddf8:     	ldur	x20, [x29, #-0x88]
100baddfc:     	ldur	x9, [x29, #-0xc0]
100bade00:     	cbz	x9, 0x100bade28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x16f4>
100bade04:     	ldr	x8, [x9]
100bade08:     	subs	x8, x8, #0x1
100bade0c:     	str	x8, [x9]
100bade10:     	b.ne	0x100bade28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x16f4>
100bade14:     	ldr	x8, [x9, #0x8]
100bade18:     	ldr	x8, [x8, #0x30]
100bade1c:     	mov	x0, x9
100bade20:     	blr	x8
100bade24:     	mov	x0, x22
100bade28:     	ldur	x9, [x29, #-0xb8]
100bade2c:     	cbz	x9, 0x100bade54 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1720>
100bade30:     	ldr	x8, [x9]
100bade34:     	subs	x8, x8, #0x1
100bade38:     	str	x8, [x9]
100bade3c:     	b.ne	0x100bade54 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1720>
100bade40:     	ldr	x8, [x9, #0x8]
100bade44:     	ldr	x8, [x8, #0x30]
100bade48:     	mov	x0, x9
100bade4c:     	blr	x8
100bade50:     	mov	x0, x22
100bade54:     	ldur	x9, [x29, #-0xb0]
100bade58:     	cbz	x9, 0x100bade80 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x174c>
100bade5c:     	ldr	x8, [x9]
100bade60:     	subs	x8, x8, #0x1
100bade64:     	str	x8, [x9]
100bade68:     	b.ne	0x100bade80 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x174c>
100bade6c:     	ldr	x8, [x9, #0x8]
100bade70:     	ldr	x8, [x8, #0x30]
100bade74:     	mov	x0, x9
100bade78:     	blr	x8
100bade7c:     	mov	x0, x22
100bade80:     	ldur	x9, [x29, #-0xa8]
100bade84:     	cbz	x9, 0x100badeac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1778>
100bade88:     	ldr	x8, [x9]
100bade8c:     	subs	x8, x8, #0x1
100bade90:     	str	x8, [x9]
100bade94:     	b.ne	0x100badeac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1778>
100bade98:     	ldr	x8, [x9, #0x8]
100bade9c:     	ldr	x8, [x8, #0x30]
100badea0:     	mov	x0, x9
100badea4:     	blr	x8
100badea8:     	mov	x0, x22
100badeac:     	ldur	x9, [x29, #-0xf8]
100badeb0:     	cbz	x9, 0x100baded8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17a4>
100badeb4:     	ldr	x8, [x9]
100badeb8:     	subs	x8, x8, #0x1
100badebc:     	str	x8, [x9]
100badec0:     	b.ne	0x100baded8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17a4>
100badec4:     	ldr	x8, [x9, #0x8]
100badec8:     	ldr	x8, [x8, #0x30]
100badecc:     	mov	x0, x9
100baded0:     	blr	x8
100baded4:     	mov	x0, x22
100baded8:     	cbz	x27, 0x100badf00 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17cc>
100badedc:     	ldr	x8, [x27]
100badee0:     	subs	x8, x8, #0x1
100badee4:     	str	x8, [x27]
100badee8:     	b.ne	0x100badf00 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17cc>
100badeec:     	ldr	x8, [x27, #0x8]
100badef0:     	ldr	x8, [x8, #0x30]
100badef4:     	mov	x0, x27
100badef8:     	blr	x8
100badefc:     	mov	x0, x22
100badf00:     	cbz	x26, 0x100badf28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17f4>
100badf04:     	ldr	x8, [x26]
100badf08:     	subs	x8, x8, #0x1
100badf0c:     	str	x8, [x26]
100badf10:     	b.ne	0x100badf28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x17f4>
100badf14:     	ldr	x8, [x26, #0x8]
100badf18:     	ldr	x8, [x8, #0x30]
100badf1c:     	mov	x0, x26
100badf20:     	blr	x8
100badf24:     	mov	x0, x22
100badf28:     	ldur	x23, [x29, #-0x100]
100badf2c:     	ldr	x25, [sp, #0x188]
100badf30:     	ldr	x9, [sp, #0x1b8]
100badf34:     	cbz	x9, 0x100badf5c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1828>
100badf38:     	ldr	x8, [x9]
100badf3c:     	subs	x8, x8, #0x1
100badf40:     	str	x8, [x9]
100badf44:     	b.ne	0x100badf5c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1828>
100badf48:     	ldr	x8, [x9, #0x8]
100badf4c:     	ldr	x8, [x8, #0x30]
100badf50:     	mov	x0, x9
100badf54:     	blr	x8
100badf58:     	mov	x0, x22
100badf5c:     	cbz	x25, 0x100badf84 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1850>
100badf60:     	ldr	x8, [x25]
100badf64:     	subs	x8, x8, #0x1
100badf68:     	str	x8, [x25]
100badf6c:     	b.ne	0x100badf84 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1850>
100badf70:     	ldr	x8, [x25, #0x8]
100badf74:     	ldr	x8, [x8, #0x30]
100badf78:     	mov	x0, x25
100badf7c:     	blr	x8
100badf80:     	mov	x0, x22
100badf84:     	cbz	x23, 0x100badfac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1878>
100badf88:     	ldr	x8, [x23]
100badf8c:     	subs	x8, x8, #0x1
100badf90:     	str	x8, [x23]
100badf94:     	b.ne	0x100badfac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1878>
100badf98:     	ldr	x8, [x23, #0x8]
100badf9c:     	ldr	x8, [x8, #0x30]
100badfa0:     	mov	x0, x23
100badfa4:     	blr	x8
100badfa8:     	mov	x0, x22
100badfac:     	ldr	x9, [sp, #0x150]
100badfb0:     	cbz	x9, 0x100badfd8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18a4>
100badfb4:     	ldr	x8, [x9]
100badfb8:     	subs	x8, x8, #0x1
100badfbc:     	str	x8, [x9]
100badfc0:     	b.ne	0x100badfd8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18a4>
100badfc4:     	ldr	x8, [x9, #0x8]
100badfc8:     	ldr	x8, [x8, #0x30]
100badfcc:     	mov	x0, x9
100badfd0:     	blr	x8
100badfd4:     	mov	x0, x22
100badfd8:     	cbz	x21, 0x100bae000 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18cc>
100badfdc:     	ldr	x8, [x21]
100badfe0:     	subs	x8, x8, #0x1
100badfe4:     	str	x8, [x21]
100badfe8:     	b.ne	0x100bae000 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18cc>
100badfec:     	ldr	x8, [x21, #0x8]
100badff0:     	ldr	x8, [x8, #0x30]
100badff4:     	mov	x0, x21
100badff8:     	blr	x8
100badffc:     	mov	x0, x22
100bae000:     	cbz	x24, 0x100bae028 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18f4>
100bae004:     	ldr	x8, [x24]
100bae008:     	subs	x8, x8, #0x1
100bae00c:     	str	x8, [x24]
100bae010:     	b.ne	0x100bae028 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x18f4>
100bae014:     	ldr	x8, [x24, #0x8]
100bae018:     	ldr	x8, [x8, #0x30]
100bae01c:     	mov	x0, x24
100bae020:     	blr	x8
100bae024:     	mov	x0, x22
100bae028:     	ldr	x8, [x20]
100bae02c:     	subs	x8, x8, #0x1
100bae030:     	str	x8, [x20]
100bae034:     	b.ne	0x100bae04c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1918>
100bae038:     	ldr	x8, [x20, #0x8]
100bae03c:     	ldr	x8, [x8, #0x30]
100bae040:     	mov	x0, x20
100bae044:     	blr	x8
100bae048:     	mov	x0, x22
100bae04c:     	ldr	x8, [x28]
100bae050:     	subs	x8, x8, #0x1
100bae054:     	str	x8, [x28]
100bae058:     	b.ne	0x100bad13c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa08>
100bae05c:     	ldr	x8, [x28, #0x8]
100bae060:     	ldr	x8, [x8, #0x30]
100bae064:     	mov	x0, x28
100bae068:     	blr	x8
100bae06c:     	mov	x0, x22
100bae070:     	b	0x100bad13c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0xa08>
100bae074:     	mov	x14, #0x0               ; =0
100bae078:     	mov	x15, #0x0               ; =0
100bae07c:     	mov	x26, #0x0               ; =0
100bae080:     	mov	x3, #0x0                ; =0
100bae084:     	mov	x5, #0x0                ; =0
100bae088:     	mov	x6, #0x0                ; =0
100bae08c:     	mov	x16, #0x0               ; =0
100bae090:     	mov	x2, #0x0                ; =0
100bae094:     	stp	xzr, xzr, [x29, #-0xb0]
100bae098:     	stp	xzr, xzr, [x29, #-0xc0]
100bae09c:     	mov	x4, #0x0                ; =0
100bae0a0:     	mov	x7, #0x0                ; =0
100bae0a4:     	mov	x17, #0x0               ; =0
100bae0a8:     	mov	x8, #0x0                ; =0
100bae0ac:     	stp	xzr, xzr, [x29, #-0xd0]
100bae0b0:     	stp	xzr, xzr, [x29, #-0x98]
100bae0b4:     	mov	x13, #0x0               ; =0
100bae0b8:     	mov	x21, #0x0               ; =0
100bae0bc:     	mov	x23, #0x0               ; =0
100bae0c0:     	mov	x12, #0x0               ; =0
100bae0c4:     	mov	x27, #0x0               ; =0
100bae0c8:     	mov	x10, #0x0               ; =0
100bae0cc:     	mov	x11, #0x0               ; =0
100bae0d0:     	str	xzr, [sp, #0x170]
100bae0d4:     	mov	x9, #0x0                ; =0
100bae0d8:     	ldr	x1, [x22, #0x60]
100bae0dc:     	str	x1, [sp, #0x160]
100bae0e0:     	ldp	x1, x30, [x22, #0x68]
100bae0e4:     	str	x1, [sp, #0x158]
100bae0e8:     	str	xzr, [x22, #0x60]
100bae0ec:     	stp	xzr, xzr, [x22, #0x68]
100bae0f0:     	mov	w1, #0x143              ; =323
100bae0f4:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae0f8:     	str	x28, [sp, #0x170]
100bae0fc:     	mov	w8, #0x14f              ; =335
100bae100:     	str	w8, [x25, #0x28]
100bae104:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae108:     	ldr	x2, [x8, #0x2f8]
100bae10c:     	mov	x0, x22
100bae110:     	mov	x1, x27
100bae114:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bae118:     	cbz	x0, 0x100bae1fc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1ac8>
100bae11c:     	cmp	x0, x28
100bae120:     	str	x0, [sp, #0x138]
100bae124:     	b.eq	0x100bae27c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1b48>
100bae128:     	mov	x1, x0
100bae12c:     	mov	w8, #0x151              ; =337
100bae130:     	str	w8, [x25, #0x28]
100bae134:     	ldur	x8, [x29, #-0x80]
100bae138:     	stp	x8, x19, [x29, #-0x78]
100bae13c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae140:     	ldr	x2, [x8, #0x5a8]
100bae144:     	sub	x3, x29, #0x78
100bae148:     	mov	x0, x22
100bae14c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bae150:     	cbz	x0, 0x100bae3b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1c84>
100bae154:     	cmp	x0, x28
100bae158:     	b.eq	0x100bae434 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1d00>
100bae15c:     	mov	w8, #0x153              ; =339
100bae160:     	str	w8, [x25, #0x28]
100bae164:     	ldur	x28, [x29, #-0x80]
100bae168:     	stp	x28, x0, [x29, #-0x78]
100bae16c:     	str	x0, [sp, #0x130]
100bae170:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae174:     	ldr	x2, [x8, #0x350]
100bae178:     	sub	x3, x29, #0x78
100bae17c:     	mov	x0, x22
100bae180:     	mov	x1, x27
100bae184:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bae188:     	cbz	x0, 0x100bae5a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1e74>
100bae18c:     	mov	x24, #0x0               ; =0
100bae190:     	str	xzr, [sp, #0x198]
100bae194:     	str	xzr, [sp, #0x150]
100bae198:     	stur	xzr, [x29, #-0x100]
100bae19c:     	str	xzr, [sp, #0x188]
100bae1a0:     	str	xzr, [sp, #0x1b8]
100bae1a4:     	mov	x26, #0x0               ; =0
100bae1a8:     	stp	xzr, xzr, [x29, #-0xf8]
100bae1ac:     	mov	x9, #0x0                ; =0
100bae1b0:     	stp	xzr, xzr, [x29, #-0xb8]
100bae1b4:     	stur	xzr, [x29, #-0xc0]
100bae1b8:     	str	xzr, [sp, #0x190]
100bae1bc:     	str	xzr, [sp, #0x180]
100bae1c0:     	str	xzr, [sp, #0x148]
100bae1c4:     	stp	xzr, xzr, [x29, #-0xa0]
100bae1c8:     	stp	xzr, xzr, [x29, #-0xd0]
100bae1cc:     	stur	xzr, [x29, #-0x90]
100bae1d0:     	mov	x21, #0x0               ; =0
100bae1d4:     	stur	xzr, [x29, #-0xe8]
100bae1d8:     	mov	x23, #0x0               ; =0
100bae1dc:     	str	xzr, [sp, #0x178]
100bae1e0:     	mov	x20, #0x0               ; =0
100bae1e4:     	ldr	x8, [x0]
100bae1e8:     	subs	x8, x8, #0x1
100bae1ec:     	str	x8, [x0]
100bae1f0:     	ldr	x27, [sp, #0x170]
100bae1f4:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100bae1f8:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100bae1fc:     	mov	x14, #0x0               ; =0
100bae200:     	mov	x15, #0x0               ; =0
100bae204:     	mov	x26, #0x0               ; =0
100bae208:     	mov	x3, #0x0                ; =0
100bae20c:     	mov	x5, #0x0                ; =0
100bae210:     	mov	x6, #0x0                ; =0
100bae214:     	mov	x16, #0x0               ; =0
100bae218:     	mov	x2, #0x0                ; =0
100bae21c:     	stp	xzr, xzr, [x29, #-0xb0]
100bae220:     	stp	xzr, xzr, [x29, #-0xc0]
100bae224:     	mov	x4, #0x0                ; =0
100bae228:     	mov	x7, #0x0                ; =0
100bae22c:     	mov	x17, #0x0               ; =0
100bae230:     	mov	x8, #0x0                ; =0
100bae234:     	stp	xzr, xzr, [x29, #-0xd0]
100bae238:     	stp	xzr, xzr, [x29, #-0x98]
100bae23c:     	mov	x13, #0x0               ; =0
100bae240:     	mov	x21, #0x0               ; =0
100bae244:     	mov	x23, #0x0               ; =0
100bae248:     	mov	x12, #0x0               ; =0
100bae24c:     	mov	x27, #0x0               ; =0
100bae250:     	mov	x10, #0x0               ; =0
100bae254:     	mov	x11, #0x0               ; =0
100bae258:     	ldr	x9, [x22, #0x60]
100bae25c:     	str	x9, [sp, #0x160]
100bae260:     	ldp	x9, x30, [x22, #0x68]
100bae264:     	str	x9, [sp, #0x158]
100bae268:     	stp	xzr, xzr, [x22, #0x68]
100bae26c:     	str	xzr, [x22, #0x60]
100bae270:     	mov	w1, #0x14f              ; =335
100bae274:     	ldr	x9, [sp, #0x168]
100bae278:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae27c:     	str	xzr, [sp, #0x130]
100bae280:     	b	0x100bae438 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1d04>
100bae284:     	ldp	x9, x8, [x22, #0x60]
100bae288:     	stp	x8, x9, [sp, #0x158]
100bae28c:     	ldr	x30, [x22, #0x70]
100bae290:     	stp	xzr, xzr, [x22, #0x68]
100bae294:     	str	xzr, [x22, #0x60]
100bae298:     	ldr	x8, [x20]
100bae29c:     	subs	x8, x8, #0x1
100bae2a0:     	str	x8, [x20]
100bae2a4:     	b.ne	0x100bae2c0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1b8c>
100bae2a8:     	ldr	x8, [x20, #0x8]
100bae2ac:     	ldr	x8, [x8, #0x30]
100bae2b0:     	mov	x0, x20
100bae2b4:     	mov	x20, x30
100bae2b8:     	blr	x8
100bae2bc:     	mov	x30, x20
100bae2c0:     	mov	x14, #0x0               ; =0
100bae2c4:     	mov	x15, #0x0               ; =0
100bae2c8:     	mov	x26, #0x0               ; =0
100bae2cc:     	mov	x3, #0x0                ; =0
100bae2d0:     	mov	x5, #0x0                ; =0
100bae2d4:     	mov	x6, #0x0                ; =0
100bae2d8:     	mov	x16, #0x0               ; =0
100bae2dc:     	mov	x0, #0x0                ; =0
100bae2e0:     	mov	x2, #0x0                ; =0
100bae2e4:     	stp	xzr, xzr, [x29, #-0xb0]
100bae2e8:     	stp	xzr, xzr, [x29, #-0xc0]
100bae2ec:     	mov	x4, #0x0                ; =0
100bae2f0:     	mov	x7, #0x0                ; =0
100bae2f4:     	mov	x17, #0x0               ; =0
100bae2f8:     	mov	x8, #0x0                ; =0
100bae2fc:     	stp	xzr, xzr, [x29, #-0xd0]
100bae300:     	stp	xzr, xzr, [x29, #-0x98]
100bae304:     	mov	x13, #0x0               ; =0
100bae308:     	mov	x21, #0x0               ; =0
100bae30c:     	mov	x23, #0x0               ; =0
100bae310:     	mov	x12, #0x0               ; =0
100bae314:     	mov	x27, #0x0               ; =0
100bae318:     	mov	x10, #0x0               ; =0
100bae31c:     	mov	x11, #0x0               ; =0
100bae320:     	str	xzr, [sp, #0x170]
100bae324:     	mov	x9, #0x0                ; =0
100bae328:     	mov	w1, #0x146              ; =326
100bae32c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae330:     	mov	x14, #0x0               ; =0
100bae334:     	mov	x15, #0x0               ; =0
100bae338:     	mov	x26, #0x0               ; =0
100bae33c:     	mov	x3, #0x0                ; =0
100bae340:     	mov	x5, #0x0                ; =0
100bae344:     	mov	x6, #0x0                ; =0
100bae348:     	mov	x16, #0x0               ; =0
100bae34c:     	mov	x2, #0x0                ; =0
100bae350:     	stp	xzr, xzr, [x29, #-0xb0]
100bae354:     	stp	xzr, xzr, [x29, #-0xc0]
100bae358:     	mov	x4, #0x0                ; =0
100bae35c:     	mov	x7, #0x0                ; =0
100bae360:     	mov	x17, #0x0               ; =0
100bae364:     	mov	x8, #0x0                ; =0
100bae368:     	stp	xzr, xzr, [x29, #-0xd0]
100bae36c:     	stp	xzr, xzr, [x29, #-0x98]
100bae370:     	mov	x13, #0x0               ; =0
100bae374:     	mov	x21, #0x0               ; =0
100bae378:     	mov	x23, #0x0               ; =0
100bae37c:     	mov	x12, #0x0               ; =0
100bae380:     	mov	x27, #0x0               ; =0
100bae384:     	mov	x10, #0x0               ; =0
100bae388:     	mov	x11, #0x0               ; =0
100bae38c:     	ldr	x9, [x22, #0x60]
100bae390:     	str	x9, [sp, #0x160]
100bae394:     	ldp	x9, x30, [x22, #0x68]
100bae398:     	str	x9, [sp, #0x158]
100bae39c:     	stp	xzr, xzr, [x22, #0x68]
100bae3a0:     	str	xzr, [x22, #0x60]
100bae3a4:     	mov	w1, #0x14c              ; =332
100bae3a8:     	ldr	x9, [sp, #0x168]
100bae3ac:     	str	x25, [sp, #0x170]
100bae3b0:     	mov	x25, x20
100bae3b4:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae3b8:     	mov	x14, #0x0               ; =0
100bae3bc:     	mov	x15, #0x0               ; =0
100bae3c0:     	mov	x26, #0x0               ; =0
100bae3c4:     	mov	x3, #0x0                ; =0
100bae3c8:     	mov	x5, #0x0                ; =0
100bae3cc:     	mov	x6, #0x0                ; =0
100bae3d0:     	mov	x16, #0x0               ; =0
100bae3d4:     	mov	x2, #0x0                ; =0
100bae3d8:     	stp	xzr, xzr, [x29, #-0xb0]
100bae3dc:     	stp	xzr, xzr, [x29, #-0xc0]
100bae3e0:     	mov	x4, #0x0                ; =0
100bae3e4:     	mov	x7, #0x0                ; =0
100bae3e8:     	mov	x17, #0x0               ; =0
100bae3ec:     	mov	x8, #0x0                ; =0
100bae3f0:     	stp	xzr, xzr, [x29, #-0xd0]
100bae3f4:     	stp	xzr, xzr, [x29, #-0x98]
100bae3f8:     	mov	x13, #0x0               ; =0
100bae3fc:     	mov	x21, #0x0               ; =0
100bae400:     	mov	x23, #0x0               ; =0
100bae404:     	mov	x12, #0x0               ; =0
100bae408:     	mov	x27, #0x0               ; =0
100bae40c:     	mov	x10, #0x0               ; =0
100bae410:     	ldp	x11, x9, [x22, #0x60]
100bae414:     	stp	x9, x11, [sp, #0x158]
100bae418:     	ldr	x30, [x22, #0x70]
100bae41c:     	stp	xzr, xzr, [x22, #0x68]
100bae420:     	str	xzr, [x22, #0x60]
100bae424:     	mov	w1, #0x151              ; =337
100bae428:     	ldr	x9, [sp, #0x168]
100bae42c:     	ldr	x11, [sp, #0x138]
100bae430:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae434:     	str	x28, [sp, #0x130]
100bae438:     	mov	w8, #0x156              ; =342
100bae43c:     	str	w8, [x25, #0x28]
100bae440:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae444:     	ldr	x2, [x8, #0x2d0]
100bae448:     	mov	x0, x22
100bae44c:     	mov	x1, x27
100bae450:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bae454:     	cbz	x0, 0x100bae52c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1df8>
100bae458:     	mov	x1, x0
100bae45c:     	cmp	x0, x28
100bae460:     	str	x0, [sp, #0x128]
100bae464:     	b.eq	0x100bae59c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1e68>
100bae468:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bae46c:     	add	x8, x8, #0xf78
100bae470:     	ldr	x8, [x8, #0x50]
100bae474:     	mov	w9, #0x158              ; =344
100bae478:     	str	w9, [x25, #0x28]
100bae47c:     	ldur	x9, [x29, #-0x80]
100bae480:     	stp	x9, x19, [x29, #-0x78]
100bae484:     	stur	x8, [x29, #-0x68]
100bae488:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae48c:     	ldr	x2, [x8, #0x5a8]
100bae490:     	sub	x3, x29, #0x78
100bae494:     	mov	x0, x22
100bae498:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100bae49c:     	cbz	x0, 0x100bae6e8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1fb4>
100bae4a0:     	cmp	x0, x28
100bae4a4:     	b.eq	0x100bae760 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x202c>
100bae4a8:     	mov	w8, #0x15e              ; =350
100bae4ac:     	str	w8, [x25, #0x28]
100bae4b0:     	ldur	x28, [x29, #-0x80]
100bae4b4:     	stp	x28, x0, [x29, #-0x78]
100bae4b8:     	str	x0, [sp, #0x178]
100bae4bc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae4c0:     	ldr	x2, [x8, #0x350]
100bae4c4:     	sub	x3, x29, #0x78
100bae4c8:     	mov	x0, x22
100bae4cc:     	mov	x1, x27
100bae4d0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bae4d4:     	cbz	x0, 0x100bae910 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x21dc>
100bae4d8:     	mov	x24, #0x0               ; =0
100bae4dc:     	str	xzr, [sp, #0x198]
100bae4e0:     	str	xzr, [sp, #0x150]
100bae4e4:     	stur	xzr, [x29, #-0x100]
100bae4e8:     	str	xzr, [sp, #0x188]
100bae4ec:     	str	xzr, [sp, #0x1b8]
100bae4f0:     	mov	x26, #0x0               ; =0
100bae4f4:     	stp	xzr, xzr, [x29, #-0xf8]
100bae4f8:     	mov	x9, #0x0                ; =0
100bae4fc:     	stp	xzr, xzr, [x29, #-0xb8]
100bae500:     	stur	xzr, [x29, #-0xc0]
100bae504:     	str	xzr, [sp, #0x190]
100bae508:     	str	xzr, [sp, #0x180]
100bae50c:     	str	xzr, [sp, #0x148]
100bae510:     	stp	xzr, xzr, [x29, #-0xa0]
100bae514:     	stp	xzr, xzr, [x29, #-0xd0]
100bae518:     	stur	xzr, [x29, #-0x90]
100bae51c:     	mov	x21, #0x0               ; =0
100bae520:     	stur	xzr, [x29, #-0xe8]
100bae524:     	mov	x23, #0x0               ; =0
100bae528:     	b	0x100bae88c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2158>
100bae52c:     	mov	x14, #0x0               ; =0
100bae530:     	mov	x15, #0x0               ; =0
100bae534:     	mov	x26, #0x0               ; =0
100bae538:     	mov	x3, #0x0                ; =0
100bae53c:     	mov	x5, #0x0                ; =0
100bae540:     	mov	x6, #0x0                ; =0
100bae544:     	mov	x16, #0x0               ; =0
100bae548:     	mov	x2, #0x0                ; =0
100bae54c:     	stp	xzr, xzr, [x29, #-0xb0]
100bae550:     	stp	xzr, xzr, [x29, #-0xc0]
100bae554:     	mov	x4, #0x0                ; =0
100bae558:     	mov	x7, #0x0                ; =0
100bae55c:     	mov	x17, #0x0               ; =0
100bae560:     	mov	x8, #0x0                ; =0
100bae564:     	stp	xzr, xzr, [x29, #-0xd0]
100bae568:     	stp	xzr, xzr, [x29, #-0x98]
100bae56c:     	mov	x13, #0x0               ; =0
100bae570:     	mov	x21, #0x0               ; =0
100bae574:     	mov	x23, #0x0               ; =0
100bae578:     	mov	x12, #0x0               ; =0
100bae57c:     	mov	x27, #0x0               ; =0
100bae580:     	ldp	x10, x9, [x22, #0x60]
100bae584:     	stp	x9, x10, [sp, #0x158]
100bae588:     	ldr	x30, [x22, #0x70]
100bae58c:     	stp	xzr, xzr, [x22, #0x68]
100bae590:     	str	xzr, [x22, #0x60]
100bae594:     	mov	w1, #0x156              ; =342
100bae598:     	b	0x100bae614 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1ee0>
100bae59c:     	mov	x21, x25
100bae5a0:     	mov	x25, #0x0               ; =0
100bae5a4:     	b	0x100bae768 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2034>
100bae5a8:     	mov	x14, #0x0               ; =0
100bae5ac:     	mov	x15, #0x0               ; =0
100bae5b0:     	mov	x26, #0x0               ; =0
100bae5b4:     	mov	x3, #0x0                ; =0
100bae5b8:     	mov	x5, #0x0                ; =0
100bae5bc:     	mov	x6, #0x0                ; =0
100bae5c0:     	mov	x16, #0x0               ; =0
100bae5c4:     	mov	x2, #0x0                ; =0
100bae5c8:     	stp	xzr, xzr, [x29, #-0xb0]
100bae5cc:     	stp	xzr, xzr, [x29, #-0xc0]
100bae5d0:     	mov	x4, #0x0                ; =0
100bae5d4:     	mov	x7, #0x0                ; =0
100bae5d8:     	mov	x17, #0x0               ; =0
100bae5dc:     	mov	x8, #0x0                ; =0
100bae5e0:     	stp	xzr, xzr, [x29, #-0xd0]
100bae5e4:     	stp	xzr, xzr, [x29, #-0x98]
100bae5e8:     	mov	x13, #0x0               ; =0
100bae5ec:     	mov	x21, #0x0               ; =0
100bae5f0:     	mov	x23, #0x0               ; =0
100bae5f4:     	mov	x12, #0x0               ; =0
100bae5f8:     	mov	x27, #0x0               ; =0
100bae5fc:     	ldp	x10, x9, [x22, #0x60]
100bae600:     	stp	x9, x10, [sp, #0x158]
100bae604:     	ldr	x30, [x22, #0x70]
100bae608:     	stp	xzr, xzr, [x22, #0x68]
100bae60c:     	str	xzr, [x22, #0x60]
100bae610:     	mov	w1, #0x153              ; =339
100bae614:     	ldr	x9, [sp, #0x168]
100bae618:     	ldp	x10, x11, [sp, #0x130]
100bae61c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae620:     	ldr	x8, [x20, #0x8]
100bae624:     	ldr	x8, [x8, #0x30]
100bae628:     	mov	x23, x0
100bae62c:     	mov	x0, x20
100bae630:     	blr	x8
100bae634:     	mov	x0, x23
100bae638:     	ldr	x8, [x21]
100bae63c:     	subs	x8, x8, #0x1
100bae640:     	str	x8, [x21]
100bae644:     	b.ne	0x100bad914 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x11e0>
100bae648:     	ldr	x8, [x21, #0x8]
100bae64c:     	ldr	x8, [x8, #0x30]
100bae650:     	mov	x20, x0
100bae654:     	mov	x0, x21
100bae658:     	blr	x8
100bae65c:     	mov	x0, x20
100bae660:     	cbnz	x20, 0x100bad9e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x12b0>
100bae664:     	mov	x14, #0x0               ; =0
100bae668:     	mov	x15, #0x0               ; =0
100bae66c:     	mov	x26, #0x0               ; =0
100bae670:     	mov	x3, #0x0                ; =0
100bae674:     	mov	x5, #0x0                ; =0
100bae678:     	mov	x6, #0x0                ; =0
100bae67c:     	mov	x16, #0x0               ; =0
100bae680:     	mov	x2, #0x0                ; =0
100bae684:     	stp	xzr, xzr, [x29, #-0xb0]
100bae688:     	stp	xzr, xzr, [x29, #-0xc0]
100bae68c:     	mov	x4, #0x0                ; =0
100bae690:     	mov	x7, #0x0                ; =0
100bae694:     	mov	x17, #0x0               ; =0
100bae698:     	mov	x8, #0x0                ; =0
100bae69c:     	stp	xzr, xzr, [x29, #-0xd0]
100bae6a0:     	stp	xzr, xzr, [x29, #-0x98]
100bae6a4:     	mov	x13, #0x0               ; =0
100bae6a8:     	mov	x21, #0x0               ; =0
100bae6ac:     	mov	x23, #0x0               ; =0
100bae6b0:     	mov	x12, #0x0               ; =0
100bae6b4:     	mov	x27, #0x0               ; =0
100bae6b8:     	mov	x10, #0x0               ; =0
100bae6bc:     	mov	x11, #0x0               ; =0
100bae6c0:     	str	xzr, [sp, #0x170]
100bae6c4:     	mov	x9, #0x0                ; =0
100bae6c8:     	ldr	x1, [x22, #0x60]
100bae6cc:     	str	x1, [sp, #0x160]
100bae6d0:     	ldp	x1, x30, [x22, #0x68]
100bae6d4:     	str	x1, [sp, #0x158]
100bae6d8:     	str	xzr, [x22, #0x60]
100bae6dc:     	stp	xzr, xzr, [x22, #0x68]
100bae6e0:     	mov	w1, #0x146              ; =326
100bae6e4:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae6e8:     	mov	x14, #0x0               ; =0
100bae6ec:     	mov	x15, #0x0               ; =0
100bae6f0:     	mov	x26, #0x0               ; =0
100bae6f4:     	mov	x3, #0x0                ; =0
100bae6f8:     	mov	x5, #0x0                ; =0
100bae6fc:     	mov	x6, #0x0                ; =0
100bae700:     	mov	x16, #0x0               ; =0
100bae704:     	mov	x2, #0x0                ; =0
100bae708:     	stp	xzr, xzr, [x29, #-0xb0]
100bae70c:     	stp	xzr, xzr, [x29, #-0xc0]
100bae710:     	mov	x4, #0x0                ; =0
100bae714:     	mov	x7, #0x0                ; =0
100bae718:     	mov	x17, #0x0               ; =0
100bae71c:     	mov	x8, #0x0                ; =0
100bae720:     	stp	xzr, xzr, [x29, #-0xd0]
100bae724:     	stp	xzr, xzr, [x29, #-0x98]
100bae728:     	mov	x13, #0x0               ; =0
100bae72c:     	mov	x21, #0x0               ; =0
100bae730:     	mov	x23, #0x0               ; =0
100bae734:     	mov	x12, #0x0               ; =0
100bae738:     	ldp	x10, x9, [x22, #0x60]
100bae73c:     	stp	x9, x10, [sp, #0x158]
100bae740:     	ldr	x30, [x22, #0x70]
100bae744:     	stp	xzr, xzr, [x22, #0x68]
100bae748:     	str	xzr, [x22, #0x60]
100bae74c:     	mov	w1, #0x158              ; =344
100bae750:     	ldr	x9, [sp, #0x168]
100bae754:     	ldp	x10, x11, [sp, #0x130]
100bae758:     	ldr	x27, [sp, #0x128]
100bae75c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae760:     	mov	x21, x25
100bae764:     	mov	x25, x28
100bae768:     	mov	w8, #0x162              ; =354
100bae76c:     	str	w8, [x21, #0x28]
100bae770:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae774:     	ldr	x2, [x8, #0x2d8]
100bae778:     	mov	x0, x22
100bae77c:     	mov	x1, x27
100bae780:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bae784:     	mov	x23, x0
100bae788:     	cbz	x0, 0x100bae8a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2174>
100bae78c:     	cmp	x23, x28
100bae790:     	b.eq	0x100bae908 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x21d4>
100bae794:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bae798:     	add	x8, x8, #0xf78
100bae79c:     	ldr	x8, [x8, #0x50]
100bae7a0:     	mov	w9, #0x165              ; =357
100bae7a4:     	str	w9, [x21, #0x28]
100bae7a8:     	ldur	x9, [x29, #-0x80]
100bae7ac:     	stp	x9, x19, [x29, #-0x78]
100bae7b0:     	stur	x8, [x29, #-0x68]
100bae7b4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae7b8:     	ldr	x2, [x8, #0x5a8]
100bae7bc:     	sub	x3, x29, #0x78
100bae7c0:     	mov	x0, x22
100bae7c4:     	mov	x1, x23
100bae7c8:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100bae7cc:     	cbz	x0, 0x100bae978 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2244>
100bae7d0:     	ldr	x8, [sp, #0x128]
100bae7d4:     	cmp	x8, x28
100bae7d8:     	b.eq	0x100bae804 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x20d0>
100bae7dc:     	ldr	x8, [x25]
100bae7e0:     	subs	x8, x8, #0x1
100bae7e4:     	str	x8, [x25]
100bae7e8:     	b.ne	0x100bae804 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x20d0>
100bae7ec:     	ldr	x8, [x25, #0x8]
100bae7f0:     	ldr	x8, [x8, #0x30]
100bae7f4:     	mov	x20, x0
100bae7f8:     	mov	x0, x25
100bae7fc:     	blr	x8
100bae800:     	mov	x0, x20
100bae804:     	cmp	x0, x28
100bae808:     	b.eq	0x100bae9f0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x22bc>
100bae80c:     	mov	w8, #0x16b              ; =363
100bae810:     	mov	x25, x21
100bae814:     	str	w8, [x21, #0x28]
100bae818:     	ldur	x28, [x29, #-0x80]
100bae81c:     	stp	x28, x0, [x29, #-0x78]
100bae820:     	str	x0, [sp, #0x178]
100bae824:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bae828:     	ldr	x2, [x8, #0x350]
100bae82c:     	sub	x3, x29, #0x78
100bae830:     	mov	x0, x22
100bae834:     	mov	x1, x27
100bae838:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bae83c:     	cbz	x0, 0x100baebd8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x24a4>
100bae840:     	mov	x24, #0x0               ; =0
100bae844:     	str	xzr, [sp, #0x198]
100bae848:     	str	xzr, [sp, #0x150]
100bae84c:     	stur	xzr, [x29, #-0x100]
100bae850:     	str	xzr, [sp, #0x188]
100bae854:     	str	xzr, [sp, #0x1b8]
100bae858:     	mov	x26, #0x0               ; =0
100bae85c:     	stp	xzr, xzr, [x29, #-0xf8]
100bae860:     	mov	x9, #0x0                ; =0
100bae864:     	stp	xzr, xzr, [x29, #-0xb8]
100bae868:     	stur	xzr, [x29, #-0xc0]
100bae86c:     	str	xzr, [sp, #0x190]
100bae870:     	str	xzr, [sp, #0x180]
100bae874:     	str	xzr, [sp, #0x148]
100bae878:     	stp	xzr, xzr, [x29, #-0xa0]
100bae87c:     	stp	xzr, xzr, [x29, #-0xd0]
100bae880:     	stur	xzr, [x29, #-0x90]
100bae884:     	mov	x21, #0x0               ; =0
100bae888:     	stur	xzr, [x29, #-0xe8]
100bae88c:     	ldr	x8, [x0]
100bae890:     	subs	x8, x8, #0x1
100bae894:     	str	x8, [x0]
100bae898:     	ldr	x27, [sp, #0x170]
100bae89c:     	ldr	x20, [sp, #0x128]
100bae8a0:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100bae8a4:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100bae8a8:     	mov	x14, #0x0               ; =0
100bae8ac:     	mov	x15, #0x0               ; =0
100bae8b0:     	mov	x26, #0x0               ; =0
100bae8b4:     	mov	x3, #0x0                ; =0
100bae8b8:     	mov	x5, #0x0                ; =0
100bae8bc:     	mov	x6, #0x0                ; =0
100bae8c0:     	mov	x16, #0x0               ; =0
100bae8c4:     	mov	x2, #0x0                ; =0
100bae8c8:     	stp	xzr, xzr, [x29, #-0xb0]
100bae8cc:     	stp	xzr, xzr, [x29, #-0xc0]
100bae8d0:     	mov	x4, #0x0                ; =0
100bae8d4:     	mov	x7, #0x0                ; =0
100bae8d8:     	mov	x17, #0x0               ; =0
100bae8dc:     	mov	x8, #0x0                ; =0
100bae8e0:     	stp	xzr, xzr, [x29, #-0xd0]
100bae8e4:     	stp	xzr, xzr, [x29, #-0x98]
100bae8e8:     	mov	x13, #0x0               ; =0
100bae8ec:     	ldp	x10, x9, [x22, #0x60]
100bae8f0:     	stp	x9, x10, [sp, #0x158]
100bae8f4:     	ldr	x30, [x22, #0x70]
100bae8f8:     	stp	xzr, xzr, [x22, #0x68]
100bae8fc:     	str	xzr, [x22, #0x60]
100bae900:     	mov	w1, #0x162              ; =354
100bae904:     	b	0x100bae9d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x22a0>
100bae908:     	str	x25, [sp, #0x178]
100bae90c:     	b	0x100bae9f4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x22c0>
100bae910:     	mov	x14, #0x0               ; =0
100bae914:     	mov	x15, #0x0               ; =0
100bae918:     	mov	x26, #0x0               ; =0
100bae91c:     	mov	x3, #0x0                ; =0
100bae920:     	mov	x5, #0x0                ; =0
100bae924:     	mov	x6, #0x0                ; =0
100bae928:     	mov	x16, #0x0               ; =0
100bae92c:     	mov	x2, #0x0                ; =0
100bae930:     	stp	xzr, xzr, [x29, #-0xb0]
100bae934:     	stp	xzr, xzr, [x29, #-0xc0]
100bae938:     	mov	x4, #0x0                ; =0
100bae93c:     	mov	x7, #0x0                ; =0
100bae940:     	mov	x17, #0x0               ; =0
100bae944:     	mov	x8, #0x0                ; =0
100bae948:     	stp	xzr, xzr, [x29, #-0xd0]
100bae94c:     	stp	xzr, xzr, [x29, #-0x98]
100bae950:     	mov	x13, #0x0               ; =0
100bae954:     	mov	x21, #0x0               ; =0
100bae958:     	mov	x23, #0x0               ; =0
100bae95c:     	ldp	x10, x9, [x22, #0x60]
100bae960:     	stp	x9, x10, [sp, #0x158]
100bae964:     	ldr	x30, [x22, #0x70]
100bae968:     	stp	xzr, xzr, [x22, #0x68]
100bae96c:     	str	xzr, [x22, #0x60]
100bae970:     	mov	w1, #0x15e              ; =350
100bae974:     	b	0x100baec38 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2504>
100bae978:     	mov	x14, #0x0               ; =0
100bae97c:     	mov	x15, #0x0               ; =0
100bae980:     	mov	x26, #0x0               ; =0
100bae984:     	mov	x3, #0x0                ; =0
100bae988:     	mov	x5, #0x0                ; =0
100bae98c:     	mov	x6, #0x0                ; =0
100bae990:     	mov	x16, #0x0               ; =0
100bae994:     	mov	x2, #0x0                ; =0
100bae998:     	stp	xzr, xzr, [x29, #-0xb0]
100bae99c:     	stp	xzr, xzr, [x29, #-0xc0]
100bae9a0:     	mov	x4, #0x0                ; =0
100bae9a4:     	mov	x7, #0x0                ; =0
100bae9a8:     	mov	x17, #0x0               ; =0
100bae9ac:     	mov	x8, #0x0                ; =0
100bae9b0:     	stp	xzr, xzr, [x29, #-0xd0]
100bae9b4:     	stp	xzr, xzr, [x29, #-0x98]
100bae9b8:     	mov	x13, #0x0               ; =0
100bae9bc:     	ldp	x10, x9, [x22, #0x60]
100bae9c0:     	stp	x9, x10, [sp, #0x158]
100bae9c4:     	ldr	x30, [x22, #0x70]
100bae9c8:     	stp	xzr, xzr, [x22, #0x68]
100bae9cc:     	str	xzr, [x22, #0x60]
100bae9d0:     	mov	w1, #0x165              ; =357
100bae9d4:     	mov	x12, x25
100bae9d8:     	ldr	x9, [sp, #0x168]
100bae9dc:     	ldp	x10, x11, [sp, #0x130]
100bae9e0:     	ldr	x27, [sp, #0x128]
100bae9e4:     	mov	x25, x21
100bae9e8:     	mov	x21, #0x0               ; =0
100bae9ec:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bae9f0:     	str	x28, [sp, #0x178]
100bae9f4:     	mov	w8, #0x175              ; =373
100bae9f8:     	mov	x25, x21
100bae9fc:     	str	w8, [x21, #0x28]
100baea00:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baea04:     	ldr	x2, [x8, #0x2b0]
100baea08:     	mov	x0, x22
100baea0c:     	mov	x1, x27
100baea10:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baea14:     	mov	x21, x0
100baea18:     	cbz	x0, 0x100baeb04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x23d0>
100baea1c:     	str	x25, [sp, #0x120]
100baea20:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100baea24:     	ldr	x2, [x25, #0x5a8]
100baea28:     	mov	x0, x22
100baea2c:     	mov	x1, x21
100baea30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baea34:     	mov	x20, x0
100baea38:     	ldr	x8, [x21]
100baea3c:     	subs	x8, x8, #0x1
100baea40:     	str	x8, [x21]
100baea44:     	b.ne	0x100baea58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2324>
100baea48:     	ldr	x8, [x21, #0x8]
100baea4c:     	ldr	x8, [x8, #0x30]
100baea50:     	mov	x0, x21
100baea54:     	blr	x8
100baea58:     	cbz	x20, 0x100baeb64 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2430>
100baea5c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baea60:     	ldr	x0, [x8, #0x5b0]
100baea64:     	mov	x1, x19
100baea68:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100baea6c:     	cmp	w0, #0x1
100baea70:     	str	x23, [sp, #0x140]
100baea74:     	b.eq	0x100baec4c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2518>
100baea78:     	cmn	w0, #0x1
100baea7c:     	b.ne	0x100baed20 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x25ec>
100baea80:     	ldp	x9, x8, [x22, #0x60]
100baea84:     	stp	x8, x9, [sp, #0x158]
100baea88:     	ldr	x23, [x22, #0x70]
100baea8c:     	stp	xzr, xzr, [x22, #0x68]
100baea90:     	str	xzr, [x22, #0x60]
100baea94:     	ldr	x8, [x20]
100baea98:     	subs	x8, x8, #0x1
100baea9c:     	str	x8, [x20]
100baeaa0:     	b.ne	0x100baeab4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2380>
100baeaa4:     	ldr	x8, [x20, #0x8]
100baeaa8:     	ldr	x8, [x8, #0x30]
100baeaac:     	mov	x0, x20
100baeab0:     	blr	x8
100baeab4:     	mov	x14, #0x0               ; =0
100baeab8:     	mov	x15, #0x0               ; =0
100baeabc:     	mov	x26, #0x0               ; =0
100baeac0:     	mov	x3, #0x0                ; =0
100baeac4:     	mov	x5, #0x0                ; =0
100baeac8:     	mov	x6, #0x0                ; =0
100baeacc:     	mov	x16, #0x0               ; =0
100baead0:     	mov	x0, #0x0                ; =0
100baead4:     	mov	x2, #0x0                ; =0
100baead8:     	stp	xzr, xzr, [x29, #-0xb0]
100baeadc:     	stp	xzr, xzr, [x29, #-0xc0]
100baeae0:     	mov	x4, #0x0                ; =0
100baeae4:     	mov	x7, #0x0                ; =0
100baeae8:     	mov	x17, #0x0               ; =0
100baeaec:     	mov	x8, #0x0                ; =0
100baeaf0:     	stp	xzr, xzr, [x29, #-0xd0]
100baeaf4:     	stp	xzr, xzr, [x29, #-0x98]
100baeaf8:     	mov	x13, #0x0               ; =0
100baeafc:     	mov	w1, #0x16e              ; =366
100baeb00:     	b	0x100baecf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x25c4>
100baeb04:     	mov	x14, #0x0               ; =0
100baeb08:     	mov	x15, #0x0               ; =0
100baeb0c:     	mov	x26, #0x0               ; =0
100baeb10:     	mov	x3, #0x0                ; =0
100baeb14:     	mov	x5, #0x0                ; =0
100baeb18:     	mov	x6, #0x0                ; =0
100baeb1c:     	mov	x16, #0x0               ; =0
100baeb20:     	mov	x2, #0x0                ; =0
100baeb24:     	stp	xzr, xzr, [x29, #-0xb0]
100baeb28:     	stp	xzr, xzr, [x29, #-0xc0]
100baeb2c:     	mov	x4, #0x0                ; =0
100baeb30:     	mov	x7, #0x0                ; =0
100baeb34:     	mov	x17, #0x0               ; =0
100baeb38:     	mov	x8, #0x0                ; =0
100baeb3c:     	stp	xzr, xzr, [x29, #-0xd0]
100baeb40:     	stp	xzr, xzr, [x29, #-0x98]
100baeb44:     	mov	x13, #0x0               ; =0
100baeb48:     	ldp	x10, x9, [x22, #0x60]
100baeb4c:     	stp	x9, x10, [sp, #0x158]
100baeb50:     	ldr	x30, [x22, #0x70]
100baeb54:     	stp	xzr, xzr, [x22, #0x68]
100baeb58:     	str	xzr, [x22, #0x60]
100baeb5c:     	mov	w1, #0x175              ; =373
100baeb60:     	b	0x100baec38 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2504>
100baeb64:     	mov	x14, #0x0               ; =0
100baeb68:     	mov	x15, #0x0               ; =0
100baeb6c:     	mov	x26, #0x0               ; =0
100baeb70:     	mov	x3, #0x0                ; =0
100baeb74:     	mov	x5, #0x0                ; =0
100baeb78:     	mov	x6, #0x0                ; =0
100baeb7c:     	mov	x16, #0x0               ; =0
100baeb80:     	mov	x0, #0x0                ; =0
100baeb84:     	mov	x2, #0x0                ; =0
100baeb88:     	stp	xzr, xzr, [x29, #-0xb0]
100baeb8c:     	stp	xzr, xzr, [x29, #-0xc0]
100baeb90:     	mov	x4, #0x0                ; =0
100baeb94:     	mov	x7, #0x0                ; =0
100baeb98:     	mov	x17, #0x0               ; =0
100baeb9c:     	mov	x8, #0x0                ; =0
100baeba0:     	stp	xzr, xzr, [x29, #-0xd0]
100baeba4:     	stp	xzr, xzr, [x29, #-0x98]
100baeba8:     	mov	x13, #0x0               ; =0
100baebac:     	mov	x21, #0x0               ; =0
100baebb0:     	ldp	x10, x9, [x22, #0x60]
100baebb4:     	stp	x9, x10, [sp, #0x158]
100baebb8:     	ldr	x30, [x22, #0x70]
100baebbc:     	stp	xzr, xzr, [x22, #0x68]
100baebc0:     	str	xzr, [x22, #0x60]
100baebc4:     	mov	w1, #0x175              ; =373
100baebc8:     	ldr	x9, [sp, #0x168]
100baebcc:     	ldp	x10, x11, [sp, #0x130]
100baebd0:     	ldr	x27, [sp, #0x128]
100baebd4:     	b	0x100baeee8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x27b4>
100baebd8:     	mov	x14, #0x0               ; =0
100baebdc:     	mov	x15, #0x0               ; =0
100baebe0:     	mov	x26, #0x0               ; =0
100baebe4:     	mov	x3, #0x0                ; =0
100baebe8:     	mov	x5, #0x0                ; =0
100baebec:     	mov	x6, #0x0                ; =0
100baebf0:     	mov	x16, #0x0               ; =0
100baebf4:     	mov	x2, #0x0                ; =0
100baebf8:     	stp	xzr, xzr, [x29, #-0xb0]
100baebfc:     	stp	xzr, xzr, [x29, #-0xc0]
100baec00:     	mov	x4, #0x0                ; =0
100baec04:     	mov	x7, #0x0                ; =0
100baec08:     	mov	x17, #0x0               ; =0
100baec0c:     	mov	x8, #0x0                ; =0
100baec10:     	stp	xzr, xzr, [x29, #-0xd0]
100baec14:     	stp	xzr, xzr, [x29, #-0x98]
100baec18:     	mov	x13, #0x0               ; =0
100baec1c:     	mov	x21, #0x0               ; =0
100baec20:     	ldp	x10, x9, [x22, #0x60]
100baec24:     	stp	x9, x10, [sp, #0x158]
100baec28:     	ldr	x30, [x22, #0x70]
100baec2c:     	stp	xzr, xzr, [x22, #0x68]
100baec30:     	str	xzr, [x22, #0x60]
100baec34:     	mov	w1, #0x16b              ; =363
100baec38:     	ldr	x9, [sp, #0x168]
100baec3c:     	ldp	x10, x11, [sp, #0x130]
100baec40:     	ldr	x27, [sp, #0x128]
100baec44:     	ldr	x12, [sp, #0x178]
100baec48:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baec4c:     	mov	w8, #0x178              ; =376
100baec50:     	ldr	x9, [sp, #0x120]
100baec54:     	str	w8, [x9, #0x28]
100baec58:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baec5c:     	ldr	x2, [x8, #0x358]
100baec60:     	mov	x0, x22
100baec64:     	mov	x1, x27
100baec68:     	ldur	x3, [x29, #-0x80]
100baec6c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100baec70:     	mov	x21, x0
100baec74:     	cbnz	x0, 0x100baed38 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2604>
100baec78:     	ldp	x9, x8, [x22, #0x60]
100baec7c:     	stp	x8, x9, [sp, #0x158]
100baec80:     	ldr	x23, [x22, #0x70]
100baec84:     	stp	xzr, xzr, [x22, #0x68]
100baec88:     	str	xzr, [x22, #0x60]
100baec8c:     	ldr	x8, [x20]
100baec90:     	subs	x8, x8, #0x1
100baec94:     	str	x8, [x20]
100baec98:     	b.ne	0x100baecac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2578>
100baec9c:     	ldr	x8, [x20, #0x8]
100baeca0:     	ldr	x8, [x8, #0x30]
100baeca4:     	mov	x0, x20
100baeca8:     	blr	x8
100baecac:     	mov	x14, #0x0               ; =0
100baecb0:     	mov	x15, #0x0               ; =0
100baecb4:     	mov	x26, #0x0               ; =0
100baecb8:     	mov	x3, #0x0                ; =0
100baecbc:     	mov	x5, #0x0                ; =0
100baecc0:     	mov	x6, #0x0                ; =0
100baecc4:     	mov	x16, #0x0               ; =0
100baecc8:     	mov	x0, #0x0                ; =0
100baeccc:     	mov	x2, #0x0                ; =0
100baecd0:     	stp	xzr, xzr, [x29, #-0xb0]
100baecd4:     	stp	xzr, xzr, [x29, #-0xc0]
100baecd8:     	mov	x4, #0x0                ; =0
100baecdc:     	mov	x7, #0x0                ; =0
100baece0:     	mov	x17, #0x0               ; =0
100baece4:     	mov	x8, #0x0                ; =0
100baece8:     	stp	xzr, xzr, [x29, #-0xd0]
100baecec:     	stp	xzr, xzr, [x29, #-0x98]
100baecf0:     	mov	x13, #0x0               ; =0
100baecf4:     	mov	w1, #0x178              ; =376
100baecf8:     	ldr	x9, [sp, #0x168]
100baecfc:     	ldp	x10, x11, [sp, #0x130]
100baed00:     	ldr	x27, [sp, #0x128]
100baed04:     	ldr	x20, [sp, #0x140]
100baed08:     	mov	x21, #0x0               ; =0
100baed0c:     	ldr	x12, [sp, #0x178]
100baed10:     	ldr	x25, [sp, #0x120]
100baed14:     	mov	x30, x23
100baed18:     	mov	x23, x20
100baed1c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baed20:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100baed24:     	add	x8, x8, #0xf78
100baed28:     	ldr	x21, [x8, #0x50]
100baed2c:     	ldr	x8, [x21]
100baed30:     	add	x8, x8, #0x1
100baed34:     	str	x8, [x21]
100baed38:     	mov	w8, #0x175              ; =373
100baed3c:     	ldr	x9, [sp, #0x120]
100baed40:     	str	w8, [x9, #0x28]
100baed44:     	ldur	x8, [x29, #-0x80]
100baed48:     	stp	x8, x19, [x29, #-0x78]
100baed4c:     	stur	x21, [x29, #-0x68]
100baed50:     	sub	x2, x29, #0x78
100baed54:     	mov	x0, x22
100baed58:     	mov	x1, x20
100baed5c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100baed60:     	stur	x0, [x29, #-0xe8]
100baed64:     	ldr	x8, [x20]
100baed68:     	subs	x8, x8, #0x1
100baed6c:     	str	x8, [x20]
100baed70:     	b.eq	0x100baee3c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2708>
100baed74:     	ldr	x8, [x21]
100baed78:     	subs	x8, x8, #0x1
100baed7c:     	str	x8, [x21]
100baed80:     	b.eq	0x100baee5c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2728>
100baed84:     	ldur	x8, [x29, #-0xe8]
100baed88:     	cbz	x8, 0x100baee74 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2740>
100baed8c:     	cmp	x8, x28
100baed90:     	b.eq	0x100baeef4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x27c0>
100baed94:     	mov	w8, #0x17b              ; =379
100baed98:     	ldr	x9, [sp, #0x120]
100baed9c:     	str	w8, [x9, #0x28]
100baeda0:     	ldp	x1, x9, [x29, #-0x88]
100baeda4:     	ldur	x8, [x29, #-0xe8]
100baeda8:     	stp	x9, x8, [x29, #-0x78]
100baedac:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baedb0:     	ldr	x2, [x8, #0x350]
100baedb4:     	sub	x3, x29, #0x78
100baedb8:     	ldur	x0, [x29, #-0xd8]
100baedbc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baedc0:     	mov	x8, x0
100baedc4:     	cbz	x0, 0x100baefa4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2870>
100baedc8:     	mov	x24, #0x0               ; =0
100baedcc:     	str	xzr, [sp, #0x198]
100baedd0:     	str	xzr, [sp, #0x150]
100baedd4:     	stur	xzr, [x29, #-0x100]
100baedd8:     	str	xzr, [sp, #0x188]
100baeddc:     	str	xzr, [sp, #0x1b8]
100baede0:     	mov	x26, #0x0               ; =0
100baede4:     	stp	xzr, xzr, [x29, #-0xf8]
100baede8:     	mov	x9, #0x0                ; =0
100baedec:     	stp	xzr, xzr, [x29, #-0xb8]
100baedf0:     	stur	xzr, [x29, #-0xc0]
100baedf4:     	str	xzr, [sp, #0x190]
100baedf8:     	str	xzr, [sp, #0x180]
100baedfc:     	str	xzr, [sp, #0x148]
100baee00:     	stp	xzr, xzr, [x29, #-0xa0]
100baee04:     	stp	xzr, xzr, [x29, #-0xd0]
100baee08:     	stur	xzr, [x29, #-0x90]
100baee0c:     	mov	x21, #0x0               ; =0
100baee10:     	mov	x0, x8
100baee14:     	ldr	x8, [x8]
100baee18:     	subs	x8, x8, #0x1
100baee1c:     	str	x8, [x0]
100baee20:     	ldur	x28, [x29, #-0x80]
100baee24:     	ldr	x27, [sp, #0x170]
100baee28:     	ldp	x19, x22, [x29, #-0xe0]
100baee2c:     	ldr	x20, [sp, #0x128]
100baee30:     	ldr	x23, [sp, #0x140]
100baee34:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100baee38:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100baee3c:     	ldr	x8, [x20, #0x8]
100baee40:     	ldr	x8, [x8, #0x30]
100baee44:     	mov	x0, x20
100baee48:     	blr	x8
100baee4c:     	ldr	x8, [x21]
100baee50:     	subs	x8, x8, #0x1
100baee54:     	str	x8, [x21]
100baee58:     	b.ne	0x100baed84 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2650>
100baee5c:     	ldr	x8, [x21, #0x8]
100baee60:     	ldr	x8, [x8, #0x30]
100baee64:     	mov	x0, x21
100baee68:     	blr	x8
100baee6c:     	ldur	x8, [x29, #-0xe8]
100baee70:     	cbnz	x8, 0x100baed8c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2658>
100baee74:     	mov	x14, #0x0               ; =0
100baee78:     	mov	x15, #0x0               ; =0
100baee7c:     	mov	x26, #0x0               ; =0
100baee80:     	mov	x3, #0x0                ; =0
100baee84:     	mov	x5, #0x0                ; =0
100baee88:     	mov	x6, #0x0                ; =0
100baee8c:     	mov	x16, #0x0               ; =0
100baee90:     	mov	x0, #0x0                ; =0
100baee94:     	mov	x2, #0x0                ; =0
100baee98:     	stp	xzr, xzr, [x29, #-0xb0]
100baee9c:     	stp	xzr, xzr, [x29, #-0xc0]
100baeea0:     	mov	x4, #0x0                ; =0
100baeea4:     	mov	x7, #0x0                ; =0
100baeea8:     	mov	x17, #0x0               ; =0
100baeeac:     	stp	xzr, xzr, [x29, #-0xd0]
100baeeb0:     	stp	xzr, xzr, [x29, #-0x98]
100baeeb4:     	mov	x13, #0x0               ; =0
100baeeb8:     	mov	x21, #0x0               ; =0
100baeebc:     	ldur	x22, [x29, #-0xd8]
100baeec0:     	ldp	x10, x9, [x22, #0x60]
100baeec4:     	stp	x9, x10, [sp, #0x158]
100baeec8:     	ldr	x30, [x22, #0x70]
100baeecc:     	stp	xzr, xzr, [x22, #0x68]
100baeed0:     	str	xzr, [x22, #0x60]
100baeed4:     	mov	w1, #0x175              ; =373
100baeed8:     	ldr	x9, [sp, #0x168]
100baeedc:     	ldp	x10, x11, [sp, #0x130]
100baeee0:     	ldr	x27, [sp, #0x128]
100baeee4:     	ldr	x23, [sp, #0x140]
100baeee8:     	ldr	x12, [sp, #0x178]
100baeeec:     	ldr	x25, [sp, #0x120]
100baeef0:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baeef4:     	mov	w8, #0x17e              ; =382
100baeef8:     	ldr	x9, [sp, #0x120]
100baeefc:     	str	w8, [x9, #0x28]
100baef00:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baef04:     	ldr	x2, [x8, #0x298]
100baef08:     	ldur	x0, [x29, #-0xd8]
100baef0c:     	ldur	x1, [x29, #-0x88]
100baef10:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baef14:     	str	x0, [sp, #0x1b0]
100baef18:     	cbz	x0, 0x100baf01c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x28e8>
100baef1c:     	ldr	x8, [sp, #0x1b0]
100baef20:     	cmp	x8, x28
100baef24:     	b.eq	0x100baf088 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2954>
100baef28:     	ldr	x2, [x26, #0x5a0]
100baef2c:     	ldur	x0, [x29, #-0xd8]
100baef30:     	ldr	x1, [sp, #0x1b0]
100baef34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baef38:     	cbz	x0, 0x100baf140 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2a0c>
100baef3c:     	mov	x20, x0
100baef40:     	ldur	x0, [x29, #-0xe0]
100baef44:     	mov	x1, x20
100baef48:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100baef4c:     	mov	x21, x0
100baef50:     	ldr	x8, [x20]
100baef54:     	subs	x8, x8, #0x1
100baef58:     	str	x8, [x20]
100baef5c:     	b.ne	0x100baef70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x283c>
100baef60:     	ldr	x8, [x20, #0x8]
100baef64:     	ldr	x8, [x8, #0x30]
100baef68:     	mov	x0, x20
100baef6c:     	blr	x8
100baef70:     	cmp	w21, #0x1
100baef74:     	b.eq	0x100baf228 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2af4>
100baef78:     	cmn	w21, #0x1
100baef7c:     	b.ne	0x100baf088 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2954>
100baef80:     	mov	x14, #0x0               ; =0
100baef84:     	mov	x15, #0x0               ; =0
100baef88:     	mov	x26, #0x0               ; =0
100baef8c:     	mov	x3, #0x0                ; =0
100baef90:     	mov	x5, #0x0                ; =0
100baef94:     	mov	x6, #0x0                ; =0
100baef98:     	mov	x16, #0x0               ; =0
100baef9c:     	mov	x0, #0x0                ; =0
100baefa0:     	b	0x100baf15c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2a28>
100baefa4:     	mov	x14, #0x0               ; =0
100baefa8:     	mov	x15, #0x0               ; =0
100baefac:     	mov	x26, #0x0               ; =0
100baefb0:     	mov	x3, #0x0                ; =0
100baefb4:     	mov	x5, #0x0                ; =0
100baefb8:     	mov	x6, #0x0                ; =0
100baefbc:     	mov	x16, #0x0               ; =0
100baefc0:     	mov	x2, #0x0                ; =0
100baefc4:     	stp	xzr, xzr, [x29, #-0xb0]
100baefc8:     	stp	xzr, xzr, [x29, #-0xc0]
100baefcc:     	mov	x4, #0x0                ; =0
100baefd0:     	mov	x7, #0x0                ; =0
100baefd4:     	mov	x17, #0x0               ; =0
100baefd8:     	stp	xzr, xzr, [x29, #-0xd0]
100baefdc:     	stp	xzr, xzr, [x29, #-0x98]
100baefe0:     	mov	x13, #0x0               ; =0
100baefe4:     	ldur	x22, [x29, #-0xd8]
100baefe8:     	ldp	x10, x9, [x22, #0x60]
100baefec:     	stp	x9, x10, [sp, #0x158]
100baeff0:     	ldr	x30, [x22, #0x70]
100baeff4:     	stp	xzr, xzr, [x22, #0x68]
100baeff8:     	str	xzr, [x22, #0x60]
100baeffc:     	mov	w1, #0x17b              ; =379
100baf000:     	ldr	x9, [sp, #0x168]
100baf004:     	ldp	x10, x11, [sp, #0x130]
100baf008:     	ldp	x25, x27, [sp, #0x120]
100baf00c:     	ldr	x23, [sp, #0x140]
100baf010:     	ldr	x12, [sp, #0x178]
100baf014:     	ldur	x21, [x29, #-0xe8]
100baf018:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baf01c:     	mov	x14, #0x0               ; =0
100baf020:     	mov	x15, #0x0               ; =0
100baf024:     	mov	x26, #0x0               ; =0
100baf028:     	mov	x3, #0x0                ; =0
100baf02c:     	mov	x5, #0x0                ; =0
100baf030:     	mov	x6, #0x0                ; =0
100baf034:     	mov	x16, #0x0               ; =0
100baf038:     	mov	x2, #0x0                ; =0
100baf03c:     	stp	xzr, xzr, [x29, #-0xb0]
100baf040:     	stp	xzr, xzr, [x29, #-0xc0]
100baf044:     	mov	x4, #0x0                ; =0
100baf048:     	mov	x7, #0x0                ; =0
100baf04c:     	mov	x17, #0x0               ; =0
100baf050:     	mov	x8, #0x0                ; =0
100baf054:     	stp	xzr, xzr, [x29, #-0xd0]
100baf058:     	stp	xzr, xzr, [x29, #-0x98]
100baf05c:     	mov	x13, #0x0               ; =0
100baf060:     	ldur	x22, [x29, #-0xd8]
100baf064:     	ldp	x10, x9, [x22, #0x60]
100baf068:     	stp	x9, x10, [sp, #0x158]
100baf06c:     	ldr	x30, [x22, #0x70]
100baf070:     	stp	xzr, xzr, [x22, #0x68]
100baf074:     	str	xzr, [x22, #0x60]
100baf078:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf07c:     	ldr	x21, [x21, #0x388]
100baf080:     	mov	w1, #0x17e              ; =382
100baf084:     	b	0x100baeed8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x27a4>
100baf088:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf08c:     	ldr	x2, [x23, #0x368]
100baf090:     	ldur	x0, [x29, #-0xd8]
100baf094:     	ldur	x1, [x29, #-0x88]
100baf098:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf09c:     	cbz	x0, 0x100baf1a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2a74>
100baf0a0:     	mov	x21, x0
100baf0a4:     	ldr	x2, [x26, #0x5a0]
100baf0a8:     	ldur	x0, [x29, #-0xd8]
100baf0ac:     	mov	x1, x21
100baf0b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf0b4:     	mov	x20, x0
100baf0b8:     	ldr	x8, [x21]
100baf0bc:     	subs	x8, x8, #0x1
100baf0c0:     	str	x8, [x21]
100baf0c4:     	b.ne	0x100baf0d8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x29a4>
100baf0c8:     	ldr	x8, [x21, #0x8]
100baf0cc:     	ldr	x8, [x8, #0x30]
100baf0d0:     	mov	x0, x21
100baf0d4:     	blr	x8
100baf0d8:     	cbz	x20, 0x100baf11c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x29e8>
100baf0dc:     	ldur	x0, [x29, #-0xe0]
100baf0e0:     	mov	x1, x20
100baf0e4:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100baf0e8:     	mov	x21, x0
100baf0ec:     	ldr	x8, [x20]
100baf0f0:     	subs	x8, x8, #0x1
100baf0f4:     	str	x8, [x20]
100baf0f8:     	b.ne	0x100baf10c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x29d8>
100baf0fc:     	ldr	x8, [x20, #0x8]
100baf100:     	ldr	x8, [x8, #0x30]
100baf104:     	mov	x0, x20
100baf108:     	blr	x8
100baf10c:     	cmp	w21, #0x1
100baf110:     	b.eq	0x100baf358 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2c24>
100baf114:     	cmn	w21, #0x1
100baf118:     	b.ne	0x100baf4d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2da0>
100baf11c:     	mov	x14, #0x0               ; =0
100baf120:     	mov	x15, #0x0               ; =0
100baf124:     	mov	x26, #0x0               ; =0
100baf128:     	mov	x3, #0x0                ; =0
100baf12c:     	mov	x5, #0x0                ; =0
100baf130:     	mov	x6, #0x0                ; =0
100baf134:     	mov	x16, #0x0               ; =0
100baf138:     	mov	x0, #0x0                ; =0
100baf13c:     	b	0x100baf1c4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2a90>
100baf140:     	mov	x14, #0x0               ; =0
100baf144:     	mov	x15, #0x0               ; =0
100baf148:     	mov	x26, #0x0               ; =0
100baf14c:     	mov	x3, #0x0                ; =0
100baf150:     	mov	x5, #0x0                ; =0
100baf154:     	mov	x6, #0x0                ; =0
100baf158:     	mov	x16, #0x0               ; =0
100baf15c:     	mov	x2, #0x0                ; =0
100baf160:     	stp	xzr, xzr, [x29, #-0xb0]
100baf164:     	stp	xzr, xzr, [x29, #-0xc0]
100baf168:     	mov	x4, #0x0                ; =0
100baf16c:     	mov	x7, #0x0                ; =0
100baf170:     	mov	x17, #0x0               ; =0
100baf174:     	mov	x8, #0x0                ; =0
100baf178:     	stp	xzr, xzr, [x29, #-0xd0]
100baf17c:     	stp	xzr, xzr, [x29, #-0x98]
100baf180:     	ldur	x22, [x29, #-0xd8]
100baf184:     	ldp	x10, x9, [x22, #0x60]
100baf188:     	stp	x9, x10, [sp, #0x158]
100baf18c:     	ldr	x30, [x22, #0x70]
100baf190:     	stp	xzr, xzr, [x22, #0x68]
100baf194:     	str	xzr, [x22, #0x60]
100baf198:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf19c:     	ldr	x21, [x21, #0x388]
100baf1a0:     	mov	w1, #0x17f              ; =383
100baf1a4:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100baf1a8:     	mov	x14, #0x0               ; =0
100baf1ac:     	mov	x15, #0x0               ; =0
100baf1b0:     	mov	x26, #0x0               ; =0
100baf1b4:     	mov	x3, #0x0                ; =0
100baf1b8:     	mov	x5, #0x0                ; =0
100baf1bc:     	mov	x6, #0x0                ; =0
100baf1c0:     	mov	x16, #0x0               ; =0
100baf1c4:     	mov	x2, #0x0                ; =0
100baf1c8:     	stp	xzr, xzr, [x29, #-0xb0]
100baf1cc:     	stp	xzr, xzr, [x29, #-0xc0]
100baf1d0:     	mov	x4, #0x0                ; =0
100baf1d4:     	mov	x7, #0x0                ; =0
100baf1d8:     	mov	x17, #0x0               ; =0
100baf1dc:     	mov	x8, #0x0                ; =0
100baf1e0:     	stp	xzr, xzr, [x29, #-0xd0]
100baf1e4:     	stp	xzr, xzr, [x29, #-0x98]
100baf1e8:     	ldur	x22, [x29, #-0xd8]
100baf1ec:     	ldp	x10, x9, [x22, #0x60]
100baf1f0:     	stp	x9, x10, [sp, #0x158]
100baf1f4:     	ldr	x30, [x22, #0x70]
100baf1f8:     	stp	xzr, xzr, [x22, #0x68]
100baf1fc:     	str	xzr, [x22, #0x60]
100baf200:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf204:     	ldr	x21, [x21, #0x388]
100baf208:     	mov	w1, #0x184              ; =388
100baf20c:     	ldr	x9, [sp, #0x168]
100baf210:     	ldp	x10, x11, [sp, #0x130]
100baf214:     	ldp	x25, x27, [sp, #0x120]
100baf218:     	ldr	x23, [sp, #0x140]
100baf21c:     	ldr	x12, [sp, #0x178]
100baf220:     	ldr	x13, [sp, #0x1b0]
100baf224:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baf228:     	ldr	x2, [x25, #0x5a8]
100baf22c:     	ldur	x0, [x29, #-0xd8]
100baf230:     	ldr	x1, [sp, #0x1b0]
100baf234:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf238:     	cbz	x0, 0x100baf5e0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2eac>
100baf23c:     	mov	x20, x0
100baf240:     	mov	w23, #0x180             ; =384
100baf244:     	ldr	x8, [sp, #0x120]
100baf248:     	str	w23, [x8, #0x28]
100baf24c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf250:     	ldr	x2, [x8, #0x358]
100baf254:     	ldur	x0, [x29, #-0xd8]
100baf258:     	ldp	x1, x3, [x29, #-0x88]
100baf25c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100baf260:     	cbz	x0, 0x100baf61c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ee8>
100baf264:     	mov	x21, x0
100baf268:     	ldr	x8, [sp, #0x120]
100baf26c:     	str	w23, [x8, #0x28]
100baf270:     	ldur	x9, [x29, #-0x80]
100baf274:     	ldur	x8, [x29, #-0xe0]
100baf278:     	stp	x9, x8, [x29, #-0x78]
100baf27c:     	stur	x0, [x29, #-0x68]
100baf280:     	sub	x2, x29, #0x78
100baf284:     	ldur	x0, [x29, #-0xd8]
100baf288:     	mov	x1, x20
100baf28c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100baf290:     	stur	x0, [x29, #-0x90]
100baf294:     	ldr	x8, [x20]
100baf298:     	subs	x8, x8, #0x1
100baf29c:     	str	x8, [x20]
100baf2a0:     	b.eq	0x100baf6e8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2fb4>
100baf2a4:     	ldr	x8, [x21]
100baf2a8:     	subs	x8, x8, #0x1
100baf2ac:     	str	x8, [x21]
100baf2b0:     	b.eq	0x100baf708 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2fd4>
100baf2b4:     	ldur	x8, [x29, #-0x90]
100baf2b8:     	cbz	x8, 0x100baf720 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2fec>
100baf2bc:     	mov	w8, #0x181              ; =385
100baf2c0:     	ldr	x9, [sp, #0x120]
100baf2c4:     	str	w8, [x9, #0x28]
100baf2c8:     	ldp	x1, x9, [x29, #-0x88]
100baf2cc:     	ldur	x8, [x29, #-0x90]
100baf2d0:     	stp	x9, x8, [x29, #-0x78]
100baf2d4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf2d8:     	ldr	x2, [x8, #0x350]
100baf2dc:     	sub	x3, x29, #0x78
100baf2e0:     	ldur	x0, [x29, #-0xd8]
100baf2e4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baf2e8:     	mov	x8, x0
100baf2ec:     	cbnz	x0, 0x100baf458 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d24>
100baf2f0:     	mov	x14, #0x0               ; =0
100baf2f4:     	mov	x15, #0x0               ; =0
100baf2f8:     	mov	x26, #0x0               ; =0
100baf2fc:     	mov	x3, #0x0                ; =0
100baf300:     	mov	x5, #0x0                ; =0
100baf304:     	mov	x6, #0x0                ; =0
100baf308:     	mov	x16, #0x0               ; =0
100baf30c:     	mov	x2, #0x0                ; =0
100baf310:     	stp	xzr, xzr, [x29, #-0xb0]
100baf314:     	stp	xzr, xzr, [x29, #-0xc0]
100baf318:     	mov	x4, #0x0                ; =0
100baf31c:     	mov	x7, #0x0                ; =0
100baf320:     	mov	x17, #0x0               ; =0
100baf324:     	stp	xzr, xzr, [x29, #-0xd0]
100baf328:     	stur	xzr, [x29, #-0x98]
100baf32c:     	ldur	x22, [x29, #-0xd8]
100baf330:     	ldp	x10, x9, [x22, #0x60]
100baf334:     	stp	x9, x10, [sp, #0x158]
100baf338:     	ldr	x30, [x22, #0x70]
100baf33c:     	stp	xzr, xzr, [x22, #0x68]
100baf340:     	str	xzr, [x22, #0x60]
100baf344:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf348:     	ldr	x21, [x21, #0x388]
100baf34c:     	mov	w1, #0x181              ; =385
100baf350:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100baf354:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100baf358:     	ldr	x2, [x23, #0x368]
100baf35c:     	ldur	x0, [x29, #-0xd8]
100baf360:     	ldur	x1, [x29, #-0x88]
100baf364:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf368:     	cbz	x0, 0x100baf6a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2f74>
100baf36c:     	mov	x21, x0
100baf370:     	ldr	x2, [x25, #0x5a8]
100baf374:     	ldur	x0, [x29, #-0xd8]
100baf378:     	mov	x1, x21
100baf37c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf380:     	mov	x20, x0
100baf384:     	ldr	x8, [x21]
100baf388:     	subs	x8, x8, #0x1
100baf38c:     	str	x8, [x21]
100baf390:     	b.ne	0x100baf3a4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2c70>
100baf394:     	ldr	x8, [x21, #0x8]
100baf398:     	ldr	x8, [x8, #0x30]
100baf39c:     	mov	x0, x21
100baf3a0:     	blr	x8
100baf3a4:     	cbz	x20, 0x100baf788 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3054>
100baf3a8:     	mov	w23, #0x185             ; =389
100baf3ac:     	ldr	x8, [sp, #0x120]
100baf3b0:     	str	w23, [x8, #0x28]
100baf3b4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf3b8:     	ldr	x2, [x8, #0x358]
100baf3bc:     	ldur	x0, [x29, #-0xd8]
100baf3c0:     	ldp	x1, x3, [x29, #-0x88]
100baf3c4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100baf3c8:     	cbz	x0, 0x100baf860 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x312c>
100baf3cc:     	mov	x21, x0
100baf3d0:     	ldr	x8, [sp, #0x120]
100baf3d4:     	str	w23, [x8, #0x28]
100baf3d8:     	ldur	x9, [x29, #-0x80]
100baf3dc:     	ldur	x8, [x29, #-0xe0]
100baf3e0:     	stp	x9, x8, [x29, #-0x78]
100baf3e4:     	stur	x0, [x29, #-0x68]
100baf3e8:     	sub	x2, x29, #0x78
100baf3ec:     	ldur	x0, [x29, #-0xd8]
100baf3f0:     	mov	x1, x20
100baf3f4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100baf3f8:     	stur	x0, [x29, #-0x90]
100baf3fc:     	ldr	x8, [x20]
100baf400:     	subs	x8, x8, #0x1
100baf404:     	str	x8, [x20]
100baf408:     	b.eq	0x100bafab4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3380>
100baf40c:     	ldr	x8, [x21]
100baf410:     	subs	x8, x8, #0x1
100baf414:     	str	x8, [x21]
100baf418:     	b.eq	0x100bafad4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x33a0>
100baf41c:     	ldur	x8, [x29, #-0x90]
100baf420:     	cbz	x8, 0x100bafaec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x33b8>
100baf424:     	mov	w8, #0x186              ; =390
100baf428:     	ldr	x9, [sp, #0x120]
100baf42c:     	str	w8, [x9, #0x28]
100baf430:     	ldp	x1, x9, [x29, #-0x88]
100baf434:     	ldur	x8, [x29, #-0x90]
100baf438:     	stp	x9, x8, [x29, #-0x78]
100baf43c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf440:     	ldr	x2, [x8, #0x350]
100baf444:     	sub	x3, x29, #0x78
100baf448:     	ldur	x0, [x29, #-0xd8]
100baf44c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baf450:     	mov	x8, x0
100baf454:     	cbz	x0, 0x100bafb9c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3468>
100baf458:     	mov	x24, #0x0               ; =0
100baf45c:     	str	xzr, [sp, #0x198]
100baf460:     	str	xzr, [sp, #0x150]
100baf464:     	stur	xzr, [x29, #-0x100]
100baf468:     	str	xzr, [sp, #0x188]
100baf46c:     	str	xzr, [sp, #0x1b8]
100baf470:     	mov	x26, #0x0               ; =0
100baf474:     	stp	xzr, xzr, [x29, #-0xf8]
100baf478:     	mov	x9, #0x0                ; =0
100baf47c:     	stp	xzr, xzr, [x29, #-0xb8]
100baf480:     	stur	xzr, [x29, #-0xc0]
100baf484:     	str	xzr, [sp, #0x190]
100baf488:     	str	xzr, [sp, #0x180]
100baf48c:     	str	xzr, [sp, #0x148]
100baf490:     	stp	xzr, xzr, [x29, #-0xa0]
100baf494:     	stp	xzr, xzr, [x29, #-0xd0]
100baf498:     	mov	x0, x8
100baf49c:     	ldr	x8, [x8]
100baf4a0:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf4a4:     	ldr	x10, [x10, #0x388]
100baf4a8:     	stur	x10, [x29, #-0xe8]
100baf4ac:     	subs	x8, x8, #0x1
100baf4b0:     	str	x8, [x0]
100baf4b4:     	ldur	x28, [x29, #-0x80]
100baf4b8:     	ldr	x27, [sp, #0x170]
100baf4bc:     	ldp	x19, x22, [x29, #-0xe0]
100baf4c0:     	ldr	x20, [sp, #0x128]
100baf4c4:     	ldr	x23, [sp, #0x140]
100baf4c8:     	ldr	x21, [sp, #0x1b0]
100baf4cc:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100baf4d0:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100baf4d4:     	mov	w8, #0x189              ; =393
100baf4d8:     	ldr	x9, [sp, #0x120]
100baf4dc:     	str	w8, [x9, #0x28]
100baf4e0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf4e4:     	ldr	x2, [x8, #0x280]
100baf4e8:     	ldur	x0, [x29, #-0xd8]
100baf4ec:     	ldur	x1, [x29, #-0x88]
100baf4f0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100baf4f4:     	cbz	x0, 0x100baf6c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2f94>
100baf4f8:     	mov	x21, x0
100baf4fc:     	ldr	x2, [x25, #0x5a8]
100baf500:     	ldur	x0, [x29, #-0xd8]
100baf504:     	mov	x1, x21
100baf508:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100baf50c:     	mov	x20, x0
100baf510:     	ldr	x8, [x21]
100baf514:     	subs	x8, x8, #0x1
100baf518:     	str	x8, [x21]
100baf51c:     	b.ne	0x100baf530 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2dfc>
100baf520:     	ldr	x8, [x21, #0x8]
100baf524:     	ldr	x8, [x8, #0x30]
100baf528:     	mov	x0, x21
100baf52c:     	blr	x8
100baf530:     	cbz	x20, 0x100baf7f4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x30c0>
100baf534:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf538:     	ldr	x0, [x8, #0x5b8]
100baf53c:     	ldur	x1, [x29, #-0xe0]
100baf540:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100baf544:     	cmp	w0, #0x1
100baf548:     	b.eq	0x100baf8ec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x31b8>
100baf54c:     	cmn	w0, #0x1
100baf550:     	b.ne	0x100baf9c0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x328c>
100baf554:     	ldur	x8, [x29, #-0xd8]
100baf558:     	ldp	x10, x9, [x8, #0x60]
100baf55c:     	stp	x9, x10, [sp, #0x158]
100baf560:     	ldr	x21, [x8, #0x70]
100baf564:     	stp	xzr, xzr, [x8, #0x68]
100baf568:     	str	xzr, [x8, #0x60]
100baf56c:     	ldr	x8, [x20]
100baf570:     	subs	x8, x8, #0x1
100baf574:     	str	x8, [x20]
100baf578:     	b.ne	0x100baf58c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2e58>
100baf57c:     	ldr	x8, [x20, #0x8]
100baf580:     	ldr	x8, [x8, #0x30]
100baf584:     	mov	x0, x20
100baf588:     	blr	x8
100baf58c:     	mov	x14, #0x0               ; =0
100baf590:     	mov	x15, #0x0               ; =0
100baf594:     	mov	x26, #0x0               ; =0
100baf598:     	mov	x3, #0x0                ; =0
100baf59c:     	mov	x5, #0x0                ; =0
100baf5a0:     	mov	x6, #0x0                ; =0
100baf5a4:     	mov	x16, #0x0               ; =0
100baf5a8:     	mov	x0, #0x0                ; =0
100baf5ac:     	mov	x2, #0x0                ; =0
100baf5b0:     	stp	xzr, xzr, [x29, #-0xb0]
100baf5b4:     	stp	xzr, xzr, [x29, #-0xc0]
100baf5b8:     	mov	x4, #0x0                ; =0
100baf5bc:     	mov	x7, #0x0                ; =0
100baf5c0:     	mov	x17, #0x0               ; =0
100baf5c4:     	mov	x8, #0x0                ; =0
100baf5c8:     	stp	xzr, xzr, [x29, #-0xd0]
100baf5cc:     	stp	xzr, xzr, [x29, #-0x98]
100baf5d0:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf5d4:     	ldr	x20, [x20, #0x388]
100baf5d8:     	mov	w1, #0x18d              ; =397
100baf5dc:     	b	0x100baf99c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3268>
100baf5e0:     	mov	x14, #0x0               ; =0
100baf5e4:     	mov	x15, #0x0               ; =0
100baf5e8:     	mov	x26, #0x0               ; =0
100baf5ec:     	mov	x3, #0x0                ; =0
100baf5f0:     	mov	x5, #0x0                ; =0
100baf5f4:     	mov	x6, #0x0                ; =0
100baf5f8:     	mov	x16, #0x0               ; =0
100baf5fc:     	mov	x2, #0x0                ; =0
100baf600:     	stp	xzr, xzr, [x29, #-0xb0]
100baf604:     	stp	xzr, xzr, [x29, #-0xc0]
100baf608:     	mov	x4, #0x0                ; =0
100baf60c:     	mov	x7, #0x0                ; =0
100baf610:     	mov	x17, #0x0               ; =0
100baf614:     	mov	x8, #0x0                ; =0
100baf618:     	b	0x100baf758 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3024>
100baf61c:     	ldur	x8, [x29, #-0xd8]
100baf620:     	ldp	x10, x9, [x8, #0x60]
100baf624:     	stp	x9, x10, [sp, #0x158]
100baf628:     	ldr	x21, [x8, #0x70]
100baf62c:     	stp	xzr, xzr, [x8, #0x68]
100baf630:     	str	xzr, [x8, #0x60]
100baf634:     	ldr	x8, [x20]
100baf638:     	subs	x8, x8, #0x1
100baf63c:     	str	x8, [x20]
100baf640:     	b.ne	0x100baf654 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2f20>
100baf644:     	ldr	x8, [x20, #0x8]
100baf648:     	ldr	x8, [x8, #0x30]
100baf64c:     	mov	x0, x20
100baf650:     	blr	x8
100baf654:     	mov	x14, #0x0               ; =0
100baf658:     	mov	x15, #0x0               ; =0
100baf65c:     	mov	x26, #0x0               ; =0
100baf660:     	mov	x3, #0x0                ; =0
100baf664:     	mov	x5, #0x0                ; =0
100baf668:     	mov	x6, #0x0                ; =0
100baf66c:     	mov	x16, #0x0               ; =0
100baf670:     	mov	x0, #0x0                ; =0
100baf674:     	mov	x2, #0x0                ; =0
100baf678:     	stp	xzr, xzr, [x29, #-0xb0]
100baf67c:     	stp	xzr, xzr, [x29, #-0xc0]
100baf680:     	mov	x4, #0x0                ; =0
100baf684:     	mov	x7, #0x0                ; =0
100baf688:     	mov	x17, #0x0               ; =0
100baf68c:     	mov	x8, #0x0                ; =0
100baf690:     	stp	xzr, xzr, [x29, #-0xd0]
100baf694:     	stp	xzr, xzr, [x29, #-0x98]
100baf698:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf69c:     	ldr	x20, [x20, #0x388]
100baf6a0:     	mov	w1, #0x180              ; =384
100baf6a4:     	b	0x100baf99c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3268>
100baf6a8:     	mov	x14, #0x0               ; =0
100baf6ac:     	mov	x15, #0x0               ; =0
100baf6b0:     	mov	x26, #0x0               ; =0
100baf6b4:     	mov	x3, #0x0                ; =0
100baf6b8:     	mov	x5, #0x0                ; =0
100baf6bc:     	mov	x6, #0x0                ; =0
100baf6c0:     	mov	x16, #0x0               ; =0
100baf6c4:     	b	0x100baf7a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3074>
100baf6c8:     	mov	x14, #0x0               ; =0
100baf6cc:     	mov	x15, #0x0               ; =0
100baf6d0:     	mov	x26, #0x0               ; =0
100baf6d4:     	mov	x3, #0x0                ; =0
100baf6d8:     	mov	x5, #0x0                ; =0
100baf6dc:     	mov	x6, #0x0                ; =0
100baf6e0:     	mov	x16, #0x0               ; =0
100baf6e4:     	b	0x100baf814 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x30e0>
100baf6e8:     	ldr	x8, [x20, #0x8]
100baf6ec:     	ldr	x8, [x8, #0x30]
100baf6f0:     	mov	x0, x20
100baf6f4:     	blr	x8
100baf6f8:     	ldr	x8, [x21]
100baf6fc:     	subs	x8, x8, #0x1
100baf700:     	str	x8, [x21]
100baf704:     	b.ne	0x100baf2b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2b80>
100baf708:     	ldr	x8, [x21, #0x8]
100baf70c:     	ldr	x8, [x8, #0x30]
100baf710:     	mov	x0, x21
100baf714:     	blr	x8
100baf718:     	ldur	x8, [x29, #-0x90]
100baf71c:     	cbnz	x8, 0x100baf2bc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2b88>
100baf720:     	mov	x14, #0x0               ; =0
100baf724:     	mov	x15, #0x0               ; =0
100baf728:     	mov	x26, #0x0               ; =0
100baf72c:     	mov	x3, #0x0                ; =0
100baf730:     	mov	x5, #0x0                ; =0
100baf734:     	mov	x6, #0x0                ; =0
100baf738:     	mov	x16, #0x0               ; =0
100baf73c:     	mov	x0, #0x0                ; =0
100baf740:     	mov	x2, #0x0                ; =0
100baf744:     	stp	xzr, xzr, [x29, #-0xb0]
100baf748:     	stp	xzr, xzr, [x29, #-0xc0]
100baf74c:     	mov	x4, #0x0                ; =0
100baf750:     	mov	x7, #0x0                ; =0
100baf754:     	mov	x17, #0x0               ; =0
100baf758:     	stp	xzr, xzr, [x29, #-0xd0]
100baf75c:     	stp	xzr, xzr, [x29, #-0x98]
100baf760:     	ldur	x22, [x29, #-0xd8]
100baf764:     	ldp	x10, x9, [x22, #0x60]
100baf768:     	stp	x9, x10, [sp, #0x158]
100baf76c:     	ldr	x30, [x22, #0x70]
100baf770:     	stp	xzr, xzr, [x22, #0x68]
100baf774:     	str	xzr, [x22, #0x60]
100baf778:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf77c:     	ldr	x21, [x21, #0x388]
100baf780:     	mov	w1, #0x180              ; =384
100baf784:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100baf788:     	mov	x14, #0x0               ; =0
100baf78c:     	mov	x15, #0x0               ; =0
100baf790:     	mov	x26, #0x0               ; =0
100baf794:     	mov	x3, #0x0                ; =0
100baf798:     	mov	x5, #0x0                ; =0
100baf79c:     	mov	x6, #0x0                ; =0
100baf7a0:     	mov	x16, #0x0               ; =0
100baf7a4:     	mov	x0, #0x0                ; =0
100baf7a8:     	mov	x2, #0x0                ; =0
100baf7ac:     	stp	xzr, xzr, [x29, #-0xb0]
100baf7b0:     	stp	xzr, xzr, [x29, #-0xc0]
100baf7b4:     	mov	x4, #0x0                ; =0
100baf7b8:     	mov	x7, #0x0                ; =0
100baf7bc:     	mov	x17, #0x0               ; =0
100baf7c0:     	mov	x8, #0x0                ; =0
100baf7c4:     	stp	xzr, xzr, [x29, #-0xd0]
100baf7c8:     	stp	xzr, xzr, [x29, #-0x98]
100baf7cc:     	ldur	x22, [x29, #-0xd8]
100baf7d0:     	ldp	x10, x9, [x22, #0x60]
100baf7d4:     	stp	x9, x10, [sp, #0x158]
100baf7d8:     	ldr	x30, [x22, #0x70]
100baf7dc:     	stp	xzr, xzr, [x22, #0x68]
100baf7e0:     	str	xzr, [x22, #0x60]
100baf7e4:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf7e8:     	ldr	x21, [x21, #0x388]
100baf7ec:     	mov	w1, #0x185              ; =389
100baf7f0:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100baf7f4:     	mov	x14, #0x0               ; =0
100baf7f8:     	mov	x15, #0x0               ; =0
100baf7fc:     	mov	x26, #0x0               ; =0
100baf800:     	mov	x3, #0x0                ; =0
100baf804:     	mov	x5, #0x0                ; =0
100baf808:     	mov	x6, #0x0                ; =0
100baf80c:     	mov	x16, #0x0               ; =0
100baf810:     	mov	x0, #0x0                ; =0
100baf814:     	mov	x2, #0x0                ; =0
100baf818:     	stp	xzr, xzr, [x29, #-0xb0]
100baf81c:     	stp	xzr, xzr, [x29, #-0xc0]
100baf820:     	mov	x4, #0x0                ; =0
100baf824:     	mov	x7, #0x0                ; =0
100baf828:     	mov	x17, #0x0               ; =0
100baf82c:     	mov	x8, #0x0                ; =0
100baf830:     	stp	xzr, xzr, [x29, #-0xd0]
100baf834:     	stp	xzr, xzr, [x29, #-0x98]
100baf838:     	ldur	x22, [x29, #-0xd8]
100baf83c:     	ldp	x10, x9, [x22, #0x60]
100baf840:     	stp	x9, x10, [sp, #0x158]
100baf844:     	ldr	x30, [x22, #0x70]
100baf848:     	stp	xzr, xzr, [x22, #0x68]
100baf84c:     	str	xzr, [x22, #0x60]
100baf850:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf854:     	ldr	x21, [x21, #0x388]
100baf858:     	mov	w1, #0x189              ; =393
100baf85c:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100baf860:     	ldur	x8, [x29, #-0xd8]
100baf864:     	ldp	x10, x9, [x8, #0x60]
100baf868:     	stp	x9, x10, [sp, #0x158]
100baf86c:     	ldr	x21, [x8, #0x70]
100baf870:     	stp	xzr, xzr, [x8, #0x68]
100baf874:     	str	xzr, [x8, #0x60]
100baf878:     	ldr	x8, [x20]
100baf87c:     	subs	x8, x8, #0x1
100baf880:     	str	x8, [x20]
100baf884:     	b.ne	0x100baf898 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3164>
100baf888:     	ldr	x8, [x20, #0x8]
100baf88c:     	ldr	x8, [x8, #0x30]
100baf890:     	mov	x0, x20
100baf894:     	blr	x8
100baf898:     	mov	x14, #0x0               ; =0
100baf89c:     	mov	x15, #0x0               ; =0
100baf8a0:     	mov	x26, #0x0               ; =0
100baf8a4:     	mov	x3, #0x0                ; =0
100baf8a8:     	mov	x5, #0x0                ; =0
100baf8ac:     	mov	x6, #0x0                ; =0
100baf8b0:     	mov	x16, #0x0               ; =0
100baf8b4:     	mov	x0, #0x0                ; =0
100baf8b8:     	mov	x2, #0x0                ; =0
100baf8bc:     	stp	xzr, xzr, [x29, #-0xb0]
100baf8c0:     	stp	xzr, xzr, [x29, #-0xc0]
100baf8c4:     	mov	x4, #0x0                ; =0
100baf8c8:     	mov	x7, #0x0                ; =0
100baf8cc:     	mov	x17, #0x0               ; =0
100baf8d0:     	mov	x8, #0x0                ; =0
100baf8d4:     	stp	xzr, xzr, [x29, #-0xd0]
100baf8d8:     	stp	xzr, xzr, [x29, #-0x98]
100baf8dc:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf8e0:     	ldr	x20, [x20, #0x388]
100baf8e4:     	mov	w1, #0x185              ; =389
100baf8e8:     	b	0x100baf99c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3268>
100baf8ec:     	mov	w8, #0x18c              ; =396
100baf8f0:     	ldr	x9, [sp, #0x120]
100baf8f4:     	str	w8, [x9, #0x28]
100baf8f8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baf8fc:     	ldr	x2, [x8, #0x358]
100baf900:     	ldur	x0, [x29, #-0xd8]
100baf904:     	ldp	x1, x3, [x29, #-0x88]
100baf908:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100baf90c:     	mov	x21, x0
100baf910:     	cbnz	x0, 0x100baf9d8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x32a4>
100baf914:     	ldur	x8, [x29, #-0xd8]
100baf918:     	ldp	x10, x9, [x8, #0x60]
100baf91c:     	stp	x9, x10, [sp, #0x158]
100baf920:     	ldr	x21, [x8, #0x70]
100baf924:     	stp	xzr, xzr, [x8, #0x68]
100baf928:     	str	xzr, [x8, #0x60]
100baf92c:     	ldr	x8, [x20]
100baf930:     	subs	x8, x8, #0x1
100baf934:     	str	x8, [x20]
100baf938:     	b.ne	0x100baf94c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3218>
100baf93c:     	ldr	x8, [x20, #0x8]
100baf940:     	ldr	x8, [x8, #0x30]
100baf944:     	mov	x0, x20
100baf948:     	blr	x8
100baf94c:     	mov	x14, #0x0               ; =0
100baf950:     	mov	x15, #0x0               ; =0
100baf954:     	mov	x26, #0x0               ; =0
100baf958:     	mov	x3, #0x0                ; =0
100baf95c:     	mov	x5, #0x0                ; =0
100baf960:     	mov	x6, #0x0                ; =0
100baf964:     	mov	x16, #0x0               ; =0
100baf968:     	mov	x0, #0x0                ; =0
100baf96c:     	mov	x2, #0x0                ; =0
100baf970:     	stp	xzr, xzr, [x29, #-0xb0]
100baf974:     	stp	xzr, xzr, [x29, #-0xc0]
100baf978:     	mov	x4, #0x0                ; =0
100baf97c:     	mov	x7, #0x0                ; =0
100baf980:     	mov	x17, #0x0               ; =0
100baf984:     	mov	x8, #0x0                ; =0
100baf988:     	stp	xzr, xzr, [x29, #-0xd0]
100baf98c:     	stp	xzr, xzr, [x29, #-0x98]
100baf990:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baf994:     	ldr	x20, [x20, #0x388]
100baf998:     	mov	w1, #0x18c              ; =396
100baf99c:     	ldr	x9, [sp, #0x168]
100baf9a0:     	ldp	x10, x11, [sp, #0x130]
100baf9a4:     	ldp	x25, x27, [sp, #0x120]
100baf9a8:     	ldr	x23, [sp, #0x140]
100baf9ac:     	ldr	x12, [sp, #0x178]
100baf9b0:     	ldr	x13, [sp, #0x1b0]
100baf9b4:     	mov	x30, x21
100baf9b8:     	mov	x21, x20
100baf9bc:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100baf9c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100baf9c4:     	add	x8, x8, #0xf78
100baf9c8:     	ldr	x21, [x8, #0x50]
100baf9cc:     	ldr	x8, [x21]
100baf9d0:     	add	x8, x8, #0x1
100baf9d4:     	str	x8, [x21]
100baf9d8:     	mov	w8, #0x189              ; =393
100baf9dc:     	ldr	x9, [sp, #0x120]
100baf9e0:     	str	w8, [x9, #0x28]
100baf9e4:     	ldur	x9, [x29, #-0x80]
100baf9e8:     	ldp	x8, x0, [x29, #-0xe0]
100baf9ec:     	stp	x9, x8, [x29, #-0x78]
100baf9f0:     	stur	x21, [x29, #-0x68]
100baf9f4:     	sub	x2, x29, #0x78
100baf9f8:     	mov	x1, x20
100baf9fc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bafa00:     	stur	x0, [x29, #-0x98]
100bafa04:     	ldr	x8, [x20]
100bafa08:     	subs	x8, x8, #0x1
100bafa0c:     	str	x8, [x20]
100bafa10:     	b.eq	0x100bafb28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x33f4>
100bafa14:     	ldr	x8, [x21]
100bafa18:     	subs	x8, x8, #0x1
100bafa1c:     	str	x8, [x21]
100bafa20:     	b.eq	0x100bafb48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3414>
100bafa24:     	ldur	x8, [x29, #-0x98]
100bafa28:     	cbz	x8, 0x100bafb60 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x342c>
100bafa2c:     	ldur	x8, [x29, #-0x98]
100bafa30:     	cmp	x8, x28
100bafa34:     	b.eq	0x100bafc00 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x34cc>
100bafa38:     	mov	w8, #0x191              ; =401
100bafa3c:     	ldr	x9, [sp, #0x120]
100bafa40:     	str	w8, [x9, #0x28]
100bafa44:     	ldp	x1, x9, [x29, #-0x88]
100bafa48:     	ldur	x8, [x29, #-0x98]
100bafa4c:     	stp	x9, x8, [x29, #-0x78]
100bafa50:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bafa54:     	ldr	x2, [x8, #0x350]
100bafa58:     	sub	x3, x29, #0x78
100bafa5c:     	ldur	x0, [x29, #-0xd8]
100bafa60:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bafa64:     	mov	x8, x0
100bafa68:     	cbz	x0, 0x100bafd0c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x35d8>
100bafa6c:     	mov	x24, #0x0               ; =0
100bafa70:     	str	xzr, [sp, #0x198]
100bafa74:     	str	xzr, [sp, #0x150]
100bafa78:     	stur	xzr, [x29, #-0x100]
100bafa7c:     	str	xzr, [sp, #0x188]
100bafa80:     	str	xzr, [sp, #0x1b8]
100bafa84:     	mov	x26, #0x0               ; =0
100bafa88:     	stp	xzr, xzr, [x29, #-0xf8]
100bafa8c:     	mov	x9, #0x0                ; =0
100bafa90:     	stp	xzr, xzr, [x29, #-0xb8]
100bafa94:     	stur	xzr, [x29, #-0xc0]
100bafa98:     	str	xzr, [sp, #0x190]
100bafa9c:     	str	xzr, [sp, #0x180]
100bafaa0:     	str	xzr, [sp, #0x148]
100bafaa4:     	stur	xzr, [x29, #-0xa0]
100bafaa8:     	stp	xzr, xzr, [x29, #-0xd0]
100bafaac:     	stur	xzr, [x29, #-0x90]
100bafab0:     	b	0x100baf498 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d64>
100bafab4:     	ldr	x8, [x20, #0x8]
100bafab8:     	ldr	x8, [x8, #0x30]
100bafabc:     	mov	x0, x20
100bafac0:     	blr	x8
100bafac4:     	ldr	x8, [x21]
100bafac8:     	subs	x8, x8, #0x1
100bafacc:     	str	x8, [x21]
100bafad0:     	b.ne	0x100baf41c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ce8>
100bafad4:     	ldr	x8, [x21, #0x8]
100bafad8:     	ldr	x8, [x8, #0x30]
100bafadc:     	mov	x0, x21
100bafae0:     	blr	x8
100bafae4:     	ldur	x8, [x29, #-0x90]
100bafae8:     	cbnz	x8, 0x100baf424 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2cf0>
100bafaec:     	mov	x14, #0x0               ; =0
100bafaf0:     	mov	x15, #0x0               ; =0
100bafaf4:     	mov	x26, #0x0               ; =0
100bafaf8:     	mov	x3, #0x0                ; =0
100bafafc:     	mov	x5, #0x0                ; =0
100bafb00:     	mov	x6, #0x0                ; =0
100bafb04:     	mov	x16, #0x0               ; =0
100bafb08:     	mov	x0, #0x0                ; =0
100bafb0c:     	mov	x2, #0x0                ; =0
100bafb10:     	stp	xzr, xzr, [x29, #-0xb0]
100bafb14:     	stp	xzr, xzr, [x29, #-0xc0]
100bafb18:     	mov	x4, #0x0                ; =0
100bafb1c:     	mov	x7, #0x0                ; =0
100bafb20:     	mov	x17, #0x0               ; =0
100bafb24:     	b	0x100baf7c4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3090>
100bafb28:     	ldr	x8, [x20, #0x8]
100bafb2c:     	ldr	x8, [x8, #0x30]
100bafb30:     	mov	x0, x20
100bafb34:     	blr	x8
100bafb38:     	ldr	x8, [x21]
100bafb3c:     	subs	x8, x8, #0x1
100bafb40:     	str	x8, [x21]
100bafb44:     	b.ne	0x100bafa24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x32f0>
100bafb48:     	ldr	x8, [x21, #0x8]
100bafb4c:     	ldr	x8, [x8, #0x30]
100bafb50:     	mov	x0, x21
100bafb54:     	blr	x8
100bafb58:     	ldur	x8, [x29, #-0x98]
100bafb5c:     	cbnz	x8, 0x100bafa2c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x32f8>
100bafb60:     	mov	x14, #0x0               ; =0
100bafb64:     	mov	x15, #0x0               ; =0
100bafb68:     	mov	x26, #0x0               ; =0
100bafb6c:     	mov	x3, #0x0                ; =0
100bafb70:     	mov	x5, #0x0                ; =0
100bafb74:     	mov	x6, #0x0                ; =0
100bafb78:     	mov	x16, #0x0               ; =0
100bafb7c:     	mov	x0, #0x0                ; =0
100bafb80:     	mov	x2, #0x0                ; =0
100bafb84:     	stp	xzr, xzr, [x29, #-0xb0]
100bafb88:     	stp	xzr, xzr, [x29, #-0xc0]
100bafb8c:     	mov	x4, #0x0                ; =0
100bafb90:     	mov	x7, #0x0                ; =0
100bafb94:     	mov	x17, #0x0               ; =0
100bafb98:     	b	0x100baf830 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x30fc>
100bafb9c:     	mov	x14, #0x0               ; =0
100bafba0:     	mov	x15, #0x0               ; =0
100bafba4:     	mov	x26, #0x0               ; =0
100bafba8:     	mov	x3, #0x0                ; =0
100bafbac:     	mov	x5, #0x0                ; =0
100bafbb0:     	mov	x6, #0x0                ; =0
100bafbb4:     	mov	x16, #0x0               ; =0
100bafbb8:     	mov	x2, #0x0                ; =0
100bafbbc:     	stp	xzr, xzr, [x29, #-0xb0]
100bafbc0:     	stp	xzr, xzr, [x29, #-0xc0]
100bafbc4:     	mov	x4, #0x0                ; =0
100bafbc8:     	mov	x7, #0x0                ; =0
100bafbcc:     	mov	x17, #0x0               ; =0
100bafbd0:     	stp	xzr, xzr, [x29, #-0xd0]
100bafbd4:     	stur	xzr, [x29, #-0x98]
100bafbd8:     	ldur	x22, [x29, #-0xd8]
100bafbdc:     	ldp	x10, x9, [x22, #0x60]
100bafbe0:     	stp	x9, x10, [sp, #0x158]
100bafbe4:     	ldr	x30, [x22, #0x70]
100bafbe8:     	stp	xzr, xzr, [x22, #0x68]
100bafbec:     	str	xzr, [x22, #0x60]
100bafbf0:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bafbf4:     	ldr	x21, [x21, #0x388]
100bafbf8:     	mov	w1, #0x186              ; =390
100bafbfc:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100bafc00:     	mov	w8, #0x19c              ; =412
100bafc04:     	ldr	x9, [sp, #0x120]
100bafc08:     	str	w8, [x9, #0x28]
100bafc0c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bafc10:     	ldr	x2, [x8, #0x2a0]
100bafc14:     	ldur	x0, [x29, #-0xd8]
100bafc18:     	ldur	x1, [x29, #-0x88]
100bafc1c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bafc20:     	cbz	x0, 0x100bafd70 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x363c>
100bafc24:     	mov	x21, x0
100bafc28:     	ldr	x2, [x25, #0x5a8]
100bafc2c:     	ldur	x0, [x29, #-0xd8]
100bafc30:     	mov	x1, x21
100bafc34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bafc38:     	mov	x20, x0
100bafc3c:     	ldr	x8, [x21]
100bafc40:     	subs	x8, x8, #0x1
100bafc44:     	str	x8, [x21]
100bafc48:     	b.ne	0x100bafc5c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3528>
100bafc4c:     	ldr	x8, [x21, #0x8]
100bafc50:     	ldr	x8, [x8, #0x30]
100bafc54:     	mov	x0, x21
100bafc58:     	blr	x8
100bafc5c:     	cbz	x20, 0x100bafd90 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x365c>
100bafc60:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bafc64:     	ldr	x0, [x8, #0x5c0]
100bafc68:     	ldur	x1, [x29, #-0xe0]
100bafc6c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100bafc70:     	cmp	w0, #0x1
100bafc74:     	b.eq	0x100bafe04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x36d0>
100bafc78:     	cmn	w0, #0x1
100bafc7c:     	b.ne	0x100bafec0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x378c>
100bafc80:     	ldur	x8, [x29, #-0xd8]
100bafc84:     	ldp	x10, x9, [x8, #0x60]
100bafc88:     	stp	x9, x10, [sp, #0x158]
100bafc8c:     	ldr	x21, [x8, #0x70]
100bafc90:     	stp	xzr, xzr, [x8, #0x68]
100bafc94:     	str	xzr, [x8, #0x60]
100bafc98:     	ldr	x8, [x20]
100bafc9c:     	subs	x8, x8, #0x1
100bafca0:     	str	x8, [x20]
100bafca4:     	b.ne	0x100bafcb8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3584>
100bafca8:     	ldr	x8, [x20, #0x8]
100bafcac:     	ldr	x8, [x8, #0x30]
100bafcb0:     	mov	x0, x20
100bafcb4:     	blr	x8
100bafcb8:     	mov	x14, #0x0               ; =0
100bafcbc:     	mov	x15, #0x0               ; =0
100bafcc0:     	mov	x26, #0x0               ; =0
100bafcc4:     	mov	x3, #0x0                ; =0
100bafcc8:     	mov	x5, #0x0                ; =0
100bafccc:     	mov	x6, #0x0                ; =0
100bafcd0:     	mov	x16, #0x0               ; =0
100bafcd4:     	mov	x0, #0x0                ; =0
100bafcd8:     	mov	x2, #0x0                ; =0
100bafcdc:     	stp	xzr, xzr, [x29, #-0xb0]
100bafce0:     	stp	xzr, xzr, [x29, #-0xc0]
100bafce4:     	mov	x4, #0x0                ; =0
100bafce8:     	mov	x7, #0x0                ; =0
100bafcec:     	mov	x17, #0x0               ; =0
100bafcf0:     	mov	x8, #0x0                ; =0
100bafcf4:     	stp	xzr, xzr, [x29, #-0xd0]
100bafcf8:     	stur	xzr, [x29, #-0x90]
100bafcfc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bafd00:     	ldr	x9, [x9, #0x388]
100bafd04:     	mov	w1, #0x194              ; =404
100bafd08:     	b	0x100bafeb4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3780>
100bafd0c:     	mov	x14, #0x0               ; =0
100bafd10:     	mov	x15, #0x0               ; =0
100bafd14:     	mov	x26, #0x0               ; =0
100bafd18:     	mov	x3, #0x0                ; =0
100bafd1c:     	mov	x5, #0x0                ; =0
100bafd20:     	mov	x6, #0x0                ; =0
100bafd24:     	mov	x16, #0x0               ; =0
100bafd28:     	mov	x2, #0x0                ; =0
100bafd2c:     	stp	xzr, xzr, [x29, #-0xb0]
100bafd30:     	stp	xzr, xzr, [x29, #-0xc0]
100bafd34:     	mov	x4, #0x0                ; =0
100bafd38:     	mov	x7, #0x0                ; =0
100bafd3c:     	mov	x17, #0x0               ; =0
100bafd40:     	stp	xzr, xzr, [x29, #-0xd0]
100bafd44:     	stur	xzr, [x29, #-0x90]
100bafd48:     	ldur	x22, [x29, #-0xd8]
100bafd4c:     	ldp	x10, x9, [x22, #0x60]
100bafd50:     	stp	x9, x10, [sp, #0x158]
100bafd54:     	ldr	x30, [x22, #0x70]
100bafd58:     	stp	xzr, xzr, [x22, #0x68]
100bafd5c:     	str	xzr, [x22, #0x60]
100bafd60:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bafd64:     	ldr	x21, [x21, #0x388]
100bafd68:     	mov	w1, #0x191              ; =401
100bafd6c:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100bafd70:     	mov	x14, #0x0               ; =0
100bafd74:     	mov	x15, #0x0               ; =0
100bafd78:     	mov	x26, #0x0               ; =0
100bafd7c:     	mov	x3, #0x0                ; =0
100bafd80:     	mov	x5, #0x0                ; =0
100bafd84:     	mov	x6, #0x0                ; =0
100bafd88:     	mov	x16, #0x0               ; =0
100bafd8c:     	b	0x100bafdb0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x367c>
100bafd90:     	mov	x14, #0x0               ; =0
100bafd94:     	mov	x15, #0x0               ; =0
100bafd98:     	mov	x26, #0x0               ; =0
100bafd9c:     	mov	x3, #0x0                ; =0
100bafda0:     	mov	x5, #0x0                ; =0
100bafda4:     	mov	x6, #0x0                ; =0
100bafda8:     	mov	x16, #0x0               ; =0
100bafdac:     	mov	x0, #0x0                ; =0
100bafdb0:     	mov	x2, #0x0                ; =0
100bafdb4:     	stp	xzr, xzr, [x29, #-0xb0]
100bafdb8:     	stp	xzr, xzr, [x29, #-0xc0]
100bafdbc:     	mov	x4, #0x0                ; =0
100bafdc0:     	mov	x7, #0x0                ; =0
100bafdc4:     	mov	x17, #0x0               ; =0
100bafdc8:     	mov	x8, #0x0                ; =0
100bafdcc:     	stp	xzr, xzr, [x29, #-0xd0]
100bafdd0:     	stur	xzr, [x29, #-0x90]
100bafdd4:     	ldur	x22, [x29, #-0xd8]
100bafdd8:     	ldp	x10, x9, [x22, #0x60]
100bafddc:     	stp	x9, x10, [sp, #0x158]
100bafde0:     	ldr	x30, [x22, #0x70]
100bafde4:     	stp	xzr, xzr, [x22, #0x68]
100bafde8:     	str	xzr, [x22, #0x60]
100bafdec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bafdf0:     	ldr	x9, [x9, #0x388]
100bafdf4:     	mov	w1, #0x19c              ; =412
100bafdf8:     	stur	x9, [x29, #-0x98]
100bafdfc:     	mov	x21, x9
100bafe00:     	b	0x100baf20c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2ad8>
100bafe04:     	mov	w8, #0x19f              ; =415
100bafe08:     	ldr	x9, [sp, #0x120]
100bafe0c:     	str	w8, [x9, #0x28]
100bafe10:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bafe14:     	ldr	x2, [x8, #0x358]
100bafe18:     	ldur	x0, [x29, #-0xd8]
100bafe1c:     	ldp	x1, x3, [x29, #-0x88]
100bafe20:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bafe24:     	mov	x23, x0
100bafe28:     	cbnz	x0, 0x100bafed8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x37a4>
100bafe2c:     	ldur	x8, [x29, #-0xd8]
100bafe30:     	ldp	x10, x9, [x8, #0x60]
100bafe34:     	stp	x9, x10, [sp, #0x158]
100bafe38:     	ldr	x21, [x8, #0x70]
100bafe3c:     	stp	xzr, xzr, [x8, #0x68]
100bafe40:     	str	xzr, [x8, #0x60]
100bafe44:     	ldr	x8, [x20]
100bafe48:     	subs	x8, x8, #0x1
100bafe4c:     	str	x8, [x20]
100bafe50:     	b.ne	0x100bafe64 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3730>
100bafe54:     	ldr	x8, [x20, #0x8]
100bafe58:     	ldr	x8, [x8, #0x30]
100bafe5c:     	mov	x0, x20
100bafe60:     	blr	x8
100bafe64:     	mov	x14, #0x0               ; =0
100bafe68:     	mov	x15, #0x0               ; =0
100bafe6c:     	mov	x26, #0x0               ; =0
100bafe70:     	mov	x3, #0x0                ; =0
100bafe74:     	mov	x5, #0x0                ; =0
100bafe78:     	mov	x6, #0x0                ; =0
100bafe7c:     	mov	x16, #0x0               ; =0
100bafe80:     	mov	x0, #0x0                ; =0
100bafe84:     	mov	x2, #0x0                ; =0
100bafe88:     	stp	xzr, xzr, [x29, #-0xb0]
100bafe8c:     	stp	xzr, xzr, [x29, #-0xc0]
100bafe90:     	mov	x4, #0x0                ; =0
100bafe94:     	mov	x7, #0x0                ; =0
100bafe98:     	mov	x17, #0x0               ; =0
100bafe9c:     	mov	x8, #0x0                ; =0
100bafea0:     	stp	xzr, xzr, [x29, #-0xd0]
100bafea4:     	stur	xzr, [x29, #-0x90]
100bafea8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bafeac:     	ldr	x9, [x9, #0x388]
100bafeb0:     	mov	w1, #0x19f              ; =415
100bafeb4:     	stur	x9, [x29, #-0x98]
100bafeb8:     	mov	x20, x9
100bafebc:     	b	0x100baf99c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3268>
100bafec0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bafec4:     	add	x8, x8, #0xf78
100bafec8:     	ldr	x23, [x8, #0x50]
100bafecc:     	ldr	x8, [x23]
100bafed0:     	add	x8, x8, #0x1
100bafed4:     	str	x8, [x23]
100bafed8:     	mov	w8, #0x19c              ; =412
100bafedc:     	ldr	x9, [sp, #0x120]
100bafee0:     	str	w8, [x9, #0x28]
100bafee4:     	ldur	x9, [x29, #-0x80]
100bafee8:     	ldp	x8, x0, [x29, #-0xe0]
100bafeec:     	stp	x9, x8, [x29, #-0x78]
100bafef0:     	stur	x23, [x29, #-0x68]
100bafef4:     	sub	x2, x29, #0x78
100bafef8:     	mov	x1, x20
100bafefc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100baff00:     	stur	x0, [x29, #-0xd0]
100baff04:     	ldr	x8, [x20]
100baff08:     	subs	x8, x8, #0x1
100baff0c:     	str	x8, [x20]
100baff10:     	b.eq	0x100baffc4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3890>
100baff14:     	ldr	x8, [x23]
100baff18:     	subs	x8, x8, #0x1
100baff1c:     	str	x8, [x23]
100baff20:     	b.eq	0x100baffe4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x38b0>
100baff24:     	ldur	x8, [x29, #-0xd0]
100baff28:     	cbz	x8, 0x100bafffc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x38c8>
100baff2c:     	ldur	x8, [x29, #-0xd0]
100baff30:     	cmp	x8, x28
100baff34:     	b.eq	0x100bb0038 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3904>
100baff38:     	mov	w8, #0x1a3              ; =419
100baff3c:     	ldr	x9, [sp, #0x120]
100baff40:     	str	w8, [x9, #0x28]
100baff44:     	ldp	x1, x9, [x29, #-0x88]
100baff48:     	ldp	x0, x8, [x29, #-0xd8]
100baff4c:     	stp	x9, x8, [x29, #-0x78]
100baff50:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100baff54:     	ldr	x2, [x8, #0x350]
100baff58:     	sub	x3, x29, #0x78
100baff5c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100baff60:     	mov	x8, x0
100baff64:     	cbz	x0, 0x100bb0144 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3a10>
100baff68:     	mov	x24, #0x0               ; =0
100baff6c:     	str	xzr, [sp, #0x198]
100baff70:     	str	xzr, [sp, #0x150]
100baff74:     	stur	xzr, [x29, #-0x100]
100baff78:     	str	xzr, [sp, #0x188]
100baff7c:     	str	xzr, [sp, #0x1b8]
100baff80:     	mov	x26, #0x0               ; =0
100baff84:     	stp	xzr, xzr, [x29, #-0xf8]
100baff88:     	mov	x9, #0x0                ; =0
100baff8c:     	stp	xzr, xzr, [x29, #-0xb8]
100baff90:     	stur	xzr, [x29, #-0xc0]
100baff94:     	str	xzr, [sp, #0x190]
100baff98:     	str	xzr, [sp, #0x180]
100baff9c:     	str	xzr, [sp, #0x148]
100baffa0:     	stur	xzr, [x29, #-0xa0]
100baffa4:     	stur	xzr, [x29, #-0xc8]
100baffa8:     	stur	xzr, [x29, #-0x90]
100baffac:     	mov	x0, x8
100baffb0:     	ldr	x8, [x8]
100baffb4:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100baffb8:     	ldr	x10, [x10, #0x388]
100baffbc:     	stur	x10, [x29, #-0x98]
100baffc0:     	b	0x100baf4a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d74>
100baffc4:     	ldr	x8, [x20, #0x8]
100baffc8:     	ldr	x8, [x8, #0x30]
100baffcc:     	mov	x0, x20
100baffd0:     	blr	x8
100baffd4:     	ldr	x8, [x23]
100baffd8:     	subs	x8, x8, #0x1
100baffdc:     	str	x8, [x23]
100baffe0:     	b.ne	0x100baff24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x37f0>
100baffe4:     	ldr	x8, [x23, #0x8]
100baffe8:     	ldr	x8, [x8, #0x30]
100baffec:     	mov	x0, x23
100bafff0:     	blr	x8
100bafff4:     	ldur	x8, [x29, #-0xd0]
100bafff8:     	cbnz	x8, 0x100baff2c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x37f8>
100bafffc:     	mov	x14, #0x0               ; =0
100bb0000:     	mov	x15, #0x0               ; =0
100bb0004:     	mov	x26, #0x0               ; =0
100bb0008:     	mov	x3, #0x0                ; =0
100bb000c:     	mov	x5, #0x0                ; =0
100bb0010:     	mov	x6, #0x0                ; =0
100bb0014:     	mov	x16, #0x0               ; =0
100bb0018:     	mov	x0, #0x0                ; =0
100bb001c:     	mov	x2, #0x0                ; =0
100bb0020:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0024:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0028:     	mov	x4, #0x0                ; =0
100bb002c:     	mov	x7, #0x0                ; =0
100bb0030:     	mov	x17, #0x0               ; =0
100bb0034:     	b	0x100bafdcc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3698>
100bb0038:     	mov	w8, #0x1a6              ; =422
100bb003c:     	ldr	x9, [sp, #0x120]
100bb0040:     	str	w8, [x9, #0x28]
100bb0044:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0048:     	ldr	x2, [x8, #0x2a8]
100bb004c:     	ldur	x0, [x29, #-0xd8]
100bb0050:     	ldur	x1, [x29, #-0x88]
100bb0054:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb0058:     	cbz	x0, 0x100bb01a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3a74>
100bb005c:     	mov	x20, x0
100bb0060:     	ldr	x2, [x25, #0x5a8]
100bb0064:     	ldur	x0, [x29, #-0xd8]
100bb0068:     	mov	x1, x20
100bb006c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb0070:     	mov	x21, x0
100bb0074:     	ldr	x8, [x20]
100bb0078:     	subs	x8, x8, #0x1
100bb007c:     	str	x8, [x20]
100bb0080:     	b.ne	0x100bb0094 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3960>
100bb0084:     	ldr	x8, [x20, #0x8]
100bb0088:     	ldr	x8, [x8, #0x30]
100bb008c:     	mov	x0, x20
100bb0090:     	blr	x8
100bb0094:     	cbz	x21, 0x100bb01c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3a94>
100bb0098:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb009c:     	ldr	x0, [x8, #0x5c8]
100bb00a0:     	ldur	x1, [x29, #-0xe0]
100bb00a4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100bb00a8:     	cmp	w0, #0x1
100bb00ac:     	b.eq	0x100bb02d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3ba0>
100bb00b0:     	cmn	w0, #0x1
100bb00b4:     	b.ne	0x100bb023c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3b08>
100bb00b8:     	ldur	x8, [x29, #-0xd8]
100bb00bc:     	ldp	x10, x9, [x8, #0x60]
100bb00c0:     	stp	x9, x10, [sp, #0x158]
100bb00c4:     	ldr	x20, [x8, #0x70]
100bb00c8:     	stp	xzr, xzr, [x8, #0x68]
100bb00cc:     	str	xzr, [x8, #0x60]
100bb00d0:     	ldr	x8, [x21]
100bb00d4:     	subs	x8, x8, #0x1
100bb00d8:     	str	x8, [x21]
100bb00dc:     	b.ne	0x100bb00f0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x39bc>
100bb00e0:     	ldr	x8, [x21, #0x8]
100bb00e4:     	ldr	x8, [x8, #0x30]
100bb00e8:     	mov	x0, x21
100bb00ec:     	blr	x8
100bb00f0:     	mov	x14, #0x0               ; =0
100bb00f4:     	mov	x15, #0x0               ; =0
100bb00f8:     	mov	x26, #0x0               ; =0
100bb00fc:     	mov	x3, #0x0                ; =0
100bb0100:     	mov	x5, #0x0                ; =0
100bb0104:     	mov	x6, #0x0                ; =0
100bb0108:     	mov	x16, #0x0               ; =0
100bb010c:     	mov	x0, #0x0                ; =0
100bb0110:     	mov	x2, #0x0                ; =0
100bb0114:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0118:     	stp	xzr, xzr, [x29, #-0xc0]
100bb011c:     	mov	x4, #0x0                ; =0
100bb0120:     	mov	x7, #0x0                ; =0
100bb0124:     	mov	x17, #0x0               ; =0
100bb0128:     	mov	x8, #0x0                ; =0
100bb012c:     	stur	xzr, [x29, #-0xc8]
100bb0130:     	stur	xzr, [x29, #-0x90]
100bb0134:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0138:     	ldr	x9, [x9, #0x388]
100bb013c:     	mov	w1, #0x1ab              ; =427
100bb0140:     	b	0x100bb0500 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3dcc>
100bb0144:     	mov	x14, #0x0               ; =0
100bb0148:     	mov	x15, #0x0               ; =0
100bb014c:     	mov	x26, #0x0               ; =0
100bb0150:     	mov	x3, #0x0                ; =0
100bb0154:     	mov	x5, #0x0                ; =0
100bb0158:     	mov	x6, #0x0                ; =0
100bb015c:     	mov	x16, #0x0               ; =0
100bb0160:     	mov	x2, #0x0                ; =0
100bb0164:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0168:     	stp	xzr, xzr, [x29, #-0xc0]
100bb016c:     	mov	x4, #0x0                ; =0
100bb0170:     	mov	x7, #0x0                ; =0
100bb0174:     	mov	x17, #0x0               ; =0
100bb0178:     	stur	xzr, [x29, #-0xc8]
100bb017c:     	stur	xzr, [x29, #-0x90]
100bb0180:     	ldur	x22, [x29, #-0xd8]
100bb0184:     	ldp	x10, x9, [x22, #0x60]
100bb0188:     	stp	x9, x10, [sp, #0x158]
100bb018c:     	ldr	x30, [x22, #0x70]
100bb0190:     	stp	xzr, xzr, [x22, #0x68]
100bb0194:     	str	xzr, [x22, #0x60]
100bb0198:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb019c:     	ldr	x9, [x9, #0x388]
100bb01a0:     	mov	w1, #0x1a3              ; =419
100bb01a4:     	b	0x100bafdf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x36c4>
100bb01a8:     	mov	x14, #0x0               ; =0
100bb01ac:     	mov	x15, #0x0               ; =0
100bb01b0:     	mov	x26, #0x0               ; =0
100bb01b4:     	mov	x3, #0x0                ; =0
100bb01b8:     	mov	x5, #0x0                ; =0
100bb01bc:     	mov	x6, #0x0                ; =0
100bb01c0:     	mov	x16, #0x0               ; =0
100bb01c4:     	b	0x100bb01e8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3ab4>
100bb01c8:     	mov	x14, #0x0               ; =0
100bb01cc:     	mov	x15, #0x0               ; =0
100bb01d0:     	mov	x26, #0x0               ; =0
100bb01d4:     	mov	x3, #0x0                ; =0
100bb01d8:     	mov	x5, #0x0                ; =0
100bb01dc:     	mov	x6, #0x0                ; =0
100bb01e0:     	mov	x16, #0x0               ; =0
100bb01e4:     	mov	x0, #0x0                ; =0
100bb01e8:     	mov	x2, #0x0                ; =0
100bb01ec:     	stp	xzr, xzr, [x29, #-0xb0]
100bb01f0:     	stp	xzr, xzr, [x29, #-0xc0]
100bb01f4:     	mov	x4, #0x0                ; =0
100bb01f8:     	mov	x7, #0x0                ; =0
100bb01fc:     	mov	x17, #0x0               ; =0
100bb0200:     	mov	x8, #0x0                ; =0
100bb0204:     	stur	xzr, [x29, #-0xc8]
100bb0208:     	stur	xzr, [x29, #-0x90]
100bb020c:     	ldur	x22, [x29, #-0xd8]
100bb0210:     	ldp	x10, x9, [x22, #0x60]
100bb0214:     	stp	x9, x10, [sp, #0x158]
100bb0218:     	ldr	x30, [x22, #0x70]
100bb021c:     	stp	xzr, xzr, [x22, #0x68]
100bb0220:     	str	xzr, [x22, #0x60]
100bb0224:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0228:     	ldr	x9, [x9, #0x388]
100bb022c:     	mov	w1, #0x1a6              ; =422
100bb0230:     	stur	x9, [x29, #-0x98]
100bb0234:     	stur	x9, [x29, #-0xd0]
100bb0238:     	b	0x100bafdfc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x36c8>
100bb023c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0240:     	ldr	x2, [x8, #0x5d0]
100bb0244:     	ldp	x1, x0, [x29, #-0xe0]
100bb0248:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb024c:     	cbz	x0, 0x100bb03ec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3cb8>
100bb0250:     	mov	x23, x0
100bb0254:     	mov	w8, #0x1b0              ; =432
100bb0258:     	ldr	x9, [sp, #0x120]
100bb025c:     	str	w8, [x9, #0x28]
100bb0260:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0264:     	ldr	x2, [x8, #0x5d8]
100bb0268:     	ldur	x0, [x29, #-0xd8]
100bb026c:     	mov	x1, x23
100bb0270:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100bb0274:     	mov	x20, x0
100bb0278:     	ldr	x8, [x23]
100bb027c:     	subs	x8, x8, #0x1
100bb0280:     	str	x8, [x23]
100bb0284:     	b.ne	0x100bb0298 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3b64>
100bb0288:     	ldr	x8, [x23, #0x8]
100bb028c:     	ldr	x8, [x8, #0x30]
100bb0290:     	mov	x0, x23
100bb0294:     	blr	x8
100bb0298:     	cbz	x20, 0x100bb03ec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3cb8>
100bb029c:     	mov	x0, x20
100bb02a0:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100bb02a4:     	cmn	w0, #0x1
100bb02a8:     	b.eq	0x100bb0698 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3f64>
100bb02ac:     	mov	x23, x0
100bb02b0:     	ldr	x8, [x20]
100bb02b4:     	subs	x8, x8, #0x1
100bb02b8:     	str	x8, [x20]
100bb02bc:     	b.ne	0x100bb02d0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3b9c>
100bb02c0:     	ldr	x8, [x20, #0x8]
100bb02c4:     	ldr	x8, [x8, #0x30]
100bb02c8:     	mov	x0, x20
100bb02cc:     	blr	x8
100bb02d0:     	cbz	w23, 0x100bb07c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4094>
100bb02d4:     	mov	w8, #0x1a9              ; =425
100bb02d8:     	ldr	x9, [sp, #0x120]
100bb02dc:     	str	w8, [x9, #0x28]
100bb02e0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb02e4:     	ldr	x2, [x8, #0x358]
100bb02e8:     	ldur	x0, [x29, #-0xd8]
100bb02ec:     	ldp	x1, x3, [x29, #-0x88]
100bb02f0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb02f4:     	mov	x23, x0
100bb02f8:     	cbz	x0, 0x100bb0478 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3d44>
100bb02fc:     	mov	w8, #0x1a6              ; =422
100bb0300:     	ldr	x9, [sp, #0x120]
100bb0304:     	str	w8, [x9, #0x28]
100bb0308:     	ldur	x9, [x29, #-0x80]
100bb030c:     	ldp	x8, x0, [x29, #-0xe0]
100bb0310:     	stp	x9, x8, [x29, #-0x78]
100bb0314:     	stur	x23, [x29, #-0x68]
100bb0318:     	sub	x2, x29, #0x78
100bb031c:     	mov	x1, x21
100bb0320:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb0324:     	stur	x0, [x29, #-0xc8]
100bb0328:     	ldr	x8, [x21]
100bb032c:     	subs	x8, x8, #0x1
100bb0330:     	str	x8, [x21]
100bb0334:     	b.eq	0x100bb052c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3df8>
100bb0338:     	ldr	x8, [x23]
100bb033c:     	subs	x8, x8, #0x1
100bb0340:     	str	x8, [x23]
100bb0344:     	b.eq	0x100bb054c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3e18>
100bb0348:     	ldur	x8, [x29, #-0xc8]
100bb034c:     	cbz	x8, 0x100bb0564 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3e30>
100bb0350:     	ldur	x8, [x29, #-0xc8]
100bb0354:     	cmp	x8, x28
100bb0358:     	b.eq	0x100bb05a0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3e6c>
100bb035c:     	mov	w8, #0x1b5              ; =437
100bb0360:     	ldr	x9, [sp, #0x120]
100bb0364:     	str	w8, [x9, #0x28]
100bb0368:     	ldp	x1, x9, [x29, #-0x88]
100bb036c:     	ldur	x8, [x29, #-0xc8]
100bb0370:     	stp	x9, x8, [x29, #-0x78]
100bb0374:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0378:     	ldr	x2, [x8, #0x350]
100bb037c:     	sub	x3, x29, #0x78
100bb0380:     	ldur	x0, [x29, #-0xd8]
100bb0384:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb0388:     	mov	x8, x0
100bb038c:     	cbz	x0, 0x100bb0768 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4034>
100bb0390:     	mov	x24, #0x0               ; =0
100bb0394:     	str	xzr, [sp, #0x198]
100bb0398:     	str	xzr, [sp, #0x150]
100bb039c:     	stur	xzr, [x29, #-0x100]
100bb03a0:     	str	xzr, [sp, #0x188]
100bb03a4:     	str	xzr, [sp, #0x1b8]
100bb03a8:     	mov	x26, #0x0               ; =0
100bb03ac:     	stp	xzr, xzr, [x29, #-0xf8]
100bb03b0:     	mov	x9, #0x0                ; =0
100bb03b4:     	stp	xzr, xzr, [x29, #-0xb8]
100bb03b8:     	stur	xzr, [x29, #-0xc0]
100bb03bc:     	str	xzr, [sp, #0x190]
100bb03c0:     	str	xzr, [sp, #0x180]
100bb03c4:     	str	xzr, [sp, #0x148]
100bb03c8:     	stur	xzr, [x29, #-0xa0]
100bb03cc:     	stur	xzr, [x29, #-0x90]
100bb03d0:     	mov	x0, x8
100bb03d4:     	ldr	x8, [x8]
100bb03d8:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb03dc:     	ldr	x10, [x10, #0x388]
100bb03e0:     	stur	x10, [x29, #-0x98]
100bb03e4:     	stur	x10, [x29, #-0xd0]
100bb03e8:     	b	0x100baf4a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d74>
100bb03ec:     	ldur	x8, [x29, #-0xd8]
100bb03f0:     	ldp	x10, x9, [x8, #0x60]
100bb03f4:     	stp	x9, x10, [sp, #0x158]
100bb03f8:     	ldr	x20, [x8, #0x70]
100bb03fc:     	stp	xzr, xzr, [x8, #0x68]
100bb0400:     	str	xzr, [x8, #0x60]
100bb0404:     	ldr	x8, [x21]
100bb0408:     	subs	x8, x8, #0x1
100bb040c:     	str	x8, [x21]
100bb0410:     	b.ne	0x100bb0424 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3cf0>
100bb0414:     	ldr	x8, [x21, #0x8]
100bb0418:     	ldr	x8, [x8, #0x30]
100bb041c:     	mov	x0, x21
100bb0420:     	blr	x8
100bb0424:     	mov	x14, #0x0               ; =0
100bb0428:     	mov	x15, #0x0               ; =0
100bb042c:     	mov	x26, #0x0               ; =0
100bb0430:     	mov	x3, #0x0                ; =0
100bb0434:     	mov	x5, #0x0                ; =0
100bb0438:     	mov	x6, #0x0                ; =0
100bb043c:     	mov	x16, #0x0               ; =0
100bb0440:     	mov	x0, #0x0                ; =0
100bb0444:     	mov	x2, #0x0                ; =0
100bb0448:     	stp	xzr, xzr, [x29, #-0xb0]
100bb044c:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0450:     	mov	x4, #0x0                ; =0
100bb0454:     	mov	x7, #0x0                ; =0
100bb0458:     	mov	x17, #0x0               ; =0
100bb045c:     	mov	x8, #0x0                ; =0
100bb0460:     	stur	xzr, [x29, #-0xc8]
100bb0464:     	stur	xzr, [x29, #-0x90]
100bb0468:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb046c:     	ldr	x9, [x9, #0x388]
100bb0470:     	mov	w1, #0x1b0              ; =432
100bb0474:     	b	0x100bb0500 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3dcc>
100bb0478:     	ldur	x8, [x29, #-0xd8]
100bb047c:     	ldp	x10, x9, [x8, #0x60]
100bb0480:     	stp	x9, x10, [sp, #0x158]
100bb0484:     	ldr	x20, [x8, #0x70]
100bb0488:     	stp	xzr, xzr, [x8, #0x68]
100bb048c:     	str	xzr, [x8, #0x60]
100bb0490:     	ldr	x8, [x21]
100bb0494:     	subs	x8, x8, #0x1
100bb0498:     	str	x8, [x21]
100bb049c:     	b.ne	0x100bb04b0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3d7c>
100bb04a0:     	ldr	x8, [x21, #0x8]
100bb04a4:     	ldr	x8, [x8, #0x30]
100bb04a8:     	mov	x0, x21
100bb04ac:     	blr	x8
100bb04b0:     	mov	x14, #0x0               ; =0
100bb04b4:     	mov	x15, #0x0               ; =0
100bb04b8:     	mov	x26, #0x0               ; =0
100bb04bc:     	mov	x3, #0x0                ; =0
100bb04c0:     	mov	x5, #0x0                ; =0
100bb04c4:     	mov	x6, #0x0                ; =0
100bb04c8:     	mov	x16, #0x0               ; =0
100bb04cc:     	mov	x0, #0x0                ; =0
100bb04d0:     	mov	x2, #0x0                ; =0
100bb04d4:     	stp	xzr, xzr, [x29, #-0xb0]
100bb04d8:     	stp	xzr, xzr, [x29, #-0xc0]
100bb04dc:     	mov	x4, #0x0                ; =0
100bb04e0:     	mov	x7, #0x0                ; =0
100bb04e4:     	mov	x17, #0x0               ; =0
100bb04e8:     	mov	x8, #0x0                ; =0
100bb04ec:     	stur	xzr, [x29, #-0xc8]
100bb04f0:     	stur	xzr, [x29, #-0x90]
100bb04f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb04f8:     	ldr	x9, [x9, #0x388]
100bb04fc:     	mov	w1, #0x1a9              ; =425
100bb0500:     	stur	x9, [x29, #-0x98]
100bb0504:     	stur	x9, [x29, #-0xd0]
100bb0508:     	mov	x21, x9
100bb050c:     	ldr	x9, [sp, #0x168]
100bb0510:     	ldp	x10, x11, [sp, #0x130]
100bb0514:     	ldp	x25, x27, [sp, #0x120]
100bb0518:     	ldr	x23, [sp, #0x140]
100bb051c:     	ldr	x12, [sp, #0x178]
100bb0520:     	ldr	x13, [sp, #0x1b0]
100bb0524:     	mov	x30, x20
100bb0528:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb052c:     	ldr	x8, [x21, #0x8]
100bb0530:     	ldr	x8, [x8, #0x30]
100bb0534:     	mov	x0, x21
100bb0538:     	blr	x8
100bb053c:     	ldr	x8, [x23]
100bb0540:     	subs	x8, x8, #0x1
100bb0544:     	str	x8, [x23]
100bb0548:     	b.ne	0x100bb0348 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3c14>
100bb054c:     	ldr	x8, [x23, #0x8]
100bb0550:     	ldr	x8, [x8, #0x30]
100bb0554:     	mov	x0, x23
100bb0558:     	blr	x8
100bb055c:     	ldur	x8, [x29, #-0xc8]
100bb0560:     	cbnz	x8, 0x100bb0350 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3c1c>
100bb0564:     	mov	x14, #0x0               ; =0
100bb0568:     	mov	x15, #0x0               ; =0
100bb056c:     	mov	x26, #0x0               ; =0
100bb0570:     	mov	x3, #0x0                ; =0
100bb0574:     	mov	x5, #0x0                ; =0
100bb0578:     	mov	x6, #0x0                ; =0
100bb057c:     	mov	x16, #0x0               ; =0
100bb0580:     	mov	x0, #0x0                ; =0
100bb0584:     	mov	x2, #0x0                ; =0
100bb0588:     	stp	xzr, xzr, [x29, #-0xb0]
100bb058c:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0590:     	mov	x4, #0x0                ; =0
100bb0594:     	mov	x7, #0x0                ; =0
100bb0598:     	mov	x17, #0x0               ; =0
100bb059c:     	b	0x100bb0204 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3ad0>
100bb05a0:     	mov	w8, #0x1b8              ; =440
100bb05a4:     	ldr	x9, [sp, #0x120]
100bb05a8:     	str	w8, [x9, #0x28]
100bb05ac:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb05b0:     	ldr	x2, [x8, #0x2c0]
100bb05b4:     	ldur	x0, [x29, #-0xd8]
100bb05b8:     	ldur	x1, [x29, #-0x88]
100bb05bc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb05c0:     	stur	x0, [x29, #-0xa0]
100bb05c4:     	cbz	x0, 0x100bb07e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x40b0>
100bb05c8:     	ldur	x8, [x29, #-0xa0]
100bb05cc:     	cmp	x8, x28
100bb05d0:     	b.eq	0x100bb084c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4118>
100bb05d4:     	mov	w8, #0x1ba              ; =442
100bb05d8:     	ldr	x9, [sp, #0x120]
100bb05dc:     	str	w8, [x9, #0x28]
100bb05e0:     	ldur	x9, [x29, #-0x80]
100bb05e4:     	ldp	x8, x0, [x29, #-0xe0]
100bb05e8:     	stp	x9, x8, [x29, #-0x78]
100bb05ec:     	ldr	x2, [x25, #0x5a8]
100bb05f0:     	sub	x3, x29, #0x78
100bb05f4:     	ldur	x1, [x29, #-0xa0]
100bb05f8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb05fc:     	str	x0, [sp, #0x148]
100bb0600:     	cbz	x0, 0x100bb0854 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4120>
100bb0604:     	ldr	x8, [sp, #0x148]
100bb0608:     	cmp	x8, x28
100bb060c:     	b.eq	0x100bb08dc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x41a8>
100bb0610:     	mov	w8, #0x1bf              ; =447
100bb0614:     	ldr	x9, [sp, #0x120]
100bb0618:     	str	w8, [x9, #0x28]
100bb061c:     	ldp	x1, x9, [x29, #-0x88]
100bb0620:     	ldr	x8, [sp, #0x148]
100bb0624:     	stp	x9, x8, [x29, #-0x78]
100bb0628:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb062c:     	ldr	x2, [x8, #0x350]
100bb0630:     	sub	x3, x29, #0x78
100bb0634:     	ldur	x0, [x29, #-0xd8]
100bb0638:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb063c:     	cbz	x0, 0x100bb0ac8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4394>
100bb0640:     	mov	x8, x0
100bb0644:     	mov	x24, #0x0               ; =0
100bb0648:     	str	xzr, [sp, #0x198]
100bb064c:     	str	xzr, [sp, #0x150]
100bb0650:     	stur	xzr, [x29, #-0x100]
100bb0654:     	str	xzr, [sp, #0x188]
100bb0658:     	str	xzr, [sp, #0x1b8]
100bb065c:     	mov	x26, #0x0               ; =0
100bb0660:     	stp	xzr, xzr, [x29, #-0xf8]
100bb0664:     	mov	x9, #0x0                ; =0
100bb0668:     	stp	xzr, xzr, [x29, #-0xb8]
100bb066c:     	stur	xzr, [x29, #-0xc0]
100bb0670:     	str	xzr, [sp, #0x190]
100bb0674:     	str	xzr, [sp, #0x180]
100bb0678:     	stur	xzr, [x29, #-0x90]
100bb067c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0680:     	ldr	x10, [x10, #0x388]
100bb0684:     	mov	x0, x8
100bb0688:     	ldr	x8, [x8]
100bb068c:     	stp	x10, x10, [x29, #-0xd0]
100bb0690:     	stur	x10, [x29, #-0x98]
100bb0694:     	b	0x100baf4a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d74>
100bb0698:     	ldur	x8, [x29, #-0xd8]
100bb069c:     	ldp	x10, x9, [x8, #0x60]
100bb06a0:     	stp	x9, x10, [sp, #0x158]
100bb06a4:     	ldr	x23, [x8, #0x70]
100bb06a8:     	stp	xzr, xzr, [x8, #0x68]
100bb06ac:     	str	xzr, [x8, #0x60]
100bb06b0:     	ldr	x8, [x21]
100bb06b4:     	subs	x8, x8, #0x1
100bb06b8:     	str	x8, [x21]
100bb06bc:     	b.ne	0x100bb06d0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3f9c>
100bb06c0:     	ldr	x8, [x21, #0x8]
100bb06c4:     	ldr	x8, [x8, #0x30]
100bb06c8:     	mov	x0, x21
100bb06cc:     	blr	x8
100bb06d0:     	ldr	x8, [x20]
100bb06d4:     	subs	x8, x8, #0x1
100bb06d8:     	str	x8, [x20]
100bb06dc:     	b.ne	0x100bb06f0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3fbc>
100bb06e0:     	ldr	x8, [x20, #0x8]
100bb06e4:     	ldr	x8, [x8, #0x30]
100bb06e8:     	mov	x0, x20
100bb06ec:     	blr	x8
100bb06f0:     	mov	x14, #0x0               ; =0
100bb06f4:     	mov	x15, #0x0               ; =0
100bb06f8:     	mov	x26, #0x0               ; =0
100bb06fc:     	mov	x3, #0x0                ; =0
100bb0700:     	mov	x5, #0x0                ; =0
100bb0704:     	mov	x6, #0x0                ; =0
100bb0708:     	mov	x16, #0x0               ; =0
100bb070c:     	mov	x0, #0x0                ; =0
100bb0710:     	mov	x2, #0x0                ; =0
100bb0714:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0718:     	stp	xzr, xzr, [x29, #-0xc0]
100bb071c:     	mov	x4, #0x0                ; =0
100bb0720:     	mov	x7, #0x0                ; =0
100bb0724:     	mov	x17, #0x0               ; =0
100bb0728:     	mov	x8, #0x0                ; =0
100bb072c:     	stur	xzr, [x29, #-0xc8]
100bb0730:     	stur	xzr, [x29, #-0x90]
100bb0734:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0738:     	ldr	x9, [x9, #0x388]
100bb073c:     	mov	w1, #0x1b0              ; =432
100bb0740:     	stur	x9, [x29, #-0x98]
100bb0744:     	stur	x9, [x29, #-0xd0]
100bb0748:     	mov	x21, x9
100bb074c:     	ldr	x9, [sp, #0x168]
100bb0750:     	ldp	x10, x11, [sp, #0x130]
100bb0754:     	ldr	x27, [sp, #0x128]
100bb0758:     	ldr	x20, [sp, #0x140]
100bb075c:     	ldr	x12, [sp, #0x178]
100bb0760:     	ldr	x13, [sp, #0x1b0]
100bb0764:     	b	0x100baed10 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x25dc>
100bb0768:     	mov	x14, #0x0               ; =0
100bb076c:     	mov	x15, #0x0               ; =0
100bb0770:     	mov	x26, #0x0               ; =0
100bb0774:     	mov	x3, #0x0                ; =0
100bb0778:     	mov	x5, #0x0                ; =0
100bb077c:     	mov	x6, #0x0                ; =0
100bb0780:     	mov	x16, #0x0               ; =0
100bb0784:     	mov	x2, #0x0                ; =0
100bb0788:     	stp	xzr, xzr, [x29, #-0xb0]
100bb078c:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0790:     	mov	x4, #0x0                ; =0
100bb0794:     	mov	x7, #0x0                ; =0
100bb0798:     	mov	x17, #0x0               ; =0
100bb079c:     	stur	xzr, [x29, #-0x90]
100bb07a0:     	ldur	x22, [x29, #-0xd8]
100bb07a4:     	ldp	x10, x9, [x22, #0x60]
100bb07a8:     	stp	x9, x10, [sp, #0x158]
100bb07ac:     	ldr	x30, [x22, #0x70]
100bb07b0:     	stp	xzr, xzr, [x22, #0x68]
100bb07b4:     	str	xzr, [x22, #0x60]
100bb07b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb07bc:     	ldr	x9, [x9, #0x388]
100bb07c0:     	mov	w1, #0x1b5              ; =437
100bb07c4:     	b	0x100bb0230 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3afc>
100bb07c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb07cc:     	add	x8, x8, #0xf78
100bb07d0:     	ldr	x23, [x8, #0x50]
100bb07d4:     	ldr	x8, [x23]
100bb07d8:     	add	x8, x8, #0x1
100bb07dc:     	str	x8, [x23]
100bb07e0:     	b	0x100bb02fc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3bc8>
100bb07e4:     	mov	x14, #0x0               ; =0
100bb07e8:     	mov	x15, #0x0               ; =0
100bb07ec:     	mov	x26, #0x0               ; =0
100bb07f0:     	mov	x3, #0x0                ; =0
100bb07f4:     	mov	x5, #0x0                ; =0
100bb07f8:     	mov	x6, #0x0                ; =0
100bb07fc:     	mov	x16, #0x0               ; =0
100bb0800:     	mov	x2, #0x0                ; =0
100bb0804:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0808:     	stp	xzr, xzr, [x29, #-0xc0]
100bb080c:     	mov	x4, #0x0                ; =0
100bb0810:     	mov	x7, #0x0                ; =0
100bb0814:     	mov	x17, #0x0               ; =0
100bb0818:     	mov	x8, #0x0                ; =0
100bb081c:     	stur	xzr, [x29, #-0x90]
100bb0820:     	ldur	x22, [x29, #-0xd8]
100bb0824:     	ldp	x10, x9, [x22, #0x60]
100bb0828:     	stp	x9, x10, [sp, #0x158]
100bb082c:     	ldr	x30, [x22, #0x70]
100bb0830:     	stp	xzr, xzr, [x22, #0x68]
100bb0834:     	str	xzr, [x22, #0x60]
100bb0838:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb083c:     	ldr	x9, [x9, #0x388]
100bb0840:     	mov	w1, #0x1b8              ; =440
100bb0844:     	stp	x9, x9, [x29, #-0xd0]
100bb0848:     	b	0x100bafdf8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x36c4>
100bb084c:     	str	xzr, [sp, #0x148]
100bb0850:     	b	0x100bb08e0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x41ac>
100bb0854:     	mov	x14, #0x0               ; =0
100bb0858:     	mov	x15, #0x0               ; =0
100bb085c:     	mov	x26, #0x0               ; =0
100bb0860:     	mov	x3, #0x0                ; =0
100bb0864:     	mov	x5, #0x0                ; =0
100bb0868:     	mov	x6, #0x0                ; =0
100bb086c:     	mov	x16, #0x0               ; =0
100bb0870:     	mov	x2, #0x0                ; =0
100bb0874:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0878:     	stp	xzr, xzr, [x29, #-0xc0]
100bb087c:     	mov	x4, #0x0                ; =0
100bb0880:     	mov	x7, #0x0                ; =0
100bb0884:     	mov	x17, #0x0               ; =0
100bb0888:     	stur	xzr, [x29, #-0x90]
100bb088c:     	ldur	x22, [x29, #-0xd8]
100bb0890:     	ldp	x9, x8, [x22, #0x60]
100bb0894:     	stp	x8, x9, [sp, #0x158]
100bb0898:     	ldr	x30, [x22, #0x70]
100bb089c:     	stp	xzr, xzr, [x22, #0x68]
100bb08a0:     	str	xzr, [x22, #0x60]
100bb08a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb08a8:     	ldr	x8, [x8, #0x388]
100bb08ac:     	mov	w1, #0x1ba              ; =442
100bb08b0:     	stp	x8, x8, [x29, #-0xd0]
100bb08b4:     	stur	x8, [x29, #-0x98]
100bb08b8:     	mov	x21, x8
100bb08bc:     	ldr	x9, [sp, #0x168]
100bb08c0:     	ldp	x10, x11, [sp, #0x130]
100bb08c4:     	ldp	x25, x27, [sp, #0x120]
100bb08c8:     	ldr	x23, [sp, #0x140]
100bb08cc:     	ldr	x12, [sp, #0x178]
100bb08d0:     	ldr	x13, [sp, #0x1b0]
100bb08d4:     	ldur	x8, [x29, #-0xa0]
100bb08d8:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb08dc:     	str	x28, [sp, #0x148]
100bb08e0:     	mov	w8, #0x1c2              ; =450
100bb08e4:     	ldr	x9, [sp, #0x120]
100bb08e8:     	str	w8, [x9, #0x28]
100bb08ec:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb08f0:     	ldr	x2, [x8, #0x320]
100bb08f4:     	ldur	x0, [x29, #-0xd8]
100bb08f8:     	ldur	x1, [x29, #-0x88]
100bb08fc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb0900:     	cbz	x0, 0x100bb0aa8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4374>
100bb0904:     	mov	x21, x0
100bb0908:     	ldr	x2, [x25, #0x5a8]
100bb090c:     	ldur	x0, [x29, #-0xd8]
100bb0910:     	mov	x1, x21
100bb0914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb0918:     	mov	x20, x0
100bb091c:     	ldr	x8, [x21]
100bb0920:     	subs	x8, x8, #0x1
100bb0924:     	str	x8, [x21]
100bb0928:     	b.ne	0x100bb093c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4208>
100bb092c:     	ldr	x8, [x21, #0x8]
100bb0930:     	ldr	x8, [x8, #0x30]
100bb0934:     	mov	x0, x21
100bb0938:     	blr	x8
100bb093c:     	cbz	x20, 0x100bb0d04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x45d0>
100bb0940:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0944:     	ldr	x2, [x26, #0x5d0]
100bb0948:     	ldp	x1, x0, [x29, #-0xe0]
100bb094c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb0950:     	cbz	x0, 0x100bb0a00 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x42cc>
100bb0954:     	mov	x23, x0
100bb0958:     	mov	w8, #0x1c5              ; =453
100bb095c:     	ldr	x9, [sp, #0x120]
100bb0960:     	str	w8, [x9, #0x28]
100bb0964:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0968:     	ldr	x2, [x8, #0x5e0]
100bb096c:     	ldur	x0, [x29, #-0xd8]
100bb0970:     	mov	x1, x23
100bb0974:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100bb0978:     	mov	x21, x0
100bb097c:     	ldr	x8, [x23]
100bb0980:     	subs	x8, x8, #0x1
100bb0984:     	str	x8, [x23]
100bb0988:     	b.ne	0x100bb099c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4268>
100bb098c:     	ldr	x8, [x23, #0x8]
100bb0990:     	ldr	x8, [x8, #0x30]
100bb0994:     	mov	x0, x23
100bb0998:     	blr	x8
100bb099c:     	cbz	x21, 0x100bb0a00 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x42cc>
100bb09a0:     	mov	x0, x21
100bb09a4:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100bb09a8:     	cmn	w0, #0x1
100bb09ac:     	b.eq	0x100bb0b24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x43f0>
100bb09b0:     	mov	x23, x0
100bb09b4:     	ldr	x8, [x21]
100bb09b8:     	subs	x8, x8, #0x1
100bb09bc:     	str	x8, [x21]
100bb09c0:     	b.ne	0x100bb09d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x42a0>
100bb09c4:     	ldr	x8, [x21, #0x8]
100bb09c8:     	ldr	x8, [x8, #0x30]
100bb09cc:     	mov	x0, x21
100bb09d0:     	blr	x8
100bb09d4:     	cbz	w23, 0x100bb0bec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x44b8>
100bb09d8:     	mov	w8, #0x1c5              ; =453
100bb09dc:     	ldr	x9, [sp, #0x120]
100bb09e0:     	str	w8, [x9, #0x28]
100bb09e4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb09e8:     	ldr	x2, [x8, #0x358]
100bb09ec:     	ldur	x0, [x29, #-0xd8]
100bb09f0:     	ldp	x1, x3, [x29, #-0x88]
100bb09f4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb09f8:     	mov	x21, x0
100bb09fc:     	cbnz	x0, 0x100bb0c04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x44d0>
100bb0a00:     	ldur	x8, [x29, #-0xd8]
100bb0a04:     	ldp	x10, x9, [x8, #0x60]
100bb0a08:     	stp	x9, x10, [sp, #0x158]
100bb0a0c:     	ldr	x21, [x8, #0x70]
100bb0a10:     	stp	xzr, xzr, [x8, #0x68]
100bb0a14:     	str	xzr, [x8, #0x60]
100bb0a18:     	ldr	x8, [x20]
100bb0a1c:     	subs	x8, x8, #0x1
100bb0a20:     	str	x8, [x20]
100bb0a24:     	b.ne	0x100bb0a38 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4304>
100bb0a28:     	ldr	x8, [x20, #0x8]
100bb0a2c:     	ldr	x8, [x8, #0x30]
100bb0a30:     	mov	x0, x20
100bb0a34:     	blr	x8
100bb0a38:     	mov	x14, #0x0               ; =0
100bb0a3c:     	mov	x15, #0x0               ; =0
100bb0a40:     	mov	x26, #0x0               ; =0
100bb0a44:     	mov	x3, #0x0                ; =0
100bb0a48:     	mov	x5, #0x0                ; =0
100bb0a4c:     	mov	x6, #0x0                ; =0
100bb0a50:     	mov	x16, #0x0               ; =0
100bb0a54:     	mov	x0, #0x0                ; =0
100bb0a58:     	mov	x2, #0x0                ; =0
100bb0a5c:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0a60:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0a64:     	mov	x4, #0x0                ; =0
100bb0a68:     	mov	x7, #0x0                ; =0
100bb0a6c:     	stur	xzr, [x29, #-0x90]
100bb0a70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0a74:     	ldr	x8, [x8, #0x388]
100bb0a78:     	mov	w1, #0x1c5              ; =453
100bb0a7c:     	stp	x8, x8, [x29, #-0xd0]
100bb0a80:     	stur	x8, [x29, #-0x98]
100bb0a84:     	mov	x20, x8
100bb0a88:     	ldr	x9, [sp, #0x168]
100bb0a8c:     	ldp	x10, x11, [sp, #0x130]
100bb0a90:     	ldp	x25, x27, [sp, #0x120]
100bb0a94:     	ldp	x23, x17, [sp, #0x140]
100bb0a98:     	ldr	x12, [sp, #0x178]
100bb0a9c:     	ldr	x13, [sp, #0x1b0]
100bb0aa0:     	ldur	x8, [x29, #-0xa0]
100bb0aa4:     	b	0x100baf9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3280>
100bb0aa8:     	mov	x14, #0x0               ; =0
100bb0aac:     	mov	x15, #0x0               ; =0
100bb0ab0:     	mov	x26, #0x0               ; =0
100bb0ab4:     	mov	x3, #0x0                ; =0
100bb0ab8:     	mov	x5, #0x0                ; =0
100bb0abc:     	mov	x6, #0x0                ; =0
100bb0ac0:     	mov	x16, #0x0               ; =0
100bb0ac4:     	b	0x100bb0d24 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x45f0>
100bb0ac8:     	mov	x14, #0x0               ; =0
100bb0acc:     	mov	x15, #0x0               ; =0
100bb0ad0:     	mov	x26, #0x0               ; =0
100bb0ad4:     	mov	x3, #0x0                ; =0
100bb0ad8:     	mov	x5, #0x0                ; =0
100bb0adc:     	mov	x6, #0x0                ; =0
100bb0ae0:     	mov	x16, #0x0               ; =0
100bb0ae4:     	mov	x2, #0x0                ; =0
100bb0ae8:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0aec:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0af0:     	mov	x4, #0x0                ; =0
100bb0af4:     	mov	x7, #0x0                ; =0
100bb0af8:     	stur	xzr, [x29, #-0x90]
100bb0afc:     	ldur	x22, [x29, #-0xd8]
100bb0b00:     	ldp	x9, x8, [x22, #0x60]
100bb0b04:     	stp	x8, x9, [sp, #0x158]
100bb0b08:     	ldr	x30, [x22, #0x70]
100bb0b0c:     	stp	xzr, xzr, [x22, #0x68]
100bb0b10:     	str	xzr, [x22, #0x60]
100bb0b14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0b18:     	ldr	x8, [x8, #0x388]
100bb0b1c:     	mov	w1, #0x1bf              ; =447
100bb0b20:     	b	0x100bb0d60 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x462c>
100bb0b24:     	ldur	x8, [x29, #-0xd8]
100bb0b28:     	ldp	x10, x9, [x8, #0x60]
100bb0b2c:     	stp	x9, x10, [sp, #0x158]
100bb0b30:     	ldr	x23, [x8, #0x70]
100bb0b34:     	stp	xzr, xzr, [x8, #0x68]
100bb0b38:     	str	xzr, [x8, #0x60]
100bb0b3c:     	ldr	x8, [x20]
100bb0b40:     	subs	x8, x8, #0x1
100bb0b44:     	str	x8, [x20]
100bb0b48:     	b.ne	0x100bb0b5c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4428>
100bb0b4c:     	ldr	x8, [x20, #0x8]
100bb0b50:     	ldr	x8, [x8, #0x30]
100bb0b54:     	mov	x0, x20
100bb0b58:     	blr	x8
100bb0b5c:     	ldr	x8, [x21]
100bb0b60:     	subs	x8, x8, #0x1
100bb0b64:     	str	x8, [x21]
100bb0b68:     	b.ne	0x100bb0b7c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4448>
100bb0b6c:     	ldr	x8, [x21, #0x8]
100bb0b70:     	ldr	x8, [x8, #0x30]
100bb0b74:     	mov	x0, x21
100bb0b78:     	blr	x8
100bb0b7c:     	mov	x14, #0x0               ; =0
100bb0b80:     	mov	x15, #0x0               ; =0
100bb0b84:     	mov	x26, #0x0               ; =0
100bb0b88:     	mov	x3, #0x0                ; =0
100bb0b8c:     	mov	x5, #0x0                ; =0
100bb0b90:     	mov	x6, #0x0                ; =0
100bb0b94:     	mov	x16, #0x0               ; =0
100bb0b98:     	mov	x0, #0x0                ; =0
100bb0b9c:     	mov	x2, #0x0                ; =0
100bb0ba0:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0ba4:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0ba8:     	mov	x4, #0x0                ; =0
100bb0bac:     	mov	x7, #0x0                ; =0
100bb0bb0:     	stur	xzr, [x29, #-0x90]
100bb0bb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0bb8:     	ldr	x8, [x8, #0x388]
100bb0bbc:     	mov	w1, #0x1c5              ; =453
100bb0bc0:     	stp	x8, x8, [x29, #-0xd0]
100bb0bc4:     	stur	x8, [x29, #-0x98]
100bb0bc8:     	mov	x21, x8
100bb0bcc:     	ldr	x9, [sp, #0x168]
100bb0bd0:     	ldp	x10, x11, [sp, #0x130]
100bb0bd4:     	ldp	x25, x27, [sp, #0x120]
100bb0bd8:     	ldp	x20, x17, [sp, #0x140]
100bb0bdc:     	ldr	x12, [sp, #0x178]
100bb0be0:     	ldr	x13, [sp, #0x1b0]
100bb0be4:     	ldur	x8, [x29, #-0xa0]
100bb0be8:     	b	0x100baed14 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x25e0>
100bb0bec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb0bf0:     	add	x8, x8, #0xf78
100bb0bf4:     	ldr	x21, [x8, #0x50]
100bb0bf8:     	ldr	x8, [x21]
100bb0bfc:     	add	x8, x8, #0x1
100bb0c00:     	str	x8, [x21]
100bb0c04:     	mov	w8, #0x1c2              ; =450
100bb0c08:     	ldr	x9, [sp, #0x120]
100bb0c0c:     	str	w8, [x9, #0x28]
100bb0c10:     	ldur	x9, [x29, #-0x80]
100bb0c14:     	ldp	x8, x0, [x29, #-0xe0]
100bb0c18:     	stp	x9, x8, [x29, #-0x78]
100bb0c1c:     	stur	x21, [x29, #-0x68]
100bb0c20:     	sub	x2, x29, #0x78
100bb0c24:     	mov	x1, x20
100bb0c28:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb0c2c:     	str	x0, [sp, #0x180]
100bb0c30:     	ldr	x8, [x20]
100bb0c34:     	subs	x8, x8, #0x1
100bb0c38:     	str	x8, [x20]
100bb0c3c:     	b.eq	0x100bb0ccc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4598>
100bb0c40:     	ldr	x8, [x21]
100bb0c44:     	subs	x8, x8, #0x1
100bb0c48:     	str	x8, [x21]
100bb0c4c:     	b.eq	0x100bb0cec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x45b8>
100bb0c50:     	ldr	x8, [sp, #0x180]
100bb0c54:     	cbz	x8, 0x100bb0d04 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x45d0>
100bb0c58:     	ldr	x8, [sp, #0x180]
100bb0c5c:     	cmp	x8, x28
100bb0c60:     	b.eq	0x100bb0d8c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4658>
100bb0c64:     	mov	w8, #0x1c8              ; =456
100bb0c68:     	ldr	x9, [sp, #0x120]
100bb0c6c:     	str	w8, [x9, #0x28]
100bb0c70:     	ldp	x1, x9, [x29, #-0x88]
100bb0c74:     	ldr	x8, [sp, #0x180]
100bb0c78:     	stp	x9, x8, [x29, #-0x78]
100bb0c7c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0c80:     	ldr	x2, [x8, #0x350]
100bb0c84:     	sub	x3, x29, #0x78
100bb0c88:     	ldur	x0, [x29, #-0xd8]
100bb0c8c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb0c90:     	cbz	x0, 0x100bb0f0c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x47d8>
100bb0c94:     	mov	x8, x0
100bb0c98:     	mov	x24, #0x0               ; =0
100bb0c9c:     	str	xzr, [sp, #0x198]
100bb0ca0:     	str	xzr, [sp, #0x150]
100bb0ca4:     	stur	xzr, [x29, #-0x100]
100bb0ca8:     	str	xzr, [sp, #0x188]
100bb0cac:     	str	xzr, [sp, #0x1b8]
100bb0cb0:     	mov	x26, #0x0               ; =0
100bb0cb4:     	stp	xzr, xzr, [x29, #-0xf8]
100bb0cb8:     	mov	x9, #0x0                ; =0
100bb0cbc:     	stp	xzr, xzr, [x29, #-0xb8]
100bb0cc0:     	stur	xzr, [x29, #-0xc0]
100bb0cc4:     	str	xzr, [sp, #0x190]
100bb0cc8:     	b	0x100bb0678 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x3f44>
100bb0ccc:     	ldr	x8, [x20, #0x8]
100bb0cd0:     	ldr	x8, [x8, #0x30]
100bb0cd4:     	mov	x0, x20
100bb0cd8:     	blr	x8
100bb0cdc:     	ldr	x8, [x21]
100bb0ce0:     	subs	x8, x8, #0x1
100bb0ce4:     	str	x8, [x21]
100bb0ce8:     	b.ne	0x100bb0c50 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x451c>
100bb0cec:     	ldr	x8, [x21, #0x8]
100bb0cf0:     	ldr	x8, [x8, #0x30]
100bb0cf4:     	mov	x0, x21
100bb0cf8:     	blr	x8
100bb0cfc:     	ldr	x8, [sp, #0x180]
100bb0d00:     	cbnz	x8, 0x100bb0c58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4524>
100bb0d04:     	mov	x14, #0x0               ; =0
100bb0d08:     	mov	x15, #0x0               ; =0
100bb0d0c:     	mov	x26, #0x0               ; =0
100bb0d10:     	mov	x3, #0x0                ; =0
100bb0d14:     	mov	x5, #0x0                ; =0
100bb0d18:     	mov	x6, #0x0                ; =0
100bb0d1c:     	mov	x16, #0x0               ; =0
100bb0d20:     	mov	x0, #0x0                ; =0
100bb0d24:     	mov	x2, #0x0                ; =0
100bb0d28:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0d2c:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0d30:     	mov	x4, #0x0                ; =0
100bb0d34:     	mov	x7, #0x0                ; =0
100bb0d38:     	stur	xzr, [x29, #-0x90]
100bb0d3c:     	ldur	x22, [x29, #-0xd8]
100bb0d40:     	ldp	x9, x8, [x22, #0x60]
100bb0d44:     	stp	x8, x9, [sp, #0x158]
100bb0d48:     	ldr	x30, [x22, #0x70]
100bb0d4c:     	stp	xzr, xzr, [x22, #0x68]
100bb0d50:     	str	xzr, [x22, #0x60]
100bb0d54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0d58:     	ldr	x8, [x8, #0x388]
100bb0d5c:     	mov	w1, #0x1c2              ; =450
100bb0d60:     	stp	x8, x8, [x29, #-0xd0]
100bb0d64:     	stur	x8, [x29, #-0x98]
100bb0d68:     	mov	x21, x8
100bb0d6c:     	ldr	x9, [sp, #0x168]
100bb0d70:     	ldp	x10, x11, [sp, #0x130]
100bb0d74:     	ldp	x25, x27, [sp, #0x120]
100bb0d78:     	ldp	x23, x17, [sp, #0x140]
100bb0d7c:     	ldr	x12, [sp, #0x178]
100bb0d80:     	ldr	x13, [sp, #0x1b0]
100bb0d84:     	ldur	x8, [x29, #-0xa0]
100bb0d88:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb0d8c:     	mov	w8, #0x1cb              ; =459
100bb0d90:     	ldr	x9, [sp, #0x120]
100bb0d94:     	str	w8, [x9, #0x28]
100bb0d98:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0d9c:     	ldr	x2, [x8, #0x2e0]
100bb0da0:     	ldur	x0, [x29, #-0xd8]
100bb0da4:     	ldur	x1, [x29, #-0x88]
100bb0da8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb0dac:     	str	x0, [sp, #0x190]
100bb0db0:     	cbz	x0, 0x100bb0f8c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4858>
100bb0db4:     	ldr	x8, [sp, #0x190]
100bb0db8:     	cmp	x8, x28
100bb0dbc:     	b.eq	0x100bb0ff0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x48bc>
100bb0dc0:     	ldr	x2, [x25, #0x5a8]
100bb0dc4:     	ldur	x0, [x29, #-0xd8]
100bb0dc8:     	ldr	x1, [sp, #0x190]
100bb0dcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb0dd0:     	cbz	x0, 0x100bb1168 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4a34>
100bb0dd4:     	mov	x20, x0
100bb0dd8:     	ldr	x2, [x26, #0x5d0]
100bb0ddc:     	ldp	x1, x0, [x29, #-0xe0]
100bb0de0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb0de4:     	cbz	x0, 0x100bb10c0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x498c>
100bb0de8:     	mov	x23, x0
100bb0dec:     	mov	w8, #0x1d1              ; =465
100bb0df0:     	ldr	x9, [sp, #0x120]
100bb0df4:     	str	w8, [x9, #0x28]
100bb0df8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0dfc:     	ldr	x2, [x8, #0x5e8]
100bb0e00:     	ldur	x0, [x29, #-0xd8]
100bb0e04:     	mov	x1, x23
100bb0e08:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100bb0e0c:     	mov	x21, x0
100bb0e10:     	ldr	x8, [x23]
100bb0e14:     	subs	x8, x8, #0x1
100bb0e18:     	str	x8, [x23]
100bb0e1c:     	b.ne	0x100bb0e30 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x46fc>
100bb0e20:     	ldr	x8, [x23, #0x8]
100bb0e24:     	ldr	x8, [x8, #0x30]
100bb0e28:     	mov	x0, x23
100bb0e2c:     	blr	x8
100bb0e30:     	cbz	x21, 0x100bb10c0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x498c>
100bb0e34:     	mov	x0, x21
100bb0e38:     	bl	0x100ba3650 <_CHECK_IF_TRUE>
100bb0e3c:     	cmn	w0, #0x1
100bb0e40:     	b.eq	0x100bb1218 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4ae4>
100bb0e44:     	mov	x23, x0
100bb0e48:     	ldr	x8, [x21]
100bb0e4c:     	subs	x8, x8, #0x1
100bb0e50:     	str	x8, [x21]
100bb0e54:     	b.ne	0x100bb0e68 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4734>
100bb0e58:     	ldr	x8, [x21, #0x8]
100bb0e5c:     	ldr	x8, [x8, #0x30]
100bb0e60:     	mov	x0, x21
100bb0e64:     	blr	x8
100bb0e68:     	cbz	w23, 0x100bb1480 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4d4c>
100bb0e6c:     	mov	w8, #0x1d0              ; =464
100bb0e70:     	ldr	x9, [sp, #0x120]
100bb0e74:     	str	w8, [x9, #0x28]
100bb0e78:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb0e7c:     	ldr	x2, [x8, #0x358]
100bb0e80:     	ldur	x0, [x29, #-0xd8]
100bb0e84:     	ldp	x1, x3, [x29, #-0x88]
100bb0e88:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb0e8c:     	mov	x21, x0
100bb0e90:     	cbnz	x0, 0x100bb1498 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4d64>
100bb0e94:     	ldur	x8, [x29, #-0xd8]
100bb0e98:     	ldp	x10, x9, [x8, #0x60]
100bb0e9c:     	stp	x9, x10, [sp, #0x158]
100bb0ea0:     	ldr	x21, [x8, #0x70]
100bb0ea4:     	stp	xzr, xzr, [x8, #0x68]
100bb0ea8:     	str	xzr, [x8, #0x60]
100bb0eac:     	ldr	x8, [x20]
100bb0eb0:     	subs	x8, x8, #0x1
100bb0eb4:     	str	x8, [x20]
100bb0eb8:     	b.ne	0x100bb0ecc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4798>
100bb0ebc:     	ldr	x8, [x20, #0x8]
100bb0ec0:     	ldr	x8, [x8, #0x30]
100bb0ec4:     	mov	x0, x20
100bb0ec8:     	blr	x8
100bb0ecc:     	mov	x14, #0x0               ; =0
100bb0ed0:     	mov	x15, #0x0               ; =0
100bb0ed4:     	mov	x26, #0x0               ; =0
100bb0ed8:     	mov	x3, #0x0                ; =0
100bb0edc:     	mov	x5, #0x0                ; =0
100bb0ee0:     	mov	x6, #0x0                ; =0
100bb0ee4:     	mov	x16, #0x0               ; =0
100bb0ee8:     	mov	x0, #0x0                ; =0
100bb0eec:     	mov	x2, #0x0                ; =0
100bb0ef0:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0ef4:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0ef8:     	stur	xzr, [x29, #-0x90]
100bb0efc:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0f00:     	ldr	x7, [x7, #0x388]
100bb0f04:     	mov	w1, #0x1d0              ; =464
100bb0f08:     	b	0x100bb1134 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4a00>
100bb0f0c:     	mov	x14, #0x0               ; =0
100bb0f10:     	mov	x15, #0x0               ; =0
100bb0f14:     	mov	x26, #0x0               ; =0
100bb0f18:     	mov	x3, #0x0                ; =0
100bb0f1c:     	mov	x5, #0x0                ; =0
100bb0f20:     	mov	x6, #0x0                ; =0
100bb0f24:     	mov	x16, #0x0               ; =0
100bb0f28:     	mov	x2, #0x0                ; =0
100bb0f2c:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0f30:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0f34:     	mov	x4, #0x0                ; =0
100bb0f38:     	stur	xzr, [x29, #-0x90]
100bb0f3c:     	ldur	x22, [x29, #-0xd8]
100bb0f40:     	ldp	x9, x8, [x22, #0x60]
100bb0f44:     	stp	x8, x9, [sp, #0x158]
100bb0f48:     	ldr	x30, [x22, #0x70]
100bb0f4c:     	stp	xzr, xzr, [x22, #0x68]
100bb0f50:     	str	xzr, [x22, #0x60]
100bb0f54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0f58:     	ldr	x8, [x8, #0x388]
100bb0f5c:     	mov	w1, #0x1c8              ; =456
100bb0f60:     	stp	x8, x8, [x29, #-0xd0]
100bb0f64:     	stur	x8, [x29, #-0x98]
100bb0f68:     	mov	x21, x8
100bb0f6c:     	ldr	x9, [sp, #0x168]
100bb0f70:     	ldp	x10, x11, [sp, #0x130]
100bb0f74:     	ldp	x25, x27, [sp, #0x120]
100bb0f78:     	ldp	x23, x17, [sp, #0x140]
100bb0f7c:     	ldp	x12, x7, [sp, #0x178]
100bb0f80:     	ldr	x13, [sp, #0x1b0]
100bb0f84:     	ldur	x8, [x29, #-0xa0]
100bb0f88:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb0f8c:     	mov	x14, #0x0               ; =0
100bb0f90:     	mov	x15, #0x0               ; =0
100bb0f94:     	mov	x26, #0x0               ; =0
100bb0f98:     	mov	x3, #0x0                ; =0
100bb0f9c:     	mov	x5, #0x0                ; =0
100bb0fa0:     	mov	x6, #0x0                ; =0
100bb0fa4:     	mov	x16, #0x0               ; =0
100bb0fa8:     	mov	x2, #0x0                ; =0
100bb0fac:     	stp	xzr, xzr, [x29, #-0xb0]
100bb0fb0:     	stp	xzr, xzr, [x29, #-0xc0]
100bb0fb4:     	mov	x4, #0x0                ; =0
100bb0fb8:     	stur	xzr, [x29, #-0x90]
100bb0fbc:     	ldur	x22, [x29, #-0xd8]
100bb0fc0:     	ldp	x9, x8, [x22, #0x60]
100bb0fc4:     	stp	x8, x9, [sp, #0x158]
100bb0fc8:     	ldr	x30, [x22, #0x70]
100bb0fcc:     	str	xzr, [x22, #0x70]
100bb0fd0:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb0fd4:     	ldr	x7, [x7, #0x388]
100bb0fd8:     	stp	xzr, xzr, [x22, #0x60]
100bb0fdc:     	mov	w1, #0x1cb              ; =459
100bb0fe0:     	stp	x7, x7, [x29, #-0xd0]
100bb0fe4:     	stur	x7, [x29, #-0x98]
100bb0fe8:     	mov	x21, x7
100bb0fec:     	b	0x100bb0d6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4638>
100bb0ff0:     	stur	xzr, [x29, #-0xc0]
100bb0ff4:     	mov	w8, #0x1d8              ; =472
100bb0ff8:     	ldr	x9, [sp, #0x120]
100bb0ffc:     	str	w8, [x9, #0x28]
100bb1000:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1004:     	ldr	x2, [x8, #0x2c8]
100bb1008:     	ldur	x0, [x29, #-0xd8]
100bb100c:     	ldur	x1, [x29, #-0x88]
100bb1010:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb1014:     	stur	x0, [x29, #-0xb8]
100bb1018:     	cbz	x0, 0x100bb11bc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4a88>
100bb101c:     	ldur	x8, [x29, #-0xb8]
100bb1020:     	cmp	x8, x28
100bb1024:     	b.eq	0x100bb1210 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4adc>
100bb1028:     	mov	w8, #0x1da              ; =474
100bb102c:     	ldr	x9, [sp, #0x120]
100bb1030:     	str	w8, [x9, #0x28]
100bb1034:     	ldur	x9, [x29, #-0x80]
100bb1038:     	ldp	x8, x0, [x29, #-0xe0]
100bb103c:     	stp	x9, x8, [x29, #-0x78]
100bb1040:     	ldr	x2, [x25, #0x5a8]
100bb1044:     	sub	x3, x29, #0x78
100bb1048:     	ldur	x1, [x29, #-0xb8]
100bb104c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1050:     	stur	x0, [x29, #-0xb0]
100bb1054:     	cbz	x0, 0x100bb12dc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4ba8>
100bb1058:     	ldur	x8, [x29, #-0xb0]
100bb105c:     	cmp	x8, x28
100bb1060:     	b.eq	0x100bb1328 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4bf4>
100bb1064:     	mov	w8, #0x1df              ; =479
100bb1068:     	ldr	x9, [sp, #0x120]
100bb106c:     	str	w8, [x9, #0x28]
100bb1070:     	ldp	x1, x9, [x29, #-0x88]
100bb1074:     	ldur	x8, [x29, #-0xb0]
100bb1078:     	stp	x9, x8, [x29, #-0x78]
100bb107c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1080:     	ldr	x2, [x8, #0x350]
100bb1084:     	sub	x3, x29, #0x78
100bb1088:     	ldur	x0, [x29, #-0xd8]
100bb108c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1090:     	cbz	x0, 0x100bb15dc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4ea8>
100bb1094:     	mov	x8, x0
100bb1098:     	mov	x24, #0x0               ; =0
100bb109c:     	str	xzr, [sp, #0x198]
100bb10a0:     	str	xzr, [sp, #0x150]
100bb10a4:     	stur	xzr, [x29, #-0x100]
100bb10a8:     	str	xzr, [sp, #0x188]
100bb10ac:     	str	xzr, [sp, #0x1b8]
100bb10b0:     	mov	x26, #0x0               ; =0
100bb10b4:     	stp	xzr, xzr, [x29, #-0xf8]
100bb10b8:     	mov	x9, #0x0                ; =0
100bb10bc:     	b	0x100bb1554 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4e20>
100bb10c0:     	ldur	x8, [x29, #-0xd8]
100bb10c4:     	ldp	x10, x9, [x8, #0x60]
100bb10c8:     	stp	x9, x10, [sp, #0x158]
100bb10cc:     	ldr	x21, [x8, #0x70]
100bb10d0:     	stp	xzr, xzr, [x8, #0x68]
100bb10d4:     	str	xzr, [x8, #0x60]
100bb10d8:     	ldr	x8, [x20]
100bb10dc:     	subs	x8, x8, #0x1
100bb10e0:     	str	x8, [x20]
100bb10e4:     	b.ne	0x100bb10f8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x49c4>
100bb10e8:     	ldr	x8, [x20, #0x8]
100bb10ec:     	ldr	x8, [x8, #0x30]
100bb10f0:     	mov	x0, x20
100bb10f4:     	blr	x8
100bb10f8:     	mov	x14, #0x0               ; =0
100bb10fc:     	mov	x15, #0x0               ; =0
100bb1100:     	mov	x26, #0x0               ; =0
100bb1104:     	mov	x3, #0x0                ; =0
100bb1108:     	mov	x5, #0x0                ; =0
100bb110c:     	mov	x6, #0x0                ; =0
100bb1110:     	mov	x16, #0x0               ; =0
100bb1114:     	mov	x0, #0x0                ; =0
100bb1118:     	mov	x2, #0x0                ; =0
100bb111c:     	stp	xzr, xzr, [x29, #-0xb0]
100bb1120:     	stp	xzr, xzr, [x29, #-0xc0]
100bb1124:     	stur	xzr, [x29, #-0x90]
100bb1128:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb112c:     	ldr	x7, [x7, #0x388]
100bb1130:     	mov	w1, #0x1d1              ; =465
100bb1134:     	stp	x7, x7, [x29, #-0xd0]
100bb1138:     	stur	x7, [x29, #-0x98]
100bb113c:     	ldr	x9, [sp, #0x168]
100bb1140:     	ldp	x10, x11, [sp, #0x130]
100bb1144:     	ldp	x25, x27, [sp, #0x120]
100bb1148:     	ldp	x23, x17, [sp, #0x140]
100bb114c:     	ldr	x12, [sp, #0x178]
100bb1150:     	ldr	x13, [sp, #0x1b0]
100bb1154:     	ldur	x8, [x29, #-0xa0]
100bb1158:     	ldr	x4, [sp, #0x190]
100bb115c:     	mov	x30, x21
100bb1160:     	mov	x21, x7
100bb1164:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb1168:     	mov	x14, #0x0               ; =0
100bb116c:     	mov	x15, #0x0               ; =0
100bb1170:     	mov	x26, #0x0               ; =0
100bb1174:     	mov	x3, #0x0                ; =0
100bb1178:     	mov	x5, #0x0                ; =0
100bb117c:     	mov	x6, #0x0                ; =0
100bb1180:     	mov	x16, #0x0               ; =0
100bb1184:     	mov	x2, #0x0                ; =0
100bb1188:     	stp	xzr, xzr, [x29, #-0xb0]
100bb118c:     	stp	xzr, xzr, [x29, #-0xc0]
100bb1190:     	stur	xzr, [x29, #-0x90]
100bb1194:     	ldur	x22, [x29, #-0xd8]
100bb1198:     	ldp	x9, x8, [x22, #0x60]
100bb119c:     	stp	x8, x9, [sp, #0x158]
100bb11a0:     	ldr	x30, [x22, #0x70]
100bb11a4:     	str	xzr, [x22, #0x70]
100bb11a8:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb11ac:     	ldr	x7, [x7, #0x388]
100bb11b0:     	stp	xzr, xzr, [x22, #0x60]
100bb11b4:     	mov	w1, #0x1cd              ; =461
100bb11b8:     	b	0x100bb1670 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f3c>
100bb11bc:     	mov	x14, #0x0               ; =0
100bb11c0:     	mov	x15, #0x0               ; =0
100bb11c4:     	mov	x26, #0x0               ; =0
100bb11c8:     	mov	x3, #0x0                ; =0
100bb11cc:     	mov	x5, #0x0                ; =0
100bb11d0:     	mov	x6, #0x0                ; =0
100bb11d4:     	mov	x16, #0x0               ; =0
100bb11d8:     	mov	x2, #0x0                ; =0
100bb11dc:     	stp	xzr, xzr, [x29, #-0xb0]
100bb11e0:     	stur	xzr, [x29, #-0xb8]
100bb11e4:     	stur	xzr, [x29, #-0x90]
100bb11e8:     	ldur	x22, [x29, #-0xd8]
100bb11ec:     	ldp	x9, x8, [x22, #0x60]
100bb11f0:     	stp	x8, x9, [sp, #0x158]
100bb11f4:     	ldr	x30, [x22, #0x70]
100bb11f8:     	str	xzr, [x22, #0x70]
100bb11fc:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1200:     	ldr	x7, [x7, #0x388]
100bb1204:     	stp	xzr, xzr, [x22, #0x60]
100bb1208:     	mov	w1, #0x1d8              ; =472
100bb120c:     	b	0x100bb1670 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f3c>
100bb1210:     	stur	xzr, [x29, #-0xb0]
100bb1214:     	b	0x100bb132c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4bf8>
100bb1218:     	ldur	x8, [x29, #-0xd8]
100bb121c:     	ldp	x10, x9, [x8, #0x60]
100bb1220:     	stp	x9, x10, [sp, #0x158]
100bb1224:     	ldr	x23, [x8, #0x70]
100bb1228:     	stp	xzr, xzr, [x8, #0x68]
100bb122c:     	str	xzr, [x8, #0x60]
100bb1230:     	ldr	x8, [x20]
100bb1234:     	subs	x8, x8, #0x1
100bb1238:     	str	x8, [x20]
100bb123c:     	b.ne	0x100bb1250 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4b1c>
100bb1240:     	ldr	x8, [x20, #0x8]
100bb1244:     	ldr	x8, [x8, #0x30]
100bb1248:     	mov	x0, x20
100bb124c:     	blr	x8
100bb1250:     	ldr	x8, [x21]
100bb1254:     	subs	x8, x8, #0x1
100bb1258:     	str	x8, [x21]
100bb125c:     	b.ne	0x100bb1270 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4b3c>
100bb1260:     	ldr	x8, [x21, #0x8]
100bb1264:     	ldr	x8, [x8, #0x30]
100bb1268:     	mov	x0, x21
100bb126c:     	blr	x8
100bb1270:     	mov	x14, #0x0               ; =0
100bb1274:     	mov	x15, #0x0               ; =0
100bb1278:     	mov	x26, #0x0               ; =0
100bb127c:     	mov	x3, #0x0                ; =0
100bb1280:     	mov	x5, #0x0                ; =0
100bb1284:     	mov	x6, #0x0                ; =0
100bb1288:     	mov	x16, #0x0               ; =0
100bb128c:     	mov	x0, #0x0                ; =0
100bb1290:     	mov	x2, #0x0                ; =0
100bb1294:     	stp	xzr, xzr, [x29, #-0xb0]
100bb1298:     	stp	xzr, xzr, [x29, #-0xc0]
100bb129c:     	stur	xzr, [x29, #-0x90]
100bb12a0:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb12a4:     	ldr	x7, [x7, #0x388]
100bb12a8:     	mov	w1, #0x1d1              ; =465
100bb12ac:     	stp	x7, x7, [x29, #-0xd0]
100bb12b0:     	stur	x7, [x29, #-0x98]
100bb12b4:     	mov	x21, x7
100bb12b8:     	ldr	x9, [sp, #0x168]
100bb12bc:     	ldp	x10, x11, [sp, #0x130]
100bb12c0:     	ldp	x25, x27, [sp, #0x120]
100bb12c4:     	ldp	x20, x17, [sp, #0x140]
100bb12c8:     	ldr	x12, [sp, #0x178]
100bb12cc:     	ldr	x13, [sp, #0x1b0]
100bb12d0:     	ldur	x8, [x29, #-0xa0]
100bb12d4:     	ldr	x4, [sp, #0x190]
100bb12d8:     	b	0x100baed14 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x25e0>
100bb12dc:     	mov	x14, #0x0               ; =0
100bb12e0:     	mov	x15, #0x0               ; =0
100bb12e4:     	mov	x26, #0x0               ; =0
100bb12e8:     	mov	x3, #0x0                ; =0
100bb12ec:     	mov	x5, #0x0                ; =0
100bb12f0:     	mov	x6, #0x0                ; =0
100bb12f4:     	mov	x16, #0x0               ; =0
100bb12f8:     	mov	x2, #0x0                ; =0
100bb12fc:     	stp	xzr, xzr, [x29, #-0xb0]
100bb1300:     	stur	xzr, [x29, #-0x90]
100bb1304:     	ldur	x22, [x29, #-0xd8]
100bb1308:     	ldp	x9, x8, [x22, #0x60]
100bb130c:     	stp	x8, x9, [sp, #0x158]
100bb1310:     	ldr	x30, [x22, #0x70]
100bb1314:     	str	xzr, [x22, #0x70]
100bb1318:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb131c:     	ldr	x7, [x7, #0x388]
100bb1320:     	mov	w1, #0x1da              ; =474
100bb1324:     	b	0x100bb166c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f38>
100bb1328:     	stur	x28, [x29, #-0xb0]
100bb132c:     	mov	w8, #0x1e3              ; =483
100bb1330:     	ldr	x9, [sp, #0x120]
100bb1334:     	str	w8, [x9, #0x28]
100bb1338:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb133c:     	ldr	x2, [x8, #0x2f0]
100bb1340:     	ldur	x0, [x29, #-0xd8]
100bb1344:     	ldur	x1, [x29, #-0x88]
100bb1348:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb134c:     	stur	x0, [x29, #-0xa8]
100bb1350:     	cbz	x0, 0x100bb1434 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4d00>
100bb1354:     	ldur	x8, [x29, #-0xa8]
100bb1358:     	cmp	x8, x28
100bb135c:     	b.eq	0x100bb1578 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4e44>
100bb1360:     	mov	w8, #0x1e7              ; =487
100bb1364:     	ldr	x9, [sp, #0x120]
100bb1368:     	str	w8, [x9, #0x28]
100bb136c:     	ldur	x9, [x29, #-0x80]
100bb1370:     	ldp	x8, x0, [x29, #-0xe0]
100bb1374:     	stp	x9, x8, [x29, #-0x78]
100bb1378:     	ldr	x2, [x25, #0x5a8]
100bb137c:     	sub	x3, x29, #0x78
100bb1380:     	ldur	x1, [x29, #-0xa8]
100bb1384:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1388:     	stur	x0, [x29, #-0xf8]
100bb138c:     	cbz	x0, 0x100bb1628 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4ef4>
100bb1390:     	ldur	x8, [x29, #-0xf8]
100bb1394:     	cmp	x8, x28
100bb1398:     	b.eq	0x100bb16a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f74>
100bb139c:     	mov	w8, #0x1ed              ; =493
100bb13a0:     	ldr	x9, [sp, #0x120]
100bb13a4:     	str	w8, [x9, #0x28]
100bb13a8:     	ldp	x1, x9, [x29, #-0x88]
100bb13ac:     	ldur	x8, [x29, #-0xf8]
100bb13b0:     	stp	x9, x8, [x29, #-0x78]
100bb13b4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb13b8:     	ldr	x2, [x8, #0x350]
100bb13bc:     	sub	x3, x29, #0x78
100bb13c0:     	ldur	x0, [x29, #-0xd8]
100bb13c4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb13c8:     	cbz	x0, 0x100bb180c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x50d8>
100bb13cc:     	mov	x8, x0
100bb13d0:     	mov	x24, #0x0               ; =0
100bb13d4:     	str	xzr, [sp, #0x198]
100bb13d8:     	str	xzr, [sp, #0x150]
100bb13dc:     	stur	xzr, [x29, #-0x100]
100bb13e0:     	str	xzr, [sp, #0x188]
100bb13e4:     	str	xzr, [sp, #0x1b8]
100bb13e8:     	mov	x26, #0x0               ; =0
100bb13ec:     	stur	xzr, [x29, #-0xf0]
100bb13f0:     	stur	xzr, [x29, #-0x90]
100bb13f4:     	ldr	x8, [x8]
100bb13f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb13fc:     	ldr	x9, [x9, #0x388]
100bb1400:     	stp	x9, x9, [x29, #-0xd0]
100bb1404:     	stur	x9, [x29, #-0x98]
100bb1408:     	str	x9, [sp, #0x180]
100bb140c:     	stur	x9, [x29, #-0xe8]
100bb1410:     	subs	x8, x8, #0x1
100bb1414:     	str	x8, [x0]
100bb1418:     	ldur	x28, [x29, #-0x80]
100bb141c:     	ldr	x27, [sp, #0x170]
100bb1420:     	ldp	x19, x22, [x29, #-0xe0]
100bb1424:     	ldr	x20, [sp, #0x128]
100bb1428:     	ldr	x23, [sp, #0x140]
100bb142c:     	ldr	x21, [sp, #0x1b0]
100bb1430:     	b	0x100bb19fc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52c8>
100bb1434:     	mov	x14, #0x0               ; =0
100bb1438:     	mov	x15, #0x0               ; =0
100bb143c:     	mov	x26, #0x0               ; =0
100bb1440:     	mov	x3, #0x0                ; =0
100bb1444:     	mov	x5, #0x0                ; =0
100bb1448:     	mov	x6, #0x0                ; =0
100bb144c:     	mov	x16, #0x0               ; =0
100bb1450:     	mov	x2, #0x0                ; =0
100bb1454:     	stur	xzr, [x29, #-0xa8]
100bb1458:     	stur	xzr, [x29, #-0x90]
100bb145c:     	ldur	x22, [x29, #-0xd8]
100bb1460:     	ldp	x9, x8, [x22, #0x60]
100bb1464:     	stp	x8, x9, [sp, #0x158]
100bb1468:     	ldr	x30, [x22, #0x70]
100bb146c:     	str	xzr, [x22, #0x70]
100bb1470:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1474:     	ldr	x7, [x7, #0x388]
100bb1478:     	mov	w1, #0x1e3              ; =483
100bb147c:     	b	0x100bb166c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f38>
100bb1480:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb1484:     	add	x8, x8, #0xf78
100bb1488:     	ldr	x21, [x8, #0x50]
100bb148c:     	ldr	x8, [x21]
100bb1490:     	add	x8, x8, #0x1
100bb1494:     	str	x8, [x21]
100bb1498:     	mov	w8, #0x1cd              ; =461
100bb149c:     	ldr	x9, [sp, #0x120]
100bb14a0:     	str	w8, [x9, #0x28]
100bb14a4:     	ldur	x9, [x29, #-0x80]
100bb14a8:     	ldp	x8, x0, [x29, #-0xe0]
100bb14ac:     	stp	x9, x8, [x29, #-0x78]
100bb14b0:     	stur	x21, [x29, #-0x68]
100bb14b4:     	sub	x2, x29, #0x78
100bb14b8:     	mov	x1, x20
100bb14bc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb14c0:     	stur	x0, [x29, #-0xc0]
100bb14c4:     	ldr	x8, [x20]
100bb14c8:     	subs	x8, x8, #0x1
100bb14cc:     	str	x8, [x20]
100bb14d0:     	b.eq	0x100bb1580 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4e4c>
100bb14d4:     	ldr	x8, [x21]
100bb14d8:     	subs	x8, x8, #0x1
100bb14dc:     	str	x8, [x21]
100bb14e0:     	b.eq	0x100bb15a0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4e6c>
100bb14e4:     	ldur	x8, [x29, #-0xc0]
100bb14e8:     	cbz	x8, 0x100bb15b8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4e84>
100bb14ec:     	ldur	x8, [x29, #-0xc0]
100bb14f0:     	cmp	x8, x28
100bb14f4:     	b.eq	0x100bb16a0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f6c>
100bb14f8:     	mov	w8, #0x1d5              ; =469
100bb14fc:     	ldr	x9, [sp, #0x120]
100bb1500:     	str	w8, [x9, #0x28]
100bb1504:     	ldp	x1, x9, [x29, #-0x88]
100bb1508:     	ldur	x8, [x29, #-0xc0]
100bb150c:     	stp	x9, x8, [x29, #-0x78]
100bb1510:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1514:     	ldr	x2, [x8, #0x350]
100bb1518:     	sub	x3, x29, #0x78
100bb151c:     	ldur	x0, [x29, #-0xd8]
100bb1520:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1524:     	cbz	x0, 0x100bb17b0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x507c>
100bb1528:     	mov	x8, x0
100bb152c:     	mov	x24, #0x0               ; =0
100bb1530:     	str	xzr, [sp, #0x198]
100bb1534:     	str	xzr, [sp, #0x150]
100bb1538:     	stur	xzr, [x29, #-0x100]
100bb153c:     	str	xzr, [sp, #0x188]
100bb1540:     	str	xzr, [sp, #0x1b8]
100bb1544:     	mov	x26, #0x0               ; =0
100bb1548:     	stp	xzr, xzr, [x29, #-0xf8]
100bb154c:     	mov	x9, #0x0                ; =0
100bb1550:     	stp	xzr, xzr, [x29, #-0xb8]
100bb1554:     	stur	xzr, [x29, #-0x90]
100bb1558:     	mov	x0, x8
100bb155c:     	ldr	x8, [x8]
100bb1560:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1564:     	ldr	x10, [x10, #0x388]
100bb1568:     	stp	x10, x10, [x29, #-0xd0]
100bb156c:     	stur	x10, [x29, #-0x98]
100bb1570:     	str	x10, [sp, #0x180]
100bb1574:     	b	0x100baf4a8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x2d74>
100bb1578:     	stur	xzr, [x29, #-0xf8]
100bb157c:     	b	0x100bb16ac <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f78>
100bb1580:     	ldr	x8, [x20, #0x8]
100bb1584:     	ldr	x8, [x8, #0x30]
100bb1588:     	mov	x0, x20
100bb158c:     	blr	x8
100bb1590:     	ldr	x8, [x21]
100bb1594:     	subs	x8, x8, #0x1
100bb1598:     	str	x8, [x21]
100bb159c:     	b.ne	0x100bb14e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4db0>
100bb15a0:     	ldr	x8, [x21, #0x8]
100bb15a4:     	ldr	x8, [x8, #0x30]
100bb15a8:     	mov	x0, x21
100bb15ac:     	blr	x8
100bb15b0:     	ldur	x8, [x29, #-0xc0]
100bb15b4:     	cbnz	x8, 0x100bb14ec <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4db8>
100bb15b8:     	mov	x14, #0x0               ; =0
100bb15bc:     	mov	x15, #0x0               ; =0
100bb15c0:     	mov	x26, #0x0               ; =0
100bb15c4:     	mov	x3, #0x0                ; =0
100bb15c8:     	mov	x5, #0x0                ; =0
100bb15cc:     	mov	x6, #0x0                ; =0
100bb15d0:     	mov	x16, #0x0               ; =0
100bb15d4:     	mov	x0, #0x0                ; =0
100bb15d8:     	b	0x100bb1184 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4a50>
100bb15dc:     	mov	x14, #0x0               ; =0
100bb15e0:     	mov	x15, #0x0               ; =0
100bb15e4:     	mov	x26, #0x0               ; =0
100bb15e8:     	mov	x3, #0x0                ; =0
100bb15ec:     	mov	x5, #0x0                ; =0
100bb15f0:     	mov	x6, #0x0                ; =0
100bb15f4:     	mov	x16, #0x0               ; =0
100bb15f8:     	mov	x2, #0x0                ; =0
100bb15fc:     	stur	xzr, [x29, #-0xa8]
100bb1600:     	stur	xzr, [x29, #-0x90]
100bb1604:     	ldur	x22, [x29, #-0xd8]
100bb1608:     	ldp	x9, x8, [x22, #0x60]
100bb160c:     	stp	x8, x9, [sp, #0x158]
100bb1610:     	ldr	x30, [x22, #0x70]
100bb1614:     	str	xzr, [x22, #0x70]
100bb1618:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb161c:     	ldr	x7, [x7, #0x388]
100bb1620:     	mov	w1, #0x1df              ; =479
100bb1624:     	b	0x100bb166c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f38>
100bb1628:     	mov	x14, #0x0               ; =0
100bb162c:     	mov	x15, #0x0               ; =0
100bb1630:     	mov	x26, #0x0               ; =0
100bb1634:     	mov	x3, #0x0                ; =0
100bb1638:     	mov	x5, #0x0                ; =0
100bb163c:     	mov	x6, #0x0                ; =0
100bb1640:     	mov	x16, #0x0               ; =0
100bb1644:     	mov	x2, #0x0                ; =0
100bb1648:     	stur	xzr, [x29, #-0x90]
100bb164c:     	ldur	x22, [x29, #-0xd8]
100bb1650:     	ldp	x9, x8, [x22, #0x60]
100bb1654:     	stp	x8, x9, [sp, #0x158]
100bb1658:     	ldr	x30, [x22, #0x70]
100bb165c:     	str	xzr, [x22, #0x70]
100bb1660:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1664:     	ldr	x7, [x7, #0x388]
100bb1668:     	mov	w1, #0x1e7              ; =487
100bb166c:     	stp	xzr, xzr, [x22, #0x60]
100bb1670:     	stp	x7, x7, [x29, #-0xd0]
100bb1674:     	stur	x7, [x29, #-0x98]
100bb1678:     	mov	x21, x7
100bb167c:     	ldr	x9, [sp, #0x168]
100bb1680:     	ldp	x10, x11, [sp, #0x130]
100bb1684:     	ldp	x25, x27, [sp, #0x120]
100bb1688:     	ldp	x23, x17, [sp, #0x140]
100bb168c:     	ldr	x12, [sp, #0x178]
100bb1690:     	ldr	x13, [sp, #0x1b0]
100bb1694:     	ldur	x8, [x29, #-0xa0]
100bb1698:     	ldr	x4, [sp, #0x190]
100bb169c:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb16a0:     	stur	x28, [x29, #-0xc0]
100bb16a4:     	b	0x100bb0ff4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x48c0>
100bb16a8:     	stur	x28, [x29, #-0xf8]
100bb16ac:     	mov	w8, #0x1f3              ; =499
100bb16b0:     	ldr	x9, [sp, #0x120]
100bb16b4:     	str	w8, [x9, #0x28]
100bb16b8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb16bc:     	ldr	x2, [x8, #0x300]
100bb16c0:     	ldur	x0, [x29, #-0xd8]
100bb16c4:     	ldur	x1, [x29, #-0x88]
100bb16c8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb16cc:     	stur	x0, [x29, #-0xf0]
100bb16d0:     	cbz	x0, 0x100bb176c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5038>
100bb16d4:     	ldur	x8, [x29, #-0xf0]
100bb16d8:     	cmp	x8, x28
100bb16dc:     	b.eq	0x100bb1804 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x50d0>
100bb16e0:     	mov	w8, #0x1f5              ; =501
100bb16e4:     	ldr	x9, [sp, #0x120]
100bb16e8:     	str	w8, [x9, #0x28]
100bb16ec:     	ldur	x9, [x29, #-0x80]
100bb16f0:     	ldp	x8, x0, [x29, #-0xe0]
100bb16f4:     	stp	x9, x8, [x29, #-0x78]
100bb16f8:     	ldr	x2, [x25, #0x5a8]
100bb16fc:     	sub	x3, x29, #0x78
100bb1700:     	ldur	x1, [x29, #-0xf0]
100bb1704:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1708:     	str	x0, [sp, #0x1a0]
100bb170c:     	cbz	x0, 0x100bb1878 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5144>
100bb1710:     	ldr	x8, [sp, #0x1a0]
100bb1714:     	cmp	x8, x28
100bb1718:     	b.eq	0x100bb18e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x51b0>
100bb171c:     	mov	w8, #0x1fa              ; =506
100bb1720:     	ldr	x9, [sp, #0x120]
100bb1724:     	str	w8, [x9, #0x28]
100bb1728:     	ldp	x1, x9, [x29, #-0x88]
100bb172c:     	ldr	x8, [sp, #0x1a0]
100bb1730:     	stp	x9, x8, [x29, #-0x78]
100bb1734:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1738:     	ldr	x2, [x8, #0x350]
100bb173c:     	sub	x3, x29, #0x78
100bb1740:     	ldur	x0, [x29, #-0xd8]
100bb1744:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1748:     	cbz	x0, 0x100bb1a48 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5314>
100bb174c:     	mov	x8, x0
100bb1750:     	mov	x24, #0x0               ; =0
100bb1754:     	str	xzr, [sp, #0x198]
100bb1758:     	str	xzr, [sp, #0x150]
100bb175c:     	stur	xzr, [x29, #-0x100]
100bb1760:     	str	xzr, [sp, #0x188]
100bb1764:     	str	xzr, [sp, #0x1b8]
100bb1768:     	b	0x100bb19b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5280>
100bb176c:     	mov	x14, #0x0               ; =0
100bb1770:     	mov	x15, #0x0               ; =0
100bb1774:     	mov	x26, #0x0               ; =0
100bb1778:     	mov	x3, #0x0                ; =0
100bb177c:     	mov	x5, #0x0                ; =0
100bb1780:     	mov	x6, #0x0                ; =0
100bb1784:     	mov	x16, #0x0               ; =0
100bb1788:     	stur	xzr, [x29, #-0x90]
100bb178c:     	ldur	x22, [x29, #-0xd8]
100bb1790:     	ldp	x9, x8, [x22, #0x60]
100bb1794:     	stp	x8, x9, [sp, #0x158]
100bb1798:     	ldr	x30, [x22, #0x70]
100bb179c:     	str	xzr, [x22, #0x70]
100bb17a0:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb17a4:     	ldr	x7, [x7, #0x388]
100bb17a8:     	mov	w1, #0x1f3              ; =499
100bb17ac:     	b	0x100bb184c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5118>
100bb17b0:     	mov	x14, #0x0               ; =0
100bb17b4:     	mov	x15, #0x0               ; =0
100bb17b8:     	mov	x26, #0x0               ; =0
100bb17bc:     	mov	x3, #0x0                ; =0
100bb17c0:     	mov	x5, #0x0                ; =0
100bb17c4:     	mov	x6, #0x0                ; =0
100bb17c8:     	mov	x16, #0x0               ; =0
100bb17cc:     	mov	x2, #0x0                ; =0
100bb17d0:     	stp	xzr, xzr, [x29, #-0xb0]
100bb17d4:     	stur	xzr, [x29, #-0xb8]
100bb17d8:     	stur	xzr, [x29, #-0x90]
100bb17dc:     	ldur	x22, [x29, #-0xd8]
100bb17e0:     	ldp	x9, x8, [x22, #0x60]
100bb17e4:     	stp	x8, x9, [sp, #0x158]
100bb17e8:     	ldr	x30, [x22, #0x70]
100bb17ec:     	str	xzr, [x22, #0x70]
100bb17f0:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb17f4:     	ldr	x7, [x7, #0x388]
100bb17f8:     	stp	xzr, xzr, [x22, #0x60]
100bb17fc:     	mov	w1, #0x1d5              ; =469
100bb1800:     	b	0x100bb1670 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x4f3c>
100bb1804:     	str	xzr, [sp, #0x1a0]
100bb1808:     	b	0x100bb18e8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x51b4>
100bb180c:     	mov	x14, #0x0               ; =0
100bb1810:     	mov	x15, #0x0               ; =0
100bb1814:     	mov	x26, #0x0               ; =0
100bb1818:     	mov	x3, #0x0                ; =0
100bb181c:     	mov	x5, #0x0                ; =0
100bb1820:     	mov	x6, #0x0                ; =0
100bb1824:     	mov	x16, #0x0               ; =0
100bb1828:     	stur	xzr, [x29, #-0x90]
100bb182c:     	ldur	x22, [x29, #-0xd8]
100bb1830:     	ldp	x9, x8, [x22, #0x60]
100bb1834:     	stp	x8, x9, [sp, #0x158]
100bb1838:     	ldr	x30, [x22, #0x70]
100bb183c:     	str	xzr, [x22, #0x70]
100bb1840:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1844:     	ldr	x7, [x7, #0x388]
100bb1848:     	mov	w1, #0x1ed              ; =493
100bb184c:     	stp	xzr, xzr, [x22, #0x60]
100bb1850:     	stp	x7, x7, [x29, #-0xd0]
100bb1854:     	stur	x7, [x29, #-0x98]
100bb1858:     	mov	x21, x7
100bb185c:     	ldr	x9, [sp, #0x168]
100bb1860:     	ldp	x10, x11, [sp, #0x130]
100bb1864:     	ldp	x25, x27, [sp, #0x120]
100bb1868:     	ldp	x23, x17, [sp, #0x140]
100bb186c:     	ldr	x12, [sp, #0x178]
100bb1870:     	ldr	x13, [sp, #0x1b0]
100bb1874:     	b	0x100bb1ab8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5384>
100bb1878:     	mov	x14, #0x0               ; =0
100bb187c:     	mov	x15, #0x0               ; =0
100bb1880:     	mov	x26, #0x0               ; =0
100bb1884:     	mov	x3, #0x0                ; =0
100bb1888:     	mov	x5, #0x0                ; =0
100bb188c:     	mov	x6, #0x0                ; =0
100bb1890:     	mov	x16, #0x0               ; =0
100bb1894:     	stur	xzr, [x29, #-0x90]
100bb1898:     	ldur	x22, [x29, #-0xd8]
100bb189c:     	ldp	x9, x8, [x22, #0x60]
100bb18a0:     	stp	x8, x9, [sp, #0x158]
100bb18a4:     	ldr	x30, [x22, #0x70]
100bb18a8:     	str	xzr, [x22, #0x70]
100bb18ac:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb18b0:     	ldr	x7, [x7, #0x388]
100bb18b4:     	mov	w1, #0x1f5              ; =501
100bb18b8:     	stp	xzr, xzr, [x22, #0x60]
100bb18bc:     	stp	x7, x7, [x29, #-0xd0]
100bb18c0:     	stur	x7, [x29, #-0x98]
100bb18c4:     	mov	x21, x7
100bb18c8:     	ldr	x9, [sp, #0x168]
100bb18cc:     	ldp	x10, x11, [sp, #0x130]
100bb18d0:     	ldp	x25, x27, [sp, #0x120]
100bb18d4:     	ldr	x23, [sp, #0x140]
100bb18d8:     	ldr	x12, [sp, #0x178]
100bb18dc:     	ldr	x13, [sp, #0x1b0]
100bb18e0:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb18e4:     	str	x28, [sp, #0x1a0]
100bb18e8:     	mov	w21, #0x1fd             ; =509
100bb18ec:     	ldr	x8, [sp, #0x120]
100bb18f0:     	str	w21, [x8, #0x28]
100bb18f4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb18f8:     	ldr	x2, [x8, #0x2b8]
100bb18fc:     	ldur	x0, [x29, #-0xd8]
100bb1900:     	ldur	x1, [x29, #-0x88]
100bb1904:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb1908:     	cbz	x0, 0x100bb1a08 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52d4>
100bb190c:     	mov	x20, x0
100bb1910:     	ldr	x8, [sp, #0x120]
100bb1914:     	str	w21, [x8, #0x28]
100bb1918:     	ldur	x9, [x29, #-0x80]
100bb191c:     	ldp	x8, x0, [x29, #-0xe0]
100bb1920:     	stp	x9, x8, [x29, #-0x78]
100bb1924:     	ldr	x2, [x25, #0x5a8]
100bb1928:     	sub	x3, x29, #0x78
100bb192c:     	mov	x1, x20
100bb1930:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1934:     	str	x0, [sp, #0x1b8]
100bb1938:     	ldr	x8, [x20]
100bb193c:     	subs	x8, x8, #0x1
100bb1940:     	str	x8, [x20]
100bb1944:     	b.ne	0x100bb1958 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5224>
100bb1948:     	ldr	x8, [x20, #0x8]
100bb194c:     	ldr	x8, [x8, #0x30]
100bb1950:     	mov	x0, x20
100bb1954:     	blr	x8
100bb1958:     	ldr	x8, [sp, #0x1b8]
100bb195c:     	cbz	x8, 0x100bb1a08 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52d4>
100bb1960:     	ldr	x8, [sp, #0x1b8]
100bb1964:     	cmp	x8, x28
100bb1968:     	b.eq	0x100bb1ac8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5394>
100bb196c:     	mov	w8, #0x202              ; =514
100bb1970:     	ldr	x9, [sp, #0x120]
100bb1974:     	str	w8, [x9, #0x28]
100bb1978:     	ldp	x1, x9, [x29, #-0x88]
100bb197c:     	ldr	x8, [sp, #0x1b8]
100bb1980:     	stp	x9, x8, [x29, #-0x78]
100bb1984:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1988:     	ldr	x2, [x8, #0x350]
100bb198c:     	sub	x3, x29, #0x78
100bb1990:     	ldur	x0, [x29, #-0xd8]
100bb1994:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1998:     	cbz	x0, 0x100bb1bb4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5480>
100bb199c:     	mov	x8, x0
100bb19a0:     	mov	x24, #0x0               ; =0
100bb19a4:     	str	xzr, [sp, #0x198]
100bb19a8:     	str	xzr, [sp, #0x150]
100bb19ac:     	stur	xzr, [x29, #-0x100]
100bb19b0:     	str	xzr, [sp, #0x188]
100bb19b4:     	stur	xzr, [x29, #-0x90]
100bb19b8:     	mov	x0, x8
100bb19bc:     	ldr	x8, [x8]
100bb19c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb19c4:     	ldr	x9, [x9, #0x388]
100bb19c8:     	stp	x9, x9, [x29, #-0xd0]
100bb19cc:     	stur	x9, [x29, #-0x98]
100bb19d0:     	str	x9, [sp, #0x180]
100bb19d4:     	stur	x9, [x29, #-0xe8]
100bb19d8:     	subs	x8, x8, #0x1
100bb19dc:     	str	x8, [x0]
100bb19e0:     	ldur	x28, [x29, #-0x80]
100bb19e4:     	ldr	x27, [sp, #0x170]
100bb19e8:     	ldp	x19, x22, [x29, #-0xe0]
100bb19ec:     	ldr	x20, [sp, #0x128]
100bb19f0:     	ldr	x23, [sp, #0x140]
100bb19f4:     	ldr	x21, [sp, #0x1b0]
100bb19f8:     	ldr	x26, [sp, #0x1a0]
100bb19fc:     	ldur	x9, [x29, #-0xa8]
100bb1a00:     	b.ne	0x100bada6c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1338>
100bb1a04:     	b	0x100bada58 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1324>
100bb1a08:     	mov	x14, #0x0               ; =0
100bb1a0c:     	mov	x15, #0x0               ; =0
100bb1a10:     	mov	x26, #0x0               ; =0
100bb1a14:     	mov	x3, #0x0                ; =0
100bb1a18:     	mov	x5, #0x0                ; =0
100bb1a1c:     	mov	x6, #0x0                ; =0
100bb1a20:     	stur	xzr, [x29, #-0x90]
100bb1a24:     	ldur	x22, [x29, #-0xd8]
100bb1a28:     	ldp	x9, x8, [x22, #0x60]
100bb1a2c:     	stp	x8, x9, [sp, #0x158]
100bb1a30:     	ldr	x30, [x22, #0x70]
100bb1a34:     	str	xzr, [x22, #0x70]
100bb1a38:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1a3c:     	ldr	x7, [x7, #0x388]
100bb1a40:     	mov	w1, #0x1fd              ; =509
100bb1a44:     	b	0x100bb1a84 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5350>
100bb1a48:     	mov	x14, #0x0               ; =0
100bb1a4c:     	mov	x15, #0x0               ; =0
100bb1a50:     	mov	x26, #0x0               ; =0
100bb1a54:     	mov	x3, #0x0                ; =0
100bb1a58:     	mov	x5, #0x0                ; =0
100bb1a5c:     	mov	x6, #0x0                ; =0
100bb1a60:     	stur	xzr, [x29, #-0x90]
100bb1a64:     	ldur	x22, [x29, #-0xd8]
100bb1a68:     	ldp	x9, x8, [x22, #0x60]
100bb1a6c:     	stp	x8, x9, [sp, #0x158]
100bb1a70:     	ldr	x30, [x22, #0x70]
100bb1a74:     	str	xzr, [x22, #0x70]
100bb1a78:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1a7c:     	ldr	x7, [x7, #0x388]
100bb1a80:     	mov	w1, #0x1fa              ; =506
100bb1a84:     	stp	xzr, xzr, [x22, #0x60]
100bb1a88:     	stp	x7, x7, [x29, #-0xd0]
100bb1a8c:     	stur	x7, [x29, #-0x98]
100bb1a90:     	mov	x21, x7
100bb1a94:     	ldr	x9, [sp, #0x168]
100bb1a98:     	ldp	x10, x11, [sp, #0x130]
100bb1a9c:     	ldp	x25, x27, [sp, #0x120]
100bb1aa0:     	ldr	x23, [sp, #0x140]
100bb1aa4:     	ldr	x12, [sp, #0x178]
100bb1aa8:     	ldr	x13, [sp, #0x1b0]
100bb1aac:     	ldr	x16, [sp, #0x1a0]
100bb1ab0:     	ldr	x17, [sp, #0x148]
100bb1ab4:     	ldur	x0, [x29, #-0xf0]
100bb1ab8:     	ldur	x8, [x29, #-0xa0]
100bb1abc:     	ldur	x2, [x29, #-0xf8]
100bb1ac0:     	ldr	x4, [sp, #0x190]
100bb1ac4:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb1ac8:     	mov	w21, #0x205             ; =517
100bb1acc:     	ldr	x8, [sp, #0x120]
100bb1ad0:     	str	w21, [x8, #0x28]
100bb1ad4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1ad8:     	ldr	x2, [x8, #0x308]
100bb1adc:     	ldur	x0, [x29, #-0xd8]
100bb1ae0:     	ldur	x1, [x29, #-0x88]
100bb1ae4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb1ae8:     	cbz	x0, 0x100bb1c28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x54f4>
100bb1aec:     	mov	x20, x0
100bb1af0:     	ldr	x8, [sp, #0x120]
100bb1af4:     	str	w21, [x8, #0x28]
100bb1af8:     	ldur	x9, [x29, #-0x80]
100bb1afc:     	ldp	x8, x0, [x29, #-0xe0]
100bb1b00:     	stp	x9, x8, [x29, #-0x78]
100bb1b04:     	ldr	x2, [x25, #0x5a8]
100bb1b08:     	sub	x3, x29, #0x78
100bb1b0c:     	mov	x1, x20
100bb1b10:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1b14:     	str	x0, [sp, #0x188]
100bb1b18:     	ldr	x8, [x20]
100bb1b1c:     	subs	x8, x8, #0x1
100bb1b20:     	str	x8, [x20]
100bb1b24:     	b.ne	0x100bb1b38 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5404>
100bb1b28:     	ldr	x8, [x20, #0x8]
100bb1b2c:     	ldr	x8, [x8, #0x30]
100bb1b30:     	mov	x0, x20
100bb1b34:     	blr	x8
100bb1b38:     	ldr	x8, [sp, #0x188]
100bb1b3c:     	cbz	x8, 0x100bb1c28 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x54f4>
100bb1b40:     	ldr	x8, [sp, #0x188]
100bb1b44:     	cmp	x8, x28
100bb1b48:     	b.eq	0x100bb1c78 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5544>
100bb1b4c:     	mov	w8, #0x20a              ; =522
100bb1b50:     	ldr	x9, [sp, #0x120]
100bb1b54:     	str	w8, [x9, #0x28]
100bb1b58:     	ldp	x1, x9, [x29, #-0x88]
100bb1b5c:     	ldr	x8, [sp, #0x188]
100bb1b60:     	stp	x9, x8, [x29, #-0x78]
100bb1b64:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1b68:     	ldr	x2, [x8, #0x350]
100bb1b6c:     	sub	x3, x29, #0x78
100bb1b70:     	ldur	x0, [x29, #-0xd8]
100bb1b74:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1b78:     	cbz	x0, 0x100bb1d64 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5630>
100bb1b7c:     	mov	x8, x0
100bb1b80:     	mov	x24, #0x0               ; =0
100bb1b84:     	str	xzr, [sp, #0x198]
100bb1b88:     	str	xzr, [sp, #0x150]
100bb1b8c:     	stur	xzr, [x29, #-0x100]
100bb1b90:     	stur	xzr, [x29, #-0x90]
100bb1b94:     	ldr	x8, [x8]
100bb1b98:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1b9c:     	ldr	x9, [x9, #0x388]
100bb1ba0:     	str	x9, [sp, #0x180]
100bb1ba4:     	stp	x9, x9, [x29, #-0xd0]
100bb1ba8:     	stur	x9, [x29, #-0x98]
100bb1bac:     	str	x9, [sp, #0x1b8]
100bb1bb0:     	b	0x100bb19d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52a0>
100bb1bb4:     	mov	x14, #0x0               ; =0
100bb1bb8:     	mov	x15, #0x0               ; =0
100bb1bbc:     	mov	x26, #0x0               ; =0
100bb1bc0:     	mov	x3, #0x0                ; =0
100bb1bc4:     	mov	x5, #0x0                ; =0
100bb1bc8:     	stur	xzr, [x29, #-0x90]
100bb1bcc:     	ldur	x22, [x29, #-0xd8]
100bb1bd0:     	ldp	x9, x8, [x22, #0x60]
100bb1bd4:     	stp	x8, x9, [sp, #0x158]
100bb1bd8:     	ldr	x30, [x22, #0x70]
100bb1bdc:     	str	xzr, [x22, #0x70]
100bb1be0:     	adrp	x7, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1be4:     	ldr	x7, [x7, #0x388]
100bb1be8:     	mov	w1, #0x202              ; =514
100bb1bec:     	stp	xzr, xzr, [x22, #0x60]
100bb1bf0:     	stp	x7, x7, [x29, #-0xd0]
100bb1bf4:     	stur	x7, [x29, #-0x98]
100bb1bf8:     	mov	x21, x7
100bb1bfc:     	ldr	x9, [sp, #0x168]
100bb1c00:     	ldp	x10, x11, [sp, #0x130]
100bb1c04:     	ldp	x25, x27, [sp, #0x120]
100bb1c08:     	ldp	x23, x17, [sp, #0x140]
100bb1c0c:     	ldr	x12, [sp, #0x178]
100bb1c10:     	ldp	x13, x6, [sp, #0x1b0]
100bb1c14:     	ldr	x16, [sp, #0x1a0]
100bb1c18:     	ldp	x2, x0, [x29, #-0xf8]
100bb1c1c:     	ldur	x8, [x29, #-0xa0]
100bb1c20:     	ldr	x4, [sp, #0x190]
100bb1c24:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb1c28:     	mov	x14, #0x0               ; =0
100bb1c2c:     	mov	x15, #0x0               ; =0
100bb1c30:     	mov	x26, #0x0               ; =0
100bb1c34:     	mov	x3, #0x0                ; =0
100bb1c38:     	mov	x5, #0x0                ; =0
100bb1c3c:     	stur	xzr, [x29, #-0x90]
100bb1c40:     	ldur	x22, [x29, #-0xd8]
100bb1c44:     	ldp	x9, x8, [x22, #0x60]
100bb1c48:     	stp	x8, x9, [sp, #0x158]
100bb1c4c:     	ldr	x30, [x22, #0x70]
100bb1c50:     	str	xzr, [x22, #0x70]
100bb1c54:     	adrp	x6, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1c58:     	ldr	x6, [x6, #0x388]
100bb1c5c:     	mov	w1, #0x205              ; =517
100bb1c60:     	mov	x7, x6
100bb1c64:     	stp	xzr, xzr, [x22, #0x60]
100bb1c68:     	stp	x6, x6, [x29, #-0xd0]
100bb1c6c:     	stur	x6, [x29, #-0x98]
100bb1c70:     	mov	x21, x6
100bb1c74:     	b	0x100bb1a94 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5360>
100bb1c78:     	mov	w21, #0x20d             ; =525
100bb1c7c:     	ldr	x8, [sp, #0x120]
100bb1c80:     	str	w21, [x8, #0x28]
100bb1c84:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1c88:     	ldr	x2, [x8, #0x328]
100bb1c8c:     	ldur	x0, [x29, #-0xd8]
100bb1c90:     	ldur	x1, [x29, #-0x88]
100bb1c94:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb1c98:     	cbz	x0, 0x100bb1dd8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x56a4>
100bb1c9c:     	mov	x20, x0
100bb1ca0:     	ldr	x8, [sp, #0x120]
100bb1ca4:     	str	w21, [x8, #0x28]
100bb1ca8:     	ldur	x9, [x29, #-0x80]
100bb1cac:     	ldp	x8, x0, [x29, #-0xe0]
100bb1cb0:     	stp	x9, x8, [x29, #-0x78]
100bb1cb4:     	ldr	x2, [x25, #0x5a8]
100bb1cb8:     	sub	x3, x29, #0x78
100bb1cbc:     	mov	x1, x20
100bb1cc0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1cc4:     	stur	x0, [x29, #-0x100]
100bb1cc8:     	ldr	x8, [x20]
100bb1ccc:     	subs	x8, x8, #0x1
100bb1cd0:     	str	x8, [x20]
100bb1cd4:     	b.ne	0x100bb1ce8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x55b4>
100bb1cd8:     	ldr	x8, [x20, #0x8]
100bb1cdc:     	ldr	x8, [x8, #0x30]
100bb1ce0:     	mov	x0, x20
100bb1ce4:     	blr	x8
100bb1ce8:     	ldur	x8, [x29, #-0x100]
100bb1cec:     	cbz	x8, 0x100bb1dd8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x56a4>
100bb1cf0:     	ldur	x8, [x29, #-0x100]
100bb1cf4:     	cmp	x8, x28
100bb1cf8:     	b.eq	0x100bb1e44 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5710>
100bb1cfc:     	mov	w8, #0x212              ; =530
100bb1d00:     	ldr	x9, [sp, #0x120]
100bb1d04:     	str	w8, [x9, #0x28]
100bb1d08:     	ldp	x1, x9, [x29, #-0x88]
100bb1d0c:     	ldur	x8, [x29, #-0x100]
100bb1d10:     	stp	x9, x8, [x29, #-0x78]
100bb1d14:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1d18:     	ldr	x2, [x8, #0x350]
100bb1d1c:     	sub	x3, x29, #0x78
100bb1d20:     	ldur	x0, [x29, #-0xd8]
100bb1d24:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1d28:     	cbz	x0, 0x100bb1f2c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x57f8>
100bb1d2c:     	mov	x8, x0
100bb1d30:     	mov	x24, #0x0               ; =0
100bb1d34:     	str	xzr, [sp, #0x198]
100bb1d38:     	str	xzr, [sp, #0x150]
100bb1d3c:     	stur	xzr, [x29, #-0x90]
100bb1d40:     	ldr	x8, [x8]
100bb1d44:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1d48:     	ldr	x9, [x9, #0x388]
100bb1d4c:     	str	x9, [sp, #0x1b8]
100bb1d50:     	str	x9, [sp, #0x180]
100bb1d54:     	stp	x9, x9, [x29, #-0xd0]
100bb1d58:     	stur	x9, [x29, #-0x98]
100bb1d5c:     	str	x9, [sp, #0x188]
100bb1d60:     	b	0x100bb19d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52a0>
100bb1d64:     	mov	x14, #0x0               ; =0
100bb1d68:     	mov	x15, #0x0               ; =0
100bb1d6c:     	mov	x26, #0x0               ; =0
100bb1d70:     	mov	x3, #0x0                ; =0
100bb1d74:     	stur	xzr, [x29, #-0x90]
100bb1d78:     	ldur	x22, [x29, #-0xd8]
100bb1d7c:     	ldp	x9, x8, [x22, #0x60]
100bb1d80:     	stp	x8, x9, [sp, #0x158]
100bb1d84:     	ldr	x30, [x22, #0x70]
100bb1d88:     	str	xzr, [x22, #0x70]
100bb1d8c:     	adrp	x6, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1d90:     	ldr	x6, [x6, #0x388]
100bb1d94:     	mov	w1, #0x20a              ; =522
100bb1d98:     	mov	x7, x6
100bb1d9c:     	stp	xzr, xzr, [x22, #0x60]
100bb1da0:     	stp	x6, x6, [x29, #-0xd0]
100bb1da4:     	stur	x6, [x29, #-0x98]
100bb1da8:     	mov	x21, x6
100bb1dac:     	ldr	x9, [sp, #0x168]
100bb1db0:     	ldp	x10, x11, [sp, #0x130]
100bb1db4:     	ldp	x25, x27, [sp, #0x120]
100bb1db8:     	ldp	x23, x17, [sp, #0x140]
100bb1dbc:     	ldr	x12, [sp, #0x178]
100bb1dc0:     	ldr	x13, [sp, #0x1b0]
100bb1dc4:     	ldr	x16, [sp, #0x1a0]
100bb1dc8:     	ldp	x2, x0, [x29, #-0xf8]
100bb1dcc:     	ldur	x8, [x29, #-0xa0]
100bb1dd0:     	ldp	x5, x4, [sp, #0x188]
100bb1dd4:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb1dd8:     	mov	x14, #0x0               ; =0
100bb1ddc:     	mov	x15, #0x0               ; =0
100bb1de0:     	mov	x26, #0x0               ; =0
100bb1de4:     	mov	x3, #0x0                ; =0
100bb1de8:     	stur	xzr, [x29, #-0x90]
100bb1dec:     	ldur	x22, [x29, #-0xd8]
100bb1df0:     	ldp	x9, x8, [x22, #0x60]
100bb1df4:     	stp	x8, x9, [sp, #0x158]
100bb1df8:     	ldr	x30, [x22, #0x70]
100bb1dfc:     	str	xzr, [x22, #0x70]
100bb1e00:     	adrp	x5, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1e04:     	ldr	x5, [x5, #0x388]
100bb1e08:     	mov	w1, #0x20d              ; =525
100bb1e0c:     	mov	x7, x5
100bb1e10:     	stp	xzr, xzr, [x22, #0x60]
100bb1e14:     	stp	x5, x5, [x29, #-0xd0]
100bb1e18:     	stur	x5, [x29, #-0x98]
100bb1e1c:     	mov	x21, x5
100bb1e20:     	ldr	x9, [sp, #0x168]
100bb1e24:     	ldp	x10, x11, [sp, #0x130]
100bb1e28:     	ldp	x25, x27, [sp, #0x120]
100bb1e2c:     	ldr	x23, [sp, #0x140]
100bb1e30:     	ldr	x12, [sp, #0x178]
100bb1e34:     	ldr	x13, [sp, #0x1b0]
100bb1e38:     	ldr	x16, [sp, #0x1a0]
100bb1e3c:     	mov	x6, x5
100bb1e40:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb1e44:     	mov	w21, #0x215             ; =533
100bb1e48:     	ldr	x8, [sp, #0x120]
100bb1e4c:     	str	w21, [x8, #0x28]
100bb1e50:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1e54:     	ldr	x2, [x8, #0x330]
100bb1e58:     	ldur	x0, [x29, #-0xd8]
100bb1e5c:     	ldur	x1, [x29, #-0x88]
100bb1e60:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb1e64:     	cbz	x0, 0x100bb1fa4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5870>
100bb1e68:     	mov	x20, x0
100bb1e6c:     	ldr	x8, [sp, #0x120]
100bb1e70:     	str	w21, [x8, #0x28]
100bb1e74:     	ldur	x9, [x29, #-0x80]
100bb1e78:     	ldp	x8, x0, [x29, #-0xe0]
100bb1e7c:     	stp	x9, x8, [x29, #-0x78]
100bb1e80:     	ldr	x2, [x25, #0x5a8]
100bb1e84:     	sub	x3, x29, #0x78
100bb1e88:     	mov	x1, x20
100bb1e8c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1e90:     	str	x0, [sp, #0x150]
100bb1e94:     	ldr	x8, [x20]
100bb1e98:     	subs	x8, x8, #0x1
100bb1e9c:     	str	x8, [x20]
100bb1ea0:     	b.ne	0x100bb1eb4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5780>
100bb1ea4:     	ldr	x8, [x20, #0x8]
100bb1ea8:     	ldr	x8, [x8, #0x30]
100bb1eac:     	mov	x0, x20
100bb1eb0:     	blr	x8
100bb1eb4:     	ldr	x8, [sp, #0x150]
100bb1eb8:     	cbz	x8, 0x100bb1fa4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5870>
100bb1ebc:     	ldr	x8, [sp, #0x150]
100bb1ec0:     	cmp	x8, x28
100bb1ec4:     	b.eq	0x100bb2010 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x58dc>
100bb1ec8:     	mov	w8, #0x21a              ; =538
100bb1ecc:     	ldr	x9, [sp, #0x120]
100bb1ed0:     	str	w8, [x9, #0x28]
100bb1ed4:     	ldp	x1, x9, [x29, #-0x88]
100bb1ed8:     	ldr	x8, [sp, #0x150]
100bb1edc:     	stp	x9, x8, [x29, #-0x78]
100bb1ee0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb1ee4:     	ldr	x2, [x8, #0x350]
100bb1ee8:     	sub	x3, x29, #0x78
100bb1eec:     	ldur	x0, [x29, #-0xd8]
100bb1ef0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb1ef4:     	cbz	x0, 0x100bb20f8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x59c4>
100bb1ef8:     	mov	x8, x0
100bb1efc:     	mov	x24, #0x0               ; =0
100bb1f00:     	str	xzr, [sp, #0x198]
100bb1f04:     	stur	xzr, [x29, #-0x90]
100bb1f08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1f0c:     	ldr	x9, [x9, #0x388]
100bb1f10:     	ldr	x8, [x8]
100bb1f14:     	stp	x9, x9, [sp, #0x180]
100bb1f18:     	str	x9, [sp, #0x1b8]
100bb1f1c:     	stp	x9, x9, [x29, #-0xd0]
100bb1f20:     	stur	x9, [x29, #-0x98]
100bb1f24:     	stur	x9, [x29, #-0x100]
100bb1f28:     	b	0x100bb19d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52a0>
100bb1f2c:     	mov	x14, #0x0               ; =0
100bb1f30:     	mov	x15, #0x0               ; =0
100bb1f34:     	mov	x26, #0x0               ; =0
100bb1f38:     	stur	xzr, [x29, #-0x90]
100bb1f3c:     	ldur	x22, [x29, #-0xd8]
100bb1f40:     	ldp	x9, x8, [x22, #0x60]
100bb1f44:     	stp	x8, x9, [sp, #0x158]
100bb1f48:     	ldr	x30, [x22, #0x70]
100bb1f4c:     	str	xzr, [x22, #0x70]
100bb1f50:     	adrp	x5, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1f54:     	ldr	x5, [x5, #0x388]
100bb1f58:     	mov	w1, #0x212              ; =530
100bb1f5c:     	mov	x7, x5
100bb1f60:     	stp	xzr, xzr, [x22, #0x60]
100bb1f64:     	stp	x5, x5, [x29, #-0xd0]
100bb1f68:     	stur	x5, [x29, #-0x98]
100bb1f6c:     	mov	x21, x5
100bb1f70:     	ldr	x9, [sp, #0x168]
100bb1f74:     	ldp	x10, x11, [sp, #0x130]
100bb1f78:     	ldp	x25, x27, [sp, #0x120]
100bb1f7c:     	ldp	x23, x17, [sp, #0x140]
100bb1f80:     	ldr	x12, [sp, #0x178]
100bb1f84:     	ldr	x13, [sp, #0x1b0]
100bb1f88:     	ldr	x16, [sp, #0x1a0]
100bb1f8c:     	mov	x6, x5
100bb1f90:     	ldp	x2, x0, [x29, #-0xf8]
100bb1f94:     	ldur	x8, [x29, #-0xa0]
100bb1f98:     	ldur	x3, [x29, #-0x100]
100bb1f9c:     	ldr	x4, [sp, #0x190]
100bb1fa0:     	b	0x100bac9b4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x280>
100bb1fa4:     	mov	x14, #0x0               ; =0
100bb1fa8:     	mov	x15, #0x0               ; =0
100bb1fac:     	mov	x26, #0x0               ; =0
100bb1fb0:     	stur	xzr, [x29, #-0x90]
100bb1fb4:     	ldur	x22, [x29, #-0xd8]
100bb1fb8:     	ldp	x9, x8, [x22, #0x60]
100bb1fbc:     	stp	x8, x9, [sp, #0x158]
100bb1fc0:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb1fc4:     	ldr	x3, [x3, #0x388]
100bb1fc8:     	ldr	x30, [x22, #0x70]
100bb1fcc:     	stp	xzr, xzr, [x22, #0x68]
100bb1fd0:     	mov	w1, #0x215              ; =533
100bb1fd4:     	mov	x5, x3
100bb1fd8:     	mov	x7, x3
100bb1fdc:     	str	xzr, [x22, #0x60]
100bb1fe0:     	stp	x3, x3, [x29, #-0xd0]
100bb1fe4:     	stur	x3, [x29, #-0x98]
100bb1fe8:     	mov	x21, x3
100bb1fec:     	ldr	x9, [sp, #0x168]
100bb1ff0:     	ldp	x10, x11, [sp, #0x130]
100bb1ff4:     	ldp	x25, x27, [sp, #0x120]
100bb1ff8:     	ldr	x23, [sp, #0x140]
100bb1ffc:     	ldr	x12, [sp, #0x178]
100bb2000:     	ldr	x13, [sp, #0x1b0]
100bb2004:     	ldr	x16, [sp, #0x1a0]
100bb2008:     	mov	x6, x3
100bb200c:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb2010:     	mov	w21, #0x21d             ; =541
100bb2014:     	ldr	x8, [sp, #0x120]
100bb2018:     	str	w21, [x8, #0x28]
100bb201c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2020:     	ldr	x2, [x8, #0x318]
100bb2024:     	ldur	x0, [x29, #-0xd8]
100bb2028:     	ldur	x1, [x29, #-0x88]
100bb202c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb2030:     	cbz	x0, 0x100bb2164 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5a30>
100bb2034:     	mov	x20, x0
100bb2038:     	ldr	x8, [sp, #0x120]
100bb203c:     	str	w21, [x8, #0x28]
100bb2040:     	ldur	x9, [x29, #-0x80]
100bb2044:     	ldp	x8, x0, [x29, #-0xe0]
100bb2048:     	stp	x9, x8, [x29, #-0x78]
100bb204c:     	ldr	x2, [x25, #0x5a8]
100bb2050:     	sub	x3, x29, #0x78
100bb2054:     	mov	x1, x20
100bb2058:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb205c:     	str	x0, [sp, #0x198]
100bb2060:     	ldr	x8, [x20]
100bb2064:     	subs	x8, x8, #0x1
100bb2068:     	str	x8, [x20]
100bb206c:     	b.ne	0x100bb2080 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x594c>
100bb2070:     	ldr	x8, [x20, #0x8]
100bb2074:     	ldr	x8, [x8, #0x30]
100bb2078:     	mov	x0, x20
100bb207c:     	blr	x8
100bb2080:     	ldr	x8, [sp, #0x198]
100bb2084:     	cbz	x8, 0x100bb2164 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5a30>
100bb2088:     	ldr	x8, [sp, #0x198]
100bb208c:     	cmp	x8, x28
100bb2090:     	b.eq	0x100bb21c8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5a94>
100bb2094:     	mov	w8, #0x222              ; =546
100bb2098:     	ldr	x9, [sp, #0x120]
100bb209c:     	str	w8, [x9, #0x28]
100bb20a0:     	ldp	x1, x9, [x29, #-0x88]
100bb20a4:     	ldr	x8, [sp, #0x198]
100bb20a8:     	stp	x9, x8, [x29, #-0x78]
100bb20ac:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb20b0:     	ldr	x2, [x8, #0x350]
100bb20b4:     	sub	x3, x29, #0x78
100bb20b8:     	ldur	x0, [x29, #-0xd8]
100bb20bc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb20c0:     	cbz	x0, 0x100bb22d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5ba0>
100bb20c4:     	mov	x8, x0
100bb20c8:     	mov	x24, #0x0               ; =0
100bb20cc:     	stur	xzr, [x29, #-0x90]
100bb20d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb20d4:     	ldr	x9, [x9, #0x388]
100bb20d8:     	stur	x9, [x29, #-0x100]
100bb20dc:     	ldr	x8, [x8]
100bb20e0:     	stp	x9, x9, [sp, #0x180]
100bb20e4:     	str	x9, [sp, #0x1b8]
100bb20e8:     	stp	x9, x9, [x29, #-0xd0]
100bb20ec:     	stur	x9, [x29, #-0x98]
100bb20f0:     	str	x9, [sp, #0x150]
100bb20f4:     	b	0x100bb19d4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52a0>
100bb20f8:     	mov	x14, #0x0               ; =0
100bb20fc:     	mov	x15, #0x0               ; =0
100bb2100:     	stur	xzr, [x29, #-0x90]
100bb2104:     	ldur	x22, [x29, #-0xd8]
100bb2108:     	ldp	x9, x8, [x22, #0x60]
100bb210c:     	stp	x8, x9, [sp, #0x158]
100bb2110:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2114:     	ldr	x3, [x3, #0x388]
100bb2118:     	ldr	x30, [x22, #0x70]
100bb211c:     	stp	xzr, xzr, [x22, #0x68]
100bb2120:     	mov	w1, #0x21a              ; =538
100bb2124:     	mov	x5, x3
100bb2128:     	mov	x7, x3
100bb212c:     	str	xzr, [x22, #0x60]
100bb2130:     	stp	x3, x3, [x29, #-0xd0]
100bb2134:     	stur	x3, [x29, #-0x98]
100bb2138:     	mov	x21, x3
100bb213c:     	ldr	x9, [sp, #0x168]
100bb2140:     	ldp	x10, x11, [sp, #0x130]
100bb2144:     	ldp	x25, x27, [sp, #0x120]
100bb2148:     	ldr	x23, [sp, #0x140]
100bb214c:     	ldr	x12, [sp, #0x178]
100bb2150:     	ldr	x13, [sp, #0x1b0]
100bb2154:     	ldr	x16, [sp, #0x1a0]
100bb2158:     	mov	x6, x3
100bb215c:     	ldr	x26, [sp, #0x150]
100bb2160:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb2164:     	mov	x14, #0x0               ; =0
100bb2168:     	mov	x15, #0x0               ; =0
100bb216c:     	stur	xzr, [x29, #-0x90]
100bb2170:     	ldur	x22, [x29, #-0xd8]
100bb2174:     	ldp	x9, x8, [x22, #0x60]
100bb2178:     	stp	x8, x9, [sp, #0x158]
100bb217c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2180:     	ldr	x26, [x26, #0x388]
100bb2184:     	mov	w1, #0x21d              ; =541
100bb2188:     	ldr	x30, [x22, #0x70]
100bb218c:     	stp	xzr, xzr, [x22, #0x68]
100bb2190:     	mov	x3, x26
100bb2194:     	mov	x5, x26
100bb2198:     	mov	x7, x26
100bb219c:     	str	xzr, [x22, #0x60]
100bb21a0:     	stp	x26, x26, [x29, #-0xd0]
100bb21a4:     	stur	x26, [x29, #-0x98]
100bb21a8:     	mov	x21, x26
100bb21ac:     	ldr	x9, [sp, #0x168]
100bb21b0:     	ldp	x10, x11, [sp, #0x130]
100bb21b4:     	ldp	x25, x27, [sp, #0x120]
100bb21b8:     	ldr	x23, [sp, #0x140]
100bb21bc:     	ldr	x12, [sp, #0x178]
100bb21c0:     	ldr	x13, [sp, #0x1b0]
100bb21c4:     	b	0x100bb2334 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c00>
100bb21c8:     	mov	w21, #0x225             ; =549
100bb21cc:     	ldr	x8, [sp, #0x120]
100bb21d0:     	str	w21, [x8, #0x28]
100bb21d4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb21d8:     	ldr	x2, [x8, #0x310]
100bb21dc:     	ldur	x0, [x29, #-0xd8]
100bb21e0:     	ldur	x1, [x29, #-0x88]
100bb21e4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb21e8:     	cbz	x0, 0x100bb2340 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c0c>
100bb21ec:     	mov	x20, x0
100bb21f0:     	ldr	x8, [sp, #0x120]
100bb21f4:     	str	w21, [x8, #0x28]
100bb21f8:     	ldur	x9, [x29, #-0x80]
100bb21fc:     	ldp	x8, x0, [x29, #-0xe0]
100bb2200:     	stp	x9, x8, [x29, #-0x78]
100bb2204:     	ldr	x2, [x25, #0x5a8]
100bb2208:     	sub	x3, x29, #0x78
100bb220c:     	mov	x1, x20
100bb2210:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb2214:     	str	x0, [sp, #0x1a8]
100bb2218:     	ldr	x8, [x20]
100bb221c:     	subs	x8, x8, #0x1
100bb2220:     	str	x8, [x20]
100bb2224:     	b.ne	0x100bb2238 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5b04>
100bb2228:     	ldr	x8, [x20, #0x8]
100bb222c:     	ldr	x8, [x8, #0x30]
100bb2230:     	mov	x0, x20
100bb2234:     	blr	x8
100bb2238:     	ldr	x8, [sp, #0x1a8]
100bb223c:     	cbz	x8, 0x100bb2340 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c0c>
100bb2240:     	ldr	x8, [sp, #0x1a8]
100bb2244:     	cmp	x8, x28
100bb2248:     	b.eq	0x100bb23a4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5c70>
100bb224c:     	mov	w8, #0x22a              ; =554
100bb2250:     	ldr	x9, [sp, #0x120]
100bb2254:     	str	w8, [x9, #0x28]
100bb2258:     	ldp	x1, x9, [x29, #-0x88]
100bb225c:     	ldr	x8, [sp, #0x1a8]
100bb2260:     	stp	x9, x8, [x29, #-0x78]
100bb2264:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2268:     	ldr	x2, [x8, #0x350]
100bb226c:     	sub	x3, x29, #0x78
100bb2270:     	ldur	x0, [x29, #-0xd8]
100bb2274:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb2278:     	cbz	x0, 0x100bb23e4 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5cb0>
100bb227c:     	mov	x8, x0
100bb2280:     	stur	xzr, [x29, #-0x90]
100bb2284:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2288:     	ldr	x9, [x9, #0x388]
100bb228c:     	str	x9, [sp, #0x150]
100bb2290:     	stur	x9, [x29, #-0x100]
100bb2294:     	ldr	x8, [x8]
100bb2298:     	stp	x9, x9, [sp, #0x180]
100bb229c:     	str	x9, [sp, #0x1b8]
100bb22a0:     	stp	x9, x9, [x29, #-0xd0]
100bb22a4:     	stur	x9, [x29, #-0x98]
100bb22a8:     	str	x9, [sp, #0x198]
100bb22ac:     	stur	x9, [x29, #-0xe8]
100bb22b0:     	subs	x8, x8, #0x1
100bb22b4:     	str	x8, [x0]
100bb22b8:     	ldur	x28, [x29, #-0x80]
100bb22bc:     	ldr	x27, [sp, #0x170]
100bb22c0:     	ldp	x19, x22, [x29, #-0xe0]
100bb22c4:     	ldr	x20, [sp, #0x128]
100bb22c8:     	ldr	x23, [sp, #0x140]
100bb22cc:     	ldp	x24, x21, [sp, #0x1a8]
100bb22d0:     	b	0x100bb19f8 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x52c4>
100bb22d4:     	mov	x14, #0x0               ; =0
100bb22d8:     	stur	xzr, [x29, #-0x90]
100bb22dc:     	ldur	x22, [x29, #-0xd8]
100bb22e0:     	ldp	x9, x8, [x22, #0x60]
100bb22e4:     	stp	x8, x9, [sp, #0x158]
100bb22e8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb22ec:     	ldr	x26, [x26, #0x388]
100bb22f0:     	mov	w1, #0x222              ; =546
100bb22f4:     	ldr	x30, [x22, #0x70]
100bb22f8:     	stp	xzr, xzr, [x22, #0x68]
100bb22fc:     	mov	x3, x26
100bb2300:     	mov	x5, x26
100bb2304:     	mov	x7, x26
100bb2308:     	str	xzr, [x22, #0x60]
100bb230c:     	stp	x26, x26, [x29, #-0xd0]
100bb2310:     	stur	x26, [x29, #-0x98]
100bb2314:     	mov	x21, x26
100bb2318:     	ldr	x9, [sp, #0x168]
100bb231c:     	ldp	x10, x11, [sp, #0x130]
100bb2320:     	ldp	x25, x27, [sp, #0x120]
100bb2324:     	ldr	x23, [sp, #0x140]
100bb2328:     	ldr	x12, [sp, #0x178]
100bb232c:     	ldr	x13, [sp, #0x1b0]
100bb2330:     	ldr	x15, [sp, #0x198]
100bb2334:     	ldr	x16, [sp, #0x1a0]
100bb2338:     	mov	x6, x26
100bb233c:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb2340:     	mov	x14, #0x0               ; =0
100bb2344:     	stur	xzr, [x29, #-0x90]
100bb2348:     	ldur	x22, [x29, #-0xd8]
100bb234c:     	ldp	x9, x8, [x22, #0x60]
100bb2350:     	stp	x8, x9, [sp, #0x158]
100bb2354:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2358:     	ldr	x15, [x15, #0x388]
100bb235c:     	mov	w1, #0x225              ; =549
100bb2360:     	mov	x26, x15
100bb2364:     	ldr	x30, [x22, #0x70]
100bb2368:     	stp	xzr, xzr, [x22, #0x68]
100bb236c:     	mov	x3, x15
100bb2370:     	mov	x5, x15
100bb2374:     	mov	x7, x15
100bb2378:     	str	xzr, [x22, #0x60]
100bb237c:     	stp	x15, x15, [x29, #-0xd0]
100bb2380:     	stur	x15, [x29, #-0x98]
100bb2384:     	mov	x21, x15
100bb2388:     	ldr	x9, [sp, #0x168]
100bb238c:     	ldp	x10, x11, [sp, #0x130]
100bb2390:     	ldp	x25, x27, [sp, #0x120]
100bb2394:     	ldr	x23, [sp, #0x140]
100bb2398:     	ldr	x12, [sp, #0x178]
100bb239c:     	ldr	x13, [sp, #0x1b0]
100bb23a0:     	b	0x100bb2440 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5d0c>
100bb23a4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb23a8:     	ldr	x1, [x8, #0x5f0]
100bb23ac:     	ldur	x0, [x29, #-0xe0]
100bb23b0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100bb23b4:     	cmp	w0, #0x1
100bb23b8:     	b.eq	0x100bb244c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5d18>
100bb23bc:     	cmn	w0, #0x1
100bb23c0:     	b.ne	0x100bb24bc <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5d88>
100bb23c4:     	stur	xzr, [x29, #-0x90]
100bb23c8:     	ldur	x22, [x29, #-0xd8]
100bb23cc:     	ldp	x9, x8, [x22, #0x60]
100bb23d0:     	stp	x8, x9, [sp, #0x158]
100bb23d4:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb23d8:     	ldr	x14, [x14, #0x388]
100bb23dc:     	mov	w1, #0x22d              ; =557
100bb23e0:     	b	0x100bb254c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5e18>
100bb23e4:     	stur	xzr, [x29, #-0x90]
100bb23e8:     	ldur	x22, [x29, #-0xd8]
100bb23ec:     	ldp	x9, x8, [x22, #0x60]
100bb23f0:     	stp	x8, x9, [sp, #0x158]
100bb23f4:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb23f8:     	ldr	x15, [x15, #0x388]
100bb23fc:     	mov	w1, #0x22a              ; =554
100bb2400:     	mov	x26, x15
100bb2404:     	ldr	x30, [x22, #0x70]
100bb2408:     	stp	xzr, xzr, [x22, #0x68]
100bb240c:     	mov	x3, x15
100bb2410:     	mov	x5, x15
100bb2414:     	mov	x7, x15
100bb2418:     	str	xzr, [x22, #0x60]
100bb241c:     	stp	x15, x15, [x29, #-0xd0]
100bb2420:     	stur	x15, [x29, #-0x98]
100bb2424:     	mov	x21, x15
100bb2428:     	ldr	x9, [sp, #0x168]
100bb242c:     	ldp	x10, x11, [sp, #0x130]
100bb2430:     	ldp	x25, x27, [sp, #0x120]
100bb2434:     	ldr	x23, [sp, #0x140]
100bb2438:     	ldr	x12, [sp, #0x178]
100bb243c:     	ldp	x14, x13, [sp, #0x1a8]
100bb2440:     	ldr	x16, [sp, #0x1a0]
100bb2444:     	mov	x6, x15
100bb2448:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>
100bb244c:     	mov	w8, #0x22e              ; =558
100bb2450:     	ldr	x9, [sp, #0x120]
100bb2454:     	str	w8, [x9, #0x28]
100bb2458:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb245c:     	ldr	x2, [x8, #0x5f8]
100bb2460:     	ldur	x0, [x29, #-0xd8]
100bb2464:     	ldp	x1, x3, [x29, #-0x88]
100bb2468:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb246c:     	cbz	x0, 0x100bb2530 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x5dfc>
100bb2470:     	stur	xzr, [x29, #-0x90]
100bb2474:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2478:     	ldr	x24, [x24, #0x388]
100bb247c:     	str	x24, [sp, #0x198]
100bb2480:     	str	x24, [sp, #0x150]
100bb2484:     	stur	x24, [x29, #-0x100]
100bb2488:     	stp	x24, x24, [sp, #0x180]
100bb248c:     	str	x24, [sp, #0x1b8]
100bb2490:     	stp	x24, x24, [x29, #-0xd0]
100bb2494:     	stur	x24, [x29, #-0x98]
100bb2498:     	stur	x24, [x29, #-0xe8]
100bb249c:     	ldur	x28, [x29, #-0x80]
100bb24a0:     	ldr	x27, [sp, #0x170]
100bb24a4:     	ldp	x19, x22, [x29, #-0xe0]
100bb24a8:     	ldr	x20, [sp, #0x128]
100bb24ac:     	ldr	x23, [sp, #0x140]
100bb24b0:     	ldr	x21, [sp, #0x1b0]
100bb24b4:     	ldr	x26, [sp, #0x1a0]
100bb24b8:     	b	0x100bada84 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x1350>
100bb24bc:     	ldur	x8, [x29, #-0xd8]
100bb24c0:     	ldr	x0, [x8, #0x38]
100bb24c4:     	bl	0x100ba1114 <_popFrameStack>
100bb24c8:     	stur	xzr, [x29, #-0x90]
100bb24cc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb24d0:     	ldr	x0, [x0, #0x380]
100bb24d4:     	ldr	x8, [x0]
100bb24d8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb24dc:     	ldr	x24, [x24, #0x388]
100bb24e0:     	add	x8, x8, #0x1
100bb24e4:     	str	x24, [sp, #0x198]
100bb24e8:     	str	x24, [sp, #0x150]
100bb24ec:     	str	x8, [x0]
100bb24f0:     	stur	x24, [x29, #-0x100]
100bb24f4:     	stp	x24, x24, [sp, #0x180]
100bb24f8:     	str	x24, [sp, #0x1b8]
100bb24fc:     	stp	x24, x24, [x29, #-0xd0]
100bb2500:     	stur	x24, [x29, #-0x98]
100bb2504:     	stur	x24, [x29, #-0xe8]
100bb2508:     	ldur	x28, [x29, #-0x80]
100bb250c:     	ldp	x9, x27, [sp, #0x168]
100bb2510:     	ldur	x19, [x29, #-0xe0]
100bb2514:     	ldr	x20, [sp, #0x128]
100bb2518:     	ldr	x23, [sp, #0x140]
100bb251c:     	ldr	x21, [sp, #0x1b0]
100bb2520:     	ldr	x26, [sp, #0x1a0]
100bb2524:     	mov	x22, x0
100bb2528:     	cbnz	x9, 0x100badb1c <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x13e8>
100bb252c:     	b	0x100badb40 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x140c>
100bb2530:     	stur	xzr, [x29, #-0x90]
100bb2534:     	ldur	x22, [x29, #-0xd8]
100bb2538:     	ldp	x9, x8, [x22, #0x60]
100bb253c:     	stp	x8, x9, [sp, #0x158]
100bb2540:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2544:     	ldr	x14, [x14, #0x388]
100bb2548:     	mov	w1, #0x22e              ; =558
100bb254c:     	mov	x15, x14
100bb2550:     	mov	x26, x14
100bb2554:     	ldr	x30, [x22, #0x70]
100bb2558:     	stp	xzr, xzr, [x22, #0x68]
100bb255c:     	mov	x3, x14
100bb2560:     	mov	x5, x14
100bb2564:     	mov	x7, x14
100bb2568:     	str	xzr, [x22, #0x60]
100bb256c:     	stp	x14, x14, [x29, #-0xd0]
100bb2570:     	stur	x14, [x29, #-0x98]
100bb2574:     	mov	x21, x14
100bb2578:     	ldr	x9, [sp, #0x168]
100bb257c:     	ldp	x10, x11, [sp, #0x130]
100bb2580:     	ldp	x25, x27, [sp, #0x120]
100bb2584:     	ldr	x23, [sp, #0x140]
100bb2588:     	ldr	x12, [sp, #0x178]
100bb258c:     	ldr	x13, [sp, #0x1b0]
100bb2590:     	ldr	x16, [sp, #0x1a0]
100bb2594:     	mov	x6, x14
100bb2598:     	b	0x100bb1ab0 <_impl_backend$services$http_route_dispatcher$$$function__11_handle_post+0x537c>

0000000100bb259c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete>:
100bb259c:     	sub	sp, sp, #0xc0
100bb25a0:     	stp	x28, x27, [sp, #0x60]
100bb25a4:     	stp	x26, x25, [sp, #0x70]
100bb25a8:     	stp	x24, x23, [sp, #0x80]
100bb25ac:     	stp	x22, x21, [sp, #0x90]
100bb25b0:     	stp	x20, x19, [sp, #0xa0]
100bb25b4:     	stp	x29, x30, [sp, #0xb0]
100bb25b8:     	add	x29, sp, #0xb0
100bb25bc:     	mov	x22, x0
100bb25c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb25c4:     	ldr	x8, [x8, #0x10]
100bb25c8:     	ldr	x8, [x8]
100bb25cc:     	str	x8, [sp, #0x58]
100bb25d0:     	ldp	x21, x20, [x2]
100bb25d4:     	ldr	x19, [x2, #0x10]
100bb25d8:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb25dc:     	ldr	x25, [x28, #0x258]
100bb25e0:     	cbz	x25, 0x100bb2620 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x84>
100bb25e4:     	ldr	x8, [x25]
100bb25e8:     	cmp	x8, #0x2
100bb25ec:     	b.lt	0x100bb25fc <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x60>
100bb25f0:     	sub	x8, x8, #0x1
100bb25f4:     	str	x8, [x25]
100bb25f8:     	b	0x100bb2620 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x84>
100bb25fc:     	ldr	x9, [x25, #0x10]
100bb2600:     	cbz	x9, 0x100bb2648 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0xac>
100bb2604:     	subs	x8, x8, #0x1
100bb2608:     	str	x8, [x25]
100bb260c:     	b.ne	0x100bb2620 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x84>
100bb2610:     	ldr	x8, [x25, #0x8]
100bb2614:     	ldr	x8, [x8, #0x30]
100bb2618:     	mov	x0, x25
100bb261c:     	blr	x8
100bb2620:     	adrp	x23, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2624:     	add	x23, x23, #0x188
100bb2628:     	ldr	x1, [x23]
100bb262c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bb2630:     	ldr	x2, [x8, #0xc80]
100bb2634:     	mov	x0, x22
100bb2638:     	mov	w3, #0x28               ; =40
100bb263c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100bb2640:     	mov	x25, x0
100bb2644:     	str	x0, [x23, #0xd0]
100bb2648:     	ldr	x9, [x22, #0x38]
100bb264c:     	add	x10, x25, #0x58
100bb2650:     	ldr	x8, [x9, #0x8]
100bb2654:     	str	x8, [x25, #0x88]
100bb2658:     	str	x10, [x9, #0x8]
100bb265c:     	cbz	x8, 0x100bb26a8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x10c>
100bb2660:     	ldrb	w9, [x8, #0x45]
100bb2664:     	cmp	w9, #0x1
100bb2668:     	b.eq	0x100bb2688 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0xec>
100bb266c:     	ldr	x9, [x8, #0x38]
100bb2670:     	ldr	x10, [x8, #0x20]
100bb2674:     	ldrsw	x11, [x10, #0xa8]
100bb2678:     	add	x10, x10, x11, lsl #1
100bb267c:     	add	x10, x10, #0xb8
100bb2680:     	cmp	x9, x10
100bb2684:     	b.lo	0x100bb26a8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x10c>
100bb2688:     	ldr	x9, [x25, #0x80]
100bb268c:     	cbz	x9, 0x100bb26a8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x10c>
100bb2690:     	ldr	x8, [x8, #0x28]
100bb2694:     	str	x8, [x9, #0x10]
100bb2698:     	cbz	x8, 0x100bb26a8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x10c>
100bb269c:     	ldr	x9, [x8]
100bb26a0:     	add	x9, x9, #0x1
100bb26a4:     	str	x9, [x8]
100bb26a8:     	str	wzr, [x25, #0x40]
100bb26ac:     	ldr	x8, [x25]
100bb26b0:     	add	x8, x8, #0x1
100bb26b4:     	str	x8, [x25]
100bb26b8:     	mov	w23, #0x234             ; =564
100bb26bc:     	str	w23, [x25, #0x28]
100bb26c0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb26c4:     	ldr	x2, [x8, #0x2a0]
100bb26c8:     	mov	x0, x22
100bb26cc:     	mov	x1, x21
100bb26d0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb26d4:     	mov	x24, x0
100bb26d8:     	cbz	x0, 0x100bb2858 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2bc>
100bb26dc:     	str	w23, [x25, #0x28]
100bb26e0:     	stp	x20, x19, [sp, #0x48]
100bb26e4:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb26e8:     	ldr	x2, [x27, #0x600]
100bb26ec:     	add	x3, sp, #0x48
100bb26f0:     	mov	x0, x22
100bb26f4:     	mov	x1, x24
100bb26f8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb26fc:     	mov	x23, x0
100bb2700:     	ldr	x8, [x24]
100bb2704:     	subs	x8, x8, #0x1
100bb2708:     	str	x8, [x24]
100bb270c:     	b.eq	0x100bb2860 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2c4>
100bb2710:     	cbz	x23, 0x100bb2874 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2d8>
100bb2714:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2718:     	ldr	x28, [x28, #0x388]
100bb271c:     	cmp	x23, x28
100bb2720:     	b.eq	0x100bb2b50 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x5b4>
100bb2724:     	mov	w8, #0x23a              ; =570
100bb2728:     	str	w8, [x25, #0x28]
100bb272c:     	stp	x20, x23, [sp, #0x48]
100bb2730:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2734:     	ldr	x2, [x8, #0x350]
100bb2738:     	add	x3, sp, #0x48
100bb273c:     	mov	x0, x22
100bb2740:     	mov	x1, x21
100bb2744:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb2748:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb274c:     	mov	x24, #0x0               ; =0
100bb2750:     	cbz	x0, 0x100bb2c10 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x674>
100bb2754:     	ldr	x8, [x0]
100bb2758:     	subs	x8, x8, #0x1
100bb275c:     	str	x8, [x0]
100bb2760:     	b.ne	0x100bb2770 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x1d4>
100bb2764:     	ldr	x8, [x0, #0x8]
100bb2768:     	ldr	x8, [x8, #0x30]
100bb276c:     	blr	x8
100bb2770:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2774:     	ldr	x8, [x8, #0x3a0]
100bb2778:     	ldr	x9, [x8]
100bb277c:     	add	x9, x9, #0x1
100bb2780:     	str	x9, [x8]
100bb2784:     	ldr	x8, [x22, #0x38]
100bb2788:     	ldr	x9, [x8, #0x8]
100bb278c:     	ldp	x22, x9, [x9, #0x28]
100bb2790:     	str	x9, [x8, #0x8]
100bb2794:     	mov	w8, #-0x1               ; =-1
100bb2798:     	str	w8, [x22, #0x40]
100bb279c:     	ldr	x0, [x22, #0x10]
100bb27a0:     	cbz	x0, 0x100bb27c4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x228>
100bb27a4:     	str	xzr, [x22, #0x10]
100bb27a8:     	ldr	x8, [x0]
100bb27ac:     	subs	x8, x8, #0x1
100bb27b0:     	str	x8, [x0]
100bb27b4:     	b.ne	0x100bb27c4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x228>
100bb27b8:     	ldr	x8, [x0, #0x8]
100bb27bc:     	ldr	x8, [x8, #0x30]
100bb27c0:     	blr	x8
100bb27c4:     	ldr	x8, [x22]
100bb27c8:     	subs	x8, x8, #0x1
100bb27cc:     	str	x8, [x22]
100bb27d0:     	b.ne	0x100bb27e4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x248>
100bb27d4:     	ldr	x8, [x22, #0x8]
100bb27d8:     	ldr	x8, [x8, #0x30]
100bb27dc:     	mov	x0, x22
100bb27e0:     	blr	x8
100bb27e4:     	str	xzr, [x22, #0x88]
100bb27e8:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb27ec:     	ldr	x22, [x22, #0x3a0]
100bb27f0:     	ldr	x8, [x23]
100bb27f4:     	subs	x8, x8, #0x1
100bb27f8:     	str	x8, [x23]
100bb27fc:     	b.ne	0x100bb2810 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x274>
100bb2800:     	ldr	x8, [x23, #0x8]
100bb2804:     	ldr	x8, [x8, #0x30]
100bb2808:     	mov	x0, x23
100bb280c:     	blr	x8
100bb2810:     	cbz	x24, 0x100bb2834 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x298>
100bb2814:     	ldr	x8, [x24]
100bb2818:     	subs	x8, x8, #0x1
100bb281c:     	str	x8, [x24]
100bb2820:     	b.ne	0x100bb2834 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x298>
100bb2824:     	ldr	x8, [x24, #0x8]
100bb2828:     	ldr	x8, [x8, #0x30]
100bb282c:     	mov	x0, x24
100bb2830:     	blr	x8
100bb2834:     	ldr	x8, [x21]
100bb2838:     	subs	x8, x8, #0x1
100bb283c:     	str	x8, [x21]
100bb2840:     	b.eq	0x100bb2c28 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x68c>
100bb2844:     	ldr	x8, [x20]
100bb2848:     	subs	x8, x8, #0x1
100bb284c:     	str	x8, [x20]
100bb2850:     	b.ne	0x100bb2af4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x558>
100bb2854:     	b	0x100bb2c48 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x6ac>
100bb2858:     	mov	x23, #0x0               ; =0
100bb285c:     	b	0x100bb2878 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2dc>
100bb2860:     	ldr	x8, [x24, #0x8]
100bb2864:     	ldr	x8, [x8, #0x30]
100bb2868:     	mov	x0, x24
100bb286c:     	blr	x8
100bb2870:     	cbnz	x23, 0x100bb2714 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x178>
100bb2874:     	mov	x24, #0x0               ; =0
100bb2878:     	ldr	q0, [x22, #0x60]
100bb287c:     	str	q0, [sp, #0x30]
100bb2880:     	ldr	x27, [x22, #0x70]
100bb2884:     	str	xzr, [x22, #0x70]
100bb2888:     	mov	w1, #0x234              ; =564
100bb288c:     	stp	xzr, xzr, [x22, #0x60]
100bb2890:     	cbz	x27, 0x100bb28cc <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x330>
100bb2894:     	ldr	x8, [x27, #0x18]
100bb2898:     	cmp	x8, x25
100bb289c:     	b.eq	0x100bb28dc <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x340>
100bb28a0:     	mov	x0, x25
100bb28a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb28a8:     	mov	x26, x0
100bb28ac:     	str	x27, [x0, #0x10]
100bb28b0:     	ldr	x8, [x27]
100bb28b4:     	cbnz	x8, 0x100bb28e0 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x344>
100bb28b8:     	ldr	x8, [x27, #0x8]
100bb28bc:     	ldr	x8, [x8, #0x30]
100bb28c0:     	mov	x0, x27
100bb28c4:     	blr	x8
100bb28c8:     	b	0x100bb28e0 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x344>
100bb28cc:     	mov	x0, x25
100bb28d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb28d4:     	mov	x26, x0
100bb28d8:     	b	0x100bb28e0 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x344>
100bb28dc:     	mov	x26, x27
100bb28e0:     	stp	x23, x24, [sp, #0x18]
100bb28e4:     	stp	x20, x19, [sp, #0x8]
100bb28e8:     	str	x21, [sp]
100bb28ec:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100bb28f0:     	add	x1, x1, #0xbcc
100bb28f4:     	mov	x0, x25
100bb28f8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100bb28fc:     	ldr	x0, [x28, #0x258]
100bb2900:     	cmp	x25, x0
100bb2904:     	b.ne	0x100bb2928 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x38c>
100bb2908:     	ldr	x8, [x0]
100bb290c:     	subs	x8, x8, #0x1
100bb2910:     	str	x8, [x0]
100bb2914:     	b.ne	0x100bb2924 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x388>
100bb2918:     	ldr	x8, [x0, #0x8]
100bb291c:     	ldr	x8, [x8, #0x30]
100bb2920:     	blr	x8
100bb2924:     	str	xzr, [x28, #0x258]
100bb2928:     	ldr	x8, [x22, #0x38]
100bb292c:     	ldr	x9, [x8, #0x8]
100bb2930:     	ldp	x25, x9, [x9, #0x28]
100bb2934:     	str	x9, [x8, #0x8]
100bb2938:     	mov	w8, #-0x1               ; =-1
100bb293c:     	str	w8, [x25, #0x40]
100bb2940:     	ldr	x0, [x25, #0x10]
100bb2944:     	cbz	x0, 0x100bb295c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x3c0>
100bb2948:     	str	xzr, [x25, #0x10]
100bb294c:     	ldr	x8, [x0]
100bb2950:     	subs	x8, x8, #0x1
100bb2954:     	str	x8, [x0]
100bb2958:     	b.eq	0x100bb2a04 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x468>
100bb295c:     	ldr	x8, [x25]
100bb2960:     	subs	x8, x8, #0x1
100bb2964:     	str	x8, [x25]
100bb2968:     	b.ne	0x100bb297c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x3e0>
100bb296c:     	ldr	x8, [x25, #0x8]
100bb2970:     	ldr	x8, [x8, #0x30]
100bb2974:     	mov	x0, x25
100bb2978:     	blr	x8
100bb297c:     	str	xzr, [x25, #0x88]
100bb2980:     	cbz	x23, 0x100bb29a4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x408>
100bb2984:     	ldr	x8, [x23]
100bb2988:     	subs	x8, x8, #0x1
100bb298c:     	str	x8, [x23]
100bb2990:     	b.ne	0x100bb29a4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x408>
100bb2994:     	ldr	x8, [x23, #0x8]
100bb2998:     	ldr	x8, [x8, #0x30]
100bb299c:     	mov	x0, x23
100bb29a0:     	blr	x8
100bb29a4:     	cbz	x24, 0x100bb29b8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x41c>
100bb29a8:     	ldr	x8, [x24]
100bb29ac:     	subs	x8, x8, #0x1
100bb29b0:     	str	x8, [x24]
100bb29b4:     	b.eq	0x100bb2a24 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x488>
100bb29b8:     	ldr	x8, [x21]
100bb29bc:     	subs	x8, x8, #0x1
100bb29c0:     	str	x8, [x21]
100bb29c4:     	b.eq	0x100bb2a44 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x4a8>
100bb29c8:     	ldr	x8, [x20]
100bb29cc:     	subs	x8, x8, #0x1
100bb29d0:     	str	x8, [x20]
100bb29d4:     	b.eq	0x100bb2a64 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x4c8>
100bb29d8:     	ldr	x8, [x19]
100bb29dc:     	subs	x8, x8, #0x1
100bb29e0:     	str	x8, [x19]
100bb29e4:     	b.eq	0x100bb2a84 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x4e8>
100bb29e8:     	ldp	x0, x20, [x22, #0x60]
100bb29ec:     	ldr	x19, [x22, #0x70]
100bb29f0:     	ldr	q0, [sp, #0x30]
100bb29f4:     	str	q0, [x22, #0x60]
100bb29f8:     	str	x26, [x22, #0x70]
100bb29fc:     	cbnz	x0, 0x100bb2aac <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x510>
100bb2a00:     	b	0x100bb2ac8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x52c>
100bb2a04:     	ldr	x8, [x0, #0x8]
100bb2a08:     	ldr	x8, [x8, #0x30]
100bb2a0c:     	blr	x8
100bb2a10:     	ldr	x8, [x25]
100bb2a14:     	subs	x8, x8, #0x1
100bb2a18:     	str	x8, [x25]
100bb2a1c:     	b.ne	0x100bb297c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x3e0>
100bb2a20:     	b	0x100bb296c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x3d0>
100bb2a24:     	ldr	x8, [x24, #0x8]
100bb2a28:     	ldr	x8, [x8, #0x30]
100bb2a2c:     	mov	x0, x24
100bb2a30:     	blr	x8
100bb2a34:     	ldr	x8, [x21]
100bb2a38:     	subs	x8, x8, #0x1
100bb2a3c:     	str	x8, [x21]
100bb2a40:     	b.ne	0x100bb29c8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x42c>
100bb2a44:     	ldr	x8, [x21, #0x8]
100bb2a48:     	ldr	x8, [x8, #0x30]
100bb2a4c:     	mov	x0, x21
100bb2a50:     	blr	x8
100bb2a54:     	ldr	x8, [x20]
100bb2a58:     	subs	x8, x8, #0x1
100bb2a5c:     	str	x8, [x20]
100bb2a60:     	b.ne	0x100bb29d8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x43c>
100bb2a64:     	ldr	x8, [x20, #0x8]
100bb2a68:     	ldr	x8, [x8, #0x30]
100bb2a6c:     	mov	x0, x20
100bb2a70:     	blr	x8
100bb2a74:     	ldr	x8, [x19]
100bb2a78:     	subs	x8, x8, #0x1
100bb2a7c:     	str	x8, [x19]
100bb2a80:     	b.ne	0x100bb29e8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x44c>
100bb2a84:     	ldr	x8, [x19, #0x8]
100bb2a88:     	ldr	x8, [x8, #0x30]
100bb2a8c:     	mov	x0, x19
100bb2a90:     	blr	x8
100bb2a94:     	ldp	x0, x20, [x22, #0x60]
100bb2a98:     	ldr	x19, [x22, #0x70]
100bb2a9c:     	ldr	q0, [sp, #0x30]
100bb2aa0:     	str	q0, [x22, #0x60]
100bb2aa4:     	str	x26, [x22, #0x70]
100bb2aa8:     	cbz	x0, 0x100bb2ac8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x52c>
100bb2aac:     	ldr	x8, [x0]
100bb2ab0:     	subs	x8, x8, #0x1
100bb2ab4:     	str	x8, [x0]
100bb2ab8:     	b.ne	0x100bb2ac8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x52c>
100bb2abc:     	ldr	x8, [x0, #0x8]
100bb2ac0:     	ldr	x8, [x8, #0x30]
100bb2ac4:     	blr	x8
100bb2ac8:     	cbz	x20, 0x100bb2aec <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x550>
100bb2acc:     	ldr	x8, [x20]
100bb2ad0:     	subs	x8, x8, #0x1
100bb2ad4:     	str	x8, [x20]
100bb2ad8:     	b.ne	0x100bb2aec <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x550>
100bb2adc:     	ldr	x8, [x20, #0x8]
100bb2ae0:     	ldr	x8, [x8, #0x30]
100bb2ae4:     	mov	x0, x20
100bb2ae8:     	blr	x8
100bb2aec:     	mov	x22, #0x0               ; =0
100bb2af0:     	cbz	x19, 0x100bb2b14 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x578>
100bb2af4:     	ldr	x8, [x19]
100bb2af8:     	subs	x8, x8, #0x1
100bb2afc:     	str	x8, [x19]
100bb2b00:     	b.ne	0x100bb2b14 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x578>
100bb2b04:     	ldr	x8, [x19, #0x8]
100bb2b08:     	ldr	x8, [x8, #0x30]
100bb2b0c:     	mov	x0, x19
100bb2b10:     	blr	x8
100bb2b14:     	ldr	x8, [sp, #0x58]
100bb2b18:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2b1c:     	ldr	x9, [x9, #0x10]
100bb2b20:     	ldr	x9, [x9]
100bb2b24:     	cmp	x9, x8
100bb2b28:     	b.ne	0x100bb2d1c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x780>
100bb2b2c:     	mov	x0, x22
100bb2b30:     	ldp	x29, x30, [sp, #0xb0]
100bb2b34:     	ldp	x20, x19, [sp, #0xa0]
100bb2b38:     	ldp	x22, x21, [sp, #0x90]
100bb2b3c:     	ldp	x24, x23, [sp, #0x80]
100bb2b40:     	ldp	x26, x25, [sp, #0x70]
100bb2b44:     	ldp	x28, x27, [sp, #0x60]
100bb2b48:     	add	sp, sp, #0xc0
100bb2b4c:     	ret
100bb2b50:     	mov	w24, #0x23d             ; =573
100bb2b54:     	str	w24, [x25, #0x28]
100bb2b58:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2b5c:     	ldr	x2, [x8, #0x2a8]
100bb2b60:     	mov	x0, x22
100bb2b64:     	mov	x1, x21
100bb2b68:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb2b6c:     	cbz	x0, 0x100bb2c5c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x6c0>
100bb2b70:     	mov	x26, x0
100bb2b74:     	str	w24, [x25, #0x28]
100bb2b78:     	stp	x20, x19, [sp, #0x48]
100bb2b7c:     	ldr	x2, [x27, #0x600]
100bb2b80:     	add	x3, sp, #0x48
100bb2b84:     	mov	x0, x22
100bb2b88:     	mov	x1, x26
100bb2b8c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb2b90:     	mov	x24, x0
100bb2b94:     	ldr	x8, [x26]
100bb2b98:     	subs	x8, x8, #0x1
100bb2b9c:     	str	x8, [x26]
100bb2ba0:     	b.ne	0x100bb2bb4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x618>
100bb2ba4:     	ldr	x8, [x26, #0x8]
100bb2ba8:     	ldr	x8, [x8, #0x30]
100bb2bac:     	mov	x0, x26
100bb2bb0:     	blr	x8
100bb2bb4:     	cbz	x24, 0x100bb2c60 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x6c4>
100bb2bb8:     	cmp	x24, x28
100bb2bbc:     	b.eq	0x100bb2c88 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x6ec>
100bb2bc0:     	mov	w8, #0x242              ; =578
100bb2bc4:     	str	w8, [x25, #0x28]
100bb2bc8:     	stp	x20, x24, [sp, #0x48]
100bb2bcc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2bd0:     	ldr	x2, [x8, #0x350]
100bb2bd4:     	add	x3, sp, #0x48
100bb2bd8:     	mov	x0, x22
100bb2bdc:     	mov	x1, x21
100bb2be0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb2be4:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2be8:     	cbnz	x0, 0x100bb2754 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x1b8>
100bb2bec:     	ldr	q0, [x22, #0x60]
100bb2bf0:     	str	q0, [sp, #0x30]
100bb2bf4:     	ldr	x27, [x22, #0x70]
100bb2bf8:     	stp	xzr, xzr, [x22, #0x68]
100bb2bfc:     	str	xzr, [x22, #0x60]
100bb2c00:     	mov	w1, #0x242              ; =578
100bb2c04:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2c08:     	ldr	x23, [x23, #0x388]
100bb2c0c:     	b	0x100bb2890 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2f4>
100bb2c10:     	ldr	q0, [x22, #0x60]
100bb2c14:     	str	q0, [sp, #0x30]
100bb2c18:     	ldr	x27, [x22, #0x70]
100bb2c1c:     	str	xzr, [x22, #0x70]
100bb2c20:     	mov	w1, #0x23a              ; =570
100bb2c24:     	b	0x100bb288c <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2f0>
100bb2c28:     	ldr	x8, [x21, #0x8]
100bb2c2c:     	ldr	x8, [x8, #0x30]
100bb2c30:     	mov	x0, x21
100bb2c34:     	blr	x8
100bb2c38:     	ldr	x8, [x20]
100bb2c3c:     	subs	x8, x8, #0x1
100bb2c40:     	str	x8, [x20]
100bb2c44:     	b.ne	0x100bb2af4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x558>
100bb2c48:     	ldr	x8, [x20, #0x8]
100bb2c4c:     	ldr	x8, [x8, #0x30]
100bb2c50:     	mov	x0, x20
100bb2c54:     	blr	x8
100bb2c58:     	b	0x100bb2af4 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x558>
100bb2c5c:     	mov	x24, #0x0               ; =0
100bb2c60:     	ldr	q0, [x22, #0x60]
100bb2c64:     	str	q0, [sp, #0x30]
100bb2c68:     	ldr	x27, [x22, #0x70]
100bb2c6c:     	stp	xzr, xzr, [x22, #0x68]
100bb2c70:     	str	xzr, [x22, #0x60]
100bb2c74:     	mov	w1, #0x23d              ; =573
100bb2c78:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2c7c:     	ldr	x23, [x23, #0x388]
100bb2c80:     	adrp	x28, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2c84:     	b	0x100bb2890 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x2f4>
100bb2c88:     	ldr	x8, [x22, #0x38]
100bb2c8c:     	ldr	x9, [x8, #0x8]
100bb2c90:     	ldp	x24, x9, [x9, #0x28]
100bb2c94:     	str	x9, [x8, #0x8]
100bb2c98:     	mov	w8, #-0x1               ; =-1
100bb2c9c:     	str	w8, [x24, #0x40]
100bb2ca0:     	ldr	x0, [x24, #0x10]
100bb2ca4:     	cbz	x0, 0x100bb2cc8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x72c>
100bb2ca8:     	str	xzr, [x24, #0x10]
100bb2cac:     	ldr	x8, [x0]
100bb2cb0:     	subs	x8, x8, #0x1
100bb2cb4:     	str	x8, [x0]
100bb2cb8:     	b.ne	0x100bb2cc8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x72c>
100bb2cbc:     	ldr	x8, [x0, #0x8]
100bb2cc0:     	ldr	x8, [x8, #0x30]
100bb2cc4:     	blr	x8
100bb2cc8:     	ldr	x8, [x24]
100bb2ccc:     	subs	x8, x8, #0x1
100bb2cd0:     	str	x8, [x24]
100bb2cd4:     	b.ne	0x100bb2ce8 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x74c>
100bb2cd8:     	ldr	x8, [x24, #0x8]
100bb2cdc:     	ldr	x8, [x8, #0x30]
100bb2ce0:     	mov	x0, x24
100bb2ce4:     	blr	x8
100bb2ce8:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2cec:     	ldr	x22, [x22, #0x380]
100bb2cf0:     	str	xzr, [x24, #0x88]
100bb2cf4:     	ldr	x8, [x22]
100bb2cf8:     	add	x8, x8, #0x1
100bb2cfc:     	str	x8, [x22]
100bb2d00:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2d04:     	ldr	x24, [x24, #0x388]
100bb2d08:     	ldr	x8, [x23]
100bb2d0c:     	subs	x8, x8, #0x1
100bb2d10:     	str	x8, [x23]
100bb2d14:     	b.ne	0x100bb2810 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x274>
100bb2d18:     	b	0x100bb2800 <_impl_backend$services$http_route_dispatcher$$$function__12_handle_delete+0x264>
100bb2d1c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100bb2d20 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch>:
100bb2d20:     	sub	sp, sp, #0xb0
100bb2d24:     	stp	x28, x27, [sp, #0x50]
100bb2d28:     	stp	x26, x25, [sp, #0x60]
100bb2d2c:     	stp	x24, x23, [sp, #0x70]
100bb2d30:     	stp	x22, x21, [sp, #0x80]
100bb2d34:     	stp	x20, x19, [sp, #0x90]
100bb2d38:     	stp	x29, x30, [sp, #0xa0]
100bb2d3c:     	add	x29, sp, #0xa0
100bb2d40:     	mov	x22, x0
100bb2d44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2d48:     	ldr	x8, [x8, #0x10]
100bb2d4c:     	ldr	x8, [x8]
100bb2d50:     	str	x8, [sp, #0x48]
100bb2d54:     	ldp	x21, x20, [x2]
100bb2d58:     	ldr	x19, [x2, #0x10]
100bb2d5c:     	adrp	x27, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2d60:     	ldr	x23, [x27, #0x260]
100bb2d64:     	cbz	x23, 0x100bb2da4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x84>
100bb2d68:     	ldr	x8, [x23]
100bb2d6c:     	cmp	x8, #0x2
100bb2d70:     	b.lt	0x100bb2d80 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x60>
100bb2d74:     	sub	x8, x8, #0x1
100bb2d78:     	str	x8, [x23]
100bb2d7c:     	b	0x100bb2da4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x84>
100bb2d80:     	ldr	x9, [x23, #0x10]
100bb2d84:     	cbz	x9, 0x100bb2dcc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0xac>
100bb2d88:     	subs	x8, x8, #0x1
100bb2d8c:     	str	x8, [x23]
100bb2d90:     	b.ne	0x100bb2da4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x84>
100bb2d94:     	ldr	x8, [x23, #0x8]
100bb2d98:     	ldr	x8, [x8, #0x30]
100bb2d9c:     	mov	x0, x23
100bb2da0:     	blr	x8
100bb2da4:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2da8:     	add	x24, x24, #0x1a0
100bb2dac:     	ldr	x1, [x24]
100bb2db0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bb2db4:     	ldr	x2, [x8, #0xc80]
100bb2db8:     	mov	x0, x22
100bb2dbc:     	mov	w3, #0x20               ; =32
100bb2dc0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100bb2dc4:     	mov	x23, x0
100bb2dc8:     	str	x0, [x24, #0xc0]
100bb2dcc:     	ldr	x9, [x22, #0x38]
100bb2dd0:     	add	x10, x23, #0x58
100bb2dd4:     	ldr	x8, [x9, #0x8]
100bb2dd8:     	str	x8, [x23, #0x88]
100bb2ddc:     	str	x10, [x9, #0x8]
100bb2de0:     	cbz	x8, 0x100bb2e2c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x10c>
100bb2de4:     	ldrb	w9, [x8, #0x45]
100bb2de8:     	cmp	w9, #0x1
100bb2dec:     	b.eq	0x100bb2e0c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0xec>
100bb2df0:     	ldr	x9, [x8, #0x38]
100bb2df4:     	ldr	x10, [x8, #0x20]
100bb2df8:     	ldrsw	x11, [x10, #0xa8]
100bb2dfc:     	add	x10, x10, x11, lsl #1
100bb2e00:     	add	x10, x10, #0xb8
100bb2e04:     	cmp	x9, x10
100bb2e08:     	b.lo	0x100bb2e2c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x10c>
100bb2e0c:     	ldr	x9, [x23, #0x80]
100bb2e10:     	cbz	x9, 0x100bb2e2c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x10c>
100bb2e14:     	ldr	x8, [x8, #0x28]
100bb2e18:     	str	x8, [x9, #0x10]
100bb2e1c:     	cbz	x8, 0x100bb2e2c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x10c>
100bb2e20:     	ldr	x9, [x8]
100bb2e24:     	add	x9, x9, #0x1
100bb2e28:     	str	x9, [x8]
100bb2e2c:     	str	wzr, [x23, #0x40]
100bb2e30:     	ldr	x8, [x23]
100bb2e34:     	add	x8, x8, #0x1
100bb2e38:     	str	x8, [x23]
100bb2e3c:     	mov	w8, #0x247              ; =583
100bb2e40:     	str	w8, [x23, #0x28]
100bb2e44:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2e48:     	ldr	x2, [x8, #0x2a8]
100bb2e4c:     	mov	x0, x22
100bb2e50:     	mov	x1, x21
100bb2e54:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb2e58:     	mov	x24, x0
100bb2e5c:     	cbz	x0, 0x100bb2ef8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1d8>
100bb2e60:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2e64:     	ldr	x2, [x8, #0x608]
100bb2e68:     	mov	x0, x22
100bb2e6c:     	mov	x1, x24
100bb2e70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb2e74:     	mov	x25, x0
100bb2e78:     	ldr	x8, [x24]
100bb2e7c:     	subs	x8, x8, #0x1
100bb2e80:     	str	x8, [x24]
100bb2e84:     	b.eq	0x100bb2ee0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1c0>
100bb2e88:     	cbz	x25, 0x100bb2ef4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1d4>
100bb2e8c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2e90:     	ldr	x2, [x8, #0x5d0]
100bb2e94:     	mov	x0, x22
100bb2e98:     	mov	x1, x19
100bb2e9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb2ea0:     	cbz	x0, 0x100bb30b8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x398>
100bb2ea4:     	mov	x26, x0
100bb2ea8:     	mov	w8, #0x24a              ; =586
100bb2eac:     	str	w8, [x23, #0x28]
100bb2eb0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb2eb4:     	ldr	x2, [x8, #0x610]
100bb2eb8:     	mov	x0, x22
100bb2ebc:     	mov	x1, x26
100bb2ec0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100bb2ec4:     	mov	x24, x0
100bb2ec8:     	ldr	x8, [x26]
100bb2ecc:     	subs	x8, x8, #0x1
100bb2ed0:     	str	x8, [x26]
100bb2ed4:     	b.eq	0x100bb2f54 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x234>
100bb2ed8:     	cbnz	x24, 0x100bb2f68 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x248>
100bb2edc:     	b	0x100bb30b8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x398>
100bb2ee0:     	ldr	x8, [x24, #0x8]
100bb2ee4:     	ldr	x8, [x8, #0x30]
100bb2ee8:     	mov	x0, x24
100bb2eec:     	blr	x8
100bb2ef0:     	cbnz	x25, 0x100bb2e8c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x16c>
100bb2ef4:     	mov	x24, #0x0               ; =0
100bb2ef8:     	ldr	q0, [x22, #0x60]
100bb2efc:     	str	q0, [sp, #0x20]
100bb2f00:     	ldr	x26, [x22, #0x70]
100bb2f04:     	str	xzr, [x22, #0x70]
100bb2f08:     	mov	w1, #0x247              ; =583
100bb2f0c:     	stp	xzr, xzr, [x22, #0x60]
100bb2f10:     	cbz	x26, 0x100bb30f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3d8>
100bb2f14:     	ldr	x8, [x26, #0x18]
100bb2f18:     	cmp	x8, x23
100bb2f1c:     	b.eq	0x100bb2f4c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x22c>
100bb2f20:     	mov	x0, x23
100bb2f24:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb2f28:     	mov	x25, x0
100bb2f2c:     	str	x26, [x0, #0x10]
100bb2f30:     	ldr	x8, [x26]
100bb2f34:     	cbnz	x8, 0x100bb3104 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3e4>
100bb2f38:     	ldr	x8, [x26, #0x8]
100bb2f3c:     	ldr	x8, [x8, #0x30]
100bb2f40:     	mov	x0, x26
100bb2f44:     	blr	x8
100bb2f48:     	b	0x100bb3104 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3e4>
100bb2f4c:     	mov	x25, x26
100bb2f50:     	b	0x100bb3104 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3e4>
100bb2f54:     	ldr	x8, [x26, #0x8]
100bb2f58:     	ldr	x8, [x8, #0x30]
100bb2f5c:     	mov	x0, x26
100bb2f60:     	blr	x8
100bb2f64:     	cbz	x24, 0x100bb30b8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x398>
100bb2f68:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2f6c:     	ldr	x28, [x28, #0x3a0]
100bb2f70:     	cmp	x24, x28
100bb2f74:     	b.eq	0x100bb2ffc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2dc>
100bb2f78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2f7c:     	ldr	x8, [x8, #0x380]
100bb2f80:     	mov	w26, #0x1               ; =1
100bb2f84:     	cmp	x24, x8
100bb2f88:     	b.eq	0x100bb3000 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2e0>
100bb2f8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb2f90:     	ldr	x8, [x8, #0x388]
100bb2f94:     	cmp	x24, x8
100bb2f98:     	b.eq	0x100bb3000 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2e0>
100bb2f9c:     	ldr	x8, [x24, #0x8]
100bb2fa0:     	ldr	x9, [x8, #0x60]
100bb2fa4:     	cbz	x9, 0x100bb2fc0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2a0>
100bb2fa8:     	ldr	x9, [x9, #0x48]
100bb2fac:     	cbz	x9, 0x100bb2fc0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2a0>
100bb2fb0:     	mov	x0, x24
100bb2fb4:     	blr	x9
100bb2fb8:     	sxtw	x0, w0
100bb2fbc:     	b	0x100bb2ff4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2d4>
100bb2fc0:     	ldr	x9, [x8, #0x70]
100bb2fc4:     	cbz	x9, 0x100bb2fdc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2bc>
100bb2fc8:     	ldr	x9, [x9]
100bb2fcc:     	cbz	x9, 0x100bb2fdc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2bc>
100bb2fd0:     	mov	x0, x24
100bb2fd4:     	blr	x9
100bb2fd8:     	b	0x100bb2ff4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2d4>
100bb2fdc:     	ldr	x8, [x8, #0x68]
100bb2fe0:     	cbz	x8, 0x100bb2ffc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2dc>
100bb2fe4:     	ldr	x8, [x8]
100bb2fe8:     	cbz	x8, 0x100bb2ffc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2dc>
100bb2fec:     	mov	x0, x24
100bb2ff0:     	blr	x8
100bb2ff4:     	cmp	x0, #0x0
100bb2ff8:     	b.le	0x100bb35a0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x880>
100bb2ffc:     	mov	w26, #0x0               ; =0
100bb3000:     	ldr	x8, [x24]
100bb3004:     	subs	x8, x8, #0x1
100bb3008:     	str	x8, [x24]
100bb300c:     	b.eq	0x100bb3030 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x310>
100bb3010:     	tbz	w26, #0x0, 0x100bb3044 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x324>
100bb3014:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb3018:     	add	x8, x8, #0xf78
100bb301c:     	ldr	x26, [x8, #0x50]
100bb3020:     	ldr	x8, [x26]
100bb3024:     	add	x8, x8, #0x1
100bb3028:     	str	x8, [x26]
100bb302c:     	b	0x100bb306c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x34c>
100bb3030:     	ldr	x8, [x24, #0x8]
100bb3034:     	ldr	x8, [x8, #0x30]
100bb3038:     	mov	x0, x24
100bb303c:     	blr	x8
100bb3040:     	tbnz	w26, #0x0, 0x100bb3014 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2f4>
100bb3044:     	mov	w8, #0x24a              ; =586
100bb3048:     	str	w8, [x23, #0x28]
100bb304c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb3050:     	ldr	x2, [x8, #0x358]
100bb3054:     	mov	x0, x22
100bb3058:     	mov	x1, x21
100bb305c:     	mov	x3, x20
100bb3060:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb3064:     	mov	x26, x0
100bb3068:     	cbz	x0, 0x100bb30b8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x398>
100bb306c:     	mov	w8, #0x247              ; =583
100bb3070:     	str	w8, [x23, #0x28]
100bb3074:     	stp	x20, x19, [sp, #0x30]
100bb3078:     	str	x26, [sp, #0x40]
100bb307c:     	add	x2, sp, #0x30
100bb3080:     	mov	x0, x22
100bb3084:     	mov	x1, x25
100bb3088:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb308c:     	mov	x24, x0
100bb3090:     	ldr	x8, [x25]
100bb3094:     	subs	x8, x8, #0x1
100bb3098:     	str	x8, [x25]
100bb309c:     	b.eq	0x100bb3358 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x638>
100bb30a0:     	ldr	x8, [x26]
100bb30a4:     	subs	x8, x8, #0x1
100bb30a8:     	str	x8, [x26]
100bb30ac:     	b.eq	0x100bb3378 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x658>
100bb30b0:     	cbnz	x24, 0x100bb338c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x66c>
100bb30b4:     	b	0x100bb2ef8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1d8>
100bb30b8:     	ldr	q0, [x22, #0x60]
100bb30bc:     	str	q0, [sp, #0x20]
100bb30c0:     	ldr	x26, [x22, #0x70]
100bb30c4:     	stp	xzr, xzr, [x22, #0x68]
100bb30c8:     	str	xzr, [x22, #0x60]
100bb30cc:     	ldr	x8, [x25]
100bb30d0:     	subs	x8, x8, #0x1
100bb30d4:     	str	x8, [x25]
100bb30d8:     	b.ne	0x100bb30ec <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3cc>
100bb30dc:     	ldr	x8, [x25, #0x8]
100bb30e0:     	ldr	x8, [x8, #0x30]
100bb30e4:     	mov	x0, x25
100bb30e8:     	blr	x8
100bb30ec:     	mov	x24, #0x0               ; =0
100bb30f0:     	mov	w1, #0x24a              ; =586
100bb30f4:     	cbnz	x26, 0x100bb2f14 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1f4>
100bb30f8:     	mov	x0, x23
100bb30fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb3100:     	mov	x25, x0
100bb3104:     	stp	x19, x24, [sp, #0x10]
100bb3108:     	stp	x21, x20, [sp]
100bb310c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100bb3110:     	add	x1, x1, #0xc2b
100bb3114:     	mov	x0, x23
100bb3118:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100bb311c:     	ldr	x0, [x27, #0x260]
100bb3120:     	cmp	x23, x0
100bb3124:     	b.ne	0x100bb3148 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x428>
100bb3128:     	ldr	x8, [x0]
100bb312c:     	subs	x8, x8, #0x1
100bb3130:     	str	x8, [x0]
100bb3134:     	b.ne	0x100bb3144 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x424>
100bb3138:     	ldr	x8, [x0, #0x8]
100bb313c:     	ldr	x8, [x8, #0x30]
100bb3140:     	blr	x8
100bb3144:     	str	xzr, [x27, #0x260]
100bb3148:     	ldr	x8, [x22, #0x38]
100bb314c:     	ldr	x9, [x8, #0x8]
100bb3150:     	ldp	x23, x9, [x9, #0x28]
100bb3154:     	str	x9, [x8, #0x8]
100bb3158:     	mov	w8, #-0x1               ; =-1
100bb315c:     	str	w8, [x23, #0x40]
100bb3160:     	ldr	x0, [x23, #0x10]
100bb3164:     	cbz	x0, 0x100bb317c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x45c>
100bb3168:     	str	xzr, [x23, #0x10]
100bb316c:     	ldr	x8, [x0]
100bb3170:     	subs	x8, x8, #0x1
100bb3174:     	str	x8, [x0]
100bb3178:     	b.eq	0x100bb3198 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x478>
100bb317c:     	ldr	x8, [x23]
100bb3180:     	subs	x8, x8, #0x1
100bb3184:     	str	x8, [x23]
100bb3188:     	b.eq	0x100bb31b4 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x494>
100bb318c:     	str	xzr, [x23, #0x88]
100bb3190:     	cbnz	x24, 0x100bb31cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4ac>
100bb3194:     	b	0x100bb31dc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4bc>
100bb3198:     	ldr	x8, [x0, #0x8]
100bb319c:     	ldr	x8, [x8, #0x30]
100bb31a0:     	blr	x8
100bb31a4:     	ldr	x8, [x23]
100bb31a8:     	subs	x8, x8, #0x1
100bb31ac:     	str	x8, [x23]
100bb31b0:     	b.ne	0x100bb318c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x46c>
100bb31b4:     	ldr	x8, [x23, #0x8]
100bb31b8:     	ldr	x8, [x8, #0x30]
100bb31bc:     	mov	x0, x23
100bb31c0:     	blr	x8
100bb31c4:     	str	xzr, [x23, #0x88]
100bb31c8:     	cbz	x24, 0x100bb31dc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4bc>
100bb31cc:     	ldr	x8, [x24]
100bb31d0:     	subs	x8, x8, #0x1
100bb31d4:     	str	x8, [x24]
100bb31d8:     	b.eq	0x100bb3228 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x508>
100bb31dc:     	ldr	x8, [x21]
100bb31e0:     	subs	x8, x8, #0x1
100bb31e4:     	str	x8, [x21]
100bb31e8:     	b.eq	0x100bb3248 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x528>
100bb31ec:     	ldr	x8, [x20]
100bb31f0:     	subs	x8, x8, #0x1
100bb31f4:     	str	x8, [x20]
100bb31f8:     	b.eq	0x100bb3268 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x548>
100bb31fc:     	ldr	x8, [x19]
100bb3200:     	subs	x8, x8, #0x1
100bb3204:     	str	x8, [x19]
100bb3208:     	b.eq	0x100bb3288 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x568>
100bb320c:     	ldp	x0, x20, [x22, #0x60]
100bb3210:     	ldr	x19, [x22, #0x70]
100bb3214:     	ldr	q0, [sp, #0x20]
100bb3218:     	str	q0, [x22, #0x60]
100bb321c:     	str	x25, [x22, #0x70]
100bb3220:     	cbnz	x0, 0x100bb32b0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x590>
100bb3224:     	b	0x100bb32cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5ac>
100bb3228:     	ldr	x8, [x24, #0x8]
100bb322c:     	ldr	x8, [x8, #0x30]
100bb3230:     	mov	x0, x24
100bb3234:     	blr	x8
100bb3238:     	ldr	x8, [x21]
100bb323c:     	subs	x8, x8, #0x1
100bb3240:     	str	x8, [x21]
100bb3244:     	b.ne	0x100bb31ec <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4cc>
100bb3248:     	ldr	x8, [x21, #0x8]
100bb324c:     	ldr	x8, [x8, #0x30]
100bb3250:     	mov	x0, x21
100bb3254:     	blr	x8
100bb3258:     	ldr	x8, [x20]
100bb325c:     	subs	x8, x8, #0x1
100bb3260:     	str	x8, [x20]
100bb3264:     	b.ne	0x100bb31fc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4dc>
100bb3268:     	ldr	x8, [x20, #0x8]
100bb326c:     	ldr	x8, [x8, #0x30]
100bb3270:     	mov	x0, x20
100bb3274:     	blr	x8
100bb3278:     	ldr	x8, [x19]
100bb327c:     	subs	x8, x8, #0x1
100bb3280:     	str	x8, [x19]
100bb3284:     	b.ne	0x100bb320c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x4ec>
100bb3288:     	ldr	x8, [x19, #0x8]
100bb328c:     	ldr	x8, [x8, #0x30]
100bb3290:     	mov	x0, x19
100bb3294:     	blr	x8
100bb3298:     	ldp	x0, x20, [x22, #0x60]
100bb329c:     	ldr	x19, [x22, #0x70]
100bb32a0:     	ldr	q0, [sp, #0x20]
100bb32a4:     	str	q0, [x22, #0x60]
100bb32a8:     	str	x25, [x22, #0x70]
100bb32ac:     	cbz	x0, 0x100bb32cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5ac>
100bb32b0:     	ldr	x8, [x0]
100bb32b4:     	subs	x8, x8, #0x1
100bb32b8:     	str	x8, [x0]
100bb32bc:     	b.ne	0x100bb32cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5ac>
100bb32c0:     	ldr	x8, [x0, #0x8]
100bb32c4:     	ldr	x8, [x8, #0x30]
100bb32c8:     	blr	x8
100bb32cc:     	cbz	x20, 0x100bb32f0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5d0>
100bb32d0:     	ldr	x8, [x20]
100bb32d4:     	subs	x8, x8, #0x1
100bb32d8:     	str	x8, [x20]
100bb32dc:     	b.ne	0x100bb32f0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5d0>
100bb32e0:     	ldr	x8, [x20, #0x8]
100bb32e4:     	ldr	x8, [x8, #0x30]
100bb32e8:     	mov	x0, x20
100bb32ec:     	blr	x8
100bb32f0:     	mov	x0, #0x0                ; =0
100bb32f4:     	cbz	x19, 0x100bb3320 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x600>
100bb32f8:     	ldr	x8, [x19]
100bb32fc:     	subs	x8, x8, #0x1
100bb3300:     	str	x8, [x19]
100bb3304:     	b.ne	0x100bb3320 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x600>
100bb3308:     	ldr	x8, [x19, #0x8]
100bb330c:     	ldr	x8, [x8, #0x30]
100bb3310:     	mov	x20, x0
100bb3314:     	mov	x0, x19
100bb3318:     	blr	x8
100bb331c:     	mov	x0, x20
100bb3320:     	ldr	x8, [sp, #0x48]
100bb3324:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb3328:     	ldr	x9, [x9, #0x10]
100bb332c:     	ldr	x9, [x9]
100bb3330:     	cmp	x9, x8
100bb3334:     	b.ne	0x100bb35f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x8d8>
100bb3338:     	ldp	x29, x30, [sp, #0xa0]
100bb333c:     	ldp	x20, x19, [sp, #0x90]
100bb3340:     	ldp	x22, x21, [sp, #0x80]
100bb3344:     	ldp	x24, x23, [sp, #0x70]
100bb3348:     	ldp	x26, x25, [sp, #0x60]
100bb334c:     	ldp	x28, x27, [sp, #0x50]
100bb3350:     	add	sp, sp, #0xb0
100bb3354:     	ret
100bb3358:     	ldr	x8, [x25, #0x8]
100bb335c:     	ldr	x8, [x8, #0x30]
100bb3360:     	mov	x0, x25
100bb3364:     	blr	x8
100bb3368:     	ldr	x8, [x26]
100bb336c:     	subs	x8, x8, #0x1
100bb3370:     	str	x8, [x26]
100bb3374:     	b.ne	0x100bb30b0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x390>
100bb3378:     	ldr	x8, [x26, #0x8]
100bb337c:     	ldr	x8, [x8, #0x30]
100bb3380:     	mov	x0, x26
100bb3384:     	blr	x8
100bb3388:     	cbz	x24, 0x100bb2ef8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1d8>
100bb338c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb3390:     	ldr	x8, [x8, #0x388]
100bb3394:     	cmp	x24, x8
100bb3398:     	b.eq	0x100bb348c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x76c>
100bb339c:     	mov	w8, #0x24d              ; =589
100bb33a0:     	str	w8, [x23, #0x28]
100bb33a4:     	stp	x20, x24, [sp, #0x30]
100bb33a8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb33ac:     	ldr	x2, [x8, #0x350]
100bb33b0:     	add	x3, sp, #0x30
100bb33b4:     	mov	x0, x22
100bb33b8:     	mov	x1, x21
100bb33bc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100bb33c0:     	cbz	x0, 0x100bb3580 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x860>
100bb33c4:     	ldr	x8, [x0]
100bb33c8:     	subs	x8, x8, #0x1
100bb33cc:     	str	x8, [x0]
100bb33d0:     	b.ne	0x100bb33e0 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x6c0>
100bb33d4:     	ldr	x8, [x0, #0x8]
100bb33d8:     	ldr	x8, [x8, #0x30]
100bb33dc:     	blr	x8
100bb33e0:     	ldr	x8, [x28]
100bb33e4:     	add	x8, x8, #0x1
100bb33e8:     	str	x8, [x28]
100bb33ec:     	ldr	x8, [x22, #0x38]
100bb33f0:     	ldr	x9, [x8, #0x8]
100bb33f4:     	ldp	x22, x9, [x9, #0x28]
100bb33f8:     	str	x9, [x8, #0x8]
100bb33fc:     	mov	w8, #-0x1               ; =-1
100bb3400:     	str	w8, [x22, #0x40]
100bb3404:     	ldr	x0, [x22, #0x10]
100bb3408:     	cbz	x0, 0x100bb342c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x70c>
100bb340c:     	str	xzr, [x22, #0x10]
100bb3410:     	ldr	x8, [x0]
100bb3414:     	subs	x8, x8, #0x1
100bb3418:     	str	x8, [x0]
100bb341c:     	b.ne	0x100bb342c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x70c>
100bb3420:     	ldr	x8, [x0, #0x8]
100bb3424:     	ldr	x8, [x8, #0x30]
100bb3428:     	blr	x8
100bb342c:     	ldr	x8, [x22]
100bb3430:     	subs	x8, x8, #0x1
100bb3434:     	str	x8, [x22]
100bb3438:     	b.ne	0x100bb344c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x72c>
100bb343c:     	ldr	x8, [x22, #0x8]
100bb3440:     	ldr	x8, [x8, #0x30]
100bb3444:     	mov	x0, x22
100bb3448:     	blr	x8
100bb344c:     	str	xzr, [x22, #0x88]
100bb3450:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb3454:     	ldr	x0, [x0, #0x3a0]
100bb3458:     	ldr	x8, [x24]
100bb345c:     	subs	x8, x8, #0x1
100bb3460:     	str	x8, [x24]
100bb3464:     	b.eq	0x100bb3514 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x7f4>
100bb3468:     	ldr	x8, [x21]
100bb346c:     	subs	x8, x8, #0x1
100bb3470:     	str	x8, [x21]
100bb3474:     	b.eq	0x100bb353c <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x81c>
100bb3478:     	ldr	x8, [x20]
100bb347c:     	subs	x8, x8, #0x1
100bb3480:     	str	x8, [x20]
100bb3484:     	b.ne	0x100bb32f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5d8>
100bb3488:     	b	0x100bb3564 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x844>
100bb348c:     	ldr	x8, [x22, #0x38]
100bb3490:     	ldr	x9, [x8, #0x8]
100bb3494:     	ldp	x22, x9, [x9, #0x28]
100bb3498:     	str	x9, [x8, #0x8]
100bb349c:     	mov	w8, #-0x1               ; =-1
100bb34a0:     	str	w8, [x22, #0x40]
100bb34a4:     	ldr	x0, [x22, #0x10]
100bb34a8:     	cbz	x0, 0x100bb34cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x7ac>
100bb34ac:     	str	xzr, [x22, #0x10]
100bb34b0:     	ldr	x8, [x0]
100bb34b4:     	subs	x8, x8, #0x1
100bb34b8:     	str	x8, [x0]
100bb34bc:     	b.ne	0x100bb34cc <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x7ac>
100bb34c0:     	ldr	x8, [x0, #0x8]
100bb34c4:     	ldr	x8, [x8, #0x30]
100bb34c8:     	blr	x8
100bb34cc:     	ldr	x8, [x22]
100bb34d0:     	subs	x8, x8, #0x1
100bb34d4:     	str	x8, [x22]
100bb34d8:     	b.ne	0x100bb34ec <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x7cc>
100bb34dc:     	ldr	x8, [x22, #0x8]
100bb34e0:     	ldr	x8, [x8, #0x30]
100bb34e4:     	mov	x0, x22
100bb34e8:     	blr	x8
100bb34ec:     	str	xzr, [x22, #0x88]
100bb34f0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb34f4:     	ldr	x0, [x0, #0x380]
100bb34f8:     	ldr	x8, [x0]
100bb34fc:     	add	x8, x8, #0x1
100bb3500:     	str	x8, [x0]
100bb3504:     	ldr	x8, [x24]
100bb3508:     	subs	x8, x8, #0x1
100bb350c:     	str	x8, [x24]
100bb3510:     	b.ne	0x100bb3468 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x748>
100bb3514:     	ldr	x8, [x24, #0x8]
100bb3518:     	ldr	x8, [x8, #0x30]
100bb351c:     	mov	x22, x0
100bb3520:     	mov	x0, x24
100bb3524:     	blr	x8
100bb3528:     	mov	x0, x22
100bb352c:     	ldr	x8, [x21]
100bb3530:     	subs	x8, x8, #0x1
100bb3534:     	str	x8, [x21]
100bb3538:     	b.ne	0x100bb3478 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x758>
100bb353c:     	ldr	x8, [x21, #0x8]
100bb3540:     	ldr	x8, [x8, #0x30]
100bb3544:     	mov	x22, x0
100bb3548:     	mov	x0, x21
100bb354c:     	blr	x8
100bb3550:     	mov	x0, x22
100bb3554:     	ldr	x8, [x20]
100bb3558:     	subs	x8, x8, #0x1
100bb355c:     	str	x8, [x20]
100bb3560:     	b.ne	0x100bb32f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5d8>
100bb3564:     	ldr	x8, [x20, #0x8]
100bb3568:     	ldr	x8, [x8, #0x30]
100bb356c:     	mov	x21, x0
100bb3570:     	mov	x0, x20
100bb3574:     	blr	x8
100bb3578:     	mov	x0, x21
100bb357c:     	b	0x100bb32f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x5d8>
100bb3580:     	ldr	q0, [x22, #0x60]
100bb3584:     	str	q0, [sp, #0x20]
100bb3588:     	ldr	x26, [x22, #0x70]
100bb358c:     	str	xzr, [x22, #0x70]
100bb3590:     	mov	w1, #0x24d              ; =589
100bb3594:     	stp	xzr, xzr, [x22, #0x60]
100bb3598:     	cbnz	x26, 0x100bb2f14 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x1f4>
100bb359c:     	b	0x100bb30f8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3d8>
100bb35a0:     	cbz	x0, 0x100bb3000 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x2e0>
100bb35a4:     	ldr	q0, [x22, #0x60]
100bb35a8:     	str	q0, [sp, #0x20]
100bb35ac:     	ldr	x26, [x22, #0x70]
100bb35b0:     	stp	xzr, xzr, [x22, #0x68]
100bb35b4:     	str	xzr, [x22, #0x60]
100bb35b8:     	ldr	x8, [x25]
100bb35bc:     	subs	x8, x8, #0x1
100bb35c0:     	str	x8, [x25]
100bb35c4:     	b.ne	0x100bb35d8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x8b8>
100bb35c8:     	ldr	x8, [x25, #0x8]
100bb35cc:     	ldr	x8, [x8, #0x30]
100bb35d0:     	mov	x0, x25
100bb35d4:     	blr	x8
100bb35d8:     	ldr	x8, [x24]
100bb35dc:     	subs	x8, x8, #0x1
100bb35e0:     	str	x8, [x24]
100bb35e4:     	b.ne	0x100bb30ec <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3cc>
100bb35e8:     	ldr	x8, [x24, #0x8]
100bb35ec:     	ldr	x8, [x8, #0x30]
100bb35f0:     	mov	x0, x24
100bb35f4:     	b	0x100bb30e8 <_impl_backend$services$http_route_dispatcher$$$function__13_handle_patch+0x3c8>
100bb35f8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024b5460 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1>:
1024b5460:     	sub	sp, sp, #0x50
1024b5464:     	stp	x24, x23, [sp, #0x10]
1024b5468:     	stp	x22, x21, [sp, #0x20]
1024b546c:     	stp	x20, x19, [sp, #0x30]
1024b5470:     	stp	x29, x30, [sp, #0x40]
1024b5474:     	add	x29, sp, #0x40
1024b5478:     	bl	0x100bb363c <_OUTLINED_FUNCTION_4>
1024b547c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b5480:     	add	x8, x8, #0x390
1024b5484:     	ldr	x22, [x8]
1024b5488:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b548c:     	ldr	x23, [x24, #0x3b8]
1024b5490:     	bl	0x100bb3664 <_OUTLINED_FUNCTION_7>
1024b5494:     	b.ne	0x1024b54ac <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x4c>
1024b5498:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b549c:     	ldr	x8, [x8, #0x2c0]
1024b54a0:     	ldr	x8, [x8, #0x78]
1024b54a4:     	bl	0x100bb365c <_OUTLINED_FUNCTION_6>
1024b54a8:     	mov	x2, x0
1024b54ac:     	bl	0x100bb367c <_OUTLINED_FUNCTION_9>
1024b54b0:     	cbz	w8, 0x1024b54e8 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x88>
1024b54b4:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b54b8:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b54bc:     	ldr	x8, [sp, #0x8]
1024b54c0:     	cbz	x8, 0x1024b54d4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x74>
1024b54c4:     	bl	0x100bb3670 <_OUTLINED_FUNCTION_8>
1024b54c8:     	cbz	x8, 0x1024b54d4 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x74>
1024b54cc:     	mov	w0, #0x0                ; =0
1024b54d0:     	b	0x1024b54e0 <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x80>
1024b54d4:     	ldr	x2, [x24, #0x3b8]
1024b54d8:     	bl	0x100bb3620 <_OUTLINED_FUNCTION_2>
1024b54dc:     	mov	w0, #0x1                ; =1
1024b54e0:     	ldp	x29, x30, [sp, #0x40]
1024b54e4:     	b	0x100bb35fc <_OUTLINED_FUNCTION_0>
1024b54e8:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b54ec:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b54f0:     	b	0x1024b54bc <_impl_backend$services$http_route_dispatcher$$$function__1___init__$$$function__10_lambda.cold.1+0x5c>

00000001024b54f4 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1>:
1024b54f4:     	sub	sp, sp, #0x50
1024b54f8:     	stp	x24, x23, [sp, #0x10]
1024b54fc:     	stp	x22, x21, [sp, #0x20]
1024b5500:     	stp	x20, x19, [sp, #0x30]
1024b5504:     	stp	x29, x30, [sp, #0x40]
1024b5508:     	add	x29, sp, #0x40
1024b550c:     	bl	0x100bb363c <_OUTLINED_FUNCTION_4>
1024b5510:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b5514:     	add	x8, x8, #0x390
1024b5518:     	ldr	x22, [x8]
1024b551c:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b5520:     	ldr	x23, [x24, #0x448]
1024b5524:     	bl	0x100bb3664 <_OUTLINED_FUNCTION_7>
1024b5528:     	b.ne	0x1024b5540 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x4c>
1024b552c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b5530:     	ldr	x8, [x8, #0x2c0]
1024b5534:     	ldr	x8, [x8, #0x78]
1024b5538:     	bl	0x100bb365c <_OUTLINED_FUNCTION_6>
1024b553c:     	mov	x2, x0
1024b5540:     	bl	0x100bb367c <_OUTLINED_FUNCTION_9>
1024b5544:     	cbz	w8, 0x1024b557c <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x88>
1024b5548:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b554c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b5550:     	ldr	x8, [sp, #0x8]
1024b5554:     	cbz	x8, 0x1024b5568 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x74>
1024b5558:     	bl	0x100bb3670 <_OUTLINED_FUNCTION_8>
1024b555c:     	cbz	x8, 0x1024b5568 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x74>
1024b5560:     	mov	w0, #0x0                ; =0
1024b5564:     	b	0x1024b5574 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x80>
1024b5568:     	ldr	x2, [x24, #0x448]
1024b556c:     	bl	0x100bb3620 <_OUTLINED_FUNCTION_2>
1024b5570:     	mov	w0, #0x1                ; =1
1024b5574:     	ldp	x29, x30, [sp, #0x40]
1024b5578:     	b	0x100bb35fc <_OUTLINED_FUNCTION_0>
1024b557c:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b5580:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b5584:     	b	0x1024b5550 <_impl_backend$services$http_route_dispatcher$$$function__4__runtime_info_payload.cold.1+0x5c>

00000001024b5588 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1>:
1024b5588:     	sub	sp, sp, #0x50
1024b558c:     	stp	x24, x23, [sp, #0x10]
1024b5590:     	stp	x22, x21, [sp, #0x20]
1024b5594:     	stp	x20, x19, [sp, #0x30]
1024b5598:     	stp	x29, x30, [sp, #0x40]
1024b559c:     	add	x29, sp, #0x40
1024b55a0:     	bl	0x100bb363c <_OUTLINED_FUNCTION_4>
1024b55a4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b55a8:     	add	x8, x8, #0x390
1024b55ac:     	ldr	x22, [x8]
1024b55b0:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b55b4:     	ldr	x23, [x24, #0x4b8]
1024b55b8:     	bl	0x100bb3664 <_OUTLINED_FUNCTION_7>
1024b55bc:     	b.ne	0x1024b55d4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x4c>
1024b55c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b55c4:     	ldr	x8, [x8, #0x2c0]
1024b55c8:     	ldr	x8, [x8, #0x78]
1024b55cc:     	bl	0x100bb365c <_OUTLINED_FUNCTION_6>
1024b55d0:     	mov	x2, x0
1024b55d4:     	bl	0x100bb367c <_OUTLINED_FUNCTION_9>
1024b55d8:     	cbz	w8, 0x1024b5610 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x88>
1024b55dc:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b55e0:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b55e4:     	ldr	x8, [sp, #0x8]
1024b55e8:     	cbz	x8, 0x1024b55fc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x74>
1024b55ec:     	bl	0x100bb3670 <_OUTLINED_FUNCTION_8>
1024b55f0:     	cbz	x8, 0x1024b55fc <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x74>
1024b55f4:     	mov	w0, #0x0                ; =0
1024b55f8:     	b	0x1024b5608 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x80>
1024b55fc:     	ldr	x2, [x24, #0x4b8]
1024b5600:     	bl	0x100bb3620 <_OUTLINED_FUNCTION_2>
1024b5604:     	mov	w0, #0x1                ; =1
1024b5608:     	ldp	x29, x30, [sp, #0x40]
1024b560c:     	b	0x100bb35fc <_OUTLINED_FUNCTION_0>
1024b5610:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b5614:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b5618:     	b	0x1024b55e4 <_impl_backend$services$http_route_dispatcher$$$function__5__handle_heartbeat_stream.cold.1+0x5c>

00000001024b564c <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1>:
1024b564c:     	sub	sp, sp, #0x50
1024b5650:     	stp	x24, x23, [sp, #0x10]
1024b5654:     	stp	x22, x21, [sp, #0x20]
1024b5658:     	stp	x20, x19, [sp, #0x30]
1024b565c:     	stp	x29, x30, [sp, #0x40]
1024b5660:     	add	x29, sp, #0x40
1024b5664:     	bl	0x100bb363c <_OUTLINED_FUNCTION_4>
1024b5668:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b566c:     	add	x8, x8, #0x390
1024b5670:     	ldr	x22, [x8]
1024b5674:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b5678:     	ldr	x23, [x24, #0x530]
1024b567c:     	bl	0x100bb3664 <_OUTLINED_FUNCTION_7>
1024b5680:     	b.ne	0x1024b5698 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x4c>
1024b5684:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b5688:     	ldr	x8, [x8, #0x2c0]
1024b568c:     	ldr	x8, [x8, #0x78]
1024b5690:     	bl	0x100bb365c <_OUTLINED_FUNCTION_6>
1024b5694:     	mov	x2, x0
1024b5698:     	bl	0x100bb367c <_OUTLINED_FUNCTION_9>
1024b569c:     	cbz	w8, 0x1024b56d4 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x88>
1024b56a0:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b56a4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b56a8:     	ldr	x8, [sp, #0x8]
1024b56ac:     	cbz	x8, 0x1024b56c0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x74>
1024b56b0:     	bl	0x100bb3670 <_OUTLINED_FUNCTION_8>
1024b56b4:     	cbz	x8, 0x1024b56c0 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x74>
1024b56b8:     	mov	w0, #0x0                ; =0
1024b56bc:     	b	0x1024b56cc <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x80>
1024b56c0:     	ldr	x2, [x24, #0x530]
1024b56c4:     	bl	0x100bb3620 <_OUTLINED_FUNCTION_2>
1024b56c8:     	mov	w0, #0x1                ; =1
1024b56cc:     	ldp	x29, x30, [sp, #0x40]
1024b56d0:     	b	0x100bb35fc <_OUTLINED_FUNCTION_0>
1024b56d4:     	bl	0x100bb3610 <_OUTLINED_FUNCTION_1>
1024b56d8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b56dc:     	b	0x1024b56a8 <_impl_backend$services$http_route_dispatcher$$$function__8__handle_update_apply.cold.1+0x5c>

