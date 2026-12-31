#!/usr/bin/env bash
# =====================================================================
#  lindy – ein Befehl fuer alles (Void Linux, auch Arch und Debian/Ubuntu)
#  1. installiert fehlende Werkzeuge nach (Java, Flutter, Android-SDK, GitHub-CLI ...)
#  2. baut LIndy aus der neuesten ~/Downloads/lindy_v2*.zip
#     (bestehendes Projekt ~/lindy_app aktualisieren, sonst neu anlegen)
#  3. prueft, dass die APK dieselbe Signatur hat wie die bisherigen Versionen
#  4. stellt die APK gleich als Release auf GitHub (dann kommt das Update-Push in der App)
#
#  Erster Start:   bash ~/Downloads/lindy.sh
#  Danach einfach: lindy               (bauen -> ~/Downloads/LIndy.apk UND auf GitHub veroeffentlichen)
#                  lindy -np           (nur bauen, NICHT veroeffentlichen)
#                  lindy --handy       (zusaetzlich per USB aufs Handy installieren)
#                  lindy --push        (die zuletzt gebaute ~/Downloads/LIndy.apk hochladen, ohne neu zu bauen)
#                  lindy --neu         (Projekt komplett neu anlegen)
#  Umgebung:       LINDY_GITHUB_REPO=nutzer/repo  (Standard: Liqid-Bird/LIndy)
#
#  Der Signatur-Schluessel ~/.lindy/lindy-debug.keystore wird NIE hochgeladen.
# =====================================================================
set -euo pipefail

# Pfade (unter Windows setzt lindy.cmd sie: Werkzeuge im Wegwerf-Ordner, Downloads und ~/.lindy bleiben echt)
DL="${LINDY_DL:-$HOME/Downloads}"
LDIR="${LINDY_DIR:-$HOME/.lindy}"
export LINDY_DL="$DL" LINDY_DIR="$LDIR"
case "$(uname -s)" in MINGW* | MSYS* | CYGWIN*) WIN=1 ;; *) WIN=0 ;; esac

REPO="${LINDY_GITHUB_REPO:-Liqid-Bird/LIndy}"
SDK="$HOME/Android/Sdk"
PROJ="$HOME/lindy_app"
KEY="$LDIR/lindy-debug.keystore"
SIGFILE="$LDIR/signatur.sha256"
BUILT="$LDIR/gebaut.env"   # Version + Pruefsumme der zuletzt gebauten APK (fuer --push)
CLT_ZIP="commandlinetools-$([ "$WIN" = 1 ] && echo win || echo linux)-11076708_latest.zip"
PUBLISH=1 PHONE=0 FRESH=0 UPLOAD_ONLY=0

for a in "$@"; do
  case "$a" in
    -np|--np|--no-push|--nur-bauen|--no-publish) PUBLISH=0 ;;   # nur bauen
    --push|--hochladen|--upload) UPLOAD_ONLY=1 ;;
    --handy|--phone) PHONE=1 ;;
    --neu|--fresh) FRESH=1 ;;
    -h|--hilfe|--help) sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unbekannte Option: $a (lindy --hilfe)"; exit 1 ;;
  esac
done

say()  { printf '\n\033[1;36m==> %s\033[0m\n' "$*"; }
ok()   { printf '    \033[32m✓\033[0m %s\n' "$*"; }
warn() { printf '    \033[33m!\033[0m %s\n' "$*"; }
die()  { printf '\n\033[1;31mFEHLER:\033[0m %s\n' "$*"; exit 1; }

# ---------------------------------------------------------------------
say "ZIP suchen"
ZIP="$(ls -t "$DL"/lindy_v2*.zip 2>/dev/null | head -1 || true)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
SRC=""
if [ -n "$ZIP" ]; then
  ok "$ZIP"
  unzip -q "$ZIP" -d "$TMP"
  SRC="$TMP/lindy"
  [ -d "$SRC/lib" ] || die "die ZIP hat nicht die erwartete Struktur (lindy/lib fehlt)."
elif [ "$UPLOAD_ONLY" = "1" ]; then
  warn "keine ZIP - fuer --push nicht noetig"
else
  die "keine ~/Downloads/lindy_v2.zip gefunden."
