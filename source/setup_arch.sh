#!/usr/bin/env bash
# LIndy 2.0: komplettes Setup auf einem NEUEN Arch/Artix-Rechner + APK bauen.
# Ausgangspunkt: nur lindy_v2.zip in ~/Downloads. Kein Kabel noetig,
# die fertige APK landet als ~/Downloads/LIndy.apk.
# Optional: FLUTTER_REF=<Tag> bash setup_arch.sh   (feste Flutter-Version)
#           LINDY_ICON=foto bash setup_arch.sh     (altes Foto-Icon statt Glas-Icon)
set -euo pipefail

# Pfade (unter Windows setzt lindy.cmd sie: Werkzeuge im Wegwerf-Ordner, Downloads und ~/.lindy bleiben echt)
DL="${LINDY_DL:-$HOME/Downloads}"
LDIR="${LINDY_DIR:-$HOME/.lindy}"
export LINDY_DL="$DL" LINDY_DIR="$LDIR"
case "$(uname -s)" in MINGW* | MSYS* | CYGWIN*) WIN=1 ;; *) WIN=0 ;; esac

# Homescreen-Widgets (Kotlin, Ressourcen, Manifest-Eintraege) ins Android-Projekt einbauen.
# Ersetzt dabei aeltere LIndy-Widgets vollstaendig.
install_widgets() {
  local W="$1" MAIN="android/app/src/main" MA PKG DIR M T
  [ -d "$W" ] || { echo "WARNUNG: Android-Dateien fehlen in der ZIP - uebersprungen."; return 0; }
  MA="$(find "$MAIN" \( -name MainActivity.kt -o -name MainActivity.java \) 2>/dev/null | head -1)"
  [ -n "$MA" ] || { echo "WARNUNG: MainActivity nicht gefunden - Widgets uebersprungen."; return 0; }
  PKG="$(sed -n 's/^[[:space:]]*package[[:space:]]\{1,\}\([A-Za-z0-9_.]\{1,\}\).*/\1/p' "$MA" | head -1)"
  [ -n "$PKG" ] || { echo "WARNUNG: Paketname nicht gefunden - Widgets uebersprungen."; return 0; }
  DIR="$MAIN/kotlin/${PKG//.//}"
  mkdir -p "$DIR"
  [ "$MA" = "$DIR/MainActivity.kt" ] || rm -f "$MA"
  # alle Kotlin-Vorlagen (MainActivity, Widgets, Hintergrund/Benachrichtigungen)
  for T in "$W"/kotlin/*.kt.tpl; do
    sed "s/__PKG__/$PKG/g" "$T" > "$DIR/$(basename "$T" .tpl)"
  done
  # alte Widget-Ressourcen entfernen, neue einspielen
  rm -f "$MAIN"/res/*/lindy_* "$MAIN/res/layout/widget_lindy.xml" "$MAIN/res/layout/widget_stats.xml"
  cp -r "$W/res/." "$MAIN/res/"
  # 4.2: Einstieg fuer LSPosed/Vector (Root-Glas der Widgets)
  if [ -f "$W/assets/xposed_init" ]; then
    mkdir -p "$MAIN/assets"
    sed "s/__PKG__/$PKG/g" "$W/assets/xposed_init" > "$MAIN/assets/xposed_init"
  fi
  M="$MAIN/AndroidManifest.xml"
  python3 - "$M" "$W/manifest_receivers.xml" "$W/manifest_permissions.xml" "$PKG" <<'PY'
import re, sys, os
m, r, perms, pkg = sys.argv[1:5]
s = open(m, encoding='utf-8').read()
# alte Eintraege raus (markierte Bloecke und aeltere unmarkierte Widgets)
s = re.sub(r'[ \t]*<!-- LINDY-WIDGETS -->.*?<!-- /LINDY-WIDGETS -->\s*', '', s, flags=re.S)
s = re.sub(r'[ \t]*<!-- LINDY-PERMS -->.*?<!-- /LINDY-PERMS -->\s*', '', s, flags=re.S)
s = re.sub(r'[ \t]*<receiver\s[^>]*android:name="[^"]*\.Lindy(Stats)?WidgetProvider"[^>]*>.*?</receiver>\s*', '', s, flags=re.S)
rec = open(r, encoding='utf-8').read().replace('__PKG__', pkg)
i = s.rfind('</application>')
if i < 0:
    sys.exit('FEHLER: </application> fehlt im Manifest')
s = s[:i].rstrip(' ') + rec.strip('\n') + '\n    ' + s[i:]
# 4.0: Zurueck-Geste mit Vorschau (Android 14+) - die Seite folgt dem Finger
if 'enableOnBackInvokedCallback' not in s:
    s = re.sub(r'<application\b', '<application android:enableOnBackInvokedCallback="true"', s, count=1)
if os.path.exists(perms):
    mt = re.search(r'<manifest\b[^>]*>', s)
    if not mt:
        sys.exit('FEHLER: <manifest> fehlt im Manifest')
    p = open(perms, encoding='utf-8').read().strip('\n')
    s = s[:mt.end()] + '\n' + p + '\n' + s[mt.end():]
open(m, 'w', encoding='utf-8').write(s)
PY
  grep -q "LindyQuickWidget" "$M" || { echo "FEHLER: Widgets nicht im Manifest eingetragen"; exit 1; }
  grep -q "LindyBgJob" "$M" || { echo "FEHLER: Hintergrund-Dienst nicht im Manifest eingetragen"; exit 1; }
  echo "Android-Teil eingebaut (Paket $PKG): Widgets, Benachrichtigungen, Fingerabdruck, Updates."
}

