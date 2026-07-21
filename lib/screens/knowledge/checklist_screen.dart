import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../models/content.dart';
import '../../services/content_catalog.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/risk_badge.dart';
import '../../widgets/safety_banner.dart';
import '../../widgets/section_header.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key, required this.id});

  final String id;

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late List<InspectionChecklistItem> _items;
  InspectionChecklist? _checklist;

  @override
  void initState() {
    super.initState();
    _checklist = ContentCatalog.instance.findByIdAs<InspectionChecklist>(
      widget.id,
    );
    _items =
        _checklist?.items.map((e) => e.copyWith(completed: false)).toList() ??
        [];
  }

  @override
  Widget build(BuildContext context) {
    final checklist = _checklist;
    if (checklist == null) {
      return EmptyState(
        message: '체크리스트를 찾을 수 없습니다.',
        actionLabel: '뒤로',
        onAction: () => context.pop(),
      );
    }

    final done = _items.where((i) => i.completed).length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionHeader(
          title: checklist.title,
          subtitle: '${checklist.description} · $done/${_items.length} 완료',
        ),
        if (checklist.riskLevel != null) ...[
          RiskBadge(level: checklist.riskLevel!),
          const SizedBox(height: 12),
        ],
        const SafetyBanner(dense: true),
        const SizedBox(height: 16),
        if (_items.isEmpty)
          const EmptyState(message: '점검 항목이 없습니다.')
        else
          ..._items.asMap().entries.map((entry) {
            final i = entry.key;
            final item = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: CheckboxListTile(
                value: item.completed,
                onChanged: (v) {
                  setState(() {
                    _items[i] = item.copyWith(completed: v ?? false);
                  });
                },
                title: Text(item.title),
                subtitle: Text(
                  [
                    item.description,
                    if (item.howToCheck != null) '방법: ${item.howToCheck}',
                    if (item.normalState != null) '정상: ${item.normalState}',
                  ].where((s) => s.isNotEmpty).join('\n'),
                ),
                secondary: RiskBadge(level: item.riskLevel, compact: true),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            );
          }),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _items.isEmpty
              ? null
              : () => _saveRecord(context, checklist),
          icon: const Icon(Icons.save_outlined),
          label: const Text('점검 결과 저장'),
        ),
      ],
    );
  }

  Future<void> _saveRecord(
    BuildContext context,
    InspectionChecklist checklist,
  ) async {
    final state = AppScope.of(context);
    final equipmentId = state.selectedEquipmentId;
    if (equipmentId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('저장하려면 장비를 선택하세요.')));
      return;
    }
    final passed = _items.every((i) => i.completed);
    await state.addInspectionRecord(
      InspectionRecord(
        id: state.newId(),
        equipmentId: equipmentId,
        checklistId: checklist.id,
        completedAt: DateTime.now(),
        title: checklist.title,
        itemResults: _items,
        passed: passed,
      ),
    );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(passed ? '점검 완료로 저장했습니다.' : '점검 결과를 저장했습니다.')),
      );
    }
  }
}
