import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'native.dart';
import 'settings.dart';
import 'ui/ui.dart';
import 'i18n.dart';

// ===================================================================
//  App-Sperre: PIN (im sicheren Speicher) und auf Wunsch Fingerabdruck
// ===================================================================

const _ss = FlutterSecureStorage();
const _pinKey = 'lock_pin';
const pinLength = 4;

Future<bool> hasPin() async => (await _ss.read(key: _pinKey)) != null;
Future<bool> checkPin(String pin) async => (await _ss.read(key: _pinKey)) == pin;
Future<void> _savePin(String pin) => _ss.write(key: _pinKey, value: pin);
Future<void> clearPin() => _ss.delete(key: _pinKey);

/// Entsperren ueber das System (Biometrie bzw. Handy-Sperre) je nach gewaehlter Art.
Future<bool> systemUnlock(AppSettings st, String reason) async {
  if (st.lockMode == 'device') return LindyNative.authenticate(reason, mode: 'device');
  if (st.lockMode == 'bio') return LindyNative.authenticate(reason, mode: 'bio');
  return false;
}

/// Sperre mit der Art [mode] einschalten: 'device' (Handy-Sperre), 'bio' (Biometrie + PIN), 'pin'.
Future<bool> enableLock(BuildContext context, AppSettings st, String mode) async {
  if (mode == 'device') {
    // einmal testen, damit niemand sich aussperrt
    if (!await LindyNative.authenticate('Einmal bestätigen, um die Sperre einzuschalten', mode: 'device')) return false;
    st.update(() {
      st.lockMode = 'device';
      st.appLock = true;
    });
    return true;
  }
  if (mode == 'bio') {
    if (!await LindyNative.authenticate('Einmal bestätigen, um die Sperre einzuschalten', mode: 'bio')) return false;
    if (!context.mounted) return false;
  }
  // PIN braucht es fuer 'pin' und als Ausweg fuer 'bio'
  if (!await hasPin() || mode == 'pin') {
    if (!context.mounted) return false;
    final ok = await setupLock(context, st, enable: false);
    if (!ok) return false;
  }
  st.update(() {
    st.lockMode = mode;
    st.appLock = true;
  });
  return true;
}

/// PIN festlegen (zweimal eingeben) und Sperre einschalten.
Future<bool> setupLock(BuildContext context, AppSettings st, {bool enable = true}) async {
  String? first;
  final ok = await showGlassSheet<bool>(
    context,
    StatefulBuilder(
      builder: (ctx, set) => PinPad(
        key: ValueKey(first == null),
        title: first == null ? 'Neue PIN' : 'PIN wiederholen',
        subtitle: first == null ? '$pinLength Ziffern, die du dir merken kannst' : 'Zur Sicherheit noch einmal',
        onDone: (pin) async {
          if (first == null) {
            set(() => first = pin);
            return true;
          }
          if (pin != first) {
            set(() => first = null);
            return false;
          }
          await _savePin(pin);
          if (ctx.mounted) Navigator.pop(ctx, true);
          return true;
        },
      ),
    ),
    title: 'App-Sperre',
  );
  if (ok != true) return false;
  if (enable) st.update(() => st.appLock = true);
  return true;
}

/// PIN oder Fingerabdruck abfragen (z. B. bevor die Sperre ausgeschaltet wird).
Future<bool> verifyLock(BuildContext context, AppSettings st) async {
  if (st.lockMode == 'device') return LindyNative.authenticate('Bestätige, dass du es bist', mode: 'device');
  if (st.lockMode == 'bio' && await systemUnlock(st, 'Bestätige, dass du es bist')) return true;
  if (!context.mounted) return false;
  final ok = await showGlassSheet<bool>(
    context,
    Builder(
      builder: (ctx) => PinPad(
        title: 'PIN eingeben',
        onDone: (pin) async {
          final good = await checkPin(pin);
          if (good && ctx.mounted) Navigator.pop(ctx, true);
          return good;
        },
      ),
    ),
    title: 'App-Sperre',
  );
  return ok == true;
}

/// Ziffernblock mit Punkten. [onDone] liefert true, wenn die PIN passt (sonst Wackeln).
class PinPad extends StatefulWidget {
  final String title;
  final String? subtitle;
  final Future<bool> Function(String pin) onDone;
  final VoidCallback? onBio;
  final Color? color;
  const PinPad({super.key, required this.title, this.subtitle, required this.onDone, this.onBio, this.color});
  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _pin = '';
  int _shake = 0;
  bool _busy = false;

