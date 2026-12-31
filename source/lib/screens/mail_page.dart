import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' hide Text;

import '../ai/lunara.dart';
import '../api/indy_api.dart' show weekdayNames;
import '../mail/gmail.dart';
import '../native.dart';
import 'attachments_page.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../i18n.dart';

String _two(int n) => n.toString().padLeft(2, '0');
String _time(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

/// "Heute", "Gestern", "Montag" (diese Woche) oder "Mo., 3.11.2026".
String _dayLabel(DateTime d) {
  final n = DateTime.now();
  final days = DateTime(n.year, n.month, n.day).difference(DateTime(d.year, d.month, d.day)).inDays;
  if (days <= 0) return 'Heute';
  if (days == 1) return 'Gestern';
  if (days < 7) return weekdayNames[d.weekday - 1];
  return '${weekdayNames[d.weekday - 1].substring(0, 2)}., ${d.day}.${d.month}.${d.year}';
}

/// Kurze Zeit rechts in der Zeile: heute Uhrzeit, sonst Datum.
String _shortDate(DateTime d) {
  final n = DateTime.now();
  if (d.year == n.year && d.month == n.month && d.day == n.day) return _time(d);
  return d.year == n.year ? '${d.day}.${d.month}.' : '${d.day}.${d.month}.${d.year % 100}';
}

/// Ruhige, feste Farbe je Absender (gleiche Adresse = gleiche Farbe).
Color _avatarColor(String mail, bool dark) {
  var h = 0;
  for (final c in mail.toLowerCase().codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return HSLColor.fromAHSL(1, (h % 360).toDouble(), 0.42, dark ? 0.42 : 0.52).toColor();
}

class _Avatar extends StatelessWidget {
  final MailSummary m;
  final double size;
  const _Avatar(this.m, {this.size = 42});
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final name = m.fromName.trim();
    final letter = name.isEmpty ? '?' : String.fromCharCode(name.runes.first).toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: _avatarColor(m.fromMail, dark), shape: BoxShape.circle),
      child: Text(
        letter,
        style: TextStyle(fontSize: size * 0.42, fontWeight: FontWeight.w700, color: Colors.white, height: 1),
      ),
    );
  }
}

/// E-Mail-Tab: Gmail-Posteingang (nur lesen), Anmeldung mit dem Google-Konto des Handys.
class MailPage extends StatefulWidget {
  final bool active; // Tab gerade sichtbar (erst dann anmelden/laden)
  const MailPage({super.key, required this.active});
  @override
  State<MailPage> createState() => _MailPageState();
}