fi

# Dieses Skript selbst aktuell halten (liegt eine neuere Fassung in der ZIP?)
if [ -z "${LINDY_SELF:-}" ] && [ -n "$SRC" ] && [ -f "$SRC/lindy.sh" ] && ! cmp -s "$SRC/lindy.sh" "$0"; then
  mkdir -p "$HOME/.local/bin"
  cp "$SRC/lindy.sh" "$HOME/.local/bin/lindy" && chmod +x "$HOME/.local/bin/lindy"
  cp "$SRC/lindy.sh" "$DL/lindy.sh" 2>/dev/null || true
  echo "    neue Fassung von lindy aus der ZIP - starte sie."
  LINDY_SELF=1 exec bash "$HOME/.local/bin/lindy" "$@"
fi
# Standard: bauen und veroeffentlichen; -np = nur bauen; --push = nur hochladen
[ "$UPLOAD_ONLY" = "1" ] && PUBLISH=1


# ---------------------------------------------------------------------
say "Fehlende Systempakete nachinstallieren"
if [ "$WIN" = 1 ]; then
  # Windows: lindy.cmd bringt alles portabel mit (Wegwerf-Ordner), hier wird nichts installiert
  DISTRO=windows
  for c in git curl unzip python3 gh keytool; do
    command -v "$c" >/dev/null 2>&1 || die "$c fehlt - unter Windows bitte lindy.cmd starten (bringt alles mit)."
  done
  [ -n "${JAVA_HOME:-}" ] || die "JAVA_HOME fehlt - unter Windows bitte lindy.cmd starten."
  # Dateipfade fuer gh.exe umwandeln, alles andere (z.B. source[path]=/docs) unveraendert lassen
  gh() {
    local a o=()
    for a in "$@"; do if [ -e "$a" ]; then o+=("$(cygpath -w "$a")"); else o+=("$a"); fi; done
    MSYS2_ARG_CONV_EXCL='*' command gh "${o[@]}"
  }
elif command -v xbps-install >/dev/null 2>&1; then DISTRO=void
elif command -v pacman >/dev/null 2>&1; then DISTRO=arch
elif command -v apt-get >/dev/null 2>&1; then DISTRO=debian
else die "unbekanntes System (geht mit Void, Arch oder Debian/Ubuntu)."; fi
ok "System: $DISTRO"

# Void mit musl: Flutter und die Android-Werkzeuge laufen nur mit glibc.
# Dann baut LIndy in einem Arch-Container (distrobox, teilt das Home-Verzeichnis) - automatisch.
if [ "$DISTRO" = "void" ] && ls /lib/ld-musl-* >/dev/null 2>&1 && [ -z "${CONTAINER_ID:-}" ]; then
  warn "Void (musl) erkannt - Flutter braucht glibc, ich baue in einem Arch-Container (distrobox)."
  command -v distrobox >/dev/null 2>&1 && command -v podman >/dev/null 2>&1 || sudo xbps-install -Sy podman distrobox
  # rootless podman braucht subuid/subgid
  if ! grep -q "^$USER:" /etc/subuid 2>/dev/null; then
    sudo usermod --add-subuids 100000-165535 --add-subgids 100000-165535 "$USER"
  fi
  distrobox list 2>/dev/null | grep -q " lindy " || distrobox create -Y -n lindy -i docker.io/library/archlinux:latest
  mkdir -p "$HOME/.local/bin"
  cp "$0" "$HOME/.local/bin/lindy" 2>/dev/null && chmod +x "$HOME/.local/bin/lindy" || true
  LINDY_SELF=1 exec distrobox enter lindy -- bash "$HOME/.local/bin/lindy" "$@"
fi