# Fester Signatur-Schluessel fuer alle Rechner: dann lassen sich Updates immer
# ueber die alte App installieren ("App nicht installiert" gibt es nicht mehr).
#   LINDY_USE_MY_KEY=1  -> den bisherigen Schluessel DIESES Rechners als LIndy-Schluessel nehmen
#                          (wenn die LIndy auf dem Handy von hier stammt, bleiben die Daten erhalten)
#   LINDY_KEEP_KEY=1    -> gar nichts aendern
KEY_CHANGED=0
setup_key() {
  local SRC_KS="$1/keystore/lindy-debug.keystore" KS="$LDIR/lindy-debug.keystore" DBG="$HOME/.android/debug.keystore"
  [ "${LINDY_KEEP_KEY:-0}" = "1" ] && { echo "Signatur-Schluessel bleibt unveraendert (LINDY_KEEP_KEY=1)."; return 0; }
  mkdir -p "$LDIR" "$HOME/.android"
  if [ ! -f "$KS" ]; then
    if [ "${LINDY_USE_MY_KEY:-0}" = "1" ] && [ -f "$DBG" ]; then
      cp "$DBG" "$KS"
      echo "Der bisherige Schluessel dieses Rechners ist jetzt der LIndy-Schluessel: $KS"
      echo "Kopiere diese Datei auf deine anderen Rechner nach ~/.lindy/, dann passen alle Builds zusammen."
    elif [ -f "$SRC_KS" ]; then
      cp "$SRC_KS" "$KS"
    else
      return 0
    fi
  fi
  if [ -f "$DBG" ] && cmp -s "$KS" "$DBG"; then return 0; fi
  [ -f "$DBG" ] && cp "$DBG" "$DBG.vor-lindy-$(date +%Y%m%d%H%M%S)"
  cp "$KS" "$DBG"
  KEY_CHANGED=1
  echo "Fester LIndy-Schluessel eingerichtet (~/.lindy/lindy-debug.keystore)."
}

# Version aus lib/version.dart (fuer Android und die Update-Pruefung in der App)
read_version() {
  VER="$(sed -n "s/^const kLindyVersion = '\(.*\)';/\1/p" lib/version.dart | head -1)"
  BUILD="$(sed -n 's/^const kLindyBuild = \([0-9]\{1,\}\);/\1/p' lib/version.dart | head -1)"
  [ -n "$VER" ] || VER="2.2.0"
  [ -n "$BUILD" ] || BUILD="220"
}