class _MailPageState extends State<MailPage> {
  final _svc = MailService.instance;
  List<MailSummary> _mails = [];
  bool _started = false, _loading = false, _more = false, _signingIn = false, _needLogin = false;
  String? _err;
  DateTime? _loadedAt;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.active) _activate();
  }

  @override
  void didUpdateWidget(MailPage old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active) _activate();
  }

  /// Beim ersten Oeffnen anmelden und laden, spaeter nur auffrischen, wenn es laenger her ist.
  void _activate() {
    if (!_started) {
      _started = true;
      _start();
      return;
    }
    final at = _loadedAt;
    if (!_loading && !_needLogin && at != null && DateTime.now().difference(at).inMinutes >= 3) {
      _load(silent: true);
    }
  }

  /// Freigegeben (oder Testmodus) und eine Client-ID ist eingebaut.
  bool _isOpen(AppSettings st) => (kMailOpen || st.mailTest) && _svc.configured;

  /// Langer Druck auf "Noch nicht freigegeben": Testmodus fuer eingetragene Testnutzer.
  void _unlock() {
    final st = SettingsScope.of(context);
    if (!_svc.configured) {
      showToast(context, 'In dieser Version fehlt noch der Google-Zugang.', error: true);
      return;
    }
    Haptic.ok();
    st.update(() => st.mailTest = true);
    showToast(context, 'Testmodus an – nur für eingetragene Testnutzer');
    _start();
  }

  Future<void> _start() async {
    final st = SettingsScope.of(context);
    if (!_isOpen(st)) return;
    if (kAiFeatures) Lunara.load();
    final cached = await _svc.cached();
    if (!mounted) return;
    if (st.mailAccount.isEmpty) {
      setState(() => _needLogin = true);
      return;
    }
    setState(() {
      _mails = cached;
      _loading = true;
    });
    if (!await _svc.restore()) {
      if (mounted) {
        setState(() {
          _needLogin = true;
          _loading = false;
        });
      }
      return;
    }
    await _load();
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) setState(() => _loading = true);
    try {
      final l = await _svc.inbox();
      if (!mounted) return;
      setState(() {
        _mails = l;
        _err = null;
        _needLogin = false;
        _loadedAt = DateTime.now();
      });
    } on MailException catch (e) {
      if (!mounted) return;
      if (e.relogin) {
        setState(() => _needLogin = true);
      } else if (_mails.isEmpty) {
        setState(() => _err = e.message);
      } else {
        showToast(context, e.message, error: true);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadMore() async {
    if (_more) return;
    setState(() => _more = true);
    try {
      final l = await _svc.inbox(more: true);
      if (mounted) setState(() => _mails = [..._mails, ...l]);
    } on MailException catch (e) {
      if (mounted) showToast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _more = false);
    }
  }

  Future<void> _signIn() async {
    final st = SettingsScope.of(context);
    setState(() => _signingIn = true);
    try {
      final email = await _svc.signIn();
      st.update(() => st.mailAccount = email);
      Haptic.ok();
      if (!mounted) return;
      setState(() {
        _needLogin = false;
        _err = null;
      });
      await _load();
    } on MailException catch (e) {
      if (mounted) showToast(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _signingIn = false);
    }
  }

  void _open(MailSummary m) {
    Haptic.tap();
    showGlassSheet(context, _MailView(m));
  }

  void _summarizeInbox() {
    final unread = _mails.where((m) => m.unread).toList();
    showGlassSheet(
      context,
      _AiSummary(load: () => Lunara.summarizeInbox(unread.isEmpty ? _mails.take(10).toList() : unread)),
      title: 'Lunara · Überblick',
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final unread = _mails.where((m) => m.unread).length;
    final err = _err;

    Widget center(Widget c) => SliverToBoxAdapter(
      child: Constrained(
        maxWidth: 520,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
          child: Center(child: c),
        ),
      ),
    );

    final Widget body;
    if (!_isOpen(st)) {
      body = center(
        GestureDetector(
          onLongPress: _unlock,
          child: const _Hint(
            icon: AppIcons.mail,
            title: 'Noch nicht freigegeben',
            text:
                'Die Schule gibt LIndy gerade für eure Schul-Mails frei. Spätestens ab nächster Woche meldest du '
                'dich hier mit deiner Schul-Mail an und siehst deine Mails direkt in LIndy.',
          ),
        ),
      );
    } else if (_needLogin) {
      body = center(
        _Hint(
          icon: AppIcons.mailFill,
          title: 'Deine Mails in LIndy',
          text: 'Melde dich mit deinem Google-Konto an. LIndy holt deine Gmail-Mails direkt, ohne Browser.',
          footer:
              'Nur Lesezugriff: LIndy kann keine Mails senden, ändern oder löschen. '
              'Schul-Konto: Zeigt Google „Zugriff blockiert“, muss die Schule LIndy im Google-Admin freigeben.',
          action: GlassButton(
            label: 'Mit Google anmelden',
            icon: AppIcons.user,
            loading: _signingIn,
            onPressed: _signingIn ? null : _signIn,
          ),
        ),
      );
    } else if (_mails.isEmpty && _loading) {
      body = center(const GlassSpinner(radius: 15));
    } else if (_mails.isEmpty && err != null) {
      body = center(
        _Hint(
          icon: AppIcons.warn,
          title: 'Mails konnten nicht geladen werden',
          text: err,
          action: GlassChip(label: 'Nochmal versuchen', icon: AppIcons.refresh, onTap: _load),
        ),
      );
    } else if (_mails.isEmpty) {
      body = center(const _Hint(icon: AppIcons.mail, title: 'Posteingang leer', text: 'Keine E-Mails im Posteingang.'));
    } else {
      // nach Tagen gruppiert
      final rows = <Object>[];
      String? last;
      for (final m in _mails) {
        final d = _dayLabel(m.date);
        if (d != last) rows.add(d);
        last = d;
        rows.add(m);
      }
      body = SliverPadding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 0),
        sliver: SliverList.builder(
          itemCount: rows.length + 1,
          itemBuilder: (_, i) {
            if (i == rows.length) {
              return !_svc.hasMore
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Center(
                        child: _more
                            ? const GlassSpinner()
                            : GlassChip(label: 'Ältere laden', icon: AppIcons.down, onTap: _loadMore),
                      ),
                    );
            }
            final r = rows[i];
            if (r is String) return Constrained(maxWidth: 760, child: _DayHeader(r));
            return Constrained(
              maxWidth: 760,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Appear(
                  index: i,
                  child: _MailRow(r as MailSummary, onTap: () => _open(r)),
                ),
              ),
            );
          },
        ),
      );
    }

    return CustomScrollView(
      physics: skinPhysics(always: true),
      slivers: [
        if (_isOpen(st) && !_needLogin) glassRefresh(() => _load(silent: true)),
        SliverToBoxAdapter(
          child: Constrained(
            maxWidth: 760,
            child: ScreenHeader(
              title: 'E-Mail',
              subtitle: _needLogin || st.mailAccount.isEmpty
                  ? null
                  : (unread > 0 ? '$unread ungelesen · ${st.mailAccount}' : st.mailAccount),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_loading && _mails.isNotEmpty) ...[const GlassSpinner(radius: 10), const SizedBox(width: 8)],
                  if (Lunara.enabled && _mails.isNotEmpty && !_needLogin) ...[
                    GlassChip(label: 'Zusammenfassen', icon: AppIcons.sparkle, selected: true, onTap: _summarizeInbox),
                    const SizedBox(width: 6),
                  ],
                  // Anhaenge-Ablage: alle Anhaenge an einem Ort
                  if (!_needLogin && st.mailAccount.isNotEmpty)
                    GlassIconButton(
                      icon: AppIcons.attach,
                      size: 40,
                      onTap: () =>
                          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AttachmentsPage())),
                    ),
                ],
              ),
            ),
          ),
        ),
        body,
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  final IconData icon;
  final String title, text;
  final String? footer;
  final Widget? action;
  const _Hint({required this.icon, required this.title, required this.text, this.footer, this.action});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final f = footer;
    final a = action;
    return FrostCard(
      radius: 30,
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(color: accent.withValues(alpha: 0.16), shape: BoxShape.circle),
            child: Icon(icon, size: 30, color: accent),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.3),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, height: 1.35, color: on.withValues(alpha: 0.72)),
          ),
          if (a != null) ...[const SizedBox(height: 20), SizedBox(width: double.infinity, child: a)],
          if (f != null) ...[
            const SizedBox(height: 12),
            Text(
              f,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, height: 1.3, color: on.withValues(alpha: 0.55)),
            ),
          ],
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  final String label;
  const _DayHeader(this.label);
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final los = liquidOsOf(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
      child: Text(
        los && Los.skin != Skin.nothing ? label : label.toUpperCase(),
        style: los
            ? sectionStyle(Los.skin, on, dark)
            : TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, letterSpacing: 1.4, color: accent),
      ),
    );
  }
}