pkg() { # logischer Name -> Paketname der Distribution
  case "$DISTRO:$1" in
    void:python) echo python3 ;; arch:python) echo python ;; debian:python) echo python3 ;;
    void:jdk) echo openjdk21 ;; arch:jdk) echo jdk21-openjdk ;; debian:jdk) echo openjdk-21-jdk-headless ;;
    void:gh) echo github-cli ;; arch:gh) echo github-cli ;; debian:gh) echo gh ;;
    debian:xz) echo xz-utils ;;
    *) echo "$1" ;;
  esac
}
install_pkgs() {
  case "$DISTRO" in
    void) sudo xbps-install -Sy xbps >/dev/null 2>&1 || true   # xbps selbst zuerst aktuell, sonst verweigert es
          sudo xbps-install -Sy "$@" ;;
    arch) sudo pacman -S --needed --noconfirm "$@" ;;
    debian) sudo apt-get update -qq && sudo apt-get install -y "$@" ;;
  esac
}
find_jdk() { # JDK 21 oder neuer (das neue Android-Gradle-Plugin braucht es, mit 17 stuerzt Lint ab)
  local d
  for d in /usr/lib/jvm/openjdk21 /usr/lib/jvm/java-21-openjdk* \
           /usr/lib/jvm/openjdk2[2-9] /usr/lib/jvm/java-2[2-9]-openjdk*; do
    [ -x "$d/bin/java" ] && { echo "$d"; return 0; }
  done
  return 1
}

if [ "$WIN" = 1 ]; then
  ok "Java: $JAVA_HOME"
else
MISSING=()
need() { command -v "$1" >/dev/null 2>&1 || MISSING+=("$(pkg "$2")"); }
need git git; need unzip unzip; need zip zip; need curl curl; need xz xz; need which which
need python3 python; need gh gh
find_jdk >/dev/null || MISSING+=("$(pkg jdk)")
if [ "${#MISSING[@]}" -gt 0 ]; then
  echo "    installiere: ${MISSING[*]}"
  install_pkgs "${MISSING[@]}"
else
  ok "alles da"
fi
JAVA_HOME="$(find_jdk)" || die "kein Java 21 gefunden, obwohl es installiert sein sollte."
export JAVA_HOME
export PATH="$JAVA_HOME/bin:$PATH"
ok "Java: $JAVA_HOME"
fi

# ---------------------------------------------------------------------
say "Flutter"
if [ "$WIN" = 1 ] && [ "$UPLOAD_ONLY" = "1" ]; then
  ok "fuer --push nicht noetig"
elif [ ! -x "$HOME/flutter/bin/flutter" ]; then
  echo "    lade Flutter (stable) ..."
  git clone https://github.com/flutter/flutter.git -b stable "$HOME/flutter"
else
  ok "vorhanden ($HOME/flutter)"
fi
export PATH="$HOME/flutter/bin:$SDK/platform-tools:$HOME/.local/bin:$PATH"
export ANDROID_HOME="$SDK"
[ "$WIN" = 1 ] && export ANDROID_HOME="$(cygpath -m "$SDK")"   # Windows-Programme brauchen C:/...

# ---------------------------------------------------------------------
say "Android-SDK"
SM="$SDK/cmdline-tools/latest/bin/sdkmanager"
[ "$WIN" = 1 ] && SM="$SM.bat"
if [ ! -x "$SM" ]; then
  echo "    lade Android-Kommandozeilen-Werkzeuge ..."
  mkdir -p "$SDK/cmdline-tools"
  curl -fL -o "$TMP/$CLT_ZIP" "https://dl.google.com/android/repository/$CLT_ZIP"
  unzip -q -o "$TMP/$CLT_ZIP" -d "$SDK/cmdline-tools"
  rm -rf "$SDK/cmdline-tools/latest"
  mv "$SDK/cmdline-tools/cmdline-tools" "$SDK/cmdline-tools/latest"
fi
(yes | "$SM" --licenses >/dev/null 2>&1) || true
NEED_SDK=()
[ -x "$SDK/platform-tools/adb" ] || NEED_SDK+=("platform-tools")
ls -d "$SDK"/build-tools/*/ >/dev/null 2>&1 || NEED_SDK+=("build-tools;35.0.0")
ls -d "$SDK"/platforms/android-*/ >/dev/null 2>&1 || NEED_SDK+=("platforms;android-35")
if [ "${#NEED_SDK[@]}" -gt 0 ]; then
  echo "    installiere: ${NEED_SDK[*]}"
  "$SM" "${NEED_SDK[@]}"
else
  ok "vorhanden ($SDK)"
