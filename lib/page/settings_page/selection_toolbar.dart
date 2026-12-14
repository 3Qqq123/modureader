import 'package:flutter/material.dart';
import 'package:modu_reader/config/reader_features.dart';
import 'package:modu_reader/config/shared_preference_provider.dart';
import 'package:modu_reader/l10n/modu_strings.dart';
import 'package:modu_reader/models/selection_toolbar.dart';
import 'package:modu_reader/page/settings_page/selection_search.dart';
import 'package:modu_reader/widgets/context_menu/selection_toolbar_labels.dart';
import 'package:modu_reader/widgets/reading_page/reader_popup.dart';

Future<void> showSelectionToolbarSettings(BuildContext context,
        {bool readerAppearance = false}) =>
    showReaderPopup(context,
        readerAppearance: readerAppearance,
        allowWindowAdjustment: true,
        enableDrag: false,
        builder: (context) => Scaffold(
            appBar: AppBar(
                title: Text(
                    ModuStrings.text(context, '划词工具栏', 'Selection toolbar')),
                automaticallyImplyLeading: false,
                actions: [
                  IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context))
                ]),
            body: const SelectionToolbarSettings()));

class SelectionToolbarSettings extends StatefulWidget {
  const SelectionToolbarSettings({super.key});
  @override
  State<SelectionToolbarSettings> createState() =>
      _SelectionToolbarSettingsState();
}

class _SelectionToolbarSettingsState extends State<SelectionToolbarSettings> {
  bool _busy = false;
  String? _error;

  Future<void> _save(SelectionToolbarConfig config) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await Prefs().saveSelectionToolbar(config);
    } catch (_) {
      if (mounted) {
        setState(() => _error = ModuStrings.text(
            context, '保存失败，请重试。', 'Could not save toolbar settings.'));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _reorder(int from, int to, bool annotations,
      List<SelectionToolbarItem> group) {
    if (_busy) return;
    final reordered = [...group];
    reordered.insert(to, reordered.removeAt(from));
    final ids = group.map((item) => item.id).toSet();
    var index = 0;
    final config = Prefs().selectionToolbar;
    _save(config.copyWith(items: [
      for (final item in config.items)
        ids.contains(item.id) ? reordered[index++] : item,
    ]));
  }

  Widget _list(List<SelectionToolbarItem> items, bool annotations) =>
      ReorderableListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        buildDefaultDragHandles: false,
        itemCount: items.length,
        onReorderItem: (a, b) => _reorder(a, b, annotations, items),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            key: ValueKey(item.id),
            leading: Icon(selectionToolbarIcon(item)),
            title: Text(selectionToolbarLabel(context, item)),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Switch(value: item.enabled, onChanged: _busy ? null : (enabled) {
                final config = Prefs().selectionToolbar;
                _save(config.copyWith(items: [
                  for (final current in config.items)
                    current.id == item.id
                        ? current.copyWith(enabled: enabled) : current,
                ]));
              }),
              ReorderableDragStartListener(index: index, enabled: !_busy,
                  child: const Padding(padding: EdgeInsets.all(12),
                      child: Icon(Icons.drag_handle))),
            ]),
          );
        },
      );

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: Prefs(),
    builder: (context, _) {
      final config = Prefs().selectionToolbar;
      final items = config.items.where((item) =>
          ReaderFeatures.allowsSelectionAction(item.action)).toList();
      return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 100), children: [
        SwitchListTile(
          title: Text(ModuStrings.text(context, '选中文字时显示工具栏',
              'Show toolbar when selecting text')),
          value: config.enabled,
          onChanged: _busy ? null : (enabled) =>
              _save(config.copyWith(enabled: enabled)),
        ),
        ListTile(
          leading: const Icon(Icons.travel_explore),
          title: Text(ModuStrings.text(context, '选词搜索', 'Selection search')),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(title: Text(ModuStrings.text(
                  context, '选词搜索', 'Selection search'))),
              body: const SelectionSearchSettings(),
            ),
          )),
        ),
        _list(items, false),
        OutlinedButton.icon(icon: const Icon(Icons.restore),
          label: Text(ModuStrings.text(context, '恢复默认', 'Restore defaults')),
          onPressed: _busy ? null : () => _save(config.restoreDefaults())),
        if (_error != null) Text(_error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error)),
      ]);
    },
  );
}
