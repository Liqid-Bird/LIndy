import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../screens/calendar_page.dart';
import '../screens/overview_page.dart';
import '../settings.dart';
import '../ui/ui.dart';
import 'editor_ui.dart';
import 'page_layout.dart';
import '../i18n.dart';

/// Layout-Editor fuer Stundenliste und Kalender: Bereiche umsortieren, ausblenden,
/// vergroessern/verkleinern und Details an/aus. Mit Live-Vorschau.
class LayoutEditorPage extends StatefulWidget {
  final IndyApi api;
  final int initialPage; // 0 Stundenliste, 1 Kalender
  const LayoutEditorPage({
    super.key,
    required this.api,
    this.initialPage = 1,
  }); // nur noch der Indy-Tab (Uebersicht-Tab entfernt)
  @override
  State<LayoutEditorPage> createState() => _LayoutEditorPageState();
}

class _LayoutEditorPageState extends State<LayoutEditorPage> {
  PageLayout? _ov, _cal;
  String _savedOv = '', _savedCal = '';
  late final int _page = widget.initialPage;
  bool _info = true;
  final _dummy = ValueNotifier<int>(0);
  late final Widget _ovPreview = OverviewPage(api: widget.api, changed: _dummy);
  late final Widget _calPreview = CalendarPage(api: widget.api, changed: _dummy);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ov != null) return;
    final st = SettingsScope.of(context);
    _ov = PageLayout.decode('overview', st.layoutOverview);
    _cal = PageLayout.decode('calendar', st.layoutCalendar);
    _savedOv = _ov!.encode();
    _savedCal = _cal!.encode();
  }

  @override
  void dispose() {
    _dummy.dispose();
    super.dispose();
  }

  bool get _dirty => _ov!.encode() != _savedOv || _cal!.encode() != _savedCal;
  PageLayout get _cur => _page == 0 ? _ov! : _cal!;

  void _set(PageLayout l) => setState(() {
    if (_page == 0) {
      _ov = l;
    } else {
      _cal = l;
    }
  });

  void _save() {
    final st = SettingsScope.of(context);
    final ov = _ov!.encode(), cal = _cal!.encode();
    final std = PageLayout.standard('overview').encode(), stdC = PageLayout.standard('calendar').encode();
    st.update(() {
      st.layoutOverview = ov == std ? null : ov;
      st.layoutCalendar = cal == stdC ? null : cal;
    });
    Haptic.ok();
    showToast(context, 'Layout gespeichert');
    Navigator.pop(context);
  }

  Future<void> _close() async {
    if (!_dirty || await confirmDiscard(context)) {
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final l = _cur;
    final sections = {for (final s in PageLayout.sectionsOf(l.page)) s.id: s};
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        body: AppBackground(
          sigma: st.bgBlur,
          child: SafeArea(
            child: Column(
              children: [
                EditorTopBar(
                  title: 'Layout-Editor',
                  dirty: _dirty,
                  onClose: _close,
                  onSave: _save,
                  extra: [
                    if (!_info)
                      GlassIconButton(icon: AppIcons.help, size: 40, onTap: () => setState(() => _info = true)),
                  ],
                ),
                Expanded(
                  child: ListView(
                    physics: skinPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 40),
                    children: [
                      Constrained(
                        maxWidth: 640,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: !_info
                                  ? const SizedBox(width: double.infinity)
                                  : Padding(
                                      padding: const EdgeInsets.only(bottom: 16),
                                      child: EditorInfo(
                                        title: 'Was kann der Layout-Editor?',
                                        onHide: () => setState(() => _info = false),
                                        lines: const [
                                          (Icons.drag_indicator_rounded, 'Bereiche umsortieren: am Griff ziehen'),
                                          (AppIcons.eye, 'Bereiche ein- und ausblenden'),
                                          (AppIcons.sliders, 'Größe jedes Bereichs ändern (70 bis 150 %)'),
                                          (AppIcons.checkCircle, 'Details der Karten an- und ausschalten'),
                                        ],
                                        footer:
                                            'Für Stundenliste und Kalender. Frei verschieben, drehen, Fotos, '
                                            'Texte und Auren gibt es im Profil-Editor.',
                                      ),
                                    ),
                            ),
                            _preview(context, st),
                            const SizedBox(height: 22),
                            CellGroup(
                              header: 'Bereiche',
                              footer: 'Reihenfolge von oben nach unten, wie auf der Seite.',
                              children: [
                                ReorderableListView(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  buildDefaultDragHandles: false,
                                  proxyDecorator: (child, _, __) =>
                                      Material(type: MaterialType.transparency, child: child),
                                  // onReorderItem: Zielindex ist schon um das entfernte Element korrigiert
                                  onReorderItem: (from, to) {
                                    final order = List.of(l.order);
                                    final id = order.removeAt(from);
                                    order.insert(to, id);
                                    Haptic.select();
                                    _set(l.copyWith(order: order));
                                  },
                                  children: [
                                    for (var i = 0; i < l.order.length; i++)
                                      if (sections[l.order[i]] != null) _sectionRow(l, sections[l.order[i]]!, i),
                                  ],
                                ),
                              ],
                            ),
                            CellGroup(
                              header: 'Details',
                              children: [
                                for (final o in PageLayout.optionsOf(l.page))
                                  GlassCell(
                                    title: o.name,
                                    trailing: GlassSwitch(
                                      value: l.opt(o.id),
                                      onChanged: (v) => _set(l.copyWith(opts: {...l.opts, o.id: v})),
                                    ),
                                  ),
                              ],
                            ),
                            GlassButton(
                              label: 'Standard wiederherstellen',
                              icon: AppIcons.refresh,
                              onPressed: () {
                                Haptic.tap();
                                _set(PageLayout.standard(l.page));
                              },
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
      ),
    );
  }

  Widget _sectionRow(PageLayout l, SectionInfo info, int index) {
    final on = Theme.of(context).colorScheme.onSurface;
    final vis = l.visible(info.id);
    final sz = l.sizeOf(info.id);
    return Padding(
      key: ValueKey(info.id),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 6, 8, 6),
                  child: Icon(Icons.drag_indicator_rounded, color: on.withValues(alpha: 0.6)),
                ),
              ),
              Icon(info.icon, color: vis ? accent : on.withValues(alpha: 0.35), size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.name,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: vis ? on : on.withValues(alpha: 0.45),
                      ),
                    ),
                    Text(info.hint, style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.6))),
                  ],
                ),
              ),
              GlassSwitch(
                value: vis,
                onChanged: (v) {
                  final hidden = Set.of(l.hidden);
                  v ? hidden.remove(info.id) : hidden.add(info.id);
                  _set(l.copyWith(hidden: hidden));
                },
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !vis
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(left: 32, top: 4),
                    child: Row(
                      children: [
                        Text('Größe', style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7))),
                        Expanded(
                          child: GlassSlider(
                            value: sz,
                            min: PageLayout.minSize,
                            max: PageLayout.maxSize,
                            onChanged: (v) => _set(l.copyWith(size: {...l.size, info.id: (v * 20).round() / 20})),
                          ),
                        ),
                        SizedBox(
                          width: 48,
                          child: Text(
                            '${(sz * 100).round()} %',
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// Verkleinerte, echte Seite mit dem Entwurf.
  Widget _preview(BuildContext context, AppSettings st) {
    final mq = MediaQuery.of(context); // wird unten als Ganzes an die Vorschau weitergegeben
    final screen = mq.size;
    final h = math.min(screen.height * 0.42, 400.0);
    final w = h * screen.width / screen.height;
    return Center(
      child: Container(
        width: w,
        height: h,
        decoration: ShapeDecoration(
          shadows: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 24, offset: const Offset(0, 8))],
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(26),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.6), width: 1.5),
          ),
        ),
        child: ClipRSuperellipse(
          borderRadius: BorderRadius.circular(25),
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: screen.width,
              height: screen.height,
              child: IgnorePointer(
                child: GlassForceSimple(
                  child: PageLayoutScope(
                    overview: _ov,
                    calendar: _cal,
                    child: AppBackground(
                      sigma: st.bgBlur,
                      child: MediaQuery(
                        data: mq,
                        child: SafeArea(
                          child: IndexedStack(
                            index: _page,
                            children: [
                              TickerMode(enabled: _page == 0, child: _ovPreview),
                              TickerMode(enabled: _page == 1, child: _calPreview),
                            ],
                          ),
                        ),
                      ),
                    ),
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