fi
flutter config --android-sdk "$SDK" --jdk-dir "$JAVA_HOME" --no-analytics >/dev/null 2>&1 || \
  flutter config --android-sdk "$SDK" --no-analytics >/dev/null 2>&1 || true
(yes | flutter doctor --android-licenses >/dev/null 2>&1) || true

# Umgebung dauerhaft (bash + fish) und den Befehl "lindy" einrichten (nicht unter Windows: Wegwerf-Ordner)
if [ "$WIN" = 1 ]; then
  :
else
if ! grep -q "LIndy-env" "$HOME/.bashrc" 2>/dev/null; then
  printf '%s\n' '# LIndy-env' \
    'export PATH="$HOME/flutter/bin:$HOME/Android/Sdk/platform-tools:$HOME/.local/bin:$PATH"' \
    'export ANDROID_HOME="$HOME/Android/Sdk"' >> "$HOME/.bashrc"
fi
sed -i '/# LIndy-java/,+1d' "$HOME/.bashrc" 2>/dev/null || true
printf '%s\n' '# LIndy-java' "export JAVA_HOME=\"$JAVA_HOME\"" >> "$HOME/.bashrc"
if command -v fish >/dev/null 2>&1; then
  mkdir -p "$HOME/.config/fish"
  grep -q "LIndy-env" "$HOME/.config/fish/config.fish" 2>/dev/null || printf '%s\n' '# LIndy-env' \
    'fish_add_path $HOME/flutter/bin $HOME/Android/Sdk/platform-tools $HOME/.local/bin' \
    'set -gx ANDROID_HOME $HOME/Android/Sdk' >> "$HOME/.config/fish/config.fish"
  sed -i '/# LIndy-java/,+1d' "$HOME/.config/fish/config.fish" 2>/dev/null || true
  printf '%s\n' '# LIndy-java' "set -gx JAVA_HOME $JAVA_HOME" >> "$HOME/.config/fish/config.fish"
fi
mkdir -p "$HOME/.local/bin"
if ! cmp -s "$0" "$HOME/.local/bin/lindy" 2>/dev/null; then
  cp "$0" "$HOME/.local/bin/lindy" && chmod +x "$HOME/.local/bin/lindy"
  ok "Befehl 'lindy' eingerichtet (neues Terminal oeffnen, dann reicht: lindy)"
fi
fi

# ---------------------------------------------------------------------
say "Signatur-Schluessel"
if [ -f "$KEY" ]; then
  ok "$KEY"
elif [ -n "$SRC" ] && [ -f "$SRC/keystore/lindy-debug.keystore" ] && [ "${LINDY_USE_MY_KEY:-0}" != "1" ]; then
  # Rechner neu aufgesetzt: der feste LIndy-Schluessel liegt in jeder ZIP (keystore/)
  mkdir -p "$LDIR"
  cp "$SRC/keystore/lindy-debug.keystore" "$KEY"
  ok "aus der ZIP wiederhergestellt -> $KEY (wird gleich gegen die letzte GitHub-Version geprueft)"
elif [ "${LINDY_USE_MY_KEY:-0}" = "1" ]; then
  warn "LINDY_USE_MY_KEY=1: der Schluessel dieses Rechners wird zum LIndy-Schluessel."
else
  die "kein LIndy-Schluessel auf diesem Rechner (~/.lindy/lindy-debug.keystore).
       Ohne ihn hat die APK eine andere Signatur und laesst sich nicht ueber die alte LIndy installieren.
       -> Kopiere die Datei vom Rechner, auf dem LIndy bisher gebaut wurde, nach ~/.lindy/
       -> Oder, wenn die LIndy auf dem Handy von DIESEM Rechner stammt: LINDY_USE_MY_KEY=1 lindy"
fi

