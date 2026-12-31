import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart' show SystemNavigator;

import '../api/indy_api.dart';
import '../editor/avatar_pick.dart';
import 'about_page.dart';
import '../editor/crop_editor.dart';
import '../background.dart';
import '../changelog.dart';
import '../daybrief.dart';
import '../pause_live.dart';
import '../editor/layout_editor.dart';
import '../fun/backup.dart';
import '../fun/share_util.dart';
import '../fun/weather.dart';
import '../lock.dart';
import '../native.dart';
import '../untis.dart';
import '../update.dart';
import '../version.dart';
import '../weekplan.dart';
import '../websync.dart';
import '../widget_look.dart';
import '../mail/gmail.dart' show MailService, kMailOpen, kMailEnabled;
import '../settings.dart';
import '../ui/ui.dart';
import 'intro_page.dart' show DesignPicker, LookPicker;
import 'pickers.dart';
import 'untis_page.dart' show UntisFrost;
import '../i18n.dart';

const _blue = Color(0xFF0A84FF);
const _purple = Color(0xFF5E5CE6);
const _green = Color(0xFF30D158);
const _orange = Color(0xFFFF9F0A);
const _red = Color(0xFFFF453A);
const _pink = Color(0xFFFF375F);
const _teal = Color(0xFF40C8E0);
const _gray = Color(0xFF8E8E93);

const _modeNames = ['Performance', 'Ausgewogen', 'Quality'];
const _modeInfo = [
  'Für ältere Handys (Start-Modus): Milchglas ohne Brechung und ohne Blur, nur leichte Animationen. '
      'Läuft überall flüssig und spart Akku. Neuere Handys schaffen locker Quality.',
  'Liquid Glass auf Leiste, Sheets und großen Flächen. Listen und kleine Knöpfe bleiben leichtes Milchglas.',
  'Maximale Brechung mit Farbsäumen, Lichtpunkten im Hintergrund und echtem Glas auf Flächen und Knöpfen. '
      'Listenkarten bleiben leicht, damit das Scrollen flüssig ist.',
];
const _themeNames = ['System', 'Hell', 'Dunkel', 'Sonne'];

Future<void> _removeFile(String? p) async {
  if (p == null) return;
  try {
    await File(p).delete();
  } catch (_) {}
}

void _open(BuildContext c, Widget page) => Navigator.push(c, MaterialPageRoute<void>(builder: (_) => page));

Widget _valueText(String t) => Text(t, style: const TextStyle(fontWeight: FontWeight.w700));

/// Zelle mit Titel und darunter einem Bedienelement.
Widget _block({
  IconData? icon,
  Color? color,
  required String title,
  String? subtitle,
  Widget? trailing,
  required Widget child,
}) => Column(
  children: [
    GlassCell(icon: icon, iconColor: color, title: title, subtitle: subtitle, trailing: trailing),
    Padding(padding: const EdgeInsets.only(bottom: 14), child: child),
  ],
);

Widget _switchCell({
  required IconData icon,
  required Color color,
  required String title,
  String? subtitle,
  required bool value,
  required ValueChanged<bool> onChanged,
}) => GlassCell(
  icon: icon,
  iconColor: color,
  title: title,
  subtitle: subtitle,
  trailing: GlassSwitch(value: value, onChanged: onChanged),
);

/// Gemeinsamer Rahmen der Unterseiten.
class _Sub extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Sub({required this.title, required this.children});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(title: title, onBack: () => Navigator.pop(context)),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                  children: [
                    Constrained(
                      maxWidth: 640,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [for (final (i, c) in children.indexed) Appear(index: i, child: c)],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Drei Stufen: Performance / Ausgewogen / Quality, mit Erklaerung darunter.
class _QualityPicker extends StatelessWidget {
  const _QualityPicker();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassSegments(
          labels: _modeNames,
          index: st.glassMode,
          onChanged: (i) {
            Haptic.select();
            st.update(() => st.glassMode = i);
          },
        ),
        const SizedBox(height: 10),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            _modeInfo[st.glassMode],
            key: ValueKey(st.glassMode),
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(AppIcons.bolt, size: 18, color: st.autoSave && st.powerSaving ? _green : on.withValues(alpha: 0.6)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Auto schonen', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  Text(
                    st.autoSave && st.powerSaving
                        ? 'Energiesparmodus an: läuft gerade wie Performance.'
                        : 'Im Energiesparmodus des Handys automatisch Performance.',
                    style: TextStyle(fontSize: 12.5, height: 1.25, color: on.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
            GlassSwitch(value: st.autoSave, onChanged: (v) => st.update(() => st.autoSave = v)),
          ],
        ),
      ],
    );
  }
}

// ===================================================================
//  Design (3.0) und Tabs
// ===================================================================

/// Design-Auswahl ganz oben: LiquidOS, Standard, OG Lindy, dazu echtes Schwarz.
class _DesignPanel extends StatelessWidget {
  const _DesignPanel();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return FrostCard(
      radius: 30,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const _TileIcon(icon: AppIcons.palette, color: _pink, size: 38),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Design', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              ),
              Text(
                'LIndy $kLindyVersion',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.55)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // LiquidOS: dazu Hintergrund und Glas-Stufe
          const LookPicker(),
          const SizedBox(height: 4),
          _switchCell(
            icon: AppIcons.theme,
            color: _gray,
            title: 'Echtes Schwarz',
            subtitle: 'Im dunklen Modus komplett schwarz (OLED), spart Akku.',
            value: st.oled,
            onChanged: (v) => st.update(() => st.oled = v),
          ),
        ],
      ),
    );
  }
}

/// Heute-Tab ein/aus.
class _StartPanel extends StatelessWidget {
  const _StartPanel();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return GlassPanel(
      radius: 32,
      padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  color: st.showStart ? accent : on.withValues(alpha: 0.12),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Icon(AppIcons.today, size: 18, color: st.showStart ? onAccent(accent) : on),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Heute-Tab', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              ),
              GlassSwitch(
                value: st.showStart,
                onChanged: (v) {
                  Haptic.select();
                  st.update(() => st.showStart = v);
                  showToast(
                    context,
                    v ? 'Heute-Tab an · LIndy startet dort' : 'Heute-Tab aus · LIndy startet in Untis',
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            st.showStart
                ? 'Was heute zählt, auf einen Blick. LIndy startet dort.'
                : 'Ausgeschaltet: kein Heute-Tab, LIndy startet direkt in Untis.',
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
          if (st.showStart) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(AppIcons.sun, size: 18, color: on.withValues(alpha: 0.75)),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text('Ferienmodus', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700)),
                ),
                GlassSwitch(
                  value: st.holidayMode,
                  onChanged: (v) {
                    Haptic.select();
                    st.update(() => st.holidayMode = v);
                  },
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'In den Ferien zeigt der Heute-Tab eine Ferien-Startseite mit Countdown bis Schulbeginn, '
              'Schulsachen rücken nach unten.',
              style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
            ),
          ],
        ],
      ),
    );
  }
}

/// 4.3.0: Tabs anpassen, Pausen-Countdown auf Heute und Sprache.
class _TabsLangPanel extends StatelessWidget {
  const _TabsLangPanel();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return GlassPanel(
      radius: 32,
      padding: const EdgeInsets.fromLTRB(6, 8, 6, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassCell(
            icon: AppIcons.grid,
            title: 'Tabs anpassen',
            subtitle: 'Reihenfolge, verstecken oder nur bei einem anderen Tab zeigen',
            chevron: true,
            onTap: () => showGlassSheet<void>(context, const TabEditor(), title: 'Tabs anpassen'),
          ),
          GlassCell(
            icon: AppIcons.clock,
            title: 'Pausen-Countdown',
            subtitle: 'Auf Heute: wie lange es noch bis zur nächsten Pause dauert',
            trailing: GlassSwitch(
              value: st.pauseCountdown,
              onChanged: (v) {
                Haptic.select();
                st.update(() => st.pauseCountdown = v);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
            child: Row(
              children: [
                Icon(AppIcons.globe, size: 18, color: on.withValues(alpha: 0.75)),
                const SizedBox(width: 10),
                const Text('Sprache · Language', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 0), child: LangPicker()),
        ],
      ),
    );
  }
}

/// Deutsch / English (auch im Kopf von Heute). Die Oberflaeche wechselt sofort.
class LangPicker extends StatelessWidget {
  const LangPicker({super.key});
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return GlassSegments(
      labels: const ['Deutsch', 'English'],
      index: st.lang == 'en' ? 1 : 0,
      onChanged: (i) {
        Haptic.select();
        st.update(() => st.lang = i == 1 ? 'en' : 'de');
      },
    );
  }
}

/// Tabs anpassen: Reihenfolge mit Pfeilen, je Tab immer / versteckt / nur bei einem anderen Tab.
class TabEditor extends StatelessWidget {
  const TabEditor({super.key});
  static const names = {
    'start': 'Heute',
    'untis': 'Untis',
    'indy': 'Indy',
    'overview': 'Übersicht',
    'mail': 'E-Mail',
    'profile': 'Profil',
  };
  static const icons = {
    'start': AppIcons.today,
    'untis': AppIcons.week,
    'indy': AppIcons.calendar,
    'overview': AppIcons.list,
    'mail': AppIcons.mail,
    'profile': AppIcons.profile,
  };

  String _when(String w) => w == 'show'
      ? 'Immer'
      : w == 'hide'
      ? 'Versteckt'
      : 'Nur bei ${names[w] ?? w}';

  Future<void> _pick(BuildContext context, AppSettings st, String id) async {
    final c = st.tabConfig().where((t) => t.$1 != 'mail' || kMailEnabled).toList();
    final opts = [
      'show',
      'hide',
      for (final (o, _) in c)
        if (o != id) o,
    ];
    final cur = c.firstWhere((t) => t.$1 == id).$2;
    final v = await showGlassSheet<String>(
      context,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final o in opts)
            GlassCell(
              title: _when(o),
              trailing: o == cur ? Icon(AppIcons.check, color: accent) : null,
              onTap: () => Navigator.of(context).pop(o),
            ),
        ],
      ),
      title: names[id],
    );
    if (v == null || v == cur) return;
    Haptic.select();
    st.setTabConfig([for (final (k, w) in st.tabConfig()) (k, k == id ? v : w)]);
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final all = st.tabConfig();
    final c = all.where((t) => t.$1 != 'mail' || kMailEnabled).toList();
    void move(int i, int d) {
      final a = [...c];
      final j = i + d;
      if (j < 0 || j >= a.length) return;
      final x = a[i];
      a[i] = a[j];
      a[j] = x;
      Haptic.select();
      // ausgeblendete E-Mail behaelt ihren Platz am Ende
      st.setTabConfig([...a, ...all.where((t) => !a.contains(t))]);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, (id, w)) in c.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                const SizedBox(width: 6),
                Icon(icons[id], size: 20, color: on.withValues(alpha: 0.7)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(names[id] ?? id, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                id == 'profile'
                    ? Text('Immer', style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.6)))
                    : GlassChip(label: _when(w), onTap: () => _pick(context, st, id)),
                const SizedBox(width: 4),
                GlassIconButton(icon: AppIcons.up, size: 36, onTap: i > 0 ? () => move(i, -1) : null),
                GlassIconButton(icon: AppIcons.down, size: 36, onTap: i < c.length - 1 ? () => move(i, 1) : null),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 10, 6, 4),
          child: Text(
            '„Nur bei …“: Der Tab erscheint in der Leiste nur, solange der andere Tab offen ist. '
            'Profil bleibt immer sichtbar – dort sind die Einstellungen.',
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.65)),
          ),
        ),
        Align(
          child: GlassChip(
            label: 'Zurücksetzen',
            icon: AppIcons.undo,
            onTap: () {
              Haptic.select();
              st.update(() {
                st.tabsCfg = '';
                st.showStart = true;
                st.overviewTab = true;
                st.mailTab = true;
              });
            },
          ),
        ),
      ],
    );
  }
}