class _MailRow extends StatelessWidget {
  final MailSummary m;
  final VoidCallback onTap;
  const _MailRow(this.m, {required this.onTap});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final strong = m.unread ? FontWeight.w700 : FontWeight.w500;
    return Pressable(
      scale: 0.975,
      onTap: onTap,
      child: FrostCard(
        radius: 24,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(m),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          m.fromName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 16, fontWeight: strong),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _shortDate(m.date),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: m.unread ? FontWeight.w700 : FontWeight.w400,
                          color: m.unread ? accent : on.withValues(alpha: 0.55),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          m.subject.isEmpty ? '(kein Betreff)' : m.subject,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14.5, fontWeight: m.unread ? FontWeight.w600 : FontWeight.w400),
                        ),
                      ),
                      if (m.unread)
                        Container(
                          width: 9,
                          height: 9,
                          margin: const EdgeInsets.only(left: 8),
                          decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  if (m.snippet.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      m.snippet,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.6)),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Geoeffnete Mail im Fenster.
class _MailView extends StatefulWidget {
  final MailSummary head;
  const _MailView(this.head);
  @override
  State<_MailView> createState() => _MailViewState();
}

class _MailViewState extends State<_MailView> {
  late final Future<MailMessage> _msg = MailService.instance.message(widget.head.id);
  Future<String>? _ai;

