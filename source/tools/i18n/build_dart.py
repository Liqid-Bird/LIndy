import re, glob, os
pairs = {}
dup = []
for f in sorted(glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'en_p*.tsv'))):
    for l in open(f, encoding='utf-8'):
        l = l.rstrip('\n')
        if not l.strip() or '\t' not in l: continue
        de, en = l.split('\t', 1)
        de = de.replace('\\n', '\n'); en = en.replace('\\n', '\n')
        if de in pairs and pairs[de] != en: dup.append((de, pairs[de], en)); continue
        pairs[de] = en
def q(s):
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$').replace('\n', '\\n') + "'"
plain = {k: v for k, v in pairs.items() if not re.search(r'\{\d+\}', k)}
tpl = {k: v for k, v in pairs.items() if re.search(r'\{\d+\}', k)}
out = ['// GENERIERT aus tools/i18n (Deutsch -> Englisch). Neue Texte: hier ergaenzen.', '// kEn: ganze Texte. kEnTpl: Vorlagen, {0} {1} ... stehen fuer eingesetzte Werte.', '// ignore_for_file: lines_longer_than_80_chars', '', 'const Map<String, String> kEn = {']
out += [f'  {q(k)}: {q(v)},' for k, v in plain.items()]
out += ['};', '', 'const Map<String, String> kEnTpl = {']
out += [f'  {q(k)}: {q(v)},' for k, v in tpl.items()]
out += ['};', '']
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'lib', 'i18n_en.dart'), 'w', encoding='utf-8').write('\n'.join(out))
print(len(plain), len(tpl), 'dups', len(dup))
for d in dup: print(' DUP', d)
