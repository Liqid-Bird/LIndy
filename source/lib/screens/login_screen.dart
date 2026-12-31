import 'dart:io';

import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../i18n.dart';

class LoginScreen extends StatefulWidget {
  final IndyApi api;
  final VoidCallback onLoggedIn;
  const LoginScreen({super.key, required this.api, required this.onLoggedIn});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  late final AnimationController _in = AnimationController(vsync: this, duration: const Duration(milliseconds: 1900))
    ..forward();
  late final AnimationController _float = AnimationController(vsync: this, duration: const Duration(seconds: 4))
    ..repeat(reverse: true);
  bool _loading = false, _hide = true, _remember = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    widget.api.savedCredentials().then((c) {
      if (c != null && mounted) {
        setState(() {
          _user.text = c.$1;
          _pass.text = c.$2;
        });
      }
    });
  }

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    _in.dispose();
    _float.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    final u = _user.text.trim(), p = _pass.text;
    if (u.isEmpty || p.isEmpty) {
      setState(() => _error = 'Bitte Benutzername und Passwort eingeben.');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await widget.api.login(u, p, remember: _remember);
      if (mounted) {
        Haptic.ok();
        widget.onLoggedIn();
      }
    } catch (e) {
      if (mounted) setState(() => _error = errorText(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _logo(AppSettings st) {
    if (st.logoMode == 2) return const SizedBox(height: 8);
    final p = st.logoPath;
    final asset = Image.asset('assets/app_icon.png', fit: BoxFit.cover, cacheWidth: 480);
    final img = (st.logoMode == 1 && p != null)
        ? Image.file(File(p), fit: BoxFit.cover, cacheWidth: 720, errorBuilder: (_, __, ___) => asset)
        : asset;
    return Container(
      width: 126,
      height: 126,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(accent, Colors.white, 0.65)!, accent, Color.lerp(accent, Colors.black, 0.3)!],
        ),
        boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.5), blurRadius: 36, spreadRadius: 2)],
      ),
      child: ClipOval(child: img),
    );
  }

  /// LiquidOS: Eingabezeile ohne eigenen Rahmen (sitzt in einer gruppierten Karte wie bei iOS).
  Widget _losField(
    Color on,
    TextEditingController c,
    String hint, {
    bool obscure = false,
    TextInputAction? action,
    Iterable<String>? hints,
    ValueChanged<String>? onSubmitted,
    Widget? suffix,
  }) => Padding(
    padding: const EdgeInsets.only(left: 16, right: 6),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            controller: c,
            obscureText: obscure,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: action,
            autofillHints: hints,
            onSubmitted: onSubmitted,
            cursorColor: accent,
            style: const TextStyle(fontSize: 17, letterSpacing: -0.2),
            decoration: InputDecoration(
              hintText: tr(hint),
              hintStyle: TextStyle(color: on.withValues(alpha: 0.38)),
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
        if (suffix != null) suffix,
      ],
    ),
  );

  /// LiquidOS: ruhige Anmeldung im iOS-Stil (Icon, grosser Titel, gruppierte Felder).
  Widget _losBuild(BuildContext context, Color on) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        sigma: 0,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: skinPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: AutofillGroup(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Reveal(
                        a: _in,
                        from: 0,
                        child: Center(
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: ShapeDecoration(
                              shadows: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: dark ? 0.5 : 0.16),
                                  blurRadius: 24,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(22)),
                            ),
                            child: ClipRSuperellipse(
                              borderRadius: BorderRadius.circular(22),
                              child: Image.asset('assets/app_icon.png', fit: BoxFit.cover, cacheWidth: 300),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Reveal(
                        a: _in,
                        from: 0.1,
                        child: Column(
                          children: [
                            const Text(
                              'Willkommen bei LIndy',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, letterSpacing: -0.8),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Melde dich mit deinem Schulkonto an.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16, color: on.withValues(alpha: 0.6)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Reveal(
                        a: _in,
                        from: 0.22,
                        child: FrostCard(
                          radius: 22,
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              _losField(
                                on,
                                _user,
                                'Benutzername',
                                action: TextInputAction.next,
                                hints: const [AutofillHints.username],
                              ),
                              const Hairline(indent: 16),
                              _losField(
                                on,
                                _pass,
                                'Passwort',
                                obscure: _hide,
                                action: TextInputAction.done,
                                hints: const [AutofillHints.password],
                                onSubmitted: (_) => _submit(),
                                suffix: Pressable(
                                  scale: 0.85,
                                  onTap: () => setState(() => _hide = !_hide),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Icon(
                                      _hide ? AppIcons.eye : AppIcons.eyeOff,
                                      size: 19,
                                      color: on.withValues(alpha: 0.45),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Reveal(
                        a: _in,
                        from: 0.32,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 4, 4),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Angemeldet bleiben',
                                  style: TextStyle(
                                    fontSize: 16,
                                    letterSpacing: -0.2,
                                    color: on.withValues(alpha: 0.85),
                                  ),
                                ),
                              ),
                              GlassSwitch(value: _remember, onChanged: (v) => setState(() => _remember = v)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ShakeError(text: _error),
                      const SizedBox(height: 8),
                      Reveal(
                        a: _in,
                        from: 0.42,
                        child: GlassButton(label: 'Anmelden', loading: _loading, height: 52, onPressed: _submit),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Inoffizieller, privater IndY-Client',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.45)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    if (st.liquidOs) return _losBuild(context, on);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        sigma: st.bgBlur,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: skinPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: AutofillGroup(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Reveal(
                        a: _in,
                        from: 0,
                        child: Center(
                          child: RepaintBoundary(
                            child: AnimatedBuilder(
                              animation: _float,
                              builder: (_, c) => Transform.translate(
                                offset: Offset(0, -9 * Curves.easeInOut.transform(_float.value)),
                                child: Transform.scale(scale: 1 + 0.035 * _float.value, child: c),
                              ),
                              child: _logo(st),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Reveal(
                        a: _in,
                        from: 0.12,
                        child: Column(
                          children: [
                            ShaderMask(
                              shaderCallback: (r) => LinearGradient(
                                colors: [
                                  Color.lerp(accent, Colors.white, 0.35)!,
                                  accent,
                                  Color.lerp(accent, Colors.black, 0.2)!,
                                ],
                              ).createShader(r),
                              child: const Text(
                                'LIndy',
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1.6,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Melde dich mit deinem Schulkonto an.',
                              style: TextStyle(fontSize: 15.5, color: on.withValues(alpha: 0.72)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      Reveal(
                        a: _in,
                        from: 0.28,
                        child: GlassPanel(
                          radius: 32,
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              GlassField(
                                controller: _user,
                                hint: 'Benutzername',
                                icon: AppIcons.user,
                                autocorrect: false,
                                action: TextInputAction.next,
                                autofillHints: const [AutofillHints.username],
                              ),
                              const SizedBox(height: 10),
                              GlassField(
                                controller: _pass,
                                hint: 'Passwort',
                                icon: AppIcons.lock,
                                obscure: _hide,
                                autocorrect: false,
                                action: TextInputAction.done,
                                autofillHints: const [AutofillHints.password],
                                onSubmitted: (_) => _submit(),
                                suffix: Pressable(
                                  scale: 0.85,
                                  onTap: () => setState(() => _hide = !_hide),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Icon(
                                      _hide ? AppIcons.eye : AppIcons.eyeOff,
                                      size: 20,
                                      color: on.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Reveal(
                        a: _in,
                        from: 0.4,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 14, 6, 6),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              Haptic.tap();
                              setState(() => _remember = !_remember);
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Zugangsdaten speichern',
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w600,
                                      color: on.withValues(alpha: 0.85),
                                    ),
                                  ),
                                ),
                                GlassSwitch(value: _remember, onChanged: (v) => setState(() => _remember = v)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ShakeError(text: _error),
                      const SizedBox(height: 6),
                      Reveal(
                        a: _in,
                        from: 0.55,
                        child: GlassButton(
                          label: 'Anmelden',
                          icon: AppIcons.chevRight,
                          loading: _loading,
                          onPressed: _submit,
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
    );
  }
}