# ---------------------------------------------------------------------
# halb eingerichtetes Projekt (Abbruch beim ersten Mal) wird neu angelegt
APK="$DL/LIndy.apk"
sha_of() { sha256sum "$1" | cut -d' ' -f1; }
if [ "$UPLOAD_ONLY" = "1" ]; then
  say "Push: die getestete APK aus ~/Downloads auf GitHub stellen (nichts wird neu gebaut)"
  [ -f "$APK" ] || die "keine ~/Downloads/LIndy.apk - erst 'lindy' bauen und testen."
  VER="" BUILD="" SHA=""
  # shellcheck disable=SC1090
  [ -f "$BUILT" ] && . "$BUILT"
  if [ -n "$SHA" ] && [ "$SHA" != "$(sha_of "$APK")" ]; then
    die "~/Downloads/LIndy.apk ist nicht die zuletzt mit 'lindy' gebaute APK (Pruefsumme anders).
       -> nochmal 'lindy' bauen, testen, dann 'lindy --push'."
  fi
  if [ -z "$VER" ] && [ -n "$SRC" ]; then
    VER="$(sed -n "s/^const kLindyVersion = '\(.*\)';/\1/p" "$SRC/lib/version.dart" | head -1)"
    BUILD="$(sed -n 's/^const kLindyBuild = \([0-9]\{1,\}\);/\1/p' "$SRC/lib/version.dart" | head -1)"
  fi
  [ -n "$VER" ] && [ -n "$BUILD" ] || die "Version der APK unbekannt - erst mit 'lindy' bauen."
  ok "LIndy $VER (Build $BUILD)"
else
  if [ "$FRESH" = "1" ] || [ ! -f "$PROJ/pubspec.yaml" ] || [ ! -f "$PROJ/.lindy_ok" ]; then
    say "Projekt neu anlegen und bauen (das dauert beim ersten Mal)"
    [ -f "$SRC/setup_arch.sh" ] || die "setup_arch.sh fehlt in der ZIP."
    env -u LINDY_GITHUB_REPO LINDY_SKIP_SYS=1 bash "$SRC/setup_arch.sh"
  else
    say "Projekt aktualisieren und bauen"
    [ -f "$SRC/update_lindy.sh" ] || die "update_lindy.sh fehlt in der ZIP."
    cp "$SRC/update_lindy.sh" "$DL/update_lindy.sh" 2>/dev/null || true
    env -u LINDY_GITHUB_REPO LINDY_SELF_UPDATED=1 bash "$SRC/update_lindy.sh"
  fi
  [ -f "$APK" ] || die "keine APK gebaut."
  VER="$(sed -n "s/^const kLindyVersion = '\(.*\)';/\1/p" "$SRC/lib/version.dart" | head -1)"
  BUILD="$(sed -n 's/^const kLindyBuild = \([0-9]\{1,\}\);/\1/p' "$SRC/lib/version.dart" | head -1)"
  # fuer "lindy --push": welche APK, welche Version, welche Notizen
  mkdir -p "$LDIR"
  printf 'VER=%q\nBUILD=%q\nSHA=%q\n' "$VER" "$BUILD" "$(sha_of "$APK")" > "$BUILT"
  if [ -f "$SRC/release_notes.txt" ]; then cp "$SRC/release_notes.txt" "$LDIR/release_notes.txt"
  else rm -f "$LDIR/release_notes.txt"; fi
  # Teilen-Seite (fuer geteilte IndY-Eintraege) - geht erst mit 'lindy --push' online
  if [ -f "$SRC/web/e/index.html" ]; then cp "$SRC/web/e/index.html" "$LDIR/share_page.html"
  else rm -f "$LDIR/share_page.html"; fi
fi

# ---------------------------------------------------------------------
say "Signatur pruefen"
APKSIGNER="$(ls -d "$SDK"/build-tools/*/apksigner "$SDK"/build-tools/*/apksigner.bat 2>/dev/null | sort -V | tail -1 || true)"
cert_of() {
  if [ -n "$APKSIGNER" ]; then
    "$APKSIGNER" verify --print-certs "$1" 2>/dev/null | sed -n 's/.*certificate SHA-256 digest: //p' | head -1
  else
    keytool -printcert -jarfile "$1" 2>/dev/null | sed -n 's/.*SHA256: //p' | head -1 | tr -d ':' | tr 'A-F' 'a-f'
  fi
}
FP="$(cert_of "$APK")"
[ -n "$FP" ] || die "konnte die Signatur der APK nicht lesen."
REF=""
if [ -f "$SIGFILE" ]; then
  REF="$(cat "$SIGFILE")"