/// Uebersicht-Tab ein/aus (3.6.4: Stundenliste aller IndY-Angebote mit Filtern).
class _OverviewPanel extends StatelessWidget {
  const _OverviewPanel();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return GlassPanel(
      radius: 32,
      padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  color: st.overviewTab ? accent : on.withValues(alpha: 0.12),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Icon(AppIcons.list, size: 18, color: st.overviewTab ? onAccent(accent) : on),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('Übersicht-Tab', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              ),
              GlassSwitch(
                value: st.overviewTab,
                onChanged: (v) {
                  Haptic.select();
                  st.update(() => st.overviewTab = v);
                  showToast(context, v ? 'Übersicht-Tab an' : 'Übersicht-Tab aus');
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            st.overviewTab
                ? 'Die Stundenliste mit allen IndY-Angeboten, filterbar nach Kürzel, Tag, Stunde und Raum. Erscheint in der Tab-Leiste neben Indy, sobald du Indy öffnest.'
                : 'Ausgeschaltet: keine Übersicht in der Tab-Leiste. Angebote und Eintragen gibt es weiter im Indy-Tab.',
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
        ],
      ),
    );
  }
}

/// E-Mail-Tab ein/aus und das angemeldete Google-Konto (steht unter dem Start-Tab).
class _MailPanel extends StatefulWidget {
  const _MailPanel();
  @override
  State<_MailPanel> createState() => _MailPanelState();
}

class _MailPanelState extends State<_MailPanel> {
  bool _busy = false;

  Future<void> _signOut(AppSettings st) async {
    final ok = await showGlassConfirm(
      context,
      title: 'Von Google abmelden?',
      message: 'LIndy vergisst den Zugriff auf deine Mails. Du kannst dich jederzeit wieder anmelden.',
      confirmLabel: 'Abmelden',
      danger: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    await MailService.instance.signOut();
    st.update(() => st.mailAccount = '');
    if (!mounted) return;
    setState(() => _busy = false);
    showToast(context, 'Abgemeldet');
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return GlassPanel(
      radius: 32,
      padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  color: st.mailTab ? accent : on.withValues(alpha: 0.12),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Icon(AppIcons.mailFill, size: 18, color: st.mailTab ? onAccent(accent) : on),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('E-Mail-Tab', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              ),
              GlassSwitch(
                value: st.mailTab,
                onChanged: (v) {
                  Haptic.select();
                  st.update(() => st.mailTab = v);
                  showToast(context, v ? 'E-Mail-Tab an' : 'E-Mail-Tab aus');
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            st.mailTab
                ? (kMailOpen || st.mailTest
                      ? 'Deine Schul-Mails direkt in LIndy, angemeldet mit deinem Google-Konto. Nur lesen.'
                      : 'Noch nicht freigegeben – spätestens ab nächster Woche liest du hier deine Schul-Mails.')
                : 'Ausgeschaltet: kein E-Mail-Tab in der Tab-Leiste. Die Anmeldung bleibt erhalten.',
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
          if (st.mailAccount.isNotEmpty) ...[
            const SizedBox(height: 4),
            GlassCell(
              icon: AppIcons.user,
              iconColor: accent,
              title: st.mailAccount,
              subtitle: 'Google-Konto',
              trailing: _busy
                  ? const GlassSpinner(radius: 9)
                  : GlassChip(label: 'Abmelden', icon: AppIcons.logout, onTap: () => _signOut(st)),
            ),
          ],
          // nur sichtbar, wenn der Testmodus (langer Druck im E-Mail-Tab) an ist
          if (!kMailOpen && st.mailTest)
            GlassCell(
              icon: AppIcons.bolt,
              iconColor: accent,
              title: 'Testmodus',
              subtitle: 'E-Mail vor der Freigabe (nur Testnutzer)',
              trailing: GlassSwitch(value: true, onChanged: (_) => st.update(() => st.mailTest = false)),
            ),
        ],
      ),
    );
  }
}

/// Unterseite der Einstellungen fuer die Universal-Suche ('farben', 'widgets', ...), null = unbekannt.
Widget? settingsSectionPage(String id, IndyApi api) => switch (id) {
  'farben' => const _AppearancePage(),
  'glas' => const _GlassPage(),
  'bewegung' => const _MotionPage(),
  'bilder' => const _MediaPage(),
  'musik' => const _MusicPage(),
  'widgets' when !LindyNative.ios => const _WidgetsPage(),
  'mitteilungen' when !LindyNative.ios => const _NotifyPage(),
  'sperre' => const _LockPage(),
  'updates' when !LindyNative.ios => const _UpdatePage(),
  'untis' => const UntisPage(),
  'wochenplan' => WeekPlanPage(api: api),
  'shortcut' => _ShortcutPage(api: api),
  _ => null,
};

// ===================================================================
//  Startseite der Einstellungen
// ===================================================================

class SettingsPage extends StatefulWidget {
  final IndyApi api;
  final VoidCallback onLogout;
  final VoidCallback? onProfileEditor;

  /// Erstellt die PDF-Uebersicht (kommt vom Profil, das die Daten hat).
  final Future<String> Function()? onExportPdf;
  const SettingsPage({super.key, required this.api, required this.onLogout, this.onProfileEditor, this.onExportPdf});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _working = false;

  Future<void> _exportPdf() async {
    final f = widget.onExportPdf;
    if (f == null || _working) return;
    _working = true;
    showToast(context, 'PDF wird erstellt …');
    try {
      final path = await f();
      await shareFile(path, text: 'Meine IndY-Übersicht');
    } catch (e) {
      if (mounted) showToast(context, 'PDF ging nicht: $e', error: true);
    }
    _working = false;
  }

  Future<void> _backup() async {
    if (_working) return;
    _working = true;
    try {
      SettingsScope.of(context).flush();
      final path = await createBackup();
      await shareFile(path, text: 'LIndy-Sicherung');
    } catch (e) {
      if (mounted) showToast(context, 'Sichern ging nicht: $e', error: true);
    }
    _working = false;
  }

  Future<void> _restore() async {
    final ok = await showGlassConfirm(
      context,
      title: 'Sicherung wiederherstellen?',
      message:
          'Deine aktuellen Einstellungen werden durch die aus der Datei ersetzt. '
          'Danach schließt sich LIndy und du öffnest sie einfach neu.',
      confirmLabel: 'Datei wählen',
    );
    if (!ok) return;
    try {
      final n = await restoreBackup();
      if (n == null || !mounted) return;
      await showGlassConfirm(
        context,
        title: 'Wiederhergestellt',
        message: '$n Einstellungen sind zurück. LIndy schließt sich jetzt, öffne sie danach neu.',
        confirmLabel: 'OK',
      );
      await SystemNavigator.pop();
    } catch (e) {
      if (mounted) showToast(context, '$e'.replaceFirst('Exception: ', ''), error: true);
    }
  }

  /// Sichern, Wiederherstellen und PDF an einem Ort.
  void _openData() {
    showGlassSheet<void>(
      context,
      Builder(
        builder: (ctx) => CellGroup(
          children: [
            GlassCell(
              icon: AppIcons.backup,
              iconColor: _teal,
              title: 'Sichern',
              subtitle: 'Alles in eine Datei',
              chevron: true,
              onTap: () {
                Navigator.pop(ctx);
                _backup();
              },
            ),
            GlassCell(
              icon: AppIcons.restore,
              iconColor: _orange,
              title: 'Wiederherstellen',
              subtitle: 'Aus einer Sicherung',
              chevron: true,
              onTap: () {
                Navigator.pop(ctx);
                _restore();
              },
            ),
            if (widget.onExportPdf != null)
              GlassCell(
                icon: AppIcons.pdf,
                iconColor: _red,
                title: 'PDF-Übersicht',
                subtitle: 'Teilen oder drucken',
                chevron: true,
                onTap: () {
                  Navigator.pop(ctx);
                  _exportPdf();
                },
              ),
          ],
        ),
      ),
      title: 'Daten & Export',
    );
  }

