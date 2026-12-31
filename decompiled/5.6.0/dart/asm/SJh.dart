// lib: , url: SJh

// class id: 1048902, size: 0x8
class :: {
}

// class id: 2303, size: 0x8c, field offset: 0x60
class oZ extends lP {

  late final BI _jdb; // offset: 0x60
  late final MI _JUb; // offset: 0x64
  late bool _qDc; // offset: 0x6c
  late ny _ixe; // offset: 0x84

  [closure] void <anonymous closure>(dynamic) {
    // ** addr: 0x7dd9ec, size: 0xec
    // 0x7dd9ec: ldr x0, [x15]
    // 0x7dd9f0: tbz w0, #0, #0x7dda44
    // 0x7dd9f4: ldur x16, [x0, #-1]
    // 0x7dd9f8: ubfx x16, x16, #0xc, #0x14
    // 0x7dd9fc: cmp x16, #0x3f
    // 0x7dda00: b.ne #0x7dda50
    // 0x7dda04: ldur d1, [x0, #7]
    // 0x7dda08: ldr x0, [x15, #8]
    // 0x7dda0c: ldur d0, [x0, #7]
    // 0x7dda10: fmul d0, d0, d1
    // 0x7dda14: ldp x0, x1, [x26, #0x60]
    // 0x7dda18: add x0, x0, #0x10
    // 0x7dda1c: cmp x1, x0
    // 0x7dda20: b.ls #0x7dda50
    // 0x7dda24: str x0, [x26, #0x60]
    // 0x7dda28: sub x0, x0, #0xf
    // 0x7dda2c: movz x1, #0xf19c
    // 0x7dda30: movk x1, #0x3, lsl #16
    // 0x7dda34: stur x1, [x0, #-1]
    // 0x7dda38: dmb ishst
    // 0x7dda3c: stur d0, [x0, #7]
    // 0x7dda40: ret 
    // 0x7dda44: sbfx x0, x0, #1, #0x1f
    // 0x7dda48: scvtf d1, x0
    // 0x7dda4c: b #0x7dda08
    // 0x7dda50: stp x29, x30, [x15, #-0x10]!
    // 0x7dda54: mov x29, x15
    // 0x7dda58: sub x15, x15, #0x10
    // 0x7dda5c: ldr x16, [x26, #0x48]
    // 0x7dda60: cmp x15, x16
    // 0x7dda64: b.ls #0x7ddab8
    // 0x7dda68: ldr x0, [x29, #0x10]
    // 0x7dda6c: mov x2, x22
    // 0x7dda70: mov x1, x22
    // 0x7dda74: tbz w0, #0, #0x7dda9c
    // 0x7dda78: ldur x4, [x0, #-1]
    // 0x7dda7c: ubfx x4, x4, #0xc, #0x14
    // 0x7dda80: sub x4, x4, #0x3d
    // 0x7dda84: cmp x4, #2
    // 0x7dda88: b.ls #0x7dda9c
    // 0x7dda8c: ldr x8, [x27, #0xb08]
    // 0x7dda90: add x3, x27, #0x21, lsl #12
    // 0x7dda94: ldr x3, [x3, #0xc90]
    // 0x7dda98: bl #0x7dadd4
    // 0x7dda9c: ldr x16, [x29, #0x18]
    // 0x7ddaa0: ldr x30, [x29, #0x10]
    // 0x7ddaa4: stp x30, x16, [x15]
    // 0x7ddaa8: bl #0x743b18
    // 0x7ddaac: mov x15, x29
    // 0x7ddab0: ldp x29, x30, [x15], #0x10
    // 0x7ddab4: ret 
    // 0x7ddab8: bl #0x7f0110
    // 0x7ddabc: b #0x7dda68
  }
  [closure] void _OEe(dynamic, uI) {
    // ** addr: 0x7c6af8, size: 0xc
    // 0x7c6af8: movz x2, #0x921c
    // 0x7c6afc: movk x2, #0xd5, lsl #16
    // 0x7c6b00: b #0x7f316c
  }
}

// class id: 4628, size: 0x14, field offset: 0x14
enum nZ extends _Enum {

  _Mint field_8;
  _OneByteString field_10;
}
