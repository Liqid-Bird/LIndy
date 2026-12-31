import 'dart:convert';

import 'package:flutter/material.dart';

import '../settings.dart';

/// Ein Bereich einer Seite (fuer den Layout-Editor).
class SectionInfo {
  final String id, name, hint;
  final IconData icon;
  const SectionInfo(this.id, this.name, this.hint, this.icon);
}

/// Eine Detail-Option (Schalter) einer Seite.
class OptionInfo {
  final String id, name;
  final bool def;
  const OptionInfo(this.id, this.name, this.def);
}

/// Aufbau einer Seite: Reihenfolge, ausgeblendete Bereiche, Groesse je Bereich, Optionen.
class PageLayout {
  final String page; // 'overview' | 'calendar'
  final List<String> order;
  final Set<String> hidden;
  final Map<String, double> size;
  final Map<String, bool> opts;

  const PageLayout(this.page, this.order, this.hidden, this.size, this.opts);

  static const minSize = 0.7, maxSize = 1.5;

  static const overviewSections = [
    SectionInfo('header', 'Titel', 'Überschrift mit Anzahl der Angebote', Icons.title_rounded),
    SectionInfo('filters', 'Filter', 'Kürzel, Tag, Stunde, Raum', Icons.filter_list_rounded),
    SectionInfo('list', 'Angebote', 'Die Liste der IndY-Stunden', Icons.view_agenda_rounded),
  ];
  static const calendarSections = [
    SectionInfo('month', 'Monat', 'Monatsname mit Pfeilen', Icons.calendar_month_rounded),
    SectionInfo('chips', 'Knöpfe', '„Heute" und „Legende"', Icons.smart_button_rounded),
    SectionInfo('grid', 'Kalender', 'Die Tage des Monats', Icons.grid_view_rounded),
    SectionInfo('legend', 'Farblegende', 'Farben, die im Monat vorkommen', Icons.palette_rounded),
  ];
  static const overviewOptions = [
    OptionInfo('dayHeaders', 'Wochentag-Überschriften', true),
    OptionInfo('occ', 'Belegung (x / y belegt)', true),
    OptionInfo('room', 'Raum und Bereich', true),
    OptionInfo('consult', 'Sprechstunden-Hinweis', true),
    OptionInfo('plus', 'Plus-Symbol', true),
    OptionInfo('fullName', 'Lehrername ausschreiben', true),
    OptionInfo('specialFirst', 'Special IndYs zuerst', true),
    OptionInfo('compact', 'Kompakte Karten', false),
    OptionInfo('badgeGlow', 'Leuchtende Stunden-Plakette', false),
  ];
  static const calendarOptions = [
    OptionInfo('gridGlass', 'Glasplatte hinter dem Kalender', true),
    OptionInfo('weekdays', 'Wochentage (Mo–So)', true),
    OptionInfo('weekend', 'Wochenende zeigen', true),
    OptionInfo('wave', 'Einblend-Welle', true),
    OptionInfo('cellShadow', 'Schatten unter den Tagen', true),
    OptionInfo('roundCells', 'Runde Tage', false),
    OptionInfo('outline', 'Nur Umrandung statt Füllung', false),
    OptionInfo('boldNumbers', 'Alle Zahlen fett', false),
    OptionInfo('todayGlow', 'Heute leuchtet', false),
  ];

  static List<SectionInfo> sectionsOf(String page) => page == 'overview' ? overviewSections : calendarSections;
  static List<OptionInfo> optionsOf(String page) => page == 'overview' ? overviewOptions : calendarOptions;

  factory PageLayout.standard(String page) => PageLayout(
    page,
    [for (final s in sectionsOf(page)) s.id],
    <String>{},
    <String, double>{},
    {for (final o in optionsOf(page)) o.id: o.def},
  );

  factory PageLayout.decode(String page, String? json) {
    final std = PageLayout.standard(page);
    if (json == null || json.isEmpty) return std;
    try {
      final j = (jsonDecode(json) as Map).cast<String, dynamic>();
      final known = std.order.toSet();
      // gespeicherte Reihenfolge, unbekannte raus, neue Bereiche hinten an
      final order = <String>[
        for (final e in (j['order'] as List? ?? const []))
          if (known.contains('$e')) '$e',
      ];
      for (final id in std.order) {
        if (!order.contains(id)) order.add(id);
      }
      final hidden = <String>{
        for (final e in (j['hidden'] as List? ?? const []))
          if (known.contains('$e')) '$e',
      };
      final size = <String, double>{};
      (j['size'] as Map?)?.forEach((k, v) {
        if (known.contains('$k') && v is num) size['$k'] = v.toDouble().clamp(minSize, maxSize).toDouble();
      });
      final opts = Map<String, bool>.of(std.opts);
      (j['opts'] as Map?)?.forEach((k, v) {
        if (opts.containsKey('$k') && v is bool) opts['$k'] = v;
      });
      return PageLayout(page, order, hidden, size, opts);
    } catch (_) {
      return std;
    }
  }

  String encode() => jsonEncode({'order': order, 'hidden': hidden.toList()..sort(), 'size': size, 'opts': opts});

  bool visible(String id) => !hidden.contains(id);
  double sizeOf(String id) => size[id] ?? 1.0;
  bool opt(String id) => opts[id] ?? true;

  PageLayout copyWith({List<String>? order, Set<String>? hidden, Map<String, double>? size, Map<String, bool>? opts}) =>
      PageLayout(
        page,
        order ?? List.of(this.order),
        hidden ?? Set.of(this.hidden),
        size ?? Map.of(this.size),
        opts ?? Map.of(this.opts),
      );
}

/// Ueberschreibt das gespeicherte Layout (Live-Vorschau im Layout-Editor).
class PageLayoutScope extends InheritedWidget {
  final PageLayout? overview, calendar;
  const PageLayoutScope({super.key, this.overview, this.calendar, required super.child});

  @override
  bool updateShouldNotify(PageLayoutScope old) =>
      old.overview?.encode() != overview?.encode() || old.calendar?.encode() != calendar?.encode();
}

/// Aktuelles Layout einer Seite (Vorschau-Entwurf oder gespeichert).
PageLayout pageLayoutOf(BuildContext context, String page) {
  final scope = context.dependOnInheritedWidgetOfExactType<PageLayoutScope>();
  final draft = page == 'overview' ? scope?.overview : scope?.calendar;
  if (draft != null) return draft;
  final st = SettingsScope.of(context);
  return PageLayout.decode(page, page == 'overview' ? st.layoutOverview : st.layoutCalendar);
}

/// Text (und alles, was mit der Schrift waechst) um [factor] vergroessern.
Widget scaleText(BuildContext context, double factor, Widget child) {
  if ((factor - 1).abs() < 0.01) return child;
  final base = MediaQuery.textScalerOf(context);
  return MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(base.scale(100) / 100 * factor)),
    child: child,
  );
}
