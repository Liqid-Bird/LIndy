import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../ui/ui.dart';
import '../i18n.dart';

// ===================================================================
//  QR-Code: mit der Kamera scannen oder aus einem Bild lesen
// ===================================================================

/// QR-Code aus einem Bild (Screenshot, Foto) lesen.
/// null = abgebrochen, '' = kein QR-Code im Bild gefunden.
Future<String?> qrFromImage({MobileScannerController? controller}) async {
  final x = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (x == null) return null;
  final own = controller == null;
  final ctl = controller ?? MobileScannerController(autoStart: false, formats: const [BarcodeFormat.qrCode]);
  try {
    final cap = await ctl.analyzeImage(x.path);
    for (final b in cap?.barcodes ?? const <Barcode>[]) {
      final v = b.rawValue;
      if (v != null && v.isNotEmpty) return v;
    }
    return '';
  } finally {
    if (own) ctl.dispose();
  }
}

/// Vollbild-Scanner. Gibt den Text des ersten QR-Codes zurueck.
class QrScanPage extends StatefulWidget {
  final String title, hint;
  const QrScanPage({
    super.key,
    this.title = 'QR-Code scannen',
    this.hint = 'Halte die Kamera auf den QR-Code. Er wird automatisch erkannt.',
  });
  @override
  State<QrScanPage> createState() => _QrScanPageState();
}

class _QrScanPageState extends State<QrScanPage> {
  final _ctl = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );
  bool _done = false, _torch = false, _reading = false;

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  void _finish(String v) {
    if (_done || !mounted) return;
    _done = true;
    Haptic.ok();
    Navigator.of(context).pop(v);
  }

  void _onDetect(BarcodeCapture c) {
    for (final b in c.barcodes) {
      final v = b.rawValue;
      if (v != null && v.isNotEmpty) {
        _finish(v);
        return;
      }
    }
  }

  Future<void> _image() async {
    setState(() => _reading = true);
    try {
      final v = await qrFromImage(controller: _ctl);
      if (!mounted) return;
      if (v != null && v.isEmpty) {
        showToast(context, 'Im Bild ist kein QR-Code zu finden.', error: true);
      } else if (v != null) {
        _finish(v);
      }
    } catch (_) {
      if (mounted) showToast(context, 'Das Bild konnte nicht gelesen werden.', error: true);
    }
    if (mounted) setState(() => _reading = false);
  }

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(controller: _ctl, onDetect: _onDetect),
          IgnorePointer(child: CustomPaint(painter: _FramePainter(accent))),
          Positioned(
            top: pad.top + 10,
            left: 14,
            right: 14,
            child: Row(
              children: [
                GlassIconButton(icon: AppIcons.close, onTap: () => Navigator.of(context).pop()),
                const Spacer(),
                GlassIconButton(
                  icon: _torch ? AppIcons.flashOn : AppIcons.flashOff,
                  onTap: () {
                    _ctl.toggleTorch();
                    setState(() => _torch = !_torch);
                  },
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: pad.bottom + 16,
            child: GlassPanel(
              backdrop: true,
              radius: 28,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(widget.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(widget.hint, style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.8))),
                  const SizedBox(height: 14),
                  GlassButton(
                    label: 'Stattdessen Bild hochladen',
                    icon: AppIcons.photo,
                    filled: false,
                    height: 50,
                    loading: _reading,
                    onPressed: _reading ? null : _image,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Abgedunkelter Rand mit freiem, abgerundetem Sucher in der Mitte.
class _FramePainter extends CustomPainter {
  final Color color;
  const _FramePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final side = math.min(size.width, size.height) * 0.68;
    final r = Rect.fromCenter(center: Offset(size.width / 2, size.height * 0.42), width: side, height: side);
    final rr = RSuperellipse.fromRectAndRadius(r, const Radius.circular(30));
    final shade = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRSuperellipse(rr);
    canvas.drawPath(shade, Paint()..color = const Color(0x99000000));
    canvas.drawRSuperellipse(
      rr,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }

  @override
  bool shouldRepaint(_FramePainter old) => old.color != color;
}

/// Knoepfe fuer die QR-Anmeldung: scannen, Bild hochladen, Link einfuegen.
/// [onCode] bekommt den Text des QR-Codes und zeigt Fehler selbst an.
class QrLoginButtons extends StatefulWidget {
  final Future<void> Function(String raw) onCode;
  const QrLoginButtons({super.key, required this.onCode});
  @override
  State<QrLoginButtons> createState() => _QrLoginButtonsState();
}

class _QrLoginButtonsState extends State<QrLoginButtons> {
  bool _busy = false;

  Future<String?> _scan() => Navigator.of(context).push<String>(
    MaterialPageRoute(
      builder: (_) => const QrScanPage(
        title: 'WebUntis-QR-Code',
        hint: 'Halte die Kamera auf den QR-Code aus WebUntis (Profil → Freigaben). Er wird automatisch erkannt.',
      ),
    ),
  );

  Future<String?> _paste() async {
    final d = await Clipboard.getData(Clipboard.kTextPlain);
    final t = d?.text?.trim() ?? '';
    if (t.isEmpty) {
      if (mounted) showToast(context, 'In der Zwischenablage ist nichts.', error: true);
      return null;
    }
    return t;
  }

  Future<void> _run(Future<String?> Function() get) async {
    if (_busy) return;
    String? v;
    try {
      v = await get();
    } catch (_) {
      if (mounted) showToast(context, 'Das Bild konnte nicht gelesen werden.', error: true);
      return;
    }
    if (!mounted || v == null) return;
    if (v.isEmpty) {
      showToast(context, 'Im Bild ist kein QR-Code zu finden. Schneide den Screenshot enger zu.', error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await widget.onCode(v);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      GlassButton(
        label: 'QR-Code scannen',
        icon: AppIcons.qrScan,
        loading: _busy,
        onPressed: _busy ? null : () => _run(_scan),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(
            child: GlassButton(
              label: 'Bild hochladen',
              icon: AppIcons.photo,
              filled: false,
              height: 50,
              onPressed: _busy ? null : () => _run(qrFromImage),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: GlassButton(
              label: 'Link einfügen',
              icon: AppIcons.paste,
              filled: false,
              height: 50,
              onPressed: _busy ? null : () => _run(_paste),
            ),
          ),
        ],
      ),
    ],
  );
}
