import 'package:flutter/material.dart' hide Text;
import 'package:shared_preferences/shared_preferences.dart';

import '../native.dart';
import '../settings.dart';
import '../ui/ui.dart';
import 'weather.dart';
import '../i18n.dart';

/// 4.1.1: beim ersten Start (nach dem Update) einmal fragen, ob und wie LIndy das Wetter zeigt.
Future<void> askWeatherIfNeeded(BuildContext context) async {
  final p = await SharedPreferences.getInstance();
  if (p.getBool('weatherAsked') ?? false) return;
  if (!context.mounted) return;
  final st = SettingsScope.of(context);
  final choice = await showDialog<int>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    builder: (c) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: GlassPanel(
          radius: 36,
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color.lerp(accent, Colors.white, 0.25)!, accent],
                    ),
                    boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 22)],
                  ),
                  child: Icon(AppIcons.weather, size: 30, color: onAccent(accent)),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Wetter in LIndy',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -0.4),
              ),
              const SizedBox(height: 8),
              const Text(
                'Schneeflocken fallen und kleine Schneehaufen liegen auf den Karten – in jedem Design '
                'im passenden Stil. Mit echtem Wetter gibt es auch Regen und Nebel. '
                'Später änderbar unter Einstellungen → Bewegung.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.35),
              ),
              const SizedBox(height: 20),
              GlassButton(label: 'Nach Jahreszeit', icon: AppIcons.snow, onPressed: () => Navigator.pop(c, 1)),
              const SizedBox(height: 10),
              GlassButton(
                label: 'Echtes Wetter (Standort)',
                icon: AppIcons.location,
                filled: false,
                onPressed: () => Navigator.pop(c, 2),
              ),
              const SizedBox(height: 10),
              GlassButton(label: 'Aus', filled: false, onPressed: () => Navigator.pop(c, 0)),
            ],
          ),
        ),
      ),
    ),
  );
  await p.setBool('weatherAsked', true);
  st.update(() {
    st.weatherFx = (choice ?? 0) > 0;
    st.weatherReal = choice == 2;
  });
  if (choice == 2 && await LindyNative.requestLocation()) {
    // schon freigegeben: gleich holen; sonst kommt es nach dem Systemdialog beim Zurueckkehren (main.dart)
    Weather.refresh(st, force: true);
  }
}
