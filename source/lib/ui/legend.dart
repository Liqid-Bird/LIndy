import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../i18n.dart';

const legendItems = <(Color, String)>[
  (Color(0xFF2196F3), 'Änderbare, offene Stunden'),
  (Color(0xFF795548), 'Änderbare Stunden'),
  (Color(0xFF4CAF50), 'Abgezeichnete Stunden'),
  (Color(0xFF009688), 'Vom KV entschuldigt'),
  (Color(0xFFFFC107), 'Nicht abgezeichnete Stunden'),
  (Color(0xFFF44336), 'Fehlende Stunden'),
  (Color(0xFFFF5722), 'Vom KV nicht entschuldigt'),
];

int _legendIndex(DayStatus s) => switch (s) {
  DayStatus.openEditable => 0,
  DayStatus.editable => 1,
  DayStatus.signed => 2,
  DayStatus.excused => 3,
  DayStatus.kvSigned => 3,
  DayStatus.unsigned => 4,
  DayStatus.missing => 5,
  DayStatus.unexcused => 6,
  DayStatus.unknown => -1,
};

Color statusColor(DayStatus s) {
  final i = _legendIndex(s);
  return i < 0 ? Colors.blueGrey : legendItems[i].$1;
}

String statusLabel(DayStatus s) {
  if (s == DayStatus.kvSigned) return 'Vom KV abgezeichnet';
  final i = _legendIndex(s);
  return i < 0 ? 'Unbekannt' : legendItems[i].$2;
}

class LegendList extends StatelessWidget {
  const LegendList({super.key});
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final (c, t) in legendItems)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 26,
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color.lerp(c, Colors.white, 0.22)!, c],
                  ),
                  shadows: [BoxShadow(color: c.withValues(alpha: 0.35), blurRadius: 8, offset: const Offset(0, 2))],
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(t, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
    ],
  );
}