elif [ "$PUBLISH" = "1" ] && gh auth status >/dev/null 2>&1; then
  # neuer Rechner: mit der APK des letzten Releases vergleichen
  mkdir -p "$TMP/last"
  if gh release download -R "$REPO" --pattern '*.apk' -D "$TMP/last" >/dev/null 2>&1; then
    LAST="$(ls "$TMP"/last/*.apk 2>/dev/null | head -1 || true)"
    [ -n "$LAST" ] && REF="$(cert_of "$LAST")"
  fi
fi
if [ -n "$REF" ] && [ "$REF" != "$FP" ]; then
  die "die neue APK hat eine ANDERE Signatur als die bisherigen LIndy-Versionen!
       bisher: $REF
       jetzt:  $FP
       Updates wuerden auf dem Handy mit 'App nicht installiert' scheitern - nichts veroeffentlicht.
       -> Richtigen Schluessel nach ~/.lindy/lindy-debug.keystore kopieren und nochmal 'lindy'."
fi
mkdir -p "$LDIR"
echo "$FP" > "$SIGFILE"
ok "gleiche Signatur (${FP:0:16}…)"

# ---------------------------------------------------------------------
if [ "$PHONE" = "1" ]; then
  say "Aufs Handy installieren (USB)"
  [ -n "${CONTAINER_ID:-}" ] && warn "im Container sieht adb das Handy evtl. nicht - sonst APK aus ~/Downloads kopieren"
  if adb get-state >/dev/null 2>&1; then
    adb install -r "$APK" && ok "installiert" || warn "Installation fehlgeschlagen (USB-Debugging an?)"
  else
    warn "kein Handy gefunden (USB-Debugging einschalten und Kabel anstecken)"
  fi
fi

# ---------------------------------------------------------------------
# Teilen-Seite auf GitHub Pages: https://<nutzer>.github.io/<repo>/e/#CODE
# (docs/e/index.html im Repo; Pages wird beim ersten Mal eingeschaltet). Fehler stoppen nichts.
# Datei per GitHub-API ablegen (nur wenn sie sich geaendert hat). 0 = ok
gh_put() { # repo pfad lokale-datei nachricht
  local R="$1" P="$2" NEW CUR="" SHA=""
  NEW="$(base64 -w0 < "$3")"
  if gh api "repos/$R/contents/$P" >/dev/null 2>&1; then
    CUR="$(gh api "repos/$R/contents/$P" -q .content 2>/dev/null | tr -d '\n' || true)"
    SHA="$(gh api "repos/$R/contents/$P" -q .sha 2>/dev/null || true)"
  fi
  [ "$CUR" = "$NEW" ] && return 0
  gh api -X PUT "repos/$R/contents/$P" -f message="$4" -f content="$NEW" ${SHA:+-f sha="$SHA"} >/dev/null 2>&1
}

# GitHub Pages einschalten, falls noch aus. 0 = an
pages_on() { # repo ordner(/ oder /docs)
  gh api "repos/$1/pages" >/dev/null 2>&1 && return 0
  local BR; BR="$(gh api "repos/$1" -q .default_branch 2>/dev/null || echo main)"
  gh api -X POST "repos/$1/pages" -f "source[branch]=$BR" -f "source[path]=$2" >/dev/null 2>&1
}

share_page() {
  local F="$LDIR/share_page.html" OWNER="${REPO%%/*}" NAME="${REPO##*/}"
  [ -f "$F" ] || return 0
  if gh_put "$REPO" docs/e/index.html "$F" "Teilen-Seite $VER"; then ok "Teilen-Seite aktuell"
  else warn "Teilen-Seite konnte nicht hochgeladen werden (Teilen per QR/NFC geht trotzdem)"; return 0; fi
  pages_on "$REPO" /docs ||
    warn "GitHub Pages bitte einmal selbst einschalten: github.com/$REPO -> Settings -> Pages -> Ordner /docs"
  echo "    Teilen-Links: https://${OWNER,,}.github.io/$NAME/e/"
  app_links
}

