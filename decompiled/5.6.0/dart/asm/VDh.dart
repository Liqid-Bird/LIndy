// lib: , url: VDh

// class id: 1048672, size: 0x8
class :: {
}

// class id: 1431, size: 0x3c, field offset: 0xc
class _EI extends DI {

  late final double _bHc; // offset: 0x38
}

// class id: 1432, size: 0x28, field offset: 0xc
class _CI extends DI {
}

// class id: 1519, size: 0x4c, field offset: 0x14
class BI extends _LB {

  late double _mXa; // offset: 0x38
  late uI _dub; // offset: 0x44

  [closure] void _Wdb(dynamic, la) {
    // ** addr: 0x754f50, size: 0xb0
    // 0x754f50: tbz w0, #0, #0x754ff8
    // 0x754f54: ldur x9, [x0, #-1]
    // 0x754f58: ubfx x9, x9, #0xc, #0x14
    // 0x754f5c: sub x9, x9, #0x59
    // 0x754f60: cmp x9, #4
    // 0x754f64: b.ls #0x754f88
    // 0x754f68: sub x9, x9, #0xfc2
    // 0x754f6c: cmp x9, #2
    // 0x754f70: b.ls #0x754f88
    // 0x754f74: cmp x9, #0x87
    // 0x754f78: b.eq #0x754f88
    // 0x754f7c: sub x9, x9, #0xad
    // 0x754f80: cmp x9, #0x5e
    // 0x754f84: b.hi #0x754ff8
    // 0x754f88: ldur w7, [x0, #7]
    // 0x754f8c: add x7, x7, x28, lsl #32
    // 0x754f90: cmp w7, w22
    // 0x754f94: b.eq #0x754ff8
    // 0x754f98: ldur w5, [x7, #0x17]
    // 0x754f9c: add x5, x5, x28, lsl #32
    // 0x754fa0: ldur x9, [x5, #-1]
    // 0x754fa4: ubfx x9, x9, #0xc, #0x14
    // 0x754fa8: cmp x9, #0x32
    // 0x754fac: b.ne #0x754ff8
    // 0x754fb0: ldur w9, [x5, #0xf]
    // 0x754fb4: and x9, x9, #1
    // 0x754fb8: cmp x9, #0
    // 0x754fbc: b.eq #0x754ff8
    // 0x754fc0: ldur w9, [x5, #0xf]
    // 0x754fc4: lsr x9, x9, #3
    // 0x754fc8: cmp x9, #0xb0
    // 0x754fcc: b.eq #0x754ff4
    // 0x754fd0: sub x9, x9, #0x776
    // 0x754fd4: cmp x9, #1
    // 0x754fd8: b.ls #0x754ff4
    // 0x754fdc: sub x9, x9, #0xfb
    // 0x754fe0: cmp x9, #1
    // 0x754fe4: b.ls #0x754ff4
    // 0x754fe8: sub x9, x9, #0x51
    // 0x754fec: cmp x9, #0x8f
    // 0x754ff0: b.hi #0x754ff8
    // 0x754ff4: ret 
    // 0x754ff8: ldr x16, [x26, #0x280]
    // 0x754ffc: br x16
  }
  [closure] eda XGc(dynamic, {double? Cl}) {
    // ** addr: 0x7f2c68, size: 0x60
    // 0x7f2c68: ldp x0, x1, [x26, #0x60]
    // 0x7f2c6c: add x0, x0, #0x10
    // 0x7f2c70: cmp x1, x0
    // 0x7f2c74: b.ls #0x7f2c98
    // 0x7f2c78: str x0, [x26, #0x60]
    // 0x7f2c7c: sub x0, x0, #0xf
    // 0x7f2c80: movz x1, #0xf19c
    // 0x7f2c84: movk x1, #0x3, lsl #16
    // 0x7f2c88: stur x1, [x0, #-1]
    // 0x7f2c8c: dmb ishst
    // 0x7f2c90: stur d0, [x0, #7]
    // 0x7f2c94: ret 
    // 0x7f2c98: stp x29, x30, [x15, #-0x10]!
    // 0x7f2c9c: mov x29, x15
    // 0x7f2ca0: str x22, [x15, #-8]!
    // 0x7f2ca4: str d0, [x26, #0x8f8]
    // 0x7f2ca8: ldr x5, [x26, #0x370]
    // 0x7f2cac: movz x4, #0
    // 0x7f2cb0: ldr x30, [x26, #0x210]
    // 0x7f2cb4: blr x30
    // 0x7f2cb8: ldr x0, [x15], #8
    // 0x7f2cbc: mov x15, x29
    // 0x7f2cc0: ldp x29, x30, [x15], #0x10
    // 0x7f2cc4: ret 
  }
}

// class id: 4704, size: 0x14, field offset: 0x14
enum AI extends _Enum {

  _Mint field_8;
  _OneByteString field_10;
}

// class id: 4705, size: 0x14, field offset: 0x14
enum _zI extends _Enum {

  _Mint field_8;
  _OneByteString field_10;
}