  Future<void> _logout() async {
    final ok = await showGlassConfirm(
      context,
      title: 'Abmelden?',
      message:
          'Deine gespeicherten Zugangsdaten werden von diesem Handy gelöscht. '
          'Einstellungen und Bilder bleiben erhalten.',
      confirmLabel: 'Abmelden',
      danger: true,
    );
    if (!ok || !mounted) return;
    Navigator.pop(context);
    widget.onLogout();
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final og = st.ogMode;
    final watches = BgSync.watches.length + (st.remindTomorrow ? 1 : 0) + (st.remindUnsigned ? 1 : 0);
    final lockName = !st.appLock
        ? 'Aus'
        : switch (st.lockMode) {
            'device' => 'Handy-Sperre',
            'bio' => 'Biometrie',
            _ => 'PIN',
          };
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(title: 'Einstellungen', onBack: () => Navigator.pop(context)),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                  children: [
                    Constrained(
                      maxWidth: 640,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // ---- oben: Design, Glas-Qualitaet, Tabs ----
                          const _DesignPanel(),
                          const SizedBox(height: 12),
                          // Glas-Stufe: in LiquidOS steht sie direkt im Design-Feld
                          if (!st.liquidOs) ...[
                            const FrostCard(
                              radius: 30,
                              padding: EdgeInsets.fromLTRB(16, 16, 16, 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    children: [
                                      _TileIcon(icon: AppIcons.bolt, color: _orange, size: 38),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          'Glas & Tempo',
                                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 14),
                                  _QualityPicker(),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          const _StartPanel(),
                          const SizedBox(height: 12),
                          const _OverviewPanel(),
                          if (kMailEnabled) ...[const SizedBox(height: 12), const _MailPanel()],
                          const SizedBox(height: 12),
                          const _TabsLangPanel(),

                          _SectionTitle('Aussehen'),
                          _TileGrid(
                            tiles: [
                              // LiquidOS: nur das Noetigste (Effekte und Spielereien gibt es im Standard-Design)
                              if (st.liquidOs) ...[
                                _Tile(
                                  icon: AppIcons.palette,
                                  color: _pink,
                                  title: 'Farben',
                                  value: _themeNames[st.themeIndex],
                                  dot: accent,
                                  onTap: () => _open(context, const _AppearancePage()),
                                ),
                                _Tile(
                                  icon: AppIcons.swap,
                                  color: _blue,
                                  title: 'Bewegung',
                                  value: 'Animation, Wischen, Bildrate',
                                  onTap: () => _open(context, const _MotionPage()),
                                ),
                                if (!LindyNative.ios) // keine Homescreen-Widgets auf dem iPhone
                                  _Tile(
                                    icon: AppIcons.widgets,
                                    color: _orange,
                                    title: 'Widgets',
                                    value: 'Farbe am Homescreen',
                                    dot: st.widgetAccent,
                                    onTap: () => _open(context, const _WidgetsPage()),
                                  ),
                                _Tile(
                                  icon: AppIcons.music,
                                  color: _pink,
                                  title: 'Musik',
                                  value: st.musicOn ? 'An' : 'Aus',
                                  onTap: () => _open(context, const _MusicPage()),
                                ),
                                _Tile(
                                  icon: AppIcons.text,
                                  color: _purple,
                                  title: 'Schrift',
                                  value: st.fontName ?? 'Standard',
                                  onTap: () => _open(context, const _FontPage()),
                                ),
                              ] else if (og) ...[
                                _Tile(
                                  icon: AppIcons.photo,
                                  color: _green,
                                  title: 'Hintergrund',
                                  value: st.bgPath == null ? 'Animiert' : 'Eigenes Bild',
                                  onTap: () => _open(context, const _MediaPage(og: true)),
                                ),
                                _Tile(
                                  icon: AppIcons.music,
                                  color: _pink,
                                  title: 'Musik',
                                  value: st.musicOn ? 'An' : 'Aus',
                                  onTap: () => _open(context, const _MusicPage()),
                                ),
                                _Tile(
                                  icon: AppIcons.text,
                                  color: _purple,
                                  title: 'Schrift',
                                  value: st.fontName ?? 'Standard',
                                  onTap: () => _open(context, const _FontPage()),
                                ),
                              ] else ...[
                                _Tile(
                                  icon: AppIcons.palette,
                                  color: _pink,
                                  title: 'Farben',
                                  value: _themeNames[st.themeIndex],
                                  dot: accent,
                                  onTap: () => _open(context, const _AppearancePage()),
                                ),
                                _Tile(
                                  icon: AppIcons.sparkle,
                                  color: _blue,
                                  title: 'Liquid Glass',
                                  value: 'Stil, Untis-Glas, Bildrate',
                                  onTap: () => _open(context, const _GlassPage()),
                                ),
                                _Tile(
                                  icon: AppIcons.photo,
                                  color: _green,
                                  title: 'Bilder',
                                  value: st.bgPath == null ? 'Hintergrund animiert' : 'Eigener Hintergrund',
                                  onTap: () => _open(context, const _MediaPage()),
                                ),
                                _Tile(
                                  icon: AppIcons.music,
                                  color: _pink,
                                  title: 'Musik',
                                  value: st.musicOn ? 'An' : 'Aus',
                                  onTap: () => _open(context, const _MusicPage()),
                                ),
                                _Tile(
                                  icon: AppIcons.text,
                                  color: _purple,
                                  title: 'Schrift',
                                  value: st.fontName ?? 'Standard',
                                  onTap: () => _open(context, const _FontPage()),
                                ),
                                if (widget.onProfileEditor != null)
                                  _Tile(
                                    icon: AppIcons.edit,
                                    color: _purple,
                                    title: 'Profil-Editor',
                                    value: 'Alles frei gestalten',
                                    onTap: () {
                                      Navigator.pop(context);
                                      widget.onProfileEditor!();
                                    },
                                  ),
                                _Tile(
                                  icon: AppIcons.grid,
                                  color: _teal,
                                  title: 'Layout-Editor',
                                  value: 'Indy-Tab',
                                  onTap: () => _open(context, LayoutEditorPage(api: widget.api)),
                                ),
                                if (!LindyNative.ios) // keine Homescreen-Widgets auf dem iPhone
                                  _Tile(
                                    icon: AppIcons.widgets,
                                    color: _orange,
                                    title: 'Widgets',
                                    value: 'Farbe am Homescreen',
                                    dot: st.widgetAccent,
                                    onTap: () => _open(context, const _WidgetsPage()),
                                  ),
                              ],
                            ],
                          ),

                          _SectionTitle('Schule'),
                          _TileGrid(
                            tiles: [
                              _Tile(
                                icon: AppIcons.school,
                                color: _purple,
                                title: 'Untis',
                                value: Untis.configured(st) ? 'Verbunden' : 'Einrichten',
                                onTap: () => _open(context, const UntisPage()),
                              ),
                              _Tile(
                                icon: AppIcons.week,
                                color: _green,
                                title: 'Wochenplan',
                                value: '${loadPlan(st).length} Stamm-Stunden',
                                onTap: () => _open(context, WeekPlanPage(api: widget.api)),
                              ),
                              _Tile(
                                icon: AppIcons.bolt,
                                color: _orange,
                                title: 'IndY-Shortcut',
                                value: st.scMode == 0 ? 'Abwesend eintragen' : 'Schnelleintrag',
                                onTap: () => _open(context, _ShortcutPage(api: widget.api)),
                              ),
                              if (!LindyNative.ios) // Morgen-Mitteilung und Wecker laufen nur auf Android
                                _Tile(
                                  icon: AppIcons.bell,
                                  color: _red,
                                  title: 'Mitteilungen',
                                  value: st.briefOn
                                      ? 'Morgens ${st.briefMin ~/ 60}:${(st.briefMin % 60).toString().padLeft(2, '0')}'
                                      : (watches == 0 ? 'Aus' : '$watches aktiv'),
                                  onTap: () => _open(context, const _NotifyPage()),
                                ),
                            ],
                          ),

                          _SectionTitle('Sicherheit & Daten'),
                          _TileGrid(
                            tiles: [
                              _Tile(
                                icon: AppIcons.fingerprint,
                                color: _blue,
                                title: 'App-Sperre',
                                value: lockName,
                                onTap: () => _open(context, const _LockPage()),
                              ),
                              if (!LindyNative.ios) // iPhone: Updates ueber TestFlight
                                _Tile(
                                  icon: AppIcons.update,
                                  color: _green,
                                  title: 'Updates',
                                  value: 'Version $kLindyVersion',
                                  onTap: () => _open(context, const _UpdatePage()),
                                ),
                              _Tile(
                                icon: AppIcons.backup,
                                color: _teal,
                                title: 'Daten & Export',
                                value: widget.onExportPdf != null ? 'Sichern, PDF' : 'Sichern',
                                onTap: _openData,
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),
                          CellGroup(
                            children: [
                              ValueListenableBuilder<String>(
                                valueListenable: WebSync.status,
                                builder: (_, s, __) => GlassCell(
                                  icon: AppIcons.globe,
                                  iconColor: _blue,
                                  title: 'Sync mit LIndy Web',
                                  subtitle: s.isEmpty ? 'Noten, Aufgaben und Stamm-Woche wie im Web' : s,
                                  chevron: true,
                                  onTap: () =>
                                      showGlassSheet<void>(context, const _SyncSheet(), title: 'Sync mit LIndy Web'),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          CellGroup(
                            children: [
                              GlassCell(
                                icon: AppIcons.info,
                                iconColor: _gray,
                                title: 'Über LIndy',
                                subtitle: 'Neuigkeiten, Version $kLindyVersion · ${DesignPicker.names[st.uiStyle]}',
                                chevron: true,
                                onTap: () => _open(context, _AboutPage(api: widget.api)),
                              ),
                            ],
                          ),
                          GlassButton(label: 'Abmelden', icon: AppIcons.logout, danger: true, onPressed: _logout),
                          const SizedBox(height: 14),
                          Center(
                            child: Text(
                              'Inoffizieller, privater IndY-Client',
                              style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.5)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================================================================
//  Kacheln der Startseite
// ===================================================================

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    if (liquidOsOf(context)) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 7),
        child: Text(
          Los.skin == Skin.nothing ? text.toUpperCase() : text,
          style: sectionStyle(Los.skin, on, Theme.of(context).brightness == Brightness.dark),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 24, 6, 10),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
          color: on.withValues(alpha: 0.65),
        ),
      ),
    );
  }
}

class _TileIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const _TileIcon({required this.icon, required this.color, this.size = 34});
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: ShapeDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color.lerp(color, Colors.white, 0.18)!, color],
      ),
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(size * 0.3)),
    ),
    child: Icon(icon, size: size * 0.55, color: Colors.white),
  );
}

class _Tile {
  final IconData icon;
  final Color color;
  final String title, value;
  final Color? dot;
  final VoidCallback onTap;
  const _Tile({
    required this.icon,
    required this.color,
    required this.title,
    required this.value,
    required this.onTap,
    this.dot,
  });
}

/// Zwei Spalten mit Kacheln (auf breiten Bildschirmen drei).
class _TileGrid extends StatelessWidget {
  final List<_Tile> tiles;
  const _TileGrid({required this.tiles});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    if (liquidOsOf(context)) {
      // LiquidOS: Zeilen wie in den iOS-Einstellungen statt Kacheln
      return CellGroup(
        children: [
          for (final t in tiles)
            GlassCell(
              icon: t.icon,
              iconColor: t.color,
              title: t.title,
              subtitle: t.value,
              chevron: true,
              trailing: t.dot == null
                  ? null
                  : Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: t.dot,
                        shape: BoxShape.circle,
                        border: Border.all(color: on.withValues(alpha: 0.25)),
                      ),
                    ),
              onTap: t.onTap,
            ),
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth > 520 ? 3 : 2;
        const gap = 12.0;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final (i, t) in tiles.indexed)
              SizedBox(
                width: w,
                child: Appear(
                  index: i,
                  child: Pressable(
                    onTap: t.onTap,
                    child: FrostCard(
                      radius: 24,
                      padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                      child: SizedBox(
                        height: 86,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _TileIcon(icon: t.icon, color: t.color),
                                const Spacer(),
                                if (t.dot != null)
                                  Container(
                                    width: 14,
                                    height: 14,
                                    margin: const EdgeInsets.only(right: 6),
                                    decoration: BoxDecoration(
                                      color: t.dot,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: on.withValues(alpha: 0.3)),
                                    ),
                                  ),
                                Icon(AppIcons.chevRight, size: 16, color: on.withValues(alpha: 0.4)),
                              ],
                            ),
                            const Spacer(),
                            Text(
                              t.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              t.value,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: on.withValues(alpha: 0.62),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ===================================================================
//  Darstellung & Farben
// ===================================================================

class _AppearancePage extends StatelessWidget {
  const _AppearancePage();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return _Sub(
      title: 'Darstellung',
      children: [
        CellGroup(
          header: 'Erscheinungsbild',
          children: [
            _block(
              icon: AppIcons.theme,
              color: _purple,
              title: 'Modus',
              subtitle: st.sunTheme
                  ? 'Hell ab Sonnenaufgang, dunkel ab Sonnenuntergang (Zeiten für Österreich).'
                  : null,
              child: GlassSegments(
                labels: _themeNames,
                index: st.themeIndex,
                onChanged: (i) => st.update(() => st.themeIndex = i),
              ),
            ),
            if (!st.plain)
              _block(
                icon: AppIcons.sliders,
                color: _gray,
                title: 'Textfarbe',
                subtitle: 'Kontrast wählt Schwarz oder Weiß passend zum Hintergrund.',
                child: GlassSegments(
                  labels: const ['Standard', 'Schwarz', 'Weiß', 'Kontrast'],
                  index: st.textMode,
                  onChanged: (i) => st.update(() => st.textMode = i),
                ),
              ),
          ],
        ),
        CellGroup(
          header: 'Akzentfarbe',
          children: [
            _block(
              icon: AppIcons.palette,
              color: _pink,
              title: 'Farbe wählen',
              child: Column(
                children: [
                  GlassSegments(
                    labels: const ['Auswahl', 'Eigene', 'Bild', 'System'],
                    index: st.accentMode,
                    onChanged: (i) => st.update(() => st.accentMode = i),
                  ),
                  const SizedBox(height: 14),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: SizedBox(
                      width: double.infinity,
                      child: st.accentMode == 0
                          ? Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [for (var i = 0; i < AppSettings.accents.length; i++) _swatch(st, i)],
                            )
                          : st.accentMode == 1
                          ? HueSlider(
                              hue: HSVColor.fromColor(Color(st.accentCustom)).hue,
                              onChanged: (h) => st.update(
                                () => st.accentCustom = HSVColor.fromAHSV(1, h, 0.85, 1).toColor().toARGB32(),
                              ),
                            )
                          : st.accentMode == 3
                          ? Text(
                              st.systemAccent == null
                                  ? 'Dein Handy liefert keine Systemfarbe (erst ab Android 12). Bis dahin bleibt es Amber.'
                                  : 'Material You: die Farbe deines Handy-Hintergrunds, wie im ganzen System.',
                              style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
                            )
                          : Text(
                              st.bgPath == null
                                  ? 'Wähle zuerst ein Hintergrundbild. Bis dahin bleibt es Amber.'
                                  : 'Die Hauptfarbe deines LIndy-Hintergrunds wird automatisch verwendet.',
                              style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ===================================================================
//  Liquid Glass
// ===================================================================

class _GlassPage extends StatelessWidget {
  const _GlassPage();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);

    Widget preset(String name, double tint, {int? acc}) => GlassChip(
      label: name,
      selected: (st.tint - tint).abs() < 0.02,
      onTap: () => st.update(() {
        st.tint = tint;
        if (acc != null) {
          st.accentMode = 0;
          st.accentIndex = acc;
        }
      }),
    );

    return _Sub(
      title: 'Liquid Glass',
      children: [
        // Vorschau: mehrere Glasformen ueber dem Hintergrund
        GlassPanel(
          radius: 32,
          padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(AppIcons.sparkle, color: accent, size: 26),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Vorschau', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: ShapeDecoration(
                      color: accent,
                      shadows: [
                        BoxShadow(color: accent.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 3)),
                      ],
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(
                      'Akzent',
                      style: TextStyle(color: onAccent(accent), fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GlassIconButton(icon: AppIcons.sparkle, onTap: () {}),
                  GlassIconButton(icon: AppIcons.bolt, onTap: () {}),
                  GlassIconButton(icon: AppIcons.photo, onTap: () {}),
                  GlassIconButton(icon: AppIcons.palette, onTap: () {}),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        CellGroup(
          header: 'Qualität',
          children: [const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: _QualityPicker())],
        ),
        CellGroup(
          header: 'Look',
          children: [
            _block(
              icon: AppIcons.sparkle,
              color: _blue,
              title: 'Glas-Stil',
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [preset('Klarglas', 0.08), preset('Mattglas', 0.75), preset('Bunt', 0.3, acc: 3)],
                ),
              ),
            ),
            _block(
              icon: AppIcons.sliders,
              color: _teal,
              title: 'Tönung',
              trailing: _valueText('${(st.tint * 100).round()} %'),
              child: GlassSlider(value: st.tint, onChanged: (v) => st.update(() => st.tint = v)),
            ),
          ],
        ),
        const _UntisGlassGroup(),
        CellGroup(
          header: 'Bewegung',
          children: [
            ..._motionCells(st),
            if (st.liquidOs)
              _switchCell(
                icon: AppIcons.snow,
                color: _blue,
                title: 'Jahreszeit im Hintergrund',
                subtitle: 'Der Hintergrund passt Licht und Farbe dezent der Jahreszeit an – im Winter kühler, bei HyperOS mit feinem Funkenstaub, bei Nothing mit einem Pixelfeld.',
                value: st.seasonFx,
                onChanged: (v) => st.update(() => st.seasonFx = v),
              ),
            ..._weatherCells(st),
          ],
        ),
      ],
    );
  }
}

/// Start-Animation, Wischen zwischen Tabs, Bildrate (Liquid Glass und LiquidOS-"Bewegung").
List<Widget> _motionCells(AppSettings st) => [
  _switchCell(
    icon: AppIcons.sparkle,
    color: _pink,
    title: 'Start-Animation',
    subtitle: 'Logo-Animation beim frischen Start von LIndy, nicht beim Zurückwechseln aus dem Hintergrund.',
    value: st.launchAnim,
    onChanged: (v) => st.update(() => st.launchAnim = v),
  ),
  _switchCell(
    icon: AppIcons.swap,
    color: _blue,
    title: 'Wischen zwischen Tabs',
    subtitle:
        'Nach links oder rechts wischen wechselt den Tab, die Seite folgt dem Finger. '
        'In Untis und im Indy-Kalender wechselt Wischen dort weiter Woche bzw. Monat.',
    value: st.tabSwipe,
    onChanged: (v) => st.update(() => st.tabSwipe = v),
  ),
  _switchCell(
    icon: AppIcons.swap,
    color: _purple,
    title: 'Bewegungsunschärfe',
    subtitle:
        'Beim Tab-Wechsel verschwimmt die Seite ganz leicht und nur waagrecht – in die Richtung, in die du wischst.',
    value: st.motionBlur,
    onChanged: (v) => st.update(() => st.motionBlur = v),
  ),
  _block(
    icon: AppIcons.bolt,
    color: _orange,
    title: 'Bildrate',
    subtitle: st.hzMode == 0
        ? 'Automatisch: ruhige 60 Hz, im Quality-Modus 120 Hz (gleichmäßiger als 144 oder 165 Hz).'
        : (st.hzMode == 1
              ? '60 Hz: weniger Ruckler und Akku, etwas weniger butterweich.'
              : 'Maximum (z. B. 144 oder 165 Hz): alles, was dein Display kann.'),
    child: GlassSegments(
      labels: const ['Auto', '60 Hz', 'Max'],
      index: st.hzMode,
      onChanged: (i) => st.update(() => st.hzMode = i),
    ),
  ),
];

/// LiquidOS: nur die Bewegungs-Einstellungen (ohne Glas-Regler und Effekte).
class _MotionPage extends StatelessWidget {
  const _MotionPage();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return _Sub(
      title: 'Bewegung',
      children: [
        CellGroup(children: _motionCells(st)),
        // 3.6.3: dezente Jahreszeiten im Hintergrund (statt Schneefall)
        CellGroup(
          children: [
            _switchCell(
              icon: AppIcons.snow,
              color: _blue,
              title: 'Jahreszeit im Hintergrund',
              subtitle: 'Der Hintergrund passt Licht und Farbe dezent der Jahreszeit an – im Winter kühler, bei HyperOS mit feinem Funkenstaub, bei Nothing mit einem Pixelfeld.',
              value: st.seasonFx,
              onChanged: (v) => st.update(() => st.seasonFx = v),
            ),
          ],
        ),
        CellGroup(children: _weatherCells(st)),
      ],
    );
  }
}

/// 4.1: Wetter-Effekte in den System-Designs (Schalter + Quelle)
List<Widget> _weatherCells(AppSettings st) => [
  _switchCell(
    icon: AppIcons.weather,
    color: _teal,
    title: 'Wetter-Effekte',
    subtitle: !st.liquidOs
        ? 'Schnee fällt über die App und liegt auf den Glasplatten, mit echtem Wetter auch Regen und Nebel. Im Performance-Modus nur ganz sparsam.'
        : switch (st.skin) {
            Skin.nothing => 'Pixel-Schnee fällt, Schneehaufen aus Pixeln liegen auf den Karten; mit echtem Wetter auch Regen und Nebel.',
            _ =>
              'Dezente Schneeflocken und kleine Schneehaufen auf den Karten; mit echtem Wetter auch Regen und Nebel.',
          },
    value: st.weatherFx,
    onChanged: (v) => st.update(() => st.weatherFx = v),
  ),
  if (st.weatherFx) const _WeatherSource(),
];

/// Wetter nach Jahreszeit oder nach echtem Wetter am Standort
class _WeatherSource extends StatelessWidget {
  const _WeatherSource();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return ValueListenableBuilder<String?>(
      valueListenable: Weather.status,
      builder: (context, status, _) => _block(
        icon: AppIcons.location,
        color: _green,
        title: 'Wetter nach',
        subtitle: st.weatherReal
            ? '${status ?? 'Wird geladen …'}. Dafür wird dein grober Standort (auf ~1 km gerundet) '
                  'bei Open-Meteo abgefragt, alle 30 Minuten höchstens.'
            : 'Jahreszeit: Schnee vom 1. Dezember bis 6. Jänner.',
        child: GlassSegments(
          labels: const ['Jahreszeit', 'Echtes Wetter'],
          index: st.weatherReal ? 1 : 0,
          onChanged: (i) async {
            st.update(() => st.weatherReal = i == 1);
            if (i != 1) return;
            final ok = await LindyNative.requestLocation();
            // ohne Freigabe kommt das Ergebnis beim Zurueckkehren aus dem Systemdialog (main.dart)
            if (ok) Weather.refresh(st, force: true);
          },
        ),
      ),
    );
  }
}

/// Glas hinter dem LUntis-Wochenplan: Vorschau, Stile, Weichzeichnen, Milchigkeit.
class _UntisGlassGroup extends StatelessWidget {
  const _UntisGlassGroup();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    bool near(double b, double m) => (st.utGlassBlur - b).abs() < 0.6 && (st.utGlassMilk - m).abs() < 0.02;
    Widget preset(String name, double b, double m) => GlassChip(
      label: name,
      selected: near(b, m),
      onTap: () {
        Haptic.select();
        st.update(() {
          st.utGlassBlur = b;
          st.utGlassMilk = m;
        });
      },
    );
    Widget cell(String su, String te, String ro, Color c) => Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.fromLTRB(5, 6, 4, 6),
        decoration: ShapeDecoration(
          color: dark ? const Color(0xFF262A33) : Colors.white,
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(9)),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 44,
              decoration: ShapeDecoration(
                color: c,
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(su, maxLines: 1, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                  Text(te, maxLines: 1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  Text(ro, maxLines: 1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return CellGroup(
      header: 'Untis-Plan',
      footer: 'Das Glas hinter dem Wochenplan. „Aus“ zeigt den Plan direkt auf dem Hintergrund.',
      children: [
        // Vorschau: bunter Untergrund, damit man Weichzeichnen und Milchigkeit sieht
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: ClipRSuperellipse(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 112,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFFF6B6B), Color(0xFFFFC75F), Color(0xFF4D96FF), Color(0xFF6BCB77)],
                      ),
                    ),
                  ),
                  for (final (x, y, r) in const [(0.1, 0.2, 26.0), (0.45, 0.75, 34.0), (0.8, 0.3, 22.0)])
                    Align(
                      alignment: Alignment(x * 2 - 1, y * 2 - 1),
                      child: Container(
                        width: r * 2,
                        height: r * 2,
                        decoration: const BoxDecoration(color: Color(0xCC1B1B2F), shape: BoxShape.circle),
                      ),
                    ),
                  const UntisFrost(radius: 20, roundBottom: true),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 20, 8, 20),
                    child: Row(
                      children: [
                        cell('D', 'Rai', 'L03', const Color(0xFFE04FB0)),
                        cell('AM', 'BeU', 'L15', const Color(0xFF34C759)),
                        cell('E1', 'Schr', 'L15', const Color(0xFF32ADE6)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        _block(
          icon: AppIcons.sparkle,
          color: _purple,
          title: 'Stil',
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                preset('Milchglas', 26, 0.62),
                preset('Klarglas', 14, 0.22),
                preset('Deckend', 0, 0.9),
                preset('Aus', 0, 0),
              ],
            ),
          ),
        ),
        _block(
          icon: AppIcons.sliders,
          color: _teal,
          title: 'Weichzeichnen',
          trailing: _valueText(st.utGlassBlur < 0.5 ? 'aus' : '${st.utGlassBlur.round()}'),
          child: GlassSlider(
            value: st.utGlassBlur.clamp(0.0, 40.0),
            max: 40,
            onChanged: (v) => st.update(() => st.utGlassBlur = v),
          ),
        ),
        _block(
          icon: AppIcons.circle,
          color: _blue,
          title: 'Milchigkeit',
          trailing: _valueText('${(st.utGlassMilk * 100).round()} %'),
          child: GlassSlider(
            value: st.utGlassMilk.clamp(0.0, 1.0),
            onChanged: (v) => st.update(() => st.utGlassMilk = v),
          ),
        ),
      ],
    );
  }
}

// ===================================================================
//  Bilder & Logo
// ===================================================================

class _MediaPage extends StatelessWidget {
  /// OG-Modus: nur der Hintergrund (Bild oder animiert, Unschaerfe, Abdunkeln).
  final bool og;
  const _MediaPage({this.og = false});
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return _Sub(
      title: og ? 'Hintergrund' : 'Bilder & Logo',
      children: [
        CellGroup(
          header: 'Hintergrund',
          footer: 'Foto oder GIF als Hintergrund, außerhalb des Profils unscharf.',
          children: [
            GlassCell(
              icon: AppIcons.photo,
              iconColor: _blue,
              title: st.bgPath == null ? 'Hintergrundbild wählen' : 'Hintergrundbild ändern',
              chevron: true,
              onTap: () async {
                final old = st.bgPath;
                await st.pickImage();
                final p = st.bgPath;
                if (!context.mounted || p == null || p == old) return;
                // neues Bild: gleich den Ausschnitt waehlen lassen
                final r = await showCropEditor(context, p);
                if (r != null) {
                  st.update(() {
                    st.bgZoom = r.zoom;
                    st.bgAx = r.ax;
                    st.bgAy = r.ay;
                  });
                }
              },
            ),
            if (st.bgPath != null)
              GlassCell(
                icon: AppIcons.resize,
                iconColor: _purple,
                title: 'Ausschnitt anpassen',
                subtitle: 'Zoomen und verschieben, welcher Teil des Bildes zu sehen ist',
                chevron: true,
                onTap: () async {
                  final p = st.bgPath;
                  if (p == null) return;
                  final r = await showCropEditor(context, p, zoom: st.bgZoom, ax: st.bgAx, ay: st.bgAy);
                  if (r != null) {
                    st.update(() {
                      st.bgZoom = r.zoom;
                      st.bgAx = r.ax;
                      st.bgAy = r.ay;
                    });
                  }
                },
              ),
            if (st.bgPath != null)
              GlassCell(
                icon: AppIcons.trash,
                iconColor: _red,
                title: 'Hintergrundbild entfernen',
                onTap: () {
                  final old = st.bgPath;
                  st.update(() => st.bgPath = null);
                  st.analyzeBackground();
                  _removeFile(old);
                },
              ),
            _block(
              icon: AppIcons.sliders,
              color: _teal,
              title: 'Unschärfe',
              trailing: _valueText('${st.bgBlur.round()}'),
              child: GlassSlider(value: st.bgBlur, max: 80, onChanged: (v) => st.update(() => st.bgBlur = v)),
            ),
          ],
        ),
        if (!og) ..._mediaExtras(context, st),
      ],
    );
  }

  List<Widget> _mediaExtras(BuildContext context, AppSettings st) => [
    CellGroup(
      header: 'Profilbild',
      footer: 'Das Profilbild bleibt nur auf deinem Handy.',
      children: [
        GlassCell(
          icon: AppIcons.camera,
          iconColor: _green,
          title: st.avatarPath == null ? 'Profilbild wählen' : 'Neues Profilbild',
          subtitle: 'Danach den runden Ausschnitt selbst festlegen',
          chevron: true,
          onTap: () => pickAvatar(context),
        ),
        if (st.avatarSrc != null)
          GlassCell(
            icon: AppIcons.crop,
            iconColor: accent,
            title: 'Ausschnitt ändern',
            chevron: true,
            onTap: () => pickAvatar(context, recrop: true),
          ),
        if (st.avatarPath != null)
          GlassCell(
            icon: AppIcons.trash,
            iconColor: _red,
            title: 'Profilbild entfernen',
            onTap: () => removeAvatar(st),
          ),
      ],
    ),
    CellGroup(
      header: 'Login-Logo',
      children: [
        _block(
          icon: AppIcons.photo,
          color: _orange,
          title: 'Logo auf dem Login',
          child: Column(
            children: [
              GlassSegments(
                labels: const ['App-Icon', 'Eigenes', 'Keins'],
                index: st.logoMode.clamp(0, 2),
                onChanged: (m) {
                  if (m == 1 && st.logoPath == null) {
                    st.pickImage(logo: true);
                  } else {
                    st.update(() => st.logoMode = m);
                  }
                },
              ),
              if (st.logoMode == 1) ...[
                const SizedBox(height: 12),
                GlassChip(label: 'Bild ändern', icon: AppIcons.photo, onTap: () => st.pickImage(logo: true)),
              ],
            ],
          ),
        ),
      ],
    ),
  ];
}

// ===================================================================
//  Kalender-Shortcut
// ===================================================================

class _ShortcutPage extends StatefulWidget {
  final IndyApi api;
  const _ShortcutPage({required this.api});
  @override
  State<_ShortcutPage> createState() => _ShortcutPageState();
}

class _ShortcutPageState extends State<_ShortcutPage> {
  final _act = TextEditingController();
  bool _init = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_init) return;
    _init = true;
    _act.text = SettingsScope.of(context).scActivity;
  }

  @override
  void dispose() {
    _act.dispose();
    super.dispose();
  }

  Future<void> _pickTeacher(AppSettings st) async {
    try {
      final rows = teacherRows(await widget.api.offers());
      if (!mounted) return;
      final v = await pickTeacher(context, rows, selected: st.scTid);
      if (v != null) st.update(() => st.scTid = v);
    } catch (e) {
      if (mounted) showToast(context, errorText(e), error: true);
    }
  }

  Future<void> _pickSubject(AppSettings st) async {
    try {
      final subs = await widget.api.subjects();
      if (!mounted) return;
      final v = await pickSubject(context, subs, selected: st.scSubject);
      if (v != null) st.update(() => st.scSubject = v);
    } catch (e) {
      if (mounted) showToast(context, errorText(e), error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return _Sub(
      title: 'Shortcut',
      children: [
        CellGroup(
          header: 'Aktion',
          footer: 'Der erste Knopf im Tages-Fenster des Kalenders trägt sofort ein.',
          children: [
            _block(
              icon: AppIcons.bolt,
              color: _orange,
              title: 'Was soll der Knopf tun?',
              child: GlassSegments(
                labels: const ['Abwesend', 'Schnelleintrag'],
                index: st.scMode,
                onChanged: (i) => st.update(() => st.scMode = i),
              ),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: st.scMode != 1
              ? const SizedBox(width: double.infinity)
              : CellGroup(
                  header: 'Schnelleintrag',
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SelectField(
                            icon: AppIcons.user,
                            hint: 'Lehrer auswählen',
                            value: st.scTid,
                            onTap: () => _pickTeacher(st),
                          ),
                          const SizedBox(height: 12),
                          SelectField(hint: 'Fach auswählen', value: st.scSubject, onTap: () => _pickSubject(st)),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final h in [3, 4])
                                GlassChip(
                                  label: '$h. Stunde',
                                  selected: st.scHours.contains(h),
                                  onTap: () => st.update(() {
                                    st.scHours.contains(h) ? st.scHours.remove(h) : st.scHours.add(h);
                                  }),
                                ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          GlassField(
                            controller: _act,
                            hint: 'Tätigkeit (mind. 5 Zeichen)',
                            onChanged: (v) => st.update(() => st.scActivity = v, notify: false),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

// ===================================================================
//  Homescreen-Widgets
// ===================================================================

/// Eigenes Widget-Design: Flaechenfarbe, Deckkraft, Ecken, Kante und Glanz.
class _OwnWidgetDesign extends StatelessWidget {
  final AppSettings st;
  const _OwnWidgetDesign({required this.st});

  static const _bgs = <Color>[
    Color(0xFF000000),
    Color(0xFF1C1C1E),
    Color(0xFF3A3A3C),
    Color(0xFFF2F2F7),
    Color(0xFFFFFFFF),
    Color(0xFF0A2A5E),
    Color(0xFF2B1747),
    Color(0xFF14382A),
    Color(0xFF5A1E14),
  ];

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    Widget label(String t, String v) => Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          Text(v, style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.6))),
        ],
      ),
    );
    return CellGroup(
      header: 'Eigenes Design',
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final c in _bgs)
                  Pressable(
                    scale: 0.88,
                    onTap: () => st.update(() => st.widgetBg = c.toARGB32()),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: st.widgetBg == c.toARGB32() ? accent : on.withValues(alpha: 0.2),
                          width: st.widgetBg == c.toARGB32() ? 3 : 1,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        HueSlider(
          hue: HSVColor.fromColor(Color(st.widgetBg)).hue,
          onChanged: (h) => st.update(() => st.widgetBg = HSVColor.fromAHSV(1, h, 0.7, 0.45).toColor().toARGB32()),
        ),
        label('Deckkraft', '${(st.widgetOpacity * 100).round()} %'),
        GlassSlider(value: st.widgetOpacity, min: 0.1, max: 1, onChanged: (v) => st.update(() => st.widgetOpacity = v)),
        label('Ecken', '${st.widgetRadius.round()}'),
        GlassSlider(value: st.widgetRadius, min: 8, max: 36, onChanged: (v) => st.update(() => st.widgetRadius = v)),
        const SizedBox(height: 6),
        _switchCell(
          icon: AppIcons.sparkle,
          color: _blue,
          title: 'Glanz oben',
          value: st.widgetShine,
          onChanged: (v) => st.update(() => st.widgetShine = v),
        ),
        _switchCell(
          icon: AppIcons.sliders,
          color: _gray,
          title: 'Feine Kante',
          value: st.widgetEdge,
          onChanged: (v) => st.update(() => st.widgetEdge = v),
        ),
      ],
    );
  }
}

class _WidgetsPage extends StatelessWidget {
  const _WidgetsPage();

  static const _presets = <Color>[
    Color(0xFF0A84FF),
    Color(0xFF5E5CE6),
    Color(0xFFBF5AF2),
    Color(0xFFFF375F),
    Color(0xFFFF453A),
    Color(0xFFFF9F0A),
    Color(0xFFFFD60A),
    Color(0xFF30D158),
    Color(0xFF64D2FF),
  ];

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return _Sub(
      title: 'Widgets',
      children: [
        _WidgetPreview(color: st.widgetAccent, look: widgetLook(st, Theme.of(context).brightness == Brightness.dark)),
        const SizedBox(height: 22),
        CellGroup(
          header: 'Design',
          footer: 'Wie eines der sechs App-Designs oder ganz eigen. Hell/Dunkel folgt der App.',
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < widgetDesignNames.length; i++)
                      GlassChip(
                        label: widgetDesignNames[i],
                        icon: i == 6 ? AppIcons.palette : null,
                        selected: st.widgetDesign == i,
                        onTap: () {
                          Haptic.select();
                          st.update(() => st.widgetDesign = i);
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: st.widgetDesign != 6 ? const SizedBox(width: double.infinity) : _OwnWidgetDesign(st: st),
        ),
        CellGroup(
          header: 'Farbe',
          footer: 'Gilt für alle LIndy-Widgets am Homescreen. Die Änderung erscheint nach ein paar Sekunden.',
          children: [
            _block(
              icon: AppIcons.palette,
              color: _pink,
              title: 'Farbe der Widgets',
              child: Column(
                children: [
                  GlassSegments(
                    labels: const ['Wie App', 'Ohne Farbe', 'Eigene'],
                    index: st.widgetColorMode,
                    onChanged: (i) => st.update(() => st.widgetColorMode = i),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: st.widgetColorMode != 2
                        ? const SizedBox(width: double.infinity)
                        : Padding(
                            padding: const EdgeInsets.only(top: 14),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: Wrap(
                                    spacing: 12,
                                    runSpacing: 12,
                                    children: [for (final c in _presets) _presetDot(st, c)],
                                  ),
                                ),
                                const SizedBox(height: 14),
                                HueSlider(
                                  hue: HSVColor.fromColor(Color(st.widgetColor)).hue,
                                  onChanged: (h) => st.update(
                                    () => st.widgetColor = HSVColor.fromAHSV(1, h, 0.85, 1).toColor().toARGB32(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
        CellGroup(
          header: 'Hinzufügen',
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Text(
                'Homescreen lange drücken → Widgets → LIndy. Es gibt Nächste Stunden, '
                'Tagesübersicht, Lieblingslehrer und Schnelleintrag.',
                style: TextStyle(fontSize: 14, height: 1.35, color: on.withValues(alpha: 0.8)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _presetDot(AppSettings st, Color c) {
    final sel = st.widgetColor == c.toARGB32();
    return Pressable(
      scale: 0.88,
      onTap: () => st.update(() => st.widgetColor = c.toARGB32()),
      child: AnimatedScale(
        scale: sel ? 1.12 : 1,
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutBack,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.lerp(c, Colors.white, 0.25)!, c],
            ),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: sel ? 3 : 0),
            boxShadow: sel ? [BoxShadow(color: c.withValues(alpha: 0.55), blurRadius: 12)] : null,
          ),
          child: sel ? Icon(AppIcons.check, size: 18, color: onAccent(c)) : null,
        ),
      ),
    );
  }
}

/// Vorschau eines Widgets im Klarglas-Look mit der gewaehlten Farbe.
class _WidgetPreview extends StatelessWidget {
  final Color? color;
  final WidgetLook look;
  const _WidgetPreview({required this.color, required this.look});

  @override
  Widget build(BuildContext context) {
    final lk = look;
    final c = lk.badge ?? color ?? Colors.white.withValues(alpha: 0.92);
    final fg = onAccent(c);
    final tc = lk.fg;
    // Schatten nur auf Klarglas (weisse Schrift), auf deckenden Flaechen wie am Handy ohne
    final shadow = lk.glass ? const [Shadow(color: Color(0x73000000), blurRadius: 3, offset: Offset(0, 1))] : null;
    final r = BorderRadius.circular(lk.radius);
    Widget badge(String n) => Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: c,
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        n,
        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: fg),
      ),
    );
    Widget row(String n, String a, String b) => Padding(
      padding: const EdgeInsets.only(top: 9),
      child: Row(
        children: [
          badge(n),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  a,
                  style: TextStyle(color: tc, fontWeight: FontWeight.w800, fontSize: 14, shadows: shadow),
                ),
                Text(
                  b,
                  style: TextStyle(color: tc.withValues(alpha: 0.85), fontSize: 12, shadows: shadow),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(15, 12, 15, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Nächste Stunden',
                  style: TextStyle(color: tc, fontWeight: FontWeight.w800, fontSize: 12.5, shadows: shadow),
                ),
              ),
              Text(
                'Vorschau',
                style: TextStyle(color: tc.withValues(alpha: 0.75), fontSize: 10, shadows: shadow),
              ),
            ],
          ),
          row('3', 'Morgen · KUE · M', 'Kurvendiskussion · R204'),
          row('4', 'Morgen · HUB · E', 'Vokabeln Unit 5 · R112'),
        ],
      ),
    );
    if (lk.glass) {
      return ClipRSuperellipse(
        borderRadius: r,
        child: Container(
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color?.withValues(alpha: 0.22) ?? Colors.black.withValues(alpha: 0.16),
                Colors.black.withValues(alpha: 0.2 + 0.25 * (lk.tint ?? 0.3)),
              ],
            ),
            shape: RoundedSuperellipseBorder(
              borderRadius: r,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.75), width: 1.2),
            ),
          ),
          child: content,
        ),
      );
    }
    final acc = color ?? accent;
    return ClipRSuperellipse(
      borderRadius: r,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [lk.bg, lk.bg2]),
          shape: RoundedSuperellipseBorder(
            borderRadius: r,
            side: lk.edge.a > 0 ? BorderSide(color: lk.edge) : BorderSide.none,
          ),
        ),
        child: CustomPaint(painter: _LookPainter(lk, acc), child: content),
      ),
    );
  }
}

/// Glanz, Farbschimmer und Punktraster der Widget-Vorschau (wie SolidCard am Handy).
class _LookPainter extends CustomPainter {
  final WidgetLook look;
  final Color accent;
  _LookPainter(this.look, this.accent);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    if (look.glow > 0) {
      canvas.drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(0, 1.1),
            radius: 0.9,
            colors: [
              accent.withValues(alpha: look.glow / 255),
              accent.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );
    }
    if (look.shine > 0) {
      final top = Rect.fromLTWH(0, 0, size.width, size.height * 0.45);
      canvas.drawRect(
        top,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: look.shine / 255),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(top),
      );
    }
    if (look.dots) {
      final p = Paint()..color = look.fg.withValues(alpha: 30 / 255);
      for (var y = 3.5; y < size.height; y += 7) {
        for (var x = 3.5; x < size.width; x += 7) {
          canvas.drawCircle(Offset(x, y), 0.85, p);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_LookPainter o) => o.look != look || o.accent != accent;
}

// ===================================================================
//  Musik
// ===================================================================

/// Eigene Schrift fuer die ganze App (TTF/OTF/TTC).
class _FontPage extends StatelessWidget {
  const _FontPage();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return _Sub(
      title: 'Schrift',
      children: [
        CellGroup(
          header: 'App-Schrift',
          footer:
              'Eine Schriftdatei (.ttf oder .otf) vom Handy wählen – sie gilt dann für die ganze App, '
              'in jedem Design. „Standard“ nimmt wieder die Schrift des Designs.',
          children: [
            GlassCell(
              icon: AppIcons.text,
              iconColor: _purple,
              title: st.fontName == null ? 'Schrift installieren' : 'Andere Schrift wählen',
              subtitle: st.fontName == null ? null : 'Aktiv: ${st.fontName}',
              chevron: true,
              onTap: () async {
                final ok = await st.pickFont();
                if (!context.mounted) return;
                if (!ok) showToast(context, 'Das ist keine Schriftdatei (.ttf/.otf)');
              },
            ),
            if (st.fontName != null)
              GlassCell(icon: AppIcons.trash, iconColor: _red, title: 'Standard-Schrift', onTap: st.resetFont),
          ],
        ),
      ],
    );
  }
}

class _MusicPage extends StatelessWidget {
  const _MusicPage();
  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    return _Sub(
      title: 'Musik',
      children: [
        CellGroup(
          children: [
            _switchCell(
              icon: AppIcons.music,
              color: _pink,
              title: 'Hintergrundmusik',
              subtitle: 'Standardmäßig aus',
              value: st.musicOn,
              onChanged: (v) => st.update(() => st.musicOn = v),
            ),
            _block(
              icon: AppIcons.sliders,
              color: _teal,
              title: 'Lautstärke',
              trailing: _valueText('${(st.musicVolume * 100).round()} %'),
              child: GlassSlider(value: st.musicVolume, onChanged: (v) => st.update(() => st.musicVolume = v)),
            ),
          ],
        ),
        CellGroup(
          header: 'Quelle',
          children: [
            _block(
              icon: AppIcons.music,
              color: _purple,
              title: 'Welche Musik?',
              child: Column(
                children: [
                  GlassSegments(
                    labels: const ['Standard', 'Eigene Datei'],
                    index: st.musicMode.clamp(0, 1),
                    onChanged: (m) {
                      if (m == 1 && st.musicPath == null) {
                        st.pickMusic();
                      } else {
                        st.update(() => st.musicMode = m);
                      }
                    },
                  ),
                  if (st.musicMode == 1) ...[
                    const SizedBox(height: 12),
                    GlassChip(
                      label: st.musicPath == null ? 'Datei wählen' : 'Datei ändern',
                      icon: AppIcons.music,
                      onTap: () => st.pickMusic(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ===================================================================
//  Ueber
// ===================================================================

// ===================================================================
//  Benachrichtigungen
// ===================================================================

class _NotifyPage extends StatefulWidget {
  const _NotifyPage();
  @override
  State<_NotifyPage> createState() => _NotifyPageState();
}

class _NotifyPageState extends State<_NotifyPage> with WidgetsBindingObserver {
  bool? _allowed;
  bool? _battery;
  bool? _live; // Live-Updates erlaubt (null = Android zu alt)
  Map<String, dynamic>? _status;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final a = await LindyNative.notifyAllowed();
    final b = await LindyNative.batteryFree();
    final lv = await LindyNative.liveAllowed();
    final st = await LindyNative.bgStatus();
    if (mounted) {
      setState(() {
        _allowed = a;
        _battery = b;
        _live = lv;
        _status = st;
      });
    }
  }

  Future<void> _ensureAllowed() async {
    if (_allowed == true) return;
    await LindyNative.requestNotify();
    await Future.delayed(const Duration(milliseconds: 600));
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final last = (_status?['lastRun'] as num?)?.toInt() ?? 0;
    final err = _status?['lastError'] as String?;
    final watches = BgSync.watches;
    String when(int ms) {
      final d = DateTime.fromMillisecondsSinceEpoch(ms);
      return '${d.day}.${d.month}. ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
    }

    void change(VoidCallback f) {
      st.update(f);
      BgSync.schedulePush();
      _ensureAllowed();
    }

    return _Sub(
      title: 'Benachrichtigungen',
      children: [
        if (_allowed == false)
          CellGroup(
            children: [
              GlassCell(
                icon: AppIcons.warn,
                iconColor: _orange,
                title: 'Benachrichtigungen sind aus',
                subtitle: 'Ohne Erlaubnis kann LIndy dir nichts melden.',
                trailing: GlassChip(label: 'Erlauben', selected: true, onTap: _ensureAllowed),
              ),
            ],
          ),
        if (_battery == false)
          CellGroup(
            footer:
                'Android bremst Apps im Hintergrund. Ohne Ausnahme kommen Update-Hinweise und '
                'Platz-frei-Meldungen oft erst Stunden später. LIndy prüft alle 15 Minuten (das Minimum von Android) '
                'und braucht dafür kaum Akku.',
            children: [
              GlassCell(
                icon: AppIcons.warn,
                iconColor: _orange,
                title: 'Akku-Optimierung bremst Pushs',
                subtitle: 'Damit Nachrichten pünktlich kommen, LIndy ausnehmen.',
                trailing: GlassChip(
                  label: 'Ausnehmen',
                  selected: true,
                  onTap: () async {
                    await LindyNative.requestBatteryFree();
                  },
                ),
              ),
            ],
          ),
        CellGroup(
          header: 'Platz-frei-Wecker',
          footer:
              'Ist eine Stunde voll, tippe in der Stundenliste auf die Glocke. LIndy schaut alle 15 Minuten nach '
              'und meldet sich, sobald jemand austrägt. Danach geht der Wecker von selbst aus.',
          children: [
            if (watches.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text('Gerade kein Wecker gestellt.', style: TextStyle(color: on.withValues(alpha: 0.7))),
              ),
            for (final w in watches)
              GlassCell(
                icon: AppIcons.bell,
                iconColor: _red,
                title: w.label,
                subtitle: '${dmy(w.date)} · voll ab ${w.limit}',
                trailing: GlassIconButton(
                  icon: AppIcons.close,
                  size: 36,
                  onTap: () async {
                    await BgSync.toggleWatch(w);
                    if (mounted) setState(() {});
                  },
                ),
              ),
          ],
        ),
        CellGroup(
          header: 'Tagesübersicht',
          footer:
              'Jeden Schultag zur gewählten Uhrzeit: Tests und Schularbeiten, fällige Hausübungen, '
              'Vertretungen, Entfall, Raumänderungen, deine IndY-Stunden und wann es losgeht. '
              'An freien Tagen kommt nichts. Die Übersicht wird beim Öffnen von LIndy aktualisiert.',
          children: [
            _switchCell(
              icon: AppIcons.today,
              color: _orange,
              title: 'Morgens: was heute ansteht',
              subtitle: 'Push-Nachricht mit deinem Tag auf einen Blick.',
              value: st.briefOn,
              onChanged: (v) {
                st.update(() => st.briefOn = v);
                if (v) {
                  DayBrief.refresh(st, force: true);
                  _ensureAllowed();
                } else {
                  DayBrief.settingsChanged(st);
                }
              },
            ),
            if (st.briefOn)
              _block(
                icon: AppIcons.clock,
                color: _gray,
                title: 'Uhrzeit',
                trailing: _valueText('${st.briefMin ~/ 60}:${(st.briefMin % 60).toString().padLeft(2, '0')}'),
                child: GlassSlider(
                  value: st.briefMin.toDouble(),
                  min: 300,
                  max: 600,
                  onChanged: (v) {
                    final m = (v / 5).round() * 5; // in 5-Minuten-Schritten
                    if (m != st.briefMin) st.update(() => st.briefMin = m);
                  },
                  onChangeEnd: (_) => DayBrief.settingsChanged(st),
                ),
              ),
            if (st.briefOn)
              GlassCell(
                icon: AppIcons.bell,
                iconColor: _orange,
                title: 'Heutige Übersicht jetzt zeigen',
                chevron: true,
                onTap: () async {
                  await _ensureAllowed();
                  await DayBrief.refresh(st, force: true);
                  await LindyNative.briefTest();
                },
              ),
          ],
        ),
        CellGroup(
          header: 'Pausen-Countdown',
          footer:
              'Zeigt während der Schulzeit dauerhaft, wie lange es noch bis zur Pause bzw. zum Schluss dauert '
              '(ab einer Stunde vor Beginn, nach der letzten Stunde verschwindet sie). Braucht Untis; '
              'die Zeiten werden beim Öffnen von LIndy für die nächsten Tage vorgerechnet.\n'
              'Now Bar: ab Android 16 / One UI 8 erscheint der Countdown als Live-Update im Status-Chip und in der '
              'Samsung Now Bar. Bei manchen One-UI-Versionen muss dafür in den Entwickleroptionen '
              '„Live-Benachrichtigungen für alle Apps" an sein.',
          children: [
            _switchCell(
              icon: AppIcons.clock,
              color: _blue,
              title: 'Dauerhafte Benachrichtigung',
              subtitle: 'Countdown bis zur Pause in der Benachrichtigungsleiste.',
              value: st.pauseNotif,
              onChanged: (v) {
                st.update(() {
                  st.pauseNotif = v;
                  if (!v) st.pauseLive = false;
                });
                PauseLive.refresh(st, force: true);
                if (v) _ensureAllowed();
              },
            ),
            _switchCell(
              icon: AppIcons.sparkle,
              color: _purple,
              title: 'Samsung Now Bar / Live-Update',
              subtitle: _live == null
                  ? 'Braucht Android 16 (One UI 8).'
                  : 'Countdown im Status-Chip und in der Now Bar am Sperrbildschirm.',
              value: st.pauseLive,
              onChanged: (v) {
                st.update(() {
                  st.pauseLive = v;
                  if (v) st.pauseNotif = true;
                });
                PauseLive.refresh(st, force: true);
                if (v) _ensureAllowed();
              },
            ),
            if (st.pauseLive && _live == false)
              GlassCell(
                icon: AppIcons.warn,
                iconColor: _orange,
                title: 'Live-Updates sind für LIndy aus',
                subtitle: 'In den Android-Einstellungen erlauben, sonst bleibt es eine normale Benachrichtigung.',
                trailing: GlassChip(label: 'Erlauben', selected: true, onTap: () => LindyNative.openLiveSettings()),
              ),
          ],
        ),
        CellGroup(
          header: 'Erinnerungen',
          children: [
            _switchCell(
              icon: AppIcons.calendar,
              color: _blue,
              title: 'Morgen noch nichts eingetragen',
              subtitle: 'Am Abend vor einem IndY-Tag, wenn du für morgen noch keine Stunde hast.',
              value: st.remindTomorrow,
              onChanged: (v) => change(() => st.remindTomorrow = v),
            ),
            if (st.remindTomorrow)
              _block(
                icon: AppIcons.clock,
                color: _gray,
                title: 'Ab Uhrzeit',
                trailing: _valueText('${st.remindHour}:00'),
                child: GlassSlider(
                  value: st.remindHour.toDouble(),
                  min: 12,
                  max: 22,
                  onChanged: (v) {
                    final h = v.round();
                    if (h != st.remindHour) change(() => st.remindHour = h);
                  },
                ),
              ),
            _switchCell(
              icon: AppIcons.checkCircle,
              color: _green,
              title: 'Fehlende Unterschriften',
              subtitle: 'Freitags eine Übersicht, bei wem noch Unterschriften fehlen.',
              value: st.remindUnsigned,
              onChanged: (v) => change(() => st.remindUnsigned = v),
            ),
            _switchCell(
              icon: AppIcons.update,
              color: _purple,
              title: 'Neue LIndy-Version',
              subtitle: 'Sobald ein Update da ist.',
              value: st.updatePush,
              onChanged: (v) => change(() => st.updatePush = v),
            ),
          ],
        ),
        CellGroup(
          header: 'Prüfen',
          footer: last == 0
              ? 'Noch nie im Hintergrund gelaufen.'
              : 'Zuletzt geprüft: ${when(last)}${err != null ? ' · Problem: $err' : ''}',
          children: [
            GlassCell(
              icon: AppIcons.bell,
              iconColor: _purple,
              title: 'Test-Benachrichtigung',
              chevron: true,
              onTap: () async {
                await _ensureAllowed();
                await LindyNative.testNotify();
              },
            ),
            GlassCell(
              icon: AppIcons.refresh,
              iconColor: _teal,
              title: 'Jetzt im Hintergrund prüfen',
              chevron: true,
              onTap: () async {
                await BgSync.push();
                await LindyNative.bgRunNow();
                if (!context.mounted) return;
                showToast(context, 'Läuft. In ein paar Sekunden steht hier das Ergebnis.');
                await Future.delayed(const Duration(seconds: 4));
                await _refresh();
              },
            ),
          ],
        ),
      ],
    );
  }
}

// ===================================================================
//  App-Sperre
// ===================================================================

class _LockPage extends StatefulWidget {
  const _LockPage();
  @override
  State<_LockPage> createState() => _LockPageState();
}

class _LockPageState extends State<_LockPage> {
  LockCaps? _caps;

  @override
  void initState() {
    super.initState();
    LindyNative.lockCaps().then((c) {
      if (!mounted) return;
      final st = SettingsScope.of(context);
      // sinnvolle Vorauswahl, solange die Sperre aus ist
      if (!st.appLock && !_available(c).contains(st.lockMode)) {
        st.update(() => st.lockMode = c.device ? 'device' : (c.bio ? 'bio' : 'pin'));
      }
      setState(() => _caps = c);
    });
  }

  List<String> _available(LockCaps c) => [if (c.bio) 'bio', if (c.device) 'device', 'pin'];

  Future<void> _choose(AppSettings st, String mode) async {
    if (mode == st.lockMode) return;
    if (!st.appLock) {
      st.update(() => st.lockMode = mode);
      return;
    }
    // Sperre ist an: erst mit der bisherigen Art bestaetigen
    if (!await verifyLock(context, st) || !mounted) return;
    if (await enableLock(context, st, mode) && mounted) showToast(context, 'Entsperren geändert');
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final c = _caps;
    final on = Theme.of(context).colorScheme.onSurface;
    Widget option(String mode, IconData icon, Color color, String title, String sub) {
      final sel = st.lockMode == mode;
      return GlassCell(
        icon: icon,
        iconColor: color,
        title: title,
        subtitle: sub,
        trailing: Icon(
          sel ? AppIcons.checkCircle : AppIcons.circle,
          size: 24,
          color: sel ? accent : on.withValues(alpha: 0.35),
        ),
        onTap: () => _choose(st, mode),
      );
    }

    return _Sub(
      title: 'App-Sperre',
      children: [
        CellGroup(
          footer:
              'LIndy fragt beim Öffnen und nach 30 Sekunden im Hintergrund. '
              'Eine eigene PIN liegt verschlüsselt im sicheren Speicher deines Handys.',
          children: [
            _switchCell(
              icon: AppIcons.lock,
              color: _blue,
              title: 'App-Sperre',
              subtitle: st.appLock ? 'An' : 'Aus',
              value: st.appLock,
              onChanged: (v) async {
                if (v) {
                  final ok = await enableLock(context, st, st.lockMode);
                  if (!ok && context.mounted) showToast(context, 'Nicht bestätigt, Sperre bleibt aus', error: true);
                } else if (await verifyLock(context, st)) {
                  await clearPin();
                  st.update(() => st.appLock = false);
                }
                if (mounted) setState(() {});
              },
            ),
          ],
        ),
        CellGroup(
          header: 'Entsperren mit',
          footer: c == null
              ? null
              : (!c.bio && !c.device
                    ? 'Auf deinem Handy ist weder eine Displaysperre noch Fingerabdruck oder Gesicht eingerichtet. '
                          'Richte sie in den Android-Einstellungen ein, dann kannst du sie hier wählen.'
                    : 'Es werden nur die Möglichkeiten angezeigt, die dein Handy kann und eingerichtet hat.'),
          children: [
            if (c == null)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: GlassSpinner()),
              )
            else ...[
              if (c.bio)
                option(
                  'bio',
                  AppIcons.fingerprint,
                  _green,
                  c.bioName,
                  'Schnell per ${c.bioName}. Deine LIndy-PIN ist der Notausgang.',
                ),
              if (c.device)
                option(
                  'device',
                  AppIcons.lock,
                  _blue,
                  'Handy-Sperre',
                  'Genau wie beim Entsperren deines Handys: ${c.bio ? '${c.bioName}, ' : ''}PIN, Muster oder Passwort.',
                ),
              option('pin', AppIcons.grid, _orange, 'LIndy-PIN', 'Eigene 4-stellige PIN nur für LIndy.'),
            ],
          ],
        ),
        if (st.appLock && st.lockMode != 'device')
          CellGroup(
            children: [
              GlassCell(
                icon: AppIcons.edit,
                iconColor: _orange,
                title: 'LIndy-PIN ändern',
                chevron: true,
                onTap: () async {
                  if (await verifyLock(context, st) && context.mounted) await setupLock(context, st);
                },
              ),
            ],
          ),
      ],
    );
  }
}

// ===================================================================
//  Updates
// ===================================================================

class _UpdatePage extends StatefulWidget {
  const _UpdatePage();
  @override
  State<_UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<_UpdatePage> {
  late final AppSettings _st = SettingsScope.of(context);
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return _Sub(
      title: 'Updates',
      children: [
        CellGroup(
          children: [
            GlassCell(
              icon: AppIcons.info,
              iconColor: _gray,
              title: 'Installiert: LIndy $kLindyVersion',
              subtitle: 'Build $kLindyBuild',
            ),
          ],
        ),
        CellGroup(
          children: [
            _switchCell(
              icon: AppIcons.bell,
              color: _purple,
              title: 'Push-Nachricht bei neuer Version',
              subtitle: 'Auch wenn LIndy gerade nicht offen ist.',
              value: _st.updatePush,
              onChanged: (v) {
                _st.update(() => _st.updatePush = v);
                BgSync.schedulePush();
                if (v) LindyNative.requestNotify();
                setState(() {});
              },
            ),
          ],
        ),
        GlassButton(
          label: 'Nach Updates suchen',
          icon: AppIcons.update,
          loading: _busy,
          onPressed: _busy
              ? null
              : () async {
                  setState(() => _busy = true);
                  await checkForUpdate(context, _st, manual: true);
                  if (mounted) setState(() => _busy = false);
                },
        ),
        const SizedBox(height: 12),
        Text(
          'Wichtig: Updates lassen sich nur über eine LIndy mit demselben Signatur-Schlüssel installieren. '
          'Das Build-Skript nutzt dafür ab jetzt immer den festen LIndy-Schlüssel.',
          style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.6)),
        ),
      ],
    );
  }
}

class _AboutPage extends StatelessWidget {
  final IndyApi api;
  const _AboutPage({required this.api});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    TextStyle body([double a = 0.85]) => TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: a));
    return _Sub(
      title: 'Über LIndy',
      children: [
        CellGroup(
          header: 'Was ist neu',
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < kChangelog.length; i++) ChangeBlock(entry: kChangelog[i], first: i == 0),
                ],
              ),
            ),
          ],
        ),
        CellGroup(
          header: 'Team',
          children: [
            GlassCell(
              icon: AppIcons.friends,
              iconColor: accent,
              title: 'Über uns',
              subtitle: 'Wer hinter LIndy steckt',
              chevron: true,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
            ),
          ],
        ),
        CellGroup(
          header: 'Info',
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LIndy ist ein inoffizieller, privater Client für das IndY-System '
                    'der Schule und nutzt dieselben Server wie die Original-App.',
                    style: body(),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Eintragsformat (vom Server akzeptiert): ${api.entryFormat ?? 'noch kein Eintrag gesendet'}',
                    style: body(0.6).copyWith(fontSize: 12.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _swatch(AppSettings st, int i) {
  final c = AppSettings.accents[i];
  final sel = st.accentMode == 0 && st.accentIndex == i;
  return Pressable(
    scale: 0.88,
    onTap: () => st.update(() {
      st.accentMode = 0;
      st.accentIndex = i;
    }),
    child: AnimatedScale(
      scale: sel ? 1.12 : 1,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutBack,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.lerp(c, Colors.white, 0.25)!, c],
          ),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: sel ? 3 : 0),
          boxShadow: sel ? [BoxShadow(color: c.withValues(alpha: 0.55), blurRadius: 14, spreadRadius: 1)] : null,
        ),
        child: sel ? Icon(AppIcons.check, size: 20, color: onAccent(c)) : null,
      ),
    ),
  );
}

/// Sync mit LIndy Web: an/aus, Stand, jetzt abgleichen, Passwort (falls beim Anmelden nicht gemerkt).
class _SyncSheet extends StatefulWidget {
  const _SyncSheet();
  @override
  State<_SyncSheet> createState() => _SyncSheetState();
}

class _SyncSheetState extends State<_SyncSheet> {
  bool _on = true, _creds = true, _busy = false;
  final _u = TextEditingController(), _p = TextEditingController();

  @override
  void initState() {
    super.initState();
    () async {
      final on = await WebSync.isOn(), c = await WebSync.hasCredentials();
      if (mounted)
        setState(() {
          _on = on;
          _creds = c;
        });
    }();
  }

  @override
  void dispose() {
    _u.dispose();
    _p.dispose();
    super.dispose();
  }

  Future<void> _now() async {
    setState(() => _busy = true);
    await WebSync.run();
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Noten, SA-Gewicht, eigene Aufgaben, erledigte Hausübungen und die Stamm-Woche sind in der App und auf '
          '${WebSync.base.replaceAll('https://', '').replaceAll('/', '')} gleich. Am Server liegen sie verschlüsselt, '
          'pro IndY-Konto. Pro Bereich gewinnt der neueste Stand.',
          style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.78)),
        ),
        const SizedBox(height: 12),
        GlassCell(
          title: 'Sync',
          subtitle: _on ? 'An' : 'Aus',
          trailing: GlassSwitch(
            value: _on,
            onChanged: (v) {
              setState(() => _on = v);
              WebSync.setOn(v);
            },
          ),
        ),
        ValueListenableBuilder<String>(
          valueListenable: WebSync.status,
          builder: (_, s, __) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(s.isEmpty ? 'Noch nicht abgeglichen' : s, style: TextStyle(color: on.withValues(alpha: 0.7))),
          ),
        ),
        if (!_creds) ...[
          Text(
            'Beim Anmelden war „Angemeldet bleiben“ aus. Für den Sync braucht LIndy deine IndY-Zugangsdaten einmal.',
            style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.75)),
          ),
          const SizedBox(height: 10),
          GlassField(hint: 'Benutzername', controller: _u, autocorrect: false),
          const SizedBox(height: 8),
          GlassField(hint: 'Passwort', controller: _p, obscure: true, autocorrect: false),
          const SizedBox(height: 10),
          GlassButton(
            label: 'Speichern',
            icon: AppIcons.check,
            onPressed: () async {
              if (_u.text.trim().isEmpty || _p.text.isEmpty) return;
              await WebSync.savePassword(_u.text.trim(), _p.text);
              if (mounted) setState(() => _creds = true);
            },
          ),
        ] else
          GlassButton(
            label: 'Jetzt abgleichen',
            icon: AppIcons.refresh,
            loading: _busy,
            onPressed: _on && !_busy ? _now : null,
          ),
      ],
    );
  }
}
