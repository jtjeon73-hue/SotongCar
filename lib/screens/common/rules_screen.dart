import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/enums.dart';
import '../../models/equipment.dart';
import '../../models/maintenance_rule.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/condition_badge.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

/// 맞춤 점검주기(MaintenanceRule) 관리.
class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  String? _filterEquipmentId;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final rules = _filterEquipmentId == null
        ? state.maintenanceRules
        : state.rulesFor(_filterEquipmentId!);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: SectionHeader(
            title: '맞춤 점검주기',
            subtitle: '${rules.length}개 규칙',
            icon: Icons.rule_folder_outlined,
            actionLabel: '추가',
            onAction: state.allEquipment.isEmpty
                ? null
                : () => _editRule(context, null),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: DropdownButtonFormField<String?>(
            initialValue: _filterEquipmentId,
            decoration: const InputDecoration(
              labelText: '장비 필터',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: [
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('전체 장비'),
              ),
              ...state.allEquipment.map(
                (e) =>
                    DropdownMenuItem(value: e.id, child: Text(e.displayName)),
              ),
            ],
            onChanged: (v) => setState(() => _filterEquipmentId = v),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: state.allEquipment.isEmpty
              ? const EmptyState(
                  message: '먼저 장비를 등록하세요.',
                  icon: Icons.garage_outlined,
                )
              : rules.isEmpty
              ? EmptyState(
                  message: '등록된 점검주기가 없습니다.',
                  icon: Icons.rule,
                  actionLabel: '규칙 추가',
                  onAction: () => _editRule(context, null),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: rules.length,
                  itemBuilder: (context, i) {
                    final rule = rules[i];
                    Equipment? eq;
                    for (final e in state.allEquipment) {
                      if (e.id == rule.equipmentId) {
                        eq = e;
                        break;
                      }
                    }
                    final condition = state.evaluator.evaluateRule(
                      rule: rule,
                      data: state.data,
                    );
                    final intervals = <String>[
                      if (rule.intervalDays != null) '${rule.intervalDays}일',
                      if (rule.intervalKm != null) '${rule.intervalKm} km',
                      if (rule.intervalHours != null) '${rule.intervalHours} h',
                    ];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(rule.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              [
                                if (eq != null) eq.displayName,
                                if (rule.systemCategory != null)
                                  rule.systemCategory!,
                                if (intervals.isNotEmpty) intervals.join(' / '),
                                if (rule.whicheverFirst) '먼저 도래',
                              ].join(' · '),
                            ),
                            const SizedBox(height: 6),
                            ConditionBadge(condition: condition, dense: true),
                          ],
                        ),
                        isThreeLine: true,
                        trailing: PopupMenuButton<String>(
                          onSelected: (a) async {
                            if (a == 'edit') {
                              await _editRule(context, rule);
                            } else if (a == 'delete') {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('삭제 확인'),
                                  content: Text('"${rule.title}" 규칙을 삭제할까요?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: const Text('취소'),
                                    ),
                                    FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: BrandColors.danger,
                                      ),
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: const Text('삭제'),
                                    ),
                                  ],
                                ),
                              );
                              if (ok == true && context.mounted) {
                                await AppScope.of(
                                  context,
                                ).deleteMaintenanceRule(rule.id);
                              }
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'edit', child: Text('수정')),
                            PopupMenuItem(value: 'delete', child: Text('삭제')),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _editRule(
    BuildContext context,
    MaintenanceRule? existing,
  ) async {
    final state = AppScope.of(context);
    if (state.allEquipment.isEmpty) return;
    final result = await showDialog<MaintenanceRule>(
      context: context,
      builder: (ctx) => _RuleFormDialog(
        existing: existing,
        newId: state.newId(),
        equipment: state.allEquipment,
        selectedId:
            existing?.equipmentId ??
            _filterEquipmentId ??
            state.selectedEquipmentId ??
            state.allEquipment.first.id,
      ),
    );
    if (result == null) return;
    if (existing == null) {
      await state.addMaintenanceRule(result);
    } else {
      await state.updateMaintenanceRule(result);
    }
  }
}

class _RuleFormDialog extends StatefulWidget {
  const _RuleFormDialog({
    required this.existing,
    required this.newId,
    required this.equipment,
    required this.selectedId,
  });

  final MaintenanceRule? existing;
  final String newId;
  final List<Equipment> equipment;
  final String selectedId;

  @override
  State<_RuleFormDialog> createState() => _RuleFormDialogState();
}

