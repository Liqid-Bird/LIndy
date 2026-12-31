import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:shared_preferences/shared_preferences.dart';

import '../api/indy_api.dart';
import '../background.dart';
import '../fun/streak.dart';
import '../fun/export_pdf.dart';
import '../fun/insights.dart';
import '../fun/wrapped.dart';
import '../profile/achievements.dart';
import '../profile/challenges.dart';
import '../profile/profile_canvas.dart';
import '../profile/profile_editor.dart';
import '../profile/profile_model.dart';
import '../profile/stats.dart';
import '../editor/avatar_pick.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../widget_sync.dart';
import 'pickers.dart';
import 'settings_page.dart';
import '../i18n.dart';
import 'indy_stats_page.dart';

class ProfilePage extends StatefulWidget {
  final IndyApi api;
  final VoidCallback onLogout;
  const ProfilePage({super.key, required this.api, required this.onLogout});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? _me, _stats;
  String? _meErr, _missingErr;
  List<dynamic>? _missing;
  Map<String, String> _names = {};
  bool _statsLoading = false;

  @override
  void initState() {
    super.initState();
    wrappedRequest.addListener(_onWrappedRequest);
    _loadMe();
    _loadMissing();
    _loadStats();
  }

  @override
  void dispose() {
    wrappedRequest.removeListener(_onWrappedRequest);
    super.dispose();
  }

  // Wrapped von aussen (Hinweis beim Schulschluss, Benachrichtigung): oeffnen, sobald die Statistik da ist
  bool _wantWrapped = false;
  void _onWrappedRequest() {
    _wantWrapped = true;
    _maybeOpenWrapped();
  }

  void _maybeOpenWrapped() {
    if (!_wantWrapped || !mounted || _stats == null) return;
    _wantWrapped = false;
    _openWrapped();
  }

