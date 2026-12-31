import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../ui/ui.dart';
import '../i18n.dart';

/// Ergebnis des Ausschnitt-Editors: Zoom (>= 1) und sichtbarer Bereich (-1..1, wie Alignment).
class CropResult {
  final double zoom, ax, ay;
  const CropResult(this.zoom, this.ax, this.ay);
}

/// Oeffnet den Ausschnitt-Editor fuer ein Bild, das bildschirmfuellend gezeigt wird.
/// [circle]: runder Ausschnitt in der Mitte (Profilbild) statt ganzer Bildschirm.
Future<CropResult?> showCropEditor(
  BuildContext context,
  String path, {
  double zoom = 1,
  double ax = 0,
  double ay = 0,
  String title = 'Ausschnitt wählen',
  bool circle = false,
}) => Navigator.of(context).push<CropResult>(
  MaterialPageRoute(
    fullscreenDialog: true,
    builder: (_) => CropEditor(path: path, zoom: zoom, ax: ax, ay: ay, title: title, circle: circle),
  ),
);

/// Bildgroesse so, wie Flutter das Bild anzeigt (inkl. Drehung aus den Kameradaten).
Future<Size> imageSizeOf(String path) {
  final c = Completer<Size>();
  final stream = FileImage(File(path)).resolve(ImageConfiguration.empty);
  late final ImageStreamListener l;
  l = ImageStreamListener(
    (info, _) {
      if (!c.isCompleted) c.complete(Size(info.image.width.toDouble(), info.image.height.toDouble()));
      info.dispose();
      stream.removeListener(l);
    },
    onError: (_, __) {
      if (!c.isCompleted) c.complete(const Size(1, 1));
      stream.removeListener(l);
    },
  );
  stream.addListener(l);
  return c.future;
}

class CropEditor extends StatefulWidget {
  final String path;
  final double zoom, ax, ay;
  final String title;
  final bool circle;
  const CropEditor({
    super.key,
    required this.path,
    this.zoom = 1,
    this.ax = 0,
    this.ay = 0,
    this.title = 'Ausschnitt wählen',
    this.circle = false,
  });
  @override
  State<CropEditor> createState() => _CropEditorState();
}

class _CropEditorState extends State<CropEditor> {
  Size? _img; // Originalgroesse des Bildes
  late double _z = widget.zoom.clamp(1.0, 6.0);
  double _dx = 0, _dy = 0; // Verschiebung der Bildmitte gegenueber der Bildschirmmitte
  double _startZ = 1;
  bool _init = false, _active = false;
  Size _frame = Size.zero;

  @override
  void initState() {
    super.initState();
    _loadSize();
  }

  Future<void> _loadSize() async {
    final s = await imageSizeOf(widget.path);
    if (mounted) setState(() => _img = s);
  }

  Size _cover(Size f) {
    final i = _img!;
    final k = math.max(f.width / i.width, f.height / i.height);
    return Size(i.width * k, i.height * k);
  }

  /// Wie weit sich das Bild bei Zoom [z] verschieben laesst.
  Offset _max(Size f, double z) {
    final c = _cover(f);
    return Offset(math.max(0.0, (c.width * z - f.width) / 2), math.max(0.0, (c.height * z - f.height) / 2));
  }

  void _clamp() {
    final m = _max(_frame, _z);
    _dx = _dx.clamp(-m.dx, m.dx).toDouble();
    _dy = _dy.clamp(-m.dy, m.dy).toDouble();
  }

  CropResult _result() {
    final m = _max(_frame, _z);
    return CropResult(
      _z,
      m.dx == 0 ? 0 : (-_dx / m.dx).clamp(-1.0, 1.0).toDouble(),
      m.dy == 0 ? 0 : (-_dy / m.dy).clamp(-1.0, 1.0).toDouble(),
    );
  }

  bool get _dirty {
    if (_img == null || !_init) return false;
    final r = _result();
    return (r.zoom - widget.zoom).abs() > 0.01 || (r.ax - widget.ax).abs() > 0.01 || (r.ay - widget.ay).abs() > 0.01;
  }

