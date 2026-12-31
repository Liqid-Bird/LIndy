import 'package:flutter/material.dart' hide Text;

import '../fun/share_util.dart';
import '../mail/gmail.dart';
import '../native.dart';
import '../ui/ui.dart';
import '../i18n.dart';

/// Anhaenge-Ablage: alle PDFs, Bilder und Dokumente aus den Mails an einem Ort.
class AttachmentsPage extends StatefulWidget {
  const AttachmentsPage({super.key});
  @override
  State<AttachmentsPage> createState() => _AttachmentsPageState();
}

class _AttachmentsPageState extends State<AttachmentsPage> {
  List<MailAttachment> _list = const [];
  bool _loading = true;
  String? _err;
  int _filter = 0; // 0 alle, 1 PDF, 2 Bilder, 3 Dokumente
  final _q = TextEditingController();
  final Set<String> _busy = {};

  @override
  void initState() {
    super.initState();
    MailService.instance.cachedAttachments().then((c) {
      if (mounted && _list.isEmpty) setState(() => _list = c);
    });
    _load();
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _err = null;
    });
    try {
      final l = await MailService.instance.attachments();
      if (mounted) setState(() => _list = l);
    } catch (e) {
      if (mounted) setState(() => _err = '$e');
    }
    if (mounted) setState(() => _loading = false);
  }

  static int _kind(MailAttachment a) {
    final n = a.name.toLowerCase();
    if (a.mime == 'application/pdf' || n.endsWith('.pdf')) return 1;
    if (a.mime.startsWith('image/')) return 2;
    return 3;
  }

  static IconData _icon(int k) => switch (k) {
    1 => AppIcons.pdf,
    2 => AppIcons.photo,
    _ => AppIcons.attach,
  };

  static String _size(int b) =>
      b >= 1024 * 1024 ? '${(b / 1024 / 1024).toStringAsFixed(1).replaceAll('.', ',')} MB' : '${(b / 1024).ceil()} KB';

  Future<void> _open(MailAttachment a) async {
    final key = '${a.messageId}/${a.attachmentId}';
    if (_busy.contains(key)) return;
    setState(() => _busy.add(key));
    try {
      final path = await MailService.instance.download(a);
      final ok = await LindyNative.openFile(path, a.mime.isEmpty ? '*/*' : a.mime);
      // keine App zum Oeffnen: dann wenigstens teilen/speichern
      if (!ok) await shareFile(path);
    } catch (e) {
      if (mounted) showToast(context, '$e', error: true);
    }
    if (mounted) setState(() => _busy.remove(key));
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final q = _q.text.trim().toLowerCase();
    final shown = _list
        .where((a) => _filter == 0 || _kind(a) == _filter)
        .where((a) => q.isEmpty || '${a.name} ${a.from} ${a.subject}'.toLowerCase().contains(q))
        .toList();
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: 'Anhänge',
                subtitle: '${_list.length} aus deinen Mails',
                onBack: () => Navigator.pop(context),
                trailing: _loading ? const GlassSpinner(radius: 10) : null,
              ),
              Expanded(
                child: DropRefresh(
                  onRefresh: _load,
                  child: ListView(
                    physics: skinPhysics(always: true),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                    children: [
                      Constrained(
                        maxWidth: 640,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            GlassSegments(
                              labels: const ['Alle', 'PDF', 'Bilder', 'Dokumente'],
                              index: _filter,
                              height: 40,
                              onChanged: (i) => setState(() => _filter = i),
                            ),
                            const SizedBox(height: 10),
                            GlassField(
                              controller: _q,
                              hint: 'Datei, Absender oder Betreff …',
                              icon: AppIcons.search,
                              onChanged: (_) => setState(() {}),
                            ),
                            const SizedBox(height: 12),
                            if (_err != null && _list.isEmpty)
                              FrostCard(
                                radius: 22,
                                child: Text(_err!, style: const TextStyle(fontSize: 15, height: 1.35)),
                              )
                            else if (shown.isEmpty && !_loading)
                              FrostCard(
                                radius: 22,
                                child: Text(
                                  'Keine Anhänge gefunden.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 15, color: on.withValues(alpha: 0.75)),
                                ),
                              )
                            else if (shown.isNotEmpty)
                              FrostCard(
                                radius: 26,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                                child: Column(
                                  children: [
                                    for (final (k, a) in shown.indexed) ...[
                                      if (k > 0) const Hairline(indent: 54),
                                      Pressable(
                                        scale: 0.985,
                                        onTap: () => _open(a),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 42,
                                                height: 42,
                                                decoration: ShapeDecoration(
                                                  color:
                                                      (_kind(a) == 1
                                                              ? const Color(0xFFFF453A)
                                                              : _kind(a) == 2
                                                              ? const Color(0xFF30C55A)
                                                              : accent)
                                                          .withValues(alpha: 0.16),
                                                  shape: RoundedSuperellipseBorder(
                                                    borderRadius: BorderRadius.circular(13),
                                                  ),
                                                ),
                                                child: _busy.contains('${a.messageId}/${a.attachmentId}')
                                                    ? const Center(child: GlassSpinner(radius: 9))
                                                    : Icon(
                                                        _icon(_kind(a)),
                                                        size: 21,
                                                        color: on.withValues(alpha: 0.85),
                                                      ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      a.name,
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        fontSize: 15.5,
                                                        fontWeight: FontWeight.w700,
                                                      ),
                                                    ),
                                                    Text(
                                                      '${a.from} · ${a.date.day}.${a.date.month}. · ${_size(a.size)}',
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.68)),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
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
            ],
          ),
        ),
      ),
    );
  }
}