  Future<void> _loadMe() async {
    try {
      final m = await widget.api.student();
      if (mounted) {
        setState(() {
          _me = m;
          _meErr = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _meErr = errorText(e));
    }
  }

  Future<void> _loadMissing() async {
    try {
      final m = await widget.api.missing();
      if (mounted) {
        setState(() {
          _missing = m;
          _missingErr = null;
        });
        _checkAchievements();
      }
    } catch (e) {
      if (mounted) setState(() => _missingErr = errorText(e));
    }
  }

  /// Statistik aus dem Zwischenspeicher zeigen, hoechstens alle 6 Stunden neu berechnen.
  Future<void> _loadStats({bool force = false}) async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString('stats');
    if (raw != null && _stats == null) {
      try {
        _stats = (jsonDecode(raw) as Map).cast<String, dynamic>();
      } catch (_) {}
      if (mounted) setState(() {});
    }
    // Lehrernamen merken: das Angebot dieser Woche kennt nicht alle Lehrer
    try {
      final cached = p.getString('teacherNames');
      if (cached != null) _names = {..._names, ...(jsonDecode(cached) as Map).cast<String, String>()};
    } catch (_) {}
    try {
      final fresh = {for (final r in teacherRows(await widget.api.offers())) r.tid: r.name};
      _names = {..._names, ...fresh};
      await p.setString('teacherNames', jsonEncode(_names));
    } catch (_) {}
    final ts = (_stats?['ts'] as num?)?.toInt();
    final age = ts == null ? (1 << 40) : DateTime.now().millisecondsSinceEpoch - ts;
    // Alte Berechnung (vor v2) oder unvollstaendig geladen: neu rechnen
    final stale = (_stats?['v'] as num?) != 6 || ((_stats?['failed'] as num?) ?? 0) > 0;
    if (!force && !stale && age < 6 * 3600 * 1000) {
      if (mounted) setState(() {});
      _checkAchievements();
      _maybeOpenWrapped();
      return;
    }
    if (mounted) setState(() => _statsLoading = true);
    try {
      final s = await widget.api.computeStats();
      _stats = s;
      await p.setString('stats', jsonEncode(s));
      if (mounted) WidgetSync.refresh(widget.api, SettingsScope.of(context), force: true);
    } catch (e) {
      if (mounted && force) showToast(context, errorText(e), error: true);
    }
    if (mounted) setState(() => _statsLoading = false);
    _checkAchievements();
    _maybeOpenWrapped();
  }

  // ---------------- Erfolge ----------------

  List<Achievement>? _achCache;
  int? _achKey;

  List<Achievement> _achievements(PLayout layout) {
    final key = Object.hash(identityHashCode(_stats), _missing?.length, _names.length, identityHashCode(layout));
    final c = _achCache;
    if (c != null && key == _achKey) return c;
    _achKey = key;
    return _achCache = computeAchievements(stats: _stats, missing: _missing?.length, names: _names, layout: layout);
  }

  /// Neue Erfolge melden, sobald vollstaendige Zahlen da sind.
  void _checkAchievements() {
    if (!mounted) return;
    // Text fuer die Freitags-Erinnerung (offene Unterschriften) aktuell halten
    if (_stats != null && !_statsLoading) BgSync.updateUnsigned(_stats, _names);
    if (_stats == null || _statsLoading || _failed > 0) return;
    if (_missing == null && _missingErr == null) return;
    announceAchievements(context, _achievements(SettingsScope.of(context).savedProfileLayout));
  }

  // ---------------- Challenges und Wrapped ----------------

  List<ChallengeState>? _chCache;
  int? _chKey;
  int _chTotal = 0;

  List<ChallengeState> _challenges() {
    final key = Object.hash(identityHashCode(_stats), weekKey(DateTime.now()));
    final c = _chCache;
    if (c != null && key == _chKey) return c;
    _chKey = key;
    final log = logOf(_stats);
    _chTotal = challengeTotals(log).$1;
    return _chCache = challengeStates(log, mondayOf(DateTime.now()));
  }

  void _openWrapped() {
    final st = SettingsScope.of(context);
    final first = _me?['firstname'];
    final data = WrappedData.from(
      _stats,
      _names,
      _achievements(st.savedProfileLayout),
      first is String && first.isNotEmpty ? first : null,
    );
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, __, ___) => WrappedPage(data: data),
        transitionsBuilder: (_, a, __, child) => GlassFade(
          opacity: a,
          child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(a), child: child),
        ),
      ),
    );
  }

  /// 4.3.0: Meine IndY-Statistik (Torten, Tabelle, PDF) wie in LIndy Web.
  void _openIndyStats() => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => IndyStatsPage(stats: _stats, names: _names, exportPdf: _exportPdf),
    ),
  );

  void _openAchievements() => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => AchievementsPage(list: _achievements(SettingsScope.of(context).savedProfileLayout)),
    ),
  );

  void _openSettings() => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => SettingsPage(
        api: widget.api,
        onLogout: widget.onLogout,
        onProfileEditor: _openEditor,
        onExportPdf: _exportPdf,
      ),
    ),
  );

  Future<String> _exportPdf() {
    final m = _me;
    final name = m == null ? null : '${m['firstname'] ?? ''} ${m['lastname'] ?? ''}'.trim();
    return buildReportPdf(
      stats: _stats,
      names: _names,
      missing: _missing,
      student: name == null || name.isEmpty ? null : name,
      className: m?['class'] == null ? null : '${m!['class']}',
    );
  }

  void _openEditor() {
    final st = SettingsScope.of(context);
    if (st.plain) return; // LiquidOS/OG: kein Profil-Editor (nur im Standard-Design)
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => ProfileEditor(initial: st.profileLayout, builtIn: _builtIn, achievements: _achievements),
          ),
        )
        .then((_) => _checkAchievements());
  }

  String _ini(Map<String, dynamic> m) {
    String f(String k) => ('${m[k] ?? ''}').isEmpty ? '' : '${m[k]}'[0];
    return (f('firstname') + f('lastname')).toUpperCase();
  }

  int get _hours => (_stats?['hours'] as num?)?.toInt() ?? 0;
  int get _signed => (_stats?['signed'] as num?)?.toInt() ?? 0;
  int get _due => (_stats?['due'] as num?)?.toInt() ?? _hours;
  int get _pending => (_stats?['pending'] as num?)?.toInt() ?? 0;
  int get _tabsent => (_stats?['tabsent'] as num?)?.toInt() ?? 0;
  int get _kvDone => (_stats?['kvDone'] as num?)?.toInt() ?? 0;
  int get _streak => signStreak((_stats?['log'] as List?) ?? const [], DateTime.now());
  int get _failed => (_stats?['failed'] as num?)?.toInt() ?? 0;

  String get _favorite {
    final t = (_stats?['teachers'] as Map?)?.cast<String, dynamic>();
    if (t == null || t.isEmpty) return _statsLoading ? 'wird berechnet …' : '–';
    final top = t.entries.reduce((a, b) => (a.value as num) >= (b.value as num) ? a : b);
    final name = _names[top.key];
    return '${top.key}${name != null ? ' · $name' : ''} (${top.value}×)';
  }

  void _showMissing() {
    final list = _missing;
    final err = _missingErr;
    showGlassSheet(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (err != null)
            Text(err)
          else if (list == null)
            const Center(
              child: Padding(padding: EdgeInsets.all(20), child: GlassSpinner()),
            )
          else if (list.isEmpty)
            Row(
              children: [
                const Icon(AppIcons.checkCircle, color: Color(0xFF34C759)),
                const SizedBox(width: 10),
                const Expanded(child: Text('Keine Fehlstunden. Hurra! :^)')),
              ],
            )
          else
            for (var i = 0; i < list.length; i++) ...[
              if (i > 0) const Hairline(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(list[i] is Map ? (list[i] as Map).values.join(' · ') : '${list[i]}'),
              ),
            ],
        ],
      ),
      title: 'Fehlstunden',
    );
  }

  Widget _avatar(AppSettings st, Map<String, dynamic> m) {
    final path = st.avatarPath;
    final ini = Center(
      child: Text(
        _ini(m),
        style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: onAccent(accent)),
      ),
    );
    return Pressable(
      onTap: st.ogMode ? null : () => avatarActions(context),
      child: Stack(
        children: [
          Container(
            width: 128,
            height: 128,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color.lerp(accent, Colors.white, 0.65)!, accent, Color.lerp(accent, Colors.black, 0.3)!],
              ),
              boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 30, spreadRadius: 1)],
            ),
            child: ClipOval(
              child: ColoredBox(
                color: accent,
                child: path != null
                    ? Image.file(
                        File(path),
                        width: 120,
                        height: 120,
                        cacheWidth: 720,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => ini,
                      )
                    : ini,
              ),
            ),
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 1.5),
              ),
              child: const Icon(AppIcons.camera, size: 17, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- Inhalte der eingebauten Profil-Elemente ----------------

  Widget _nameContent() {
    final m = _me;
    final err = _meErr;
    if (m != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${m['firstname']} ${m['lastname']}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: -0.6),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: ShapeDecoration(
              color: accent.withValues(alpha: 0.22),
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: accent.withValues(alpha: 0.8)),
              ),
            ),
            child: Text('${m['class']}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          ),
        ],
      );
    }
    if (err != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(err, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          GlassChip(label: 'Nochmal versuchen', icon: AppIcons.refresh, onTap: _loadMe),
        ],
      );
    }
    return const GlassSpinner(radius: 13);
  }

  Widget _hoursContent(Color on) {
    final has = _stats != null;
    final open = (_due - _signed).clamp(0, 1 << 30);
    final notes = <String>[
      if (open > 0) '$open noch nicht abgezeichnet',
      if (_pending > 0) '$_pending von heute',
      if (_tabsent > 0) '$_tabsent Lehrer abwesend',
      if (_kvDone > 0) '$_kvDone vom KV erledigt',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        has
            ? CountUp(
                value: _hours,
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800, letterSpacing: -1),
              )
            : const Text('–', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800)),
        Text('IndY-Stunden im Schuljahr', style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7))),
        if (has)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              'davon $_signed abgezeichnet',
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
            ),
          ),
        if (has && notes.isNotEmpty)
          Text(
            notes.join(' · '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.5, color: on.withValues(alpha: 0.65)),
          ),
        if (has && _streak > 0)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              '${liquidOsOf(context) ? '' : '🔥 '}$_streak ${_streak == 1 ? 'Woche' : 'Wochen'} in Folge alles abgezeichnet',
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: Color(0xFFFF9F0A)),
            ),
          ),
        if (has && _failed > 0)
          Text(
            'Unvollständig: $_failed Tage nicht geladen',
            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFFFF9F0A)),
          ),
      ],
    );
  }

  Widget _ringContent(Color on) {
    final has = _stats != null;
    // Quote nur ueber Stunden, die schon abgezeichnet sein koennen
    final ratio = _due == 0 ? 0.0 : (_signed / _due).clamp(0.0, 1.0);
    return RingProgress(
      value: ratio,
      size: 104,
      stroke: 11,
      child: has
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CountUp(
                  value: (ratio * 100).round(),
                  suffix: '%',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                Text('abgezeichnet', style: TextStyle(fontSize: 10.5, color: on.withValues(alpha: 0.65))),
              ],
            )
          : const GlassSpinner(radius: 10),
    );
  }

  /// Inhalt eines eingebauten Elements in seiner natuerlichen Groesse (siehe kindInfo).
  Widget _builtIn(BuildContext context, PItem item) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final missing = _missing;
    switch (item.kind) {
      case 'avatar':
        final m = _me;
        if (m != null) return Center(child: _avatar(st, m));
        return Center(
          child: Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(shape: BoxShape.circle, color: accent.withValues(alpha: 0.35)),
            child: Center(
              child: _meErr != null
                  ? Icon(AppIcons.user, size: 48, color: onAccent(accent))
                  : const GlassSpinner(radius: 12),
            ),
          ),
        );
      case 'name':
        return Center(child: _nameContent());
      case 'settings':
        return Center(
          child: GlassIconButton(icon: AppIcons.settings, onTap: _openSettings),
        );
      case 'editbtn':
        return Center(
          child: GlassIconButton(icon: AppIcons.edit, onTap: _openEditor),
        );
      case 'refresh':
        return Center(
          child: _statsLoading
              ? const GlassSpinner(radius: 10)
              : GlassIconButton(icon: AppIcons.refresh, size: 38, onTap: () => _loadStats(force: true)),
        );
      case 'ring':
        return Center(
          child: Pressable(onTap: _openIndyStats, child: _ringContent(on)),
        );
      case 'hours':
        return Align(
          alignment: Alignment.centerLeft,
          child: Pressable(onTap: _openIndyStats, child: _hoursContent(on)),
        );
      case 'favorite':
        return Center(
          child: GlassCell(
            icon: AppIcons.star,
            iconColor: const Color(0xFFFF9F0A),
            title: 'Lieblingslehrer',
            subtitle: _favorite,
          ),
        );
      case 'missing':
        return Center(
          child: GlassCell(
            icon: AppIcons.absent,
            iconColor: const Color(0xFFFF453A),
            title: 'Fehlstunden',
            trailing: missing != null
                ? CountUp(
                    value: missing.length,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  )
                : (_missingErr != null ? const Text('–') : const GlassSpinner(radius: 9)),
            chevron: true,
            onTap: _showMissing,
          ),
        );
      case 'stat':
        return StatView(
          item: item,
          data: StatData(stats: _stats, missing: missing?.length, names: _names),
        );
      case 'challenges':
        final ch = _challenges();
        return Center(
          child: ChallengeCard(states: ch, total: _chTotal),
        );
      case 'wrapped':
        // nur zum Schulschluss (ab dem letzten Schultag in NOE bis Ende August)
        if (!wrappedAvailable()) return const SizedBox.shrink();
        return Center(
          child: WrappedCard(onTap: _openWrapped, season: seasonLabel()),
        );
      case 'trophies':
        return Center(
          child: TrophyCard(list: _achievements(st.savedProfileLayout), onTap: _openAchievements),
        );
      case 'badge':
        final id = '${item.p['a'] ?? ''}';
        Achievement? a;
        for (final x in _achievements(st.savedProfileLayout)) {
          if (x.id == id) a = x;
        }
        final shown = a;
        return Center(
          child: Pressable(
            onTap: _openAchievements,
            child: AchievementBadge(a: shown, showTitle: item.p['title'] != false),
          ),
        );
      case 'legend':
        return Center(
          child: GlassCell(
            icon: AppIcons.palette,
            iconColor: const Color(0xFFAF52DE),
            title: 'Legende',
            subtitle: 'Was die Kalenderfarben bedeuten',
            chevron: true,
            onTap: () => showGlassSheet(context, const LegendList(), title: 'Legende'),
          ),
        );
    }
    return const SizedBox.shrink();
  }

  // ---------------- Profil der System-Designs (LiquidOS, One UI, Nothing, HyperOS) ----------------
  // Jedes System bekommt seinen eigenen Aufbau: iOS wie die Apple-ID-Seite, One UI wie das
  // Samsung-Konto mit Health-Kacheln, HyperOS mit bunter Kopfkarte und Kontrollzentrum-Kacheln,
  // Nothing als Widget-Brett aus Kreis, Pillen und Quadraten.

  Widget _photo(AppSettings st, double size, {Color? ring}) {
    final m = _me;
    final path = st.avatarPath;
    final ini = Center(
      child: Text(
        m == null ? '' : _ini(m),
        style: TextStyle(fontSize: size * 0.36, fontWeight: FontWeight.w700, color: onAccent(accent)),
      ),
    );
    return Pressable(
      onTap: () => avatarActions(context),
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(ring == null ? 0 : 3),
        decoration: BoxDecoration(shape: BoxShape.circle, color: ring),
        child: ClipOval(
          child: ColoredBox(
            color: accent,
            child: path != null
                ? Image.file(File(path), fit: BoxFit.cover, cacheWidth: 480, errorBuilder: (_, __, ___) => ini)
                : ini,
          ),
        ),
      ),
    );
  }

  String get _fullName => _me == null ? (_meErr != null ? 'Profil' : '…') : '${_me!['firstname']} ${_me!['lastname']}';
  String get _cls => _me == null ? '' : '${_me!['class']}';
  double get _ratio => _due == 0 ? 0.0 : (_signed / _due).clamp(0.0, 1.0);
  int get _trophies => _achievements(SettingsScope.of(context).savedProfileLayout).where((a) => a.unlocked).length;

  Widget _skinProfile(BuildContext context, AppSettings st) {
    final on = Theme.of(context).colorScheme.onSurface;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final has = _stats != null;
    final miss = _missing?.length;
    final gear = GlassIconButton(icon: AppIcons.settings, onTap: _openSettings);
    final body = switch (st.skin) {
      Skin.oneui => _oneUiProfile(on, has, miss),
      Skin.hyper => _hyperProfile(on, dark, has, miss),
      Skin.nothing => _nothingProfile(on, dark, has, miss),
      Skin.ios => _iosProfile(on, has, miss),
    };
    return DropRefresh(
      onRefresh: () => _loadStats(force: true),
      child: ListView(
        physics: skinPhysics(always: true),
        padding: const EdgeInsets.only(bottom: 130),
        children: [
          ScreenHeader(title: 'Profil', trailing: gear),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: body),
        ],
      ),
    );
  }

  List<Widget> _cells(bool hyper) => [
    GlassCell(
      icon: AppIcons.absent,
      iconColor: const Color(0xFFFF453A),
      title: 'Fehlstunden',
      trailing: Text(
        _missing?.length.toString() ?? '–',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      chevron: true,
      onTap: _showMissing,
    ),
    GlassCell(icon: AppIcons.star, iconColor: const Color(0xFFFF9F0A), title: 'Lieblingslehrer', subtitle: _favorite),
    GlassCell(
      icon: AppIcons.trophy,
      iconColor: const Color(0xFFFFCC00),
      title: 'Erfolge',
      subtitle: '$_trophies freigeschaltet',
      chevron: true,
      onTap: _openAchievements,
    ),
    GlassCell(
      icon: AppIcons.palette,
      iconColor: const Color(0xFFAF52DE),
      title: 'Legende',
      subtitle: 'Was die Kalenderfarben bedeuten',
      chevron: true,
      onTap: () => showGlassSheet(context, const LegendList(), title: 'Legende'),
    ),
    GlassCell(
      icon: AppIcons.target,
      iconColor: const Color(0xFF2CAFFE),
      title: 'Meine IndY-Statistik',
      subtitle: 'Einträge nach Typ und Fach, Bericht als PDF',
      chevron: true,
      onTap: _openIndyStats,
    ),
  ];

  // iOS: wie die Apple-ID-Seite – Foto mittig, Name, darunter Ring-Karte (Aktivitaet) und Liste
  Widget _iosProfile(Color on, bool has, int? miss) {
    final st = SettingsScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Center(child: _photo(st, 104)),
        const SizedBox(height: 12),
        Text(
          _fullName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: uf('InterDisplay'),
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        if (_cls.isNotEmpty)
          Text(
            'Klasse $_cls',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: on.withValues(alpha: 0.55)),
          ),
        const SizedBox(height: 18),
        FrostCard(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              RingProgress(
                value: _ratio,
                size: 92,
                stroke: 11,
                child: Text(
                  has ? '${(_ratio * 100).round()}%' : '–',
                  style: TextStyle(fontFamily: uf('InterDisplay'), fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(child: _hoursContent(on)),
            ],
          ),
        ),
        const SizedBox(height: 22),
        CellGroup(children: _cells(false)),
      ],
    );
  }

  // One UI: Samsung-Konto-Karte oben, darunter zwei Health-Kacheln mit grossen Zahlen
  Widget _oneUiProfile(Color on, bool has, int? miss) {
    final st = SettingsScope.of(context);
    Widget tile(String label, String value, Widget foot) => Expanded(
      child: FrostCard(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: uf('SamsungOne'),
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: on.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(fontFamily: uf('SamsungOne'), fontSize: 34, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            foot,
          ],
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FrostCard(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Row(
            children: [
              _photo(st, 62),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontFamily: uf('SamsungOne'), fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      _cls.isEmpty ? 'IndY-Konto' : 'Klasse $_cls · IndY-Konto',
                      style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.6)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            tile('Abgezeichnet', has ? '${(_ratio * 100).round()}%' : '–', _Bar(value: _ratio)),
            const SizedBox(width: 12),
            tile(
              'IndY-Stunden',
              has ? '$_hours' : '–',
              Text(
                has ? 'davon $_signed abgezeichnet' : ' ',
                style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.6)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        CellGroup(header: 'Mehr', children: _cells(false)),
      ],
    );
  }

  // HyperOS: bunte Kopfkarte (wie "Mein Geraet") und farbige Kontrollzentrum-Kacheln
  Widget _hyperProfile(Color on, bool dark, bool has, int? miss) {
    final st = SettingsScope.of(context);
    Widget tile(Color c, IconData icon, String value, String label, VoidCallback? tap, {double? fill}) => Expanded(
      child: Pressable(
        scale: 0.95,
        onTap: tap,
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(26),
          child: Container(
            height: 118,
            color: c,
            child: Stack(
              children: [
                // Fuellstand wie die Regler im Kontrollzentrum
                if (fill != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: fill.clamp(0.0, 1.0),
                      widthFactor: 1,
                      child: ColoredBox(color: Colors.white.withValues(alpha: 0.22)),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icon, color: Colors.white, size: 24),
                      const Spacer(),
                      Text(
                        value,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.85)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRSuperellipse(
          borderRadius: BorderRadius.circular(28),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF3482FF), Color(0xFF8A5CFF), Color(0xFFFF6F91)],
              ),
            ),
            child: Row(
              children: [
                _photo(st, 72, ring: Colors.white.withValues(alpha: 0.6)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                      if (_cls.isNotEmpty)
                        Text(
                          'Klasse $_cls',
                          style: TextStyle(fontSize: 15, color: Colors.white.withValues(alpha: 0.85)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            tile(const Color(0xFF3482FF), AppIcons.clock, has ? '$_hours' : '–', 'IndY-Stunden', null),
            const SizedBox(width: 12),
            tile(
              const Color(0xFF34C759),
              AppIcons.check,
              has ? '${(_ratio * 100).round()}%' : '–',
              'abgezeichnet',
              null,
              fill: _ratio,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            tile(const Color(0xFFFF8A3D), AppIcons.absent, miss?.toString() ?? '–', 'Fehlstunden', _showMissing),
            const SizedBox(width: 12),
            tile(const Color(0xFF8A5CFF), AppIcons.trophy, '$_trophies', 'Erfolge', _openAchievements),
          ],
        ),
        const SizedBox(height: 22),
        CellGroup(children: [_cells(true)[1], _cells(true)[3], _cells(true)[4]]),
      ],
    );
  }

  // Nothing: Widget-Brett – Kreis mit Quote und Glyph-Punktring, schwarzes Quadrat, Pillen mit
  // Haarlinie; genau ein roter Punkt (die IndY-Stunden laufen)
  Widget _nothingProfile(Color on, bool dark, bool has, int? miss) {
    final st = SettingsScope.of(context);
    final ink = dark ? Colors.white : Colors.black;
    final paper = Los.card(dark, st.oled);
    final line = BorderSide(color: Los.hairline(dark));
    final mono = TextStyle(fontFamily: uf('GeistMono'), fontSize: 11, letterSpacing: 1);
    Widget pill(Color bg, Color fg, String big, String small, VoidCallback? tap, {bool live = false}) => Pressable(
      scale: 0.97,
      onTap: tap,
      child: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: ShapeDecoration(
          color: bg,
          shape: StadiumBorder(side: line),
        ),
        child: Row(
          children: [
            if (live) ...[
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(color: nothingRed, shape: BoxShape.circle),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(small.toUpperCase(), style: mono.copyWith(color: fg.withValues(alpha: 0.7))),
            ),
            SizedBox(height: 30, child: DotText(big, size: 30, color: fg)),
          ],
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _photo(st, 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 26, child: DotText(_fullName, size: 26, color: on)),
                  if (_cls.isNotEmpty) Text('KLASSE $_cls', style: mono.copyWith(color: on.withValues(alpha: 0.6))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, c) {
            final d = (c.maxWidth - 12) / 2;
            return Row(
              children: [
                // Kreis: Quote in Punktmatrix
                Container(
                  width: d,
                  height: d,
                  decoration: BoxDecoration(color: paper, shape: BoxShape.circle, border: Border.fromBorderSide(line)),
                  child: CustomPaint(
                    painter: _DotRing(has ? _ratio : 0, ink),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: d * 0.3,
                          child: DotText(has ? '${(_ratio * 100).round()}%' : '--', size: d * 0.3, color: ink),
                        ),
                        const SizedBox(height: 6),
                        Text('ABGEZEICHNET', style: mono.copyWith(color: ink.withValues(alpha: 0.6))),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Quadrat: Fehlstunden
                Pressable(
                  scale: 0.96,
                  onTap: _showMissing,
                  child: Container(
                    width: d,
                    height: d,
                    padding: const EdgeInsets.all(16),
                    decoration: ShapeDecoration(
                      color: dark ? const Color(0xFF1C1C1C) : Colors.black,
                      shape: RoundedSuperellipseBorder(
                        borderRadius: BorderRadius.circular(24),
                        side: dark ? line : BorderSide.none,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('FEHLSTUNDEN', style: mono.copyWith(color: Colors.white70)),
                        const Spacer(),
                        SizedBox(
                          height: d * 0.34,
                          child: DotText(miss?.toString() ?? '--', size: d * 0.34, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        pill(paper, ink, has ? '$_hours' : '--', 'IndY-Stunden', null, live: true),
        const SizedBox(height: 12),
        pill(paper, ink, '$_trophies', 'Erfolge', _openAchievements),
        const SizedBox(height: 12),
        pill(paper, ink, _favorite.split(' ').first, 'Lieblingslehrer', null),
        const SizedBox(height: 12),
        pill(paper, ink, 'i', 'Legende', () => showGlassSheet(context, const LegendList(), title: 'Legende')),
        const SizedBox(height: 12),
        pill(paper, ink, '%', 'Meine IndY-Statistik', _openIndyStats),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    // System-Designs: eigener Aufbau statt Profil-Leinwand (die gibt es nur im Standard-Design)
    if (st.liquidOs) return _skinProfile(context, st);
    final layout = st.profileLayout;
    return LayoutBuilder(
      builder: (context, cons) {
        final w = math.min(cons.maxWidth, 560.0);
        final s = w / kCanvasUnits;
        return GestureDetector(
          // Lange druecken auf eine freie Stelle oeffnet den Profil-Editor
          onLongPress: st.plain
              ? null
              : () {
                  Haptic.ok();
                  _openEditor();
                },
          child: SingleChildScrollView(
            physics: skinPhysics(),
            padding: const EdgeInsets.only(top: 8, bottom: 120),
            child: Center(
              child: ProfileCanvas(
                layout: layout,
                width: w,
                minHeight: math.max(0.0, (cons.maxHeight - 128) / s),
                builtIn: _builtIn,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Nothing: Quote als Ring aus Punkten (wie die Glyph-Matrix), abgezeichnete Punkte voll.
class _DotRing extends CustomPainter {
  final double value;
  final Color ink;
  const _DotRing(this.value, this.ink);
  @override
  void paint(Canvas canvas, Size size) {
    const n = 40;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 12;
    final lit = (value.clamp(0.0, 1.0) * n).round();
    final on = Paint()..color = ink;
    final off = Paint()..color = ink.withValues(alpha: 0.16);
    for (var i = 0; i < n; i++) {
      final a = -math.pi / 2 + 2 * math.pi * i / n;
      canvas.drawCircle(c + Offset(math.cos(a), math.sin(a)) * r, i < lit ? 2.6 : 2.0, i < lit ? on : off);
    }
  }

  @override
  bool shouldRepaint(_DotRing old) => old.value != value || old.ink != ink;
}

/// One UI: dicker Fortschrittsbalken wie die Regler im Quick Panel.
class _Bar extends StatelessWidget {
  final double value;
  const _Bar({required this.value});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Container(
      height: 12,
      decoration: ShapeDecoration(color: on.withValues(alpha: 0.1), shape: const StadiumBorder()),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value.clamp(0.06, 1.0),
        child: DecoratedBox(
          decoration: ShapeDecoration(color: accent, shape: const StadiumBorder()),
        ),
      ),
    );
  }
}
