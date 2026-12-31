// lib: , url: package:flutter/src/widgets/icon_data.dart

// class id: 1049024, size: 0x8
class :: {
}

// class id: 805, size: 0x20, field offset: 0x8
//   const constructor, 
class IconData extends Object {

  final int codePoint; // offset: 0x8
  final String? fontFamily; // offset: 0x10
  final String? fontPackage; // offset: 0x14
  final bool matchTextDirection; // offset: 0x18
  final List<String>? fontFamilyFallback; // offset: 0x1c

  const String? fontFamily(IconData) {
    // ** addr: 0xffff803b829e1c71, size: 0x1aae
  }
  const String? fontPackage(IconData) {
    // ** addr: 0x749f98, size: 0x0
  }
  const bool matchTextDirection(IconData) {
    // ** addr: 0x74eb5c, size: 0xc
    // 0x74eb5c: movz x2, #0x931c
    // 0x74eb60: movk x2, #0x10a, lsl #16
    // 0x74eb64: b #0x7f316c
  }
  const List<String>? fontFamilyFallback(IconData) {
    // ** addr: 0x749f98, size: 0x2c
    // 0x749f98: tbz w0, #0, #0x749fbc
    // 0x749f9c: ldur x9, [x0, #-1]
    // 0x749fa0: ubfx x9, x9, #0xc, #0x14
    // 0x749fa4: cmp x9, #0x60a
    // 0x749fa8: b.eq #0x749fb8
    // 0x749fac: sub x9, x9, #0xe9f
    // 0x749fb0: cmp x9, #2
    // 0x749fb4: b.hi #0x749fbc
    // 0x749fb8: ret 
    // 0x749fbc: ldr x16, [x26, #0x280]
    // 0x749fc0: br x16
  }
}
