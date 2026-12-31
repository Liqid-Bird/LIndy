// lib: , url: KGh

// class id: 1048718, size: 0x8
class :: {
}

// class id: 1282, size: 0xc, field offset: 0x8
class ZL extends Object {

  [closure] void <anonymous closure>(dynamic) {
    // ** addr: 0x7dad1c, size: 0x2c
    // 0x7dad1c: tbz w0, #0, #0x7dad34
    // 0x7dad20: ldur x9, [x0, #-1]
    // 0x7dad24: ubfx x9, x9, #0xc, #0x14
    // 0x7dad28: cmp x9, #0x3f
    // 0x7dad2c: b.ne #0x7dad34
    // 0x7dad30: ret 
    // 0x7dad34: cmp w0, w22
    // 0x7dad38: b.ne #0x7dad40
    // 0x7dad3c: ret 
    // 0x7dad40: ldr x16, [x26, #0x280]
    // 0x7dad44: br x16
  }
  [closure] _YL <anonymous closure>(dynamic) {
    // ** addr: 0x7da7f0, size: 0x70
    // 0x7da7f0: stp x29, x30, [x15, #-0x10]!
    // 0x7da7f4: mov x29, x15
    // 0x7da7f8: sub x15, x15, #8
    // 0x7da7fc: add x0, x22, #0x30
    // 0x7da800: ldr x1, [x29, #0x18]
    // 0x7da804: ldur w2, [x1, #0x1f]
    // 0x7da808: add x2, x2, x28, lsl #32
    // 0x7da80c: ldr x16, [x26, #0x48]
    // 0x7da810: cmp x15, x16
    // 0x7da814: b.ls #0x7da858
    // 0x7da818: ldur w3, [x2, #0xf]
    // 0x7da81c: add x3, x3, x28, lsl #32
    // 0x7da820: stur x3, [x29, #-8]
    // 0x7da824: stur w0, [x3, #0x17]
    // 0x7da828: mov x1, x3
    // 0x7da82c: bl #0x424a18
    // 0x7da830: ldur x1, [x29, #-8]
    // 0x7da834: ldur w2, [x1, #0x1f]
    // 0x7da838: add x2, x2, x28, lsl #32
    // 0x7da83c: tbz w2, #4, #0x7da848
    // 0x7da840: add x2, x22, #0x20
    // 0x7da844: stur w2, [x1, #0x23]
    // 0x7da848: mov x0, x22
    // 0x7da84c: mov x15, x29
    // 0x7da850: ldp x29, x30, [x15], #0x10
    // 0x7da854: ret 
    // 0x7da858: bl #0x7f0110
    // 0x7da85c: b #0x7da818
  }
}

// class id: 1283, size: 0x1c, field offset: 0x8
class _YL extends Object {
}

// class id: 1284, size: 0x18, field offset: 0x8
class XL extends Object {
}

// class id: 2132, size: 0x8, field offset: 0x8
abstract class ds extends Object {
}

// class id: 4693, size: 0x14, field offset: 0x14
enum WL extends _Enum {

  _Mint field_8;
  _OneByteString field_10;
}