  Future<void> _tap(String d) async {
    if (_busy || _pin.length >= pinLength) return;
    Haptic.select();
    setState(() => _pin += d);
    if (_pin.length == pinLength) {
      _busy = true;
      final ok = await widget.onDone(_pin);
      if (!mounted) return;
      if (!ok) {
        Haptic.bad();
        setState(() => _shake++);
      }
      setState(() {
        _pin = '';
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = widget.color ?? Theme.of(context).colorScheme.onSurface;
    Widget key(String label, {IconData? icon, VoidCallback? onTap}) => Pressable(
      scale: 0.9,
      onTap: onTap ?? () => _tap(label),
      child: Container(
        width: 74,
        height: 74,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: on.withValues(alpha: icon == null ? 0.1 : 0.0),
        ),
        child: icon != null
            ? Icon(icon, size: 30, color: on)
            : Text(
                label,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: on),
              ),
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.title,
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: on),
        ),
        if (widget.subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.subtitle!,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
          ),
        ],
        const SizedBox(height: 20),
        TweenAnimationBuilder<double>(
          key: ValueKey(_shake),
          tween: Tween<double>(begin: _shake == 0 ? 1.0 : 0.0, end: 1.0),
          duration: const Duration(milliseconds: 420),
          builder: (_, v, child) =>
              Transform.translate(offset: Offset(math.sin(v * math.pi * 6) * 12 * (1 - v), 0), child: child),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < pinLength; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 9),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < _pin.length ? on : Colors.transparent,
                    border: Border.all(color: on, width: 2),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final d in row) Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: key(d)),
              ],
            ),
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: widget.onBio != null
                  ? key('', icon: AppIcons.fingerprint, onTap: widget.onBio)
                  : const SizedBox(width: 74, height: 74),
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: key('0')),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: key(
                '',
                icon: AppIcons.chevLeft,
                onTap: () {
                  if (_pin.isNotEmpty) setState(() => _pin = _pin.substring(0, _pin.length - 1));
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Legt sich ueber die App, solange sie gesperrt ist (beim Start und nach 30 s im Hintergrund).
class LockGate extends StatefulWidget {
  final AppSettings settings;
  final Future<void> Function() onForgot;
  final Widget child;
  const LockGate({super.key, required this.settings, required this.onForgot, required this.child});
  @override
  State<LockGate> createState() => _LockGateState();
}

class _LockGateState extends State<LockGate> with WidgetsBindingObserver {
  late bool _locked = widget.settings.appLock;
  DateTime? _away;
  bool _bioTried = false;
  bool _forgot = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_locked) WidgetsBinding.instance.addPostFrameCallback((_) => _bio());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.paused || s == AppLifecycleState.hidden) {
      _away ??= DateTime.now();
    } else if (s == AppLifecycleState.resumed) {
      final a = _away;
      _away = null;
      if (widget.settings.appLock && !_locked && a != null && DateTime.now().difference(a).inSeconds >= 30) {
        setState(() {
          _locked = true;
          _bioTried = false;
        });
        _bio();
      }
    }
  }

  Future<void> _bio() async {
    final st = widget.settings;
    if (_bioTried || st.lockMode == 'pin') return;
    _bioTried = true;
    if (await systemUnlock(st, 'Entsperre LIndy') && mounted) setState(() => _locked = false);
  }

  @override
  Widget build(BuildContext context) {
    final st = widget.settings;
    final show = _locked && st.appLock;
    return Stack(
      children: [
        widget.child,
        if (show)
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              child: AppBackground(
                sigma: 30,
                child: SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(AppIcons.lock, size: 34),
                          const SizedBox(height: 12),
                          if (st.lockMode == 'device') ...[
                            // Handy-Sperre: kein eigener PIN, einfach wie das Handy entsperren
                            const Text(
                              'LIndy ist gesperrt',
                              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 6),
                            const Text('Entsperre wie bei deinem Handy', textAlign: TextAlign.center),
                            const SizedBox(height: 22),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: GlassButton(
                                label: 'Entsperren',
                                icon: AppIcons.fingerprint,
                                onPressed: () {
                                  _bioTried = false;
                                  _bio();
                                },
                              ),
                            ),
                          ] else
                            PinPad(
                              title: 'LIndy ist gesperrt',
                              subtitle: st.lockMode == 'bio' ? 'Fingerabdruck/Gesicht oder PIN' : 'PIN eingeben',
                              onBio: st.lockMode == 'bio'
                                  ? () {
                                      _bioTried = false;
                                      _bio();
                                    }
                                  : null,
                              onDone: (pin) async {
                                final ok = await checkPin(pin);
                                if (ok && mounted) setState(() => _locked = false);
                                return ok;
                              },
                            ),
                          const SizedBox(height: 10),
                          if (st.lockMode == 'device')
                            const SizedBox.shrink()
                          else if (!_forgot)
                            TextButton(
                              onPressed: () => setState(() => _forgot = true),
                              child: const Text('PIN vergessen?'),
                            )
                          else
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 32),
                              child: Column(
                                children: [
                                  const Text(
                                    'Du wirst abgemeldet und die Sperre wird ausgeschaltet. '
                                    'Danach meldest du dich einfach neu an.',
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 12),
                                  GlassButton(
                                    label: 'Abmelden und entsperren',
                                    danger: true,
                                    onPressed: () async {
                                      await clearPin();
                                      st.update(() => st.appLock = false);
                                      await widget.onForgot();
                                      if (mounted) {
                                        setState(() {
                                          _locked = false;
                                          _forgot = false;
                                        });
                                      }
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () => setState(() => _forgot = false),
                                    child: const Text('Zurück'),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
