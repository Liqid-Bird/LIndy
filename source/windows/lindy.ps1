# =====================================================================
#  lindy fuer Windows - baut LIndy, ohne etwas auf dem PC zu installieren
#
#  Alle Werkzeuge (Git-Bash, Java 21, Flutter, Android-SDK, Python, GitHub-CLI) kommen portabel
#  nach C:\LindyBuild, laufen nur waehrend des Builds und werden danach komplett geloescht
#  (auch Gradle-, Pub- und Flutter-Caches). Kein PATH, keine Registry, keine Dienste, kein Autostart.
#  Gebaut wird mit denselben Skripten wie unter Linux (lindy.sh aus der ZIP, in Git-Bash).
#
#  lindy               bauen -> Downloads\LIndy.apk und auf GitHub veroeffentlichen
#  lindy -np           nur bauen, NICHT veroeffentlichen
#  lindy --handy       zusaetzlich per USB aufs Handy installieren
#  lindy --push        die zuletzt gebaute Downloads\LIndy.apk hochladen
#  lindy --behalten    Werkzeuge fuer den naechsten Build behalten (spart Download und Zeit)
#  lindy --aufraeumen  behaltene Werkzeuge loeschen
#
#  Dauerhaft bleibt nur (klein): %USERPROFILE%\.lindy (Schluessel, Signatur, GitHub-Anmeldung)
#  und der Befehl "lindy" (eine Datei in %LOCALAPPDATA%\Microsoft\WindowsApps).
#  Waehrend des Builds braucht C: etwa 10 GB frei.
# =====================================================================
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Keep = $args -contains '--behalten'
$Clean = $args -contains '--aufraeumen'
$Pass = @($args | Where-Object { $_ -ne '--behalten' -and $_ -ne '--aufraeumen' })
$PushOnly = ($Pass -contains '--push') -or ($Pass -contains '--hochladen') -or ($Pass -contains '--upload')
$Root = if ($env:LINDY_BUILD_DIR) { $env:LINDY_BUILD_DIR.TrimEnd('\') } else { 'C:\LindyBuild' }
$Mark = Join-Path $Root '.lindy-build'   # nur Ordner mit dieser Marke werden je geloescht
$LDir = Join-Path $env:USERPROFILE '.lindy'
$Sys = Join-Path $env:SystemRoot 'System32'

function Say([string]$t) { Write-Host ''; Write-Host "==> $t" -ForegroundColor Cyan }
function Ok([string]$t) { Write-Host "    ok  $t" -ForegroundColor Green }
function Warn([string]$t) { Write-Host "    !   $t" -ForegroundColor Yellow }

function ConvertTo-Posix([string]$p) {
  $p = $p -replace '\\', '/'
  if ($p -match '^([A-Za-z]):(.*)$') { return '/' + $Matches[1].ToLower() + $Matches[2] }
  return $p
}

# Alle Programme aus dem Wegwerf-Ordner beenden (Gradle-/Kotlin-Daemon, adb, dart ...)
function Stop-Tools {
  foreach ($p in Get-Process -ErrorAction SilentlyContinue) {
    try {
      if ($p.Path -and $p.Path.StartsWith($Root + '\', [StringComparison]::OrdinalIgnoreCase)) {
        Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
      }
    } catch {}
  }
}

# Ordner loeschen, auch mit sehr langen Pfaden und schreibgeschuetzten Dateien (Git)
function Remove-Tree([string]$p) {
  if (-not (Test-Path -LiteralPath $p)) { return $true }
  for ($i = 0; $i -lt 5; $i++) {
    & "$Sys\cmd.exe" /c "rd /s /q `"\\?\$p`" >nul 2>nul"   # Umleitung in cmd: PS 5.1 wuerde stderr sonst als Fehler werfen
    if (-not (Test-Path -LiteralPath $p)) { return $true }
    Start-Sleep -Seconds 2
  }
  return $false
}

function Remove-Root {
  if (-not (Test-Path -LiteralPath $Root)) { return }
  if (-not (Test-Path -LiteralPath $Mark)) { Warn "$Root ist kein LIndy-Build-Ordner - nicht geloescht"; return }
  Stop-Tools
  if (Remove-Tree $Root) { Ok "Werkzeuge geloescht ($Root)" }
  else { Warn "$Root liess sich nicht ganz loeschen (Datei noch in Benutzung) - spaeter: lindy --aufraeumen" }
}

function Get-File([string]$url, [string]$out) {
  & "$Sys\curl.exe" -fL --retry 3 --retry-delay 2 -sS -o $out $url
  if ($LASTEXITCODE -ne 0) { throw "Download fehlgeschlagen: $url" }
}

function Expand-Zip([string]$zip, [string]$dest) {
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  & "$Sys\tar.exe" -xf $zip -C $dest
  if ($LASTEXITCODE -ne 0) { throw "Entpacken fehlgeschlagen: $zip" }
  Remove-Item -LiteralPath $zip -Force
}

function Get-LatestAsset([string]$repo, [string]$pattern) {
  $r = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'lindy' }
  $a = $r.assets | Where-Object { $_.name -match $pattern } | Select-Object -First 1
  if (-not $a) { throw "kein passender Download bei $repo ($pattern)" }
  return $a.browser_download_url
}

# Werkzeug einmal holen; die Marke <name>.ok zeigt, dass es vollstaendig ist (fuer --behalten)
function Use-Tool([string]$name, [string]$dir, [scriptblock]$get) {
  $ok = Join-Path $Root "$name.ok"
  if (Test-Path -LiteralPath $ok) { Ok "$name (behalten)"; return }
  if (-not (Remove-Tree $dir)) { throw "$dir liess sich nicht leeren" }
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  Write-Host "    lade $name ..."
  & $get $dir | Out-Null
  New-Item -ItemType File -Force -Path $ok | Out-Null
  Ok $name
}

# per Doppelklick gestartet? Dann am Ende das Fenster offen lassen
function Test-DoubleClick {
  try {
    $me = Get-CimInstance Win32_Process -Filter "ProcessId=$PID"
    $cmd = Get-CimInstance Win32_Process -Filter "ProcessId=$($me.ParentProcessId)"
    $top = Get-Process -Id $cmd.ParentProcessId -ErrorAction SilentlyContinue
    return ($top -and $top.ProcessName -eq 'explorer')
  } catch { return $false }
}
$DoubleClick = Test-DoubleClick

# ---------------------------------------------------------------------
if ($Clean) {
  Say 'Aufraeumen'
  Remove-Root
  exit 0
}

$Zip = $env:LINDY_ZIP
if (-not $Zip -or -not (Test-Path -LiteralPath $Zip)) { Write-Host 'FEHLER: bitte ueber lindy.cmd starten.' -ForegroundColor Red; exit 1 }
$Dl = Split-Path -Parent $Zip

# Befehl "lindy" fuer jedes Terminal (eine kleine Datei, kein PATH-Eintrag noetig)
$Apps = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps'
$Launcher = Join-Path $PSScriptRoot 'lindy.cmd'
if ((Test-Path -LiteralPath $Apps) -and (Test-Path -LiteralPath $Launcher) -and
    (($env:PATH -split ';') -contains $Apps)) {
  $dst = Join-Path $Apps 'lindy.cmd'
  if (-not (Test-Path -LiteralPath $dst) -or (Get-FileHash $dst).Hash -ne (Get-FileHash $Launcher).Hash) {
    Copy-Item -LiteralPath $Launcher -Destination $dst -Force
    Ok "Befehl 'lindy' eingerichtet (neues Terminal, dann reicht: lindy)"
  }
}

$code = 1
try {
  Say "Werkzeuge in $Root (nur fuer diesen Build)"
  New-Item -ItemType Directory -Force -Path $Root | Out-Null
  New-Item -ItemType File -Force -Path $Mark | Out-Null
  $free = (Get-PSDrive -Name $Root.Substring(0, 1)).Free / 1GB
  if ($free -lt 10) { Warn ("nur {0:N1} GB frei - der Build braucht etwa 10 GB" -f $free) }

  Use-Tool 'Git-Bash' "$Root\git" {
    param($d)
    $exe = Join-Path $Root 'portablegit.exe'
    Get-File (Get-LatestAsset 'git-for-windows/git' '^PortableGit-.*-64-bit\.7z\.exe$') $exe
    Start-Process -FilePath $exe -ArgumentList @("-o`"$d`"", '-y') -Wait -WindowStyle Hidden
    Remove-Item -LiteralPath $exe -Force
    if (-not (Test-Path -LiteralPath "$d\usr\bin\bash.exe")) { throw 'Git-Bash fehlt nach dem Entpacken' }
  }
  Use-Tool 'Java 21' "$Root\jdk" {
    param($d)
    Get-File 'https://api.adoptium.net/v3/binary/latest/21/ga/windows/x64/jdk/hotspot/normal/eclipse?project=jdk' "$Root\jdk.zip"
    Expand-Zip "$Root\jdk.zip" $d
  }
  Use-Tool 'Python' "$Root\python" {
    param($d)
    Get-File 'https://www.python.org/ftp/python/3.12.8/python-3.12.8-embed-amd64.zip' "$Root\py.zip"
    Expand-Zip "$Root\py.zip" $d
  }
  Use-Tool 'GitHub-CLI' "$Root\gh" {
    param($d)
    Get-File (Get-LatestAsset 'cli/cli' '^gh_.*_windows_amd64\.zip$') "$Root\gh.zip"
    Expand-Zip "$Root\gh.zip" $d
  }
  if (-not $PushOnly) {
    # Flutter stable als fertiges Paket (mit Dart) direkt nach home\flutter, dort sucht lindy.sh
    Use-Tool 'Flutter' "$Root\home\flutter" {
      param($d)
      $j = Invoke-RestMethod -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/releases_windows.json'
      $rel = $j.releases | Where-Object { $_.hash -eq $j.current_release.stable } | Select-Object -First 1
      Get-File "$($j.base_url)/$($rel.archive)" "$Root\flutter.zip"
      Expand-Zip "$Root\flutter.zip" (Split-Path -Parent $d)   # Paket enthaelt den Ordner flutter\
    }
  }

  $Jdk = (Get-ChildItem -LiteralPath "$Root\jdk" -Directory | Select-Object -First 1).FullName
  $GhBin = Split-Path -Parent (Get-ChildItem -LiteralPath "$Root\gh" -Recurse -Filter gh.exe | Select-Object -First 1).FullName
  $H = Join-Path $Root 'home'

  # kleine Helfer fuer die Linux-Skripte: python3 und (falls Git es nicht mitbringt) unzip
  $Shim = Join-Path $Root 'shim'
  New-Item -ItemType Directory -Force -Path $Shim, "$Root\tmp", "$Root\appdata\Roaming", "$Root\appdata\Local", "$H\.android" | Out-Null
  $lf = [Text.UTF8Encoding]::new($false)
  [IO.File]::WriteAllText("$Shim\python3", "#!/bin/sh`nexec `"`$LINDY_PY`" `"`$@`"`n", $lf)
  if (-not (Test-Path -LiteralPath "$Root\git\usr\bin\unzip.exe")) {
    [IO.File]::WriteAllText("$Shim\unzip", ("#!/bin/sh`n# Ersatz fuer unzip [-q] [-o] DATEI -d ZIEL`n" +
        "z=''; d='.'`nwhile [ `$# -gt 0 ]; do case `"`$1`" in -d) d=`"`$2`"; shift ;; -*) ;; *) z=`"`$1`" ;; esac; shift; done`n" +
        "mkdir -p `"`$d`"`nexec `"`$LINDY_PY`" -c 'import sys,zipfile; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' `"`$z`" `"`$d`"`n"), $lf)
  }

  # adb-Schluessel behalten, damit das Handy nicht jedes Mal neu nach USB-Debugging fragt
  New-Item -ItemType Directory -Force -Path $LDir | Out-Null
  Get-ChildItem -LiteralPath $LDir -Filter 'adbkey*' -ErrorAction SilentlyContinue | Copy-Item -Destination "$H\.android" -Force

  # Umgebung NUR fuer diesen Build: alles, was Gradle, Flutter, Pub, Java und Git schreiben, landet in $Root
  $env:HOME = $H
  $env:LINDY_DL = ConvertTo-Posix $Dl
  $env:LINDY_DIR = ConvertTo-Posix $LDir
  $env:LINDY_SELF = '1'
  $env:LINDY_PY = ConvertTo-Posix "$Root\python\python.exe"
  $env:JAVA_HOME = $Jdk
  $env:JAVA_TOOL_OPTIONS = "-Duser.home=$H"
  $env:GRADLE_USER_HOME = "$Root\gradle"
  $env:ANDROID_USER_HOME = "$H\.android"
  $env:PUB_CACHE = "$Root\pub-cache"
  $env:GH_CONFIG_DIR = Join-Path $LDir 'gh'   # GitHub-Anmeldung bleibt (Token im Windows-Anmeldeinformationsspeicher)
  $env:APPDATA = "$Root\appdata\Roaming"
  $env:LOCALAPPDATA = "$Root\appdata\Local"
  $env:TEMP = "$Root\tmp"
  $env:TMP = "$Root\tmp"
  $env:FLUTTER_SUPPRESS_ANALYTICS = 'true'
  $env:GIT_CONFIG_COUNT = '1'
  $env:GIT_CONFIG_KEY_0 = 'core.autocrlf'
  $env:GIT_CONFIG_VALUE_0 = 'false'
  $env:PATH = "$Root\git\usr\bin;$Root\git\mingw64\bin;$Shim;$Root\python;$GhBin;$Jdk\bin;$env:PATH"

  Say 'Bauen (lindy.sh aus der ZIP, in Git-Bash)'
  $St = Join-Path $Root 'start'
  Remove-Tree $St | Out-Null
  New-Item -ItemType Directory -Force -Path $St | Out-Null
  & "$Sys\tar.exe" -xf $Zip -C $St lindy/lindy.sh
  if ($LASTEXITCODE -ne 0) { throw "lindy.sh fehlt in $Zip" }
  & "$Root\git\usr\bin\bash.exe" --noprofile --norc (ConvertTo-Posix "$St\lindy\lindy.sh") @Pass
  $code = $LASTEXITCODE

  Get-ChildItem -LiteralPath "$H\.android" -Filter 'adbkey*' -ErrorAction SilentlyContinue | Copy-Item -Destination $LDir -Force
} catch {
  Write-Host ''
  Write-Host "FEHLER: $($_.Exception.Message)" -ForegroundColor Red
  $code = 1
} finally {
  Say 'Aufraeumen'
  if ($Keep) {
    Stop-Tools
    Ok "Werkzeuge behalten in $Root (loeschen: lindy --aufraeumen)"
  } else {
    Remove-Root
  }
  if ($DoubleClick) { Read-Host 'Enter zum Schliessen' | Out-Null }
}
exit $code
