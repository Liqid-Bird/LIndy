import 'package:flutter/material.dart' hide Text;

import '../ui/ui.dart';
import '../i18n.dart';

/// Nachfrage beim Schliessen mit ungespeicherten Aenderungen.
Future<bool> confirmDiscard(BuildContext context) => showGlassConfirm(
  context,
  title: 'Änderungen verwerfen?',
  message: 'Du hast Änderungen gemacht, die noch nicht gespeichert sind. Wenn du jetzt schließt, gehen sie verloren.',
  confirmLabel: 'Verwerfen',
  danger: true,
);

/// Kopfzeile der Editoren: X, Titel, (Extras), Speichern.
class EditorTopBar extends StatelessWidget {
  final String title;
  final VoidCallback onClose, onSave;
  final bool dirty;
  final List<Widget> extra;
  const EditorTopBar({
    super.key,
    required this.title,
    required this.onClose,
    required this.onSave,
    required this.dirty,
    this.extra = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      child: Row(
        children: [
          GlassIconButton(icon: AppIcons.close, onTap: onClose),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: -0.3),
            ),
          ),
          ...extra,
          const SizedBox(width: 6),
          Pressable(
            scale: 0.92,
            onTap: onSave,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              decoration: ShapeDecoration(
                color: dirty ? accent : accent.withValues(alpha: 0.35),
                shadows: dirty ? [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 14)] : null,
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(18)),
              ),
              child: Text(
                'Speichern',
                style: TextStyle(fontWeight: FontWeight.w800, color: onAccent(accent), fontSize: 14.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Erklaerung, was ein Editor kann.
class EditorInfo extends StatelessWidget {
  final String title;
  final List<(IconData, String)> lines;
  final String? footer;
  final VoidCallback? onHide;
  const EditorInfo({super.key, required this.title, required this.lines, this.footer, this.onHide});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return GlassPanel(
      radius: 28,
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(AppIcons.info, color: accent, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
              ),
              if (onHide != null) GlassChip(label: 'Ausblenden', onTap: onHide),
            ],
          ),
          const SizedBox(height: 8),
          for (final l in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(l.$1, size: 16, color: on.withValues(alpha: 0.75)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(l.$2, style: const TextStyle(fontSize: 13.5, height: 1.3))),
                ],
              ),
            ),
          if (footer != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(footer!, style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.65))),
            ),
        ],
      ),
    );
  }
}