  String get _gmailUrl {
    final st = SettingsScope.of(context);
    final who = Uri.encodeQueryComponent(st.mailAccount);
    final t = widget.head.threadId.isEmpty ? widget.head.id : widget.head.threadId;
    return 'https://mail.google.com/mail/u/?authuser=$who#all/$t';
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final h = widget.head;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          h.subject.isEmpty ? '(kein Betreff)' : h.subject,
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, letterSpacing: -0.3, height: 1.2),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _Avatar(h, size: 38),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    h.fromName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    h.fromMail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${_dayLabel(h.date)}\n${_time(h.date)}',
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 12.5, height: 1.3, color: on.withValues(alpha: 0.6)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Hairline(indent: 0),
        const SizedBox(height: 14),
        FutureBuilder<MailMessage>(
          future: _msg,
          builder: (context, snap) {
            final m = snap.data;
            if (snap.hasError) {
              final e = snap.error;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  e is MailException ? e.message : 'Mail konnte nicht geladen werden.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: on.withValues(alpha: 0.7)),
                ),
              );
            }
            if (m == null) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 30),
                child: Center(child: GlassSpinner()),
              );
            }
            final ai = _ai;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (Lunara.enabled) ...[
                  if (ai == null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GlassChip(
                        label: 'Mit Lunara zusammenfassen',
                        icon: AppIcons.sparkle,
                        onTap: () => setState(() => _ai = Lunara.summarizeMail(m)),
                      ),
                    )
                  else
                    _AiSummary(future: ai),
                  const SizedBox(height: 14),
                ],
                _LinkText(m.text.isEmpty ? '(Diese Mail hat keinen Text.)' : m.text),
                if (m.attachments.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  for (final (name, size) in m.attachments)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Icon(AppIcons.attach, size: 17, color: on.withValues(alpha: 0.6)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          Text(_size(size), style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.55))),
                        ],
                      ),
                    ),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        GlassButton(
          label: 'In Gmail öffnen',
          icon: AppIcons.external,
          filled: false,
          height: 52,
          onPressed: () => LindyNative.openUrl(_gmailUrl),
        ),
      ],
    );
  }

  static String _size(int b) => b >= 1 << 20 ? '${(b / (1 << 20)).toStringAsFixed(1)} MB' : '${(b / 1024).ceil()} KB';
}

/// KI-Zusammenfassung (Lunara). Entweder fertiges [future] oder [load] beim Oeffnen.
class _AiSummary extends StatefulWidget {
  final Future<String>? future;
  final Future<String> Function()? load;
  const _AiSummary({this.future, this.load});
  @override
  State<_AiSummary> createState() => _AiSummaryState();
}

class _AiSummaryState extends State<_AiSummary> {
  late final Future<String> _f = widget.future ?? widget.load!();
  @override
  Widget build(BuildContext context) {
    return FrostCard(
      radius: 20,
      tint: accent,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: FutureBuilder<String>(
        future: _f,
        builder: (context, s) {
          final fg = onAccent(accent);
          if (s.hasError) {
            return Text('${s.error}', style: TextStyle(color: fg));
          }
          final t = s.data;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(AppIcons.sparkle, size: 16, color: fg),
                  const SizedBox(width: 6),
                  Text(
                    'Lunara',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: fg),
                  ),
                  if (t == null) ...[const SizedBox(width: 10), GlassSpinner(radius: 8, color: fg)],
                ],
              ),
              if (t != null) ...[
                const SizedBox(height: 6),
                Text(t, style: TextStyle(fontSize: 14.5, height: 1.35, color: fg)),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Mail-Text mit antippbaren Links (Markierung `\u0001Text\u0002URL\u0003` aus gmail.dart).
class _LinkText extends StatefulWidget {
  final String text;
  const _LinkText(this.text);
  @override
  State<_LinkText> createState() => _LinkTextState();
}

class _LinkTextState extends State<_LinkText> {
  final _taps = <TapGestureRecognizer>[];

  @override
  void dispose() {
    for (final t in _taps) {
      t.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    for (final t in _taps) {
      t.dispose();
    }
    _taps.clear();
    final spans = <InlineSpan>[];
    final re = RegExp('\u0001([^\u0002]*)\u0002([^\u0003]*)\u0003');
    var pos = 0;
    for (final m in re.allMatches(widget.text)) {
      if (m.start > pos) spans.add(TextSpan(text: widget.text.substring(pos, m.start)));
      final url = m[2]!;
      final tap = TapGestureRecognizer()..onTap = () => LindyNative.openUrl(url);
      _taps.add(tap);
      spans.add(
        TextSpan(
          text: m[1]!.isEmpty ? url : m[1],
          recognizer: tap,
          style: TextStyle(color: accent, decoration: TextDecoration.underline, decorationColor: accent),
        ),
      );
      pos = m.end;
    }
    if (pos < widget.text.length) spans.add(TextSpan(text: widget.text.substring(pos)));
    return Text.rich(TextSpan(children: spans), style: const TextStyle(fontSize: 15.5, height: 1.45));
  }
}