  Future<void> _close() async {
    if (!_dirty) {
      Navigator.pop(context);
      return;
    }
    final ok = await showGlassConfirm(
      context,
      title: 'Änderungen verwerfen?',
      message: 'Der neue Ausschnitt wird nicht übernommen.',
      confirmLabel: 'Verwerfen',
      danger: true,
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: LayoutBuilder(
          builder: (context, cons) {
            final full = cons.biggest;
            // Kreis: quadratischer Rahmen in der Mitte, Rest abgedunkelt
            final side = math.min(math.min(full.width, full.height) - 56, 440.0);
            _frame = widget.circle ? Size(side, side) : full;
            if (_img == null) return const Center(child: GlassSpinner(radius: 15));
            if (!_init) {
              final m = _max(_frame, _z);
              _dx = -widget.ax * m.dx;
              _dy = -widget.ay * m.dy;
              _init = true;
            }
            return Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onScaleStart: (_) => setState(() {
                    _startZ = _z;
                    _active = true;
                  }),
                  onScaleUpdate: (d) => setState(() {
                    _z = (_startZ * d.scale).clamp(1.0, 6.0).toDouble();
                    _dx += d.focalPointDelta.dx;
                    _dy += d.focalPointDelta.dy;
                    _clamp();
                  }),
                  onScaleEnd: (_) => setState(() => _active = false),
                  onDoubleTap: () => setState(() {
                    _z = _z > 1.05 ? 1 : 2;
                    _clamp();
                  }),
                  // Bild in voller "Cover"-Groesse um die Mitte (beim Kreis sieht man auch, was ausserhalb liegt)
                  child: ClipRect(
                    child: OverflowBox(
                      maxWidth: double.infinity,
                      maxHeight: double.infinity,
                      child: Transform.translate(
                        offset: Offset(_dx, _dy),
                        child: Transform.scale(
                          scale: _z,
                          child: Image.file(
                            File(widget.path),
                            fit: BoxFit.fill,
                            width: _cover(_frame).width,
                            height: _cover(_frame).height,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (widget.circle)
                  IgnorePointer(child: CustomPaint(painter: _CircleMask(side, _active)))
                else
                  // Drittel-Raster waehrend des Verschiebens
                  IgnorePointer(
                    child: AnimatedOpacity(
                      opacity: _active ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: CustomPaint(painter: _ThirdsPainter()),
                    ),
                  ),
                SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                        child: Row(
                          children: [
                            GlassIconButton(icon: AppIcons.close, onTap: _close),
                            Expanded(
                              child: Text(
                                widget.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                                ),
                              ),
                            ),
                            GlassIconButton(
                              icon: AppIcons.check,
                              iconColor: accent,
                              onTap: () => Navigator.pop(context, _result()),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: GlassPanel(
                          radius: 26,
                          padding: const EdgeInsets.fromLTRB(16, 12, 10, 12),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Ein Finger verschiebt, zwei Finger zoomen, doppelt tippen = Zoom an/aus.',
                                  style: TextStyle(fontSize: 13, height: 1.3),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GlassChip(
                                label: 'Zurücksetzen',
                                icon: AppIcons.refresh,
                                onTap: () => setState(() {
                                  _z = 1;
                                  _dx = 0;
                                  _dy = 0;
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Dunkelt alles ausserhalb des runden Ausschnitts ab; duenner Ring als Kante.
class _CircleMask extends CustomPainter {
  final double side;
  final bool active;
  const _CircleMask(this.side, this.active);
  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final hole = Path()..addOval(Rect.fromCircle(center: c, radius: side / 2));
    final dim = Path.combine(PathOperation.difference, Path()..addRect(Offset.zero & s), hole);
    canvas.drawPath(dim, Paint()..color = Colors.black.withValues(alpha: active ? 0.5 : 0.62));
    canvas.drawCircle(
      c,
      side / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Colors.white.withValues(alpha: 0.85),
    );
  }

  @override
  bool shouldRepaint(_CircleMask old) => old.side != side || old.active != active;
}

class _ThirdsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (var i = 1; i < 3; i++) {
      canvas.drawLine(Offset(s.width * i / 3, 0), Offset(s.width * i / 3, s.height), p);
      canvas.drawLine(Offset(0, s.height * i / 3), Offset(s.width, s.height * i / 3), p);
    }
  }

  @override
  bool shouldRepaint(_ThirdsPainter old) => false;
}
