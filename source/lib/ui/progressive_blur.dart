import 'dart:math' as math;
import 'dart:ui' show ImageFilter, TileMode;

import 'package:flutter/widgets.dart';

/// Progressive Unschaerfe oben (4.1): Inhalt, der unter die Statusleiste scrollt, verschwimmt
/// nach oben hin immer staerker – unten scharf, oben weich (wie iOS 26 und HyperOS).
/// Flutter kann keine ortsabhaengige Unschaerfe, darum duenne Streifen mit steigender Staerke.
/// Alle Streifen teilen sich EINE Hintergrund-Aufnahme (eigene BackdropGroup, erst nach dem Inhalt).
class ProgressiveTopBlur extends StatelessWidget {
  final double height;
  final double maxSigma;
  const ProgressiveTopBlur({super.key, required this.height, this.maxSigma = 10});

  static const _bands = 8;

  @override
  Widget build(BuildContext context) {
    final h = height / _bands;
    return IgnorePointer(
      child: BackdropGroup(
        child: Stack(
          children: [
            for (var i = 0; i < _bands; i++)
              Positioned(
                top: i * h,
                left: 0,
                right: 0,
                height: h + 0.5, // halber Pixel Ueberlappung gegen feine Naehte
                child: ClipRect(
                  child: BackdropFilter.grouped(
                    filter: () {
                      // oben am staerksten, weich auslaufend
                      final s = math.max(0.3, maxSigma * math.pow(1 - i / _bands, 1.6).toDouble());
                      return ImageFilter.blur(sigmaX: s, sigmaY: s, tileMode: TileMode.mirror);
                    }(),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