# 3.7.2: Teilen-Links oeffnen LIndy direkt. Android prueft dafuer
# https://<nutzer>.github.io/.well-known/assetlinks.json (Repo <nutzer>.github.io) gegen den Signatur-Schluessel.
app_links() {
  local OWNER="${REPO%%/*}" SITE FP A="$TMP/assetlinks.json" E="$TMP/leer"
  SITE="$OWNER/${OWNER,,}.github.io"
  FP="$(keytool -list -v -keystore "$KEY" -storepass android 2>/dev/null | sed -n 's/.*SHA256: //p' | head -1 | tr -d '[:space:]')"
  [ -n "$FP" ] || { warn "App-Link: Fingerabdruck des Schluessels nicht lesbar - Links gehen weiter ueber die Teilen-Seite"; return 0; }
  printf '[{"relation":["delegate_permission/common.handle_all_urls"],"target":{"namespace":"android_app","package_name":"at.noah.mindy_glass","sha256_cert_fingerprints":["%s"]}}]\n' "$FP" > "$A"
  if ! gh repo view "$SITE" >/dev/null 2>&1; then
    gh repo create "$SITE" --public -d "LIndy: damit Teilen-Links direkt die App oeffnen" >/dev/null 2>&1 ||
      { warn "App-Link: Repo $SITE liess sich nicht anlegen"; return 0; }
    : > "$E"
    gh_put "$SITE" .nojekyll "$E" "LIndy" || true   # sonst liefert GitHub Pages .well-known nicht aus
  elif ! gh api "repos/$SITE/contents/.nojekyll" >/dev/null 2>&1; then
    warn "App-Link: $SITE gibt es schon (eigene Seite?) - dort .well-known in _config.yml unter include: eintragen"
  fi
  if gh_put "$SITE" .well-known/assetlinks.json "$A" "LIndy App-Link"; then ok "App-Link eingerichtet (Links oeffnen LIndy direkt)"
  else warn "App-Link: assetlinks.json konnte nicht hochgeladen werden"; return 0; fi
  pages_on "$SITE" / || warn "App-Link: GitHub Pages fuer $SITE bitte einmal einschalten (Settings -> Pages)"
}

if [ "$PUBLISH" = "1" ]; then
  say "Auf GitHub veroeffentlichen ($REPO)"
  if ! gh auth status >/dev/null 2>&1; then
    echo "    einmalig bei GitHub anmelden (Browser oeffnet sich):"
    gh auth login -h github.com -p https -w
  fi
  TAG="v$VER+$BUILD"
  NOTES="LIndy $VER"
  [ -f "$LDIR/release_notes.txt" ] && NOTES="$(cat "$LDIR/release_notes.txt")"
  ASSET="$TMP/LIndy-$BUILD.apk"
  cp "$APK" "$ASSET"
  if gh release view "$TAG" -R "$REPO" >/dev/null 2>&1; then
    # abgebrochener Upload laesst einen Entwurf ohne APK zurueck: dann APK nachladen statt nur warnen
    if [ "${LINDY_FORCE:-0}" = "1" ] || ! gh release view "$TAG" -R "$REPO" --json assets -q '.assets[].name' 2>/dev/null | grep -q '\.apk$'; then
      gh release upload "$TAG" "$ASSET" -R "$REPO" --clobber && ok "APK in Release $TAG hochgeladen"
    else
      warn "Release $TAG hat schon eine APK - nicht ersetzt (Version in lib/version.dart erhoehen oder LINDY_FORCE=1 lindy --push)"
    fi
    # sicherstellen, dass es kein Entwurf ist und als "latest" gilt (sonst sieht die App es nicht)
    gh release edit "$TAG" -R "$REPO" --draft=false --latest >/dev/null && ok "Release $TAG ist veroeffentlicht und aktuell"
  else
    gh release create "$TAG" "$ASSET" -R "$REPO" -t "LIndy $VER" -n "$NOTES" --latest
    ok "veroeffentlicht: https://github.com/$REPO/releases/tag/$TAG"
    echo "    Die Handys bekommen das Update-Push innerhalb von etwa 15 Minuten."
  fi
  share_page
fi

echo
printf '\033[1;32mFERTIG:\033[0m LIndy %s (Build %s) -> %s\n' "$VER" "$BUILD" "$APK"
if [ "$PUBLISH" != "1" ]; then
  echo "Nur gebaut (-np), NICHT auf GitHub. Hochladen ohne neu zu bauen:  lindy --push"
fi
