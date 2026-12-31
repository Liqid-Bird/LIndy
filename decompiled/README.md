# LIndy 5.6.0 (build 560), decompiled

Recovered from the installed APK because the original source folder (`lindy_v3`) is missing.

- `5.6.0/apk`: decoded with Apktool 2.12.1 (manifest, resources, assets, smali, native libraries)
- `5.6.0/java`: LIndy's own Android classes (widgets, tile, NFC, background job), read back with JADX. Some methods could not be decompiled.

The app itself is written in Dart and only exists here as machine code in `apk/lib/arm64-v8a/libapp.so`.
This is **not** the original Flutter source and cannot be built with `flutter build`.

`patch560.py` points 5.6.0 to this repository for updates (run it on `5.6.0/apk`, then build with Apktool and sign).

`5.6.0/dart`: Blutter dump of `libapp.so` (Dart 3.14.4). Class layouts, object pool and all texts. Names are obfuscated and there are no function bodies.
`strings_new_since_4.3.0.txt` lists the texts that are not in the 4.3.0 source, useful as a feature list for 5.x.
