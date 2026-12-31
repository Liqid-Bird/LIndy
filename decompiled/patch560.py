"""LIndy 5.6.0: update source fixed to Liqid-Bird/LIndy. Usage: patch560.py <apktool dir>"""
import sys, pathlib
d = pathlib.Path(sys.argv[1])
def sub(path, old, new):
    p = d / path; b = p.read_bytes(); old, new = old.encode(), new.encode()
    assert b.count(old) == 1, (path, old[:60], b.count(old))
    p.write_bytes(b.replace(old, new))
# Dart default. Same length on purpose (snapshot stores sizes), the app trims the trailing space.
old, new = 'Liquid-Bird/Lindy', 'Liqid-Bird/LIndy '
assert len(old) == len(new)
sub('lib/arm64-v8a/libapp.so', old, new)
# Background check: ignore the stored source
s = (d/'smali/fm0.smali').read_text()
i = s.index('const-string v2, "updateSource"'); j = s.index('move-result-object v2', i) + len('move-result-object v2')
(d/'smali/fm0.smali').write_text(s[:j] + '\n\n    const-string v2, "Liqid-Bird/LIndy"' + s[j:])
M = 'smali/at/noah/mindy_glass/MainActivity.smali'
# Forget a source the user typed earlier, before Flutter reads its settings
sub(M, '.method public final onCreate(Landroid/os/Bundle;)V\n    .locals 1\n', '''.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "FlutterSharedPreferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "flutter.updateSource"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
''')
# Share links: accept the new GitHub Pages host next to the old one
s = (d/M).read_text()
i = s.index('const-string v2, "liquid-bird.github.io"')
s = s[:i] + '''const-string v2, "liqid-bird.github.io"

    invoke-static {v1, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    ''' + s[i:]
(d/M).write_text(s)
m = (d/'AndroidManifest.xml').read_text()
h = '<data android:host="liquid-bird.github.io" android:pathPrefix="/Lindy/e" android:scheme="https"/>'
assert m.count(h) == 2
import re
def twin(x): return x.group(0) + x.group(0).replace('liquid-bird', 'liqid-bird').replace('/Lindy/e', '/LIndy/e')
m = re.sub(r'\s*<intent-filter(?:(?!</intent-filter>).)*?liquid-bird\.github\.io.*?</intent-filter>', twin, m, flags=re.S)
assert m.count('liqid-bird.github.io') == 2
(d/'AndroidManifest.xml').write_text(m)