# Nach dem Build: update.json schreiben und auf Wunsch ein GitHub-Release anlegen.
#   LINDY_GITHUB_REPO=nutzer/repo  (braucht einmalig: gh auth login)
publish_update() {
  local NOTES=""
  [ -f "$1/release_notes.txt" ] && NOTES="$(cat "$1/release_notes.txt")"
  python3 - "$VER" "$BUILD" "$NOTES" "$DL/update.json" <<'PY'
import json, sys
ver, build, notes, out = sys.argv[1:5]
json.dump({"version": ver, "build": int(build), "apk": "HIER-DEN-DIREKTLINK-ZUR-LIndy.apk-EINTRAGEN", "notes": notes},
          open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
PY
  if [ -n "${LINDY_GITHUB_REPO:-}" ]; then
    if command -v gh >/dev/null 2>&1; then
      local A="$TMP/LIndy-$BUILD.apk"
      cp "$DL/LIndy.apk" "$A"
      if gh release create "v$VER+$BUILD" "$A" -R "$LINDY_GITHUB_REPO" -t "LIndy $VER" -n "$NOTES"; then
        echo "Update veroeffentlicht: https://github.com/$LINDY_GITHUB_REPO/releases"
      else
        echo "WARNUNG: GitHub-Release ging nicht (gh auth login? Tag schon vorhanden?)."
      fi
    else
      echo "WARNUNG: 'gh' fehlt - am einfachsten 'lindy' benutzen (installiert es selbst)"
    fi
  fi
}

key_hint() {
  [ "$KEY_CHANGED" = "1" ] || return 0
  echo
  echo "WICHTIG (einmalig): Diese APK hat den neuen festen LIndy-Schluessel."
  echo "Ist auf dem Handy noch eine LIndy mit altem Schluessel, meldet Android 'App nicht installiert'."
  echo "Dann einmal die alte LIndy deinstallieren und diese installieren (Einstellungen gehen dabei verloren)."
  echo "Ab jetzt: in LIndy unter Einstellungen -> Daten sichern - und alle Updates klappen ohne Deinstallieren,"
  echo "egal von welchem Rechner, solange dort dieselbe ~/.lindy/lindy-debug.keystore liegt."
}


# Liquid-Glass-Paket: bewaehrte Version zuerst; passt sie nicht zum Dart von Flutter
# (z. B. neues Flutter mit Dart 3.14), die naechste nehmen.
add_glass() {
  local v
  for v in 1.0.0-dev.2 1.0.0-dev.3 "^1.0.0-dev.3"; do
    if flutter pub add "liquid_glass_renderer:$v" >/dev/null 2>&1; then
      echo "liquid_glass_renderer $v"
      return 0
    fi
  done
  echo "FEHLER: kein passendes liquid_glass_renderer fuer dieses Flutter gefunden."
  flutter pub add "liquid_glass_renderer:1.0.0-dev.2"
}

SDK="$HOME/Android/Sdk"
PROJ="$HOME/lindy_app"
CLT_ZIP="commandlinetools-$([ "$WIN" = 1 ] && echo win || echo linux)-11076708_latest.zip"
SMX=""; [ "$WIN" = 1 ] && SMX=".bat"   # Windows: sdkmanager.bat
ZIP="$(ls -t "$DL"/lindy_v2*.zip 2>/dev/null | head -1 || true)"
[ -n "$ZIP" ] || { echo "FEHLER: ~/Downloads/lindy_v2.zip nicht gefunden."; exit 1; }
echo "ZIP: $ZIP"

echo "==> 1/8 Systempakete (Java 17, git, ...)"
if [ "${LINDY_SKIP_SYS:-0}" = "1" ]; then
  echo "(schon erledigt von lindy.sh)"
elif command -v pacman >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm git unzip zip curl xz which python jdk17-openjdk
  sudo archlinux-java set java-17-openjdk 2>/dev/null || true
elif command -v xbps-install >/dev/null 2>&1; then
  sudo xbps-install -Sy git unzip zip curl xz which python3 openjdk17
else
  echo "Unbekanntes System - bitte lindy.sh benutzen."; exit 1
fi

echo "==> 2/8 Flutter"
[ -d "$HOME/flutter" ] || git clone https://github.com/flutter/flutter.git -b stable "$HOME/flutter"
[ -z "${FLUTTER_REF:-}" ] || git -C "$HOME/flutter" checkout "$FLUTTER_REF"
export PATH="$HOME/flutter/bin:$SDK/platform-tools:$PATH"
export ANDROID_HOME="$SDK"
[ "$WIN" = 1 ] && export ANDROID_HOME="$(cygpath -m "$SDK")"

echo "==> 3/8 Android-SDK (ohne Android Studio)"
if [ ! -f "$SDK/cmdline-tools/latest/bin/sdkmanager$SMX" ]; then
  mkdir -p "$SDK/cmdline-tools"
  curl -fL -o "/tmp/$CLT_ZIP" "https://dl.google.com/android/repository/$CLT_ZIP"
  unzip -q -o "/tmp/$CLT_ZIP" -d "$SDK/cmdline-tools"
  rm -rf "$SDK/cmdline-tools/latest"
  mv "$SDK/cmdline-tools/cmdline-tools" "$SDK/cmdline-tools/latest"
fi
yes | "$SDK/cmdline-tools/latest/bin/sdkmanager$SMX" --licenses >/dev/null 2>&1 || true
"$SDK/cmdline-tools/latest/bin/sdkmanager$SMX" "platform-tools" "platforms;android-35" "build-tools;35.0.0"

echo "==> 4/8 Umgebung dauerhaft setzen (bash und fish)"
if ! grep -q "LIndy-env" "$HOME/.bashrc" 2>/dev/null; then
  printf '%s\n' '# LIndy-env' \
    'export PATH="$HOME/flutter/bin:$HOME/Android/Sdk/platform-tools:$PATH"' \
    'export ANDROID_HOME="$HOME/Android/Sdk"' >> "$HOME/.bashrc"
fi
if command -v fish >/dev/null 2>&1; then
  mkdir -p "$HOME/.config/fish"
  grep -q "LIndy-env" "$HOME/.config/fish/config.fish" 2>/dev/null || printf '%s\n' '# LIndy-env' \
    'fish_add_path $HOME/flutter/bin $HOME/Android/Sdk/platform-tools' \
    'set -gx ANDROID_HOME $HOME/Android/Sdk' >> "$HOME/.config/fish/config.fish"
fi

echo "==> 5/8 Flutter einrichten"
flutter config --android-sdk "$SDK" --no-analytics >/dev/null
yes | flutter doctor --android-licenses >/dev/null 2>&1 || true

echo "==> 6/8 Projekt neu anlegen und Dateien aus der ZIP einspielen"
[ ! -e "$PROJ" ] || mv "$PROJ" "$PROJ.alt.$(date +%s)"
flutter create --org at.noah --project-name mindy_glass --platforms android "$PROJ"
cd "$PROJ"
TMP="$(mktemp -d)"
unzip -q "$ZIP" -d "$TMP"
SRC="$TMP/lindy"
rm -rf lib test
cp -r "$SRC/lib" lib
cp -r "$SRC/assets" assets
[ -d "$SRC/shaders" ] && cp -r "$SRC/shaders" shaders
cp "$SRC/flutter_launcher_icons.yaml" "$SRC/flutter_launcher_icons_glass.yaml" .

# Release-Lint der Plugins abschalten (stuerzt mit neuem Android-Gradle-Plugin + JDK 17 ab
# und ist fuer eine private App unnoetig).
fix_lint() {
  local G
  for G in android/app/build.gradle.kts android/app/build.gradle; do
    [ -f "$G" ] || continue
    grep -q "LINDY-LINT" "$G" && continue
    sed -i '0,/^android[[:space:]]*{/s//android {\n    lint { \/\/ LINDY-LINT\n        checkReleaseBuilds = false\n        abortOnError = false\n    }/' "$G"
  done
}

# 3.6.5: Google-Anmeldung (Credential Manager) im Release-Build nicht von R8 wegkuerzen lassen
# 4.2: Root-Glas fuer Widgets. LIndy ist zugleich ein LSPosed/Vector-Modul (LindyGlassHook, ohne Root
# wirkungslos). Das Xposed-API braucht es nur zum Bauen (compileOnly) - es landet nicht in der APK.
fix_xposed() {
  local G P=android/app/proguard-rules.pro
  python3 - <<'PY'
import os, re
for f in ('android/build.gradle.kts', 'android/build.gradle'):
    if not os.path.exists(f):
        continue
    s = open(f, encoding='utf-8').read()
    if 'api.xposed.info' in s:
        break
    # nur fuer das Xposed-API gefragt, bremst die uebrigen Downloads nicht
    repo = ('maven { url = uri("https://api.xposed.info/"); content { includeGroup("de.robv.android.xposed") } }'
            ' // LINDY-XPOSED' if f.endswith('.kts') else
            "maven { url 'https://api.xposed.info/'; content { includeGroup 'de.robv.android.xposed' } } // LINDY-XPOSED")
    m = re.search(r'allprojects\s*\{\s*repositories\s*\{', s)
    if m:
        s = s[:m.end()] + '\n        ' + repo + s[m.end():]
    else:
        s += '\nallprojects {\n    repositories {\n        ' + repo + '\n    }\n}\n'
    open(f, 'w', encoding='utf-8').write(s)
    break
PY
  for G in android/app/build.gradle.kts android/app/build.gradle; do
    [ -f "$G" ] || continue
    grep -q "LINDY-XPOSED" "$G" && continue
    if [ "${G##*.}" = "kts" ]; then
      printf '\ndependencies { // LINDY-XPOSED\n    compileOnly("de.robv.android.xposed:api:82")\n}\n' >> "$G"
    else
      printf "\ndependencies { // LINDY-XPOSED\n    compileOnly 'de.robv.android.xposed:api:82'\n}\n" >> "$G"
    fi
  done
  grep -q "LINDY-XPOSED" "$P" 2>/dev/null || cat >> "$P" <<'PRO'
# LINDY-XPOSED
-keep class * implements de.robv.android.xposed.IXposedHookLoadPackage { *; }
-dontwarn de.robv.android.xposed.**
PRO
  grep -qs "api.xposed.info" android/build.gradle.kts android/build.gradle || { echo "FEHLER: Xposed-Quelle nicht in android/build.gradle eingetragen"; exit 1; }
}

fix_proguard() {
  local P=android/app/proguard-rules.pro
  # 4.0: Anhaenge oeffnen ruft FileProvider per Reflection auf -> Namen behalten
  grep -q "LINDY-FILES" "$P" 2>/dev/null || cat >> "$P" <<'PRO'
# LINDY-FILES
-keep class androidx.core.content.FileProvider { *; }
PRO
  grep -q "LINDY-CREDENTIALS" "$P" 2>/dev/null && return
  cat >> "$P" <<'PRO'
# LINDY-CREDENTIALS
-if class androidx.credentials.CredentialManager
-keep class androidx.credentials.playservices.** { *; }
PRO
}

# Schnellere Gradle-Builds (Zwischenergebnisse wiederverwenden, parallel bauen) - aendert die App nicht.
fix_gradle_speed() {
  local P=android/gradle.properties
  [ -f "$P" ] || return 0
  grep -q "^org.gradle.caching" "$P" || echo "org.gradle.caching=true" >> "$P"
  grep -q "^org.gradle.parallel" "$P" || echo "org.gradle.parallel=true" >> "$P"
}

# minSdk mindestens 23 (Kamera/QR-Scanner). Aendert nur die Standard-Zeile von Flutter.
fix_min_sdk() {
  local G
  for G in android/app/build.gradle.kts android/app/build.gradle; do
    [ -f "$G" ] || continue
    sed -i -e 's/^\([[:space:]]*\)minSdk = flutter\.minSdkVersion[[:space:]]*$/\1minSdk = LINDY_MIN_SDK/' \
           -e 's/^\([[:space:]]*\)minSdkVersion flutter\.minSdkVersion[[:space:]]*$/\1minSdkVersion LINDY_MIN_SDK/' "$G"
    if [ "${G##*.}" = "kts" ]; then
      sed -i 's/LINDY_MIN_SDK/maxOf(flutter.minSdkVersion, 23)/' "$G"
    else
      sed -i 's/LINDY_MIN_SDK/Math.max(flutter.minSdkVersion, 23)/' "$G"
    fi
  done
}

echo "==> 7/8 Pakete, pubspec, Manifest, Icon"
# Pakete mit bekannter, funktionierender Version fest; Rest aktuell.
add_glass
flutter pub add http flutter_secure_storage shared_preferences image_picker path_provider cupertino_icons \
  audioplayers:6.8.1 file_selector:1.1.0 \
  "share_plus:>=11.0.0" "pdf:>=3.10.0" "qr_flutter:>=4.1.0" mobile_scanner crypto \
  google_sign_in
fix_min_sdk
fix_lint
fix_gradle_speed
fix_proguard
fix_xposed
flutter pub add --dev flutter_launcher_icons

sed -i 's|^  uses-material-design: true$|  uses-material-design: true\n  assets:\n    - assets/app_icon.png\n    - assets/music/bg_music.mp3\n    - assets/fx/|' pubspec.yaml
grep -q "assets/music/bg_music.mp3" pubspec.yaml || { echo "FEHLER: pubspec.yaml nicht angepasst"; exit 1; }
# Schriften der System-Designs (Geist, Ndot, SamsungOne, MiSans) eintragen
python3 - <<'PY'
import re
p = 'pubspec.yaml'
s = open(p).read()
s = re.sub(r'\n  # LINDY-FONTS\n.*?  # /LINDY-FONTS\n', '\n', s, flags=re.S)
block = """  # LINDY-FONTS
  fonts:
    - family: Ndot
      fonts:
        - asset: assets/fonts/Ndot57-Regular.otf
    - family: SamsungOne
      fonts:
        - asset: assets/fonts/SamsungOneUI-600.ttf
          weight: 600
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
          weight: 400
        - asset: assets/fonts/Inter-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
    - family: InterDisplay
      fonts:
        - asset: assets/fonts/InterDisplay-Light.ttf
          weight: 300
        - asset: assets/fonts/InterDisplay-Bold.ttf
          weight: 700
    - family: Geist
      fonts:
        - asset: assets/fonts/Geist-Light.ttf
          weight: 300
        - asset: assets/fonts/Geist-Regular.ttf
          weight: 400
        - asset: assets/fonts/Geist-Medium.ttf
          weight: 500
    - family: GeistMono
      fonts:
        - asset: assets/fonts/GeistMono-Regular.ttf
    - family: MiSans
      fonts:
        - asset: assets/fonts/MiSansLatin-Regular.ttf
          weight: 400
        - asset: assets/fonts/MiSansLatin-Medium.ttf
          weight: 500
        - asset: assets/fonts/MiSansLatin-Demibold.ttf
          weight: 600
        - asset: assets/fonts/MiSansLatin-Bold.ttf
          weight: 700
  # /LINDY-FONTS
"""
if re.search(r'^  fonts:', s, flags=re.M):
    print('WARNUNG: pubspec.yaml hat schon einen fonts-Abschnitt - LIndy-Schriften nicht eingetragen')
else:
    m = re.search(r'^flutter:[ \t]*\n', s, flags=re.M)
    if not m:
        print('WARNUNG: kein flutter:-Abschnitt in pubspec.yaml')
    else:
        s = s[:m.end()] + block + s[m.end():]
        open(p, 'w').write(s)
PY

# 3.6.3: Shader (LiquidOS-Licht im Hintergrund) mitnehmen und in der pubspec.yaml eintragen
if [ -d "$SRC/shaders" ]; then
  chmod -R u+rw shaders
  python3 - <<'PY'
import os, re
p = 'pubspec.yaml'
s = open(p).read()
s = re.sub(r'\n  # LINDY-SHADERS\n.*?  # /LINDY-SHADERS\n', '\n', s, flags=re.S)
frags = sorted(f for f in os.listdir('shaders') if f.endswith('.frag'))
block = '  # LINDY-SHADERS\n  shaders:\n' + ''.join(f'    - shaders/{f}\n' for f in frags) + '  # /LINDY-SHADERS\n'
if re.search(r'^  shaders:', s, flags=re.M):
    print('WARNUNG: pubspec.yaml hat schon einen shaders-Abschnitt - LIndy-Shader nicht eingetragen')
else:
    m = re.search(r'^flutter:[ \t]*\n', s, flags=re.M)
    if not m:
        print('WARNUNG: kein flutter:-Abschnitt in pubspec.yaml')
    else:
        s = s[:m.end()] + block + s[m.end():]
        open(p, 'w').write(s)
PY
fi

M=android/app/src/main/AndroidManifest.xml
sed -i 's|<application|<uses-permission android:name="android.permission.INTERNET"/>\n    <application|' "$M"
sed -i 's|android:label="[^"]*"|android:label="LIndy"|' "$M"
sed -i 's|</application>|    <meta-data android:name="io.flutter.embedding.android.EnableFlutterGPU" android:value="true"/>\n    </application>|' "$M"
grep -q EnableFlutterGPU "$M" && grep -q 'android.permission.INTERNET' "$M" || { echo "FEHLER: Manifest nicht angepasst"; exit 1; }

install_widgets "$SRC/android_widget"
setup_key "$SRC"
read_version

if [ "${LINDY_ICON:-glass}" = "foto" ]; then
  dart run flutter_launcher_icons
else
  dart run flutter_launcher_icons -f flutter_launcher_icons_glass.yaml
fi

echo "==> 8/8 APK bauen (arm64, fuer Pixel)"
flutter pub get
GPU=""
flutter build apk -h 2>/dev/null | grep -q "enable-flutter-gpu" && GPU="--enable-flutter-gpu"
# --split-debug-info: Debug-Symbole nicht in die APK; --obfuscate: kurze interne Namen
# (beides macht den App-Code kleiner, Verhalten identisch)
# 3.6.5: E-Mail-Tab - Web-Client-ID der Google Cloud (nicht geheim, steckt in jeder Google-App).
# Liegt in ~/.lindy/google_client_id (eine Zeile, endet auf .apps.googleusercontent.com).
GID="${LINDY_GOOGLE_CLIENT_ID:-}"
[ -z "$GID" ] && [ -f "$LDIR/google_client_id" ] && GID="$(tr -d '[:space:]' < "$LDIR/google_client_id")"
GDEF=""
if [ -n "$GID" ]; then GDEF="--dart-define=LINDY_GOOGLE_CLIENT_ID=$GID"
else echo "Hinweis: ~/.lindy/google_client_id fehlt - der E-Mail-Tab zeigt 'Noch nicht freigegeben'."; fi
# Erst wenn die Schule LIndy freigegeben hat: touch ~/.lindy/mail_freigegeben (dann E-Mail fuer alle)
if [ -n "$GID" ] && { [ "${LINDY_MAIL_OPEN:-0}" = "1" ] || [ -f "$LDIR/mail_freigegeben" ]; }; then
  GDEF="$GDEF --dart-define=LINDY_MAIL_OPEN=true"
  echo "E-Mail: freigegeben (fuer alle sichtbar)"
else
  echo "E-Mail: noch nicht freigegeben (Tab zeigt den Hinweis; Testmodus per langem Druck)"
fi
flutter build apk --release --target-platform android-arm64 --build-name="$VER" --build-number="$BUILD" \
  --split-debug-info=build/symbols --obfuscate $GPU $GDEF

cp build/app/outputs/flutter-apk/app-release.apk "$DL/LIndy.apk"
touch "$PROJ/.lindy_ok"   # Projekt vollstaendig eingerichtet
publish_update "$SRC"
echo
echo "FERTIG: $DL/LIndy.apk"
echo "Aufs Handy kopieren (USB-Stick, Cloud, LocalSend ...) und dort antippen."
echo "Widgets: Homescreen lange druecken -> Widgets -> LIndy."
echo "Version: LIndy $VER (Build $BUILD)"
key_hint