class _RuleFormDialogState extends State<_RuleFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _category;
  late final TextEditingController _days;
  late final TextEditingController _km;
  late final TextEditingController _hours;
  late final TextEditingController _memo;
  late String _equipmentId;
  late bool _whicheverFirst;
  late bool _harsh;
  late bool _basedOnManual;
  late bool _active;
  late bool _farmingBefore;
  late bool _farmingAfter;
  late bool _longStorage;

  bool get _isFarm {
    for (final e in widget.equipment) {
      if (e.id == _equipmentId) return e is FarmMachine;
    }
    return false;
  }

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _category = TextEditingController(text: e?.systemCategory ?? '');
    _days = TextEditingController(
      text: e?.intervalDays != null ? '${e!.intervalDays}' : '',
    );
    _km = TextEditingController(
      text: e?.intervalKm != null ? '${e!.intervalKm}' : '',
    );
    _hours = TextEditingController(
      text: e?.intervalHours != null ? '${e!.intervalHours}' : '',
    );
    _memo = TextEditingController(text: e?.memo ?? '');
    _equipmentId = e?.equipmentId ?? widget.selectedId;
    _whicheverFirst = e?.whicheverFirst ?? true;
    _harsh = e?.harshCondition ?? false;
    _basedOnManual = e?.basedOnManual ?? true;
    _active = e?.active ?? true;
    _farmingBefore = e?.farmingSeasonBefore ?? false;
    _farmingAfter = e?.farmingSeasonAfter ?? false;
    _longStorage = e?.longStorage ?? false;
  }

  @override
  void dispose() {
    _title.dispose();
    _category.dispose();
    _days.dispose();
    _km.dispose();
    _hours.dispose();
    _memo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? '점검주기 추가' : '점검주기 수정'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  key: ValueKey(_equipmentId),
                  initialValue: _equipmentId,
                  decoration: const InputDecoration(labelText: '장비'),
                  items: widget.equipment
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.id,
                          child: Text(e.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _equipmentId = v!),
                ),
                TextFormField(
                  controller: _title,
                  decoration: const InputDecoration(labelText: '제목'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '제목을 입력하세요' : null,
                ),
                TextFormField(
                  controller: _category,
                  decoration: const InputDecoration(labelText: '계통·분류'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _days,
                        decoration: const InputDecoration(labelText: '주기 (일)'),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _km,
                        decoration: const InputDecoration(labelText: '주기 (km)'),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _hours,
                        decoration: const InputDecoration(labelText: '주기 (h)'),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                    ),
                  ],
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('먼저 도래하는 조건 적용'),
                  value: _whicheverFirst,
                  onChanged: (v) => setState(() => _whicheverFirst = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('가혹 조건'),
                  value: _harsh,
                  onChanged: (v) => setState(() => _harsh = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('사용설명서 기준'),
                  value: _basedOnManual,
                  onChanged: (v) => setState(() => _basedOnManual = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('활성'),
                  value: _active,
                  onChanged: (v) => setState(() => _active = v),
                ),
                if (_isFarm) ...[
                  const Divider(),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('농번기 전 점검'),
                    value: _farmingBefore,
                    onChanged: (v) => setState(() => _farmingBefore = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('농번기 후 점검'),
                    value: _farmingAfter,
                    onChanged: (v) => setState(() => _farmingAfter = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('장기 보관 점검'),
                    value: _longStorage,
                    onChanged: (v) => setState(() => _longStorage = v),
                  ),
                ],
                TextFormField(
                  controller: _memo,
                  decoration: const InputDecoration(labelText: '메모'),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('취소'),
        ),
        Semantics(
          label: '점검주기 저장',
          button: true,
          child: FilledButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;
              final e = widget.existing;
              FarmMachineType? farmType;
              for (final eq in widget.equipment) {
                if (eq.id == _equipmentId && eq is FarmMachine) {
                  farmType = eq.farmMachineType;
                  break;
                }
              }
              Navigator.pop(
                context,
                MaintenanceRule(
                  id: e?.id ?? widget.newId,
                  equipmentId: _equipmentId,
                  title: _title.text.trim(),
                  systemCategory: _category.text.trim().isEmpty
                      ? null
                      : _category.text.trim(),
                  intervalDays: int.tryParse(_days.text),
                  intervalKm: int.tryParse(_km.text),
                  intervalHours: double.tryParse(_hours.text),
                  whicheverFirst: _whicheverFirst,
                  lastServicedAt: e?.lastServicedAt,
                  lastMileage: e?.lastMileage,
                  lastHours: e?.lastHours,
                  nextDueAt: e?.nextDueAt,
                  nextDueMileage: e?.nextDueMileage,
                  nextDueHours: e?.nextDueHours,
                  harshCondition: _harsh,
                  memo: _memo.text.trim().isEmpty ? null : _memo.text.trim(),
                  basedOnManual: _basedOnManual,
                  active: _active,
                  seasonHints: e?.seasonHints ?? const [],
                  farmingSeasonBefore: _farmingBefore,
                  farmingSeasonAfter: _farmingAfter,
                  longStorage: _longStorage,
                  farmMachineType: farmType ?? e?.farmMachineType,
                ),
              );
            },
            child: const Text('저장'),
          ),
        ),
      ],
    );
  }
}
