import 'dart:math' as math;

/// Sonnenaufgang und -untergang (lokale Zeit) fuer den Tag [d], NOAA-Naeherung (± 2 min).
/// Standardort: Mitte Oesterreichs.
(DateTime, DateTime) sunTimes(DateTime d, {double lat = 47.6, double lon = 14.1}) {
  final n = DateTime.utc(d.year, d.month, d.day).difference(DateTime.utc(d.year)).inDays + 1;
  final g = 2 * math.pi / 365 * (n - 1);
  final eqt =
      229.18 *
      (0.000075 +
          0.001868 * math.cos(g) -
          0.032077 * math.sin(g) -
          0.014615 * math.cos(2 * g) -
          0.040849 * math.sin(2 * g));
  final decl =
      0.006918 -
      0.399912 * math.cos(g) +
      0.070257 * math.sin(g) -
      0.006758 * math.cos(2 * g) +
      0.000907 * math.sin(2 * g) -
      0.002697 * math.cos(3 * g) +
      0.00148 * math.sin(3 * g);
  final la = lat * math.pi / 180;
  final c = math.cos(90.833 * math.pi / 180) / (math.cos(la) * math.cos(decl)) - math.tan(la) * math.tan(decl);
  final h = math.acos(c.clamp(-1.0, 1.0)) * 180 / math.pi;
  final base = DateTime.utc(d.year, d.month, d.day);
  DateTime at(double min) => base.add(Duration(seconds: (min * 60).round())).toLocal();
  return (at(720 - 4 * (lon + h) - eqt), at(720 - 4 * (lon - h) - eqt));
}

/// Ist gerade Tag (zwischen Sonnenauf- und -untergang)?
bool isDaylight([DateTime? now]) {
  final n = now ?? DateTime.now();
  final (rise, set) = sunTimes(n);
  return n.isAfter(rise) && n.isBefore(set);
}

/// Naechster Wechsel hell/dunkel.
DateTime nextSunChange([DateTime? now]) {
  final n = now ?? DateTime.now();
  final (rise, set) = sunTimes(n);
  if (n.isBefore(rise)) return rise;
  if (n.isBefore(set)) return set;
  return sunTimes(n.add(const Duration(days: 1))).$1;
}
