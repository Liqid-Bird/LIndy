import 'package:flutter/material.dart' hide Text;

import '../fun/p5.dart';
import '../native.dart';
import '../ui/ui.dart';
import '../version.dart';
import '../i18n.dart';

// ===================================================================
//  Über uns: wer hinter LIndy steckt
// ===================================================================

const _github = 'https://github.com/Liquid-Bird';
const _steam = 'https://steamcommunity.com/id/Liquid_Bird/';
const _maleanaGithub = 'https://github.com/maleanaa';
const _maleanaInsta = 'https://www.instagram.com/dan_klei1/';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});
  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final _taps = TapCounter();

  Future<void> _open(String url) async {
    final ok = await LindyNative.openUrl(url);
    if (!ok && mounted) showToast(context, 'Link konnte nicht geöffnet werden', error: true);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(title: 'Über uns', onBack: () => Navigator.pop(context)),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                  children: [
                    Constrained(
                      maxWidth: 640,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Liquid-Bird: Entwickler
                          _Person(
                            avatar: GestureDetector(
                              onTap: () {
                                if (_taps.tap()) openP5(context);
                              },
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/fx/liquid_bird.jpg',
                                  width: 96,
                                  height: 96,
                                  fit: BoxFit.cover,
                                  cacheWidth: 300,
                                ),
                              ),
                            ),
                            name: 'Liquid-Bird',
                            role: 'Entwickler von LIndy',
                            text: null,
                            links: [
                              _LinkButton(logo: 'assets/fx/github.png', label: 'GitHub', onTap: () => _open(_github)),
                              _LinkButton(logo: 'assets/fx/steam.png', label: 'Steam', onTap: () => _open(_steam)),
                            ],
                          ),
                          // Maleana
                          ...[
                            const SizedBox(height: 14),
                            _Person(
                              avatar: ClipOval(
                                child: Image.asset(
                                  'assets/fx/maleana.jpg',
                                  width: 96,
                                  height: 96,
                                  fit: BoxFit.cover,
                                  cacheWidth: 300,
                                ),
                              ),
                              name: 'Maleana',
                              role: 'Ideen & Design',
                              text: 'Schlägt neue Ideen und Features vor und gestaltet Logo und QR-Code-Poster.',
                              links: [
                                _LinkButton(
                                  logo: 'assets/fx/github.png',
                                  label: 'GitHub',
                                  onTap: () => _open(_maleanaGithub),
                                ),
                                _LinkButton(
                                  logo: 'assets/fx/instagram.png',
                                  label: 'Instagram',
                                  onTap: () => _open(_maleanaInsta),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 14),
                          // Claude: Mithilfe beim Code
                          _Person(
                            avatar: ClipOval(
                              child: Image.asset('assets/fx/claude.png', width: 96, height: 96, fit: BoxFit.cover),
                            ),
                            name: 'Claude',
                            role: 'KI-Assistent von Anthropic',
                            text:
                                'Hat beim Programmieren von LIndy geholfen: Code schreiben, Fehler suchen, '
                                'Ideen ausarbeiten.',
                            links: const [],
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'LIndy $kLindyVersion (Build $kLindyBuild)',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: on.withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Person extends StatelessWidget {
  final Widget avatar;
  final String name, role;
  final String? text;
  final List<Widget> links;
  const _Person({
    required this.avatar,
    required this.name,
    required this.role,
    required this.text,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final t = text;
    return FrostCard(
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          avatar,
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: -0.4)),
          const SizedBox(height: 2),
          Text(
            role,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: on.withValues(alpha: 0.65)),
          ),
          if (t != null) ...[
            const SizedBox(height: 10),
            Text(
              t,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.85)),
            ),
          ],
          if (links.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: links),
          ],
        ],
      ),
    );
  }
}

/// Link-Knopf mit Logo (GitHub, Steam). Das Logo sitzt auf einem weissen Kreis,
/// damit auch das schwarze GitHub-Logo im dunklen Modus sichtbar bleibt.
class _LinkButton extends StatelessWidget {
  final String logo, label;
  final VoidCallback onTap;
  const _LinkButton({required this.logo, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 6, 16, 6),
        decoration: ShapeDecoration(
          color: on.withValues(alpha: 0.08),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: on.withValues(alpha: 0.12)),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: ClipOval(child: Image.asset(logo, fit: BoxFit.contain)),
            ),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}
