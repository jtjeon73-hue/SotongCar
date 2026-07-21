import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../models/equipment.dart';
import '../../models/maintenance.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/complete_maintenance_dialog.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/section_header.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final records = [...state.maintenanceRecords]
      ..sort((a, b) => b.performedAt.compareTo(a.performedAt));
    final money = NumberFormat.currency(locale: 'ko_KR', symbol: '₩');
    final dateFmt = DateFormat('yyyy.MM.dd');
    final fmt = NumberFormat('#,###');

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: SectionHeader(
            title: '정비 이력',
            subtitle: '${records.length}건',
            icon: Icons.history,
            actionLabel: '정비 완료 등록',
            onAction: () => _completeNew(context),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => _editRecord(context, null),
              child: const Text('간단 기록 추가 (레거시)'),
            ),
          ),
        ),
        Expanded(
          child: records.isEmpty
              ? EmptyState(
                  message: '정비 이력이 없습니다.',
                  actionLabel: '정비 완료 등록',
                  onAction: () => _completeNew(context),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: records.length,
                  itemBuilder: (context, i) {
                    final r = records[i];
                    Equipment? eq;
                    for (final e in state.allEquipment) {
                      if (e.id == r.equipmentId) {
                        eq = e;
                        break;
                      }
                    }
                    final meter = <String>[
                      if (r.mileageAtService != null)
                        '${fmt.format(r.mileageAtService)} km',
                      if (r.hoursAtService != null)
                        '${r.hoursAtService!.toStringAsFixed(1)} h',
                    ];
                    final next = <String>[
                      if (r.nextDueAt != null)
                        '다음 ${dateFmt.format(r.nextDueAt!)}',
                      if (r.nextDueMileage != null)
                        '다음 ${fmt.format(r.nextDueMileage)} km',
                      if (r.nextDueHours != null)
                        '다음 ${r.nextDueHours!.toStringAsFixed(1)} h',
                    ];
                    final subtitleParts = <String>[
                      dateFmt.format(r.performedAt),
                      if (eq != null) eq.displayName,
                      if (meter.isNotEmpty) meter.join(' · '),
                      if (r.cost > 0) money.format(r.cost),
                      if (r.parts.isNotEmpty) '부품: ${r.parts.join(', ')}',
                      if (next.isNotEmpty) next.join(' · '),
                    ];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(r.title),
                        subtitle: Text(subtitleParts.join(' · ')),
                        isThreeLine: subtitleParts.length > 3,
                        trailing: PopupMenuButton<String>(
                          onSelected: (a) async {
                            if (a == 'edit') {
                              await _editRecord(context, r);
                            } else if (a == 'delete') {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('삭제 확인'),
                                  content: Text('"${r.title}" 이력을 삭제할까요?'),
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
                                ).deleteMaintenance(r.id);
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

  Future<void> _completeNew(BuildContext context) async {
    final state = AppScope.of(context);
    if (state.allEquipment.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('먼저 장비를 등록하세요.')));
      return;
    }
    final id = state.selectedEquipmentId ?? state.allEquipment.first.id;
    await CompleteMaintenanceDialog.show(context, equipmentId: id);
  }

  Future<void> _editRecord(
    BuildContext context,
    MaintenanceRecord? existing,
  ) async {
    final state = AppScope.of(context);
    if (state.allEquipment.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('먼저 장비를 등록하세요.')));
      return;
    }
    final result = await showDialog<MaintenanceRecord>(
      context: context,
      builder: (ctx) => _MaintenanceFormDialog(
        existing: existing,
        newId: state.newId(),
        equipment: state.allEquipment,
        selectedId: state.selectedEquipmentId ?? state.allEquipment.first.id,
      ),
    );
    if (result == null) return;
    if (existing == null) {
      await state.addMaintenance(result);
    } else {
      await state.updateMaintenance(result);
    }
  }
}

class _MaintenanceFormDialog extends StatefulWidget {
  const _MaintenanceFormDialog({
    required this.existing,
    required this.newId,
    required this.equipment,
    required this.selectedId,
  });

  final MaintenanceRecord? existing;
  final String newId;
  final List<Equipment> equipment;
  final String selectedId;

  @override
  State<_MaintenanceFormDialog> createState() => _MaintenanceFormDialogState();
}

class _MaintenanceFormDialogState extends State<_MaintenanceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _cost;
  late final TextEditingController _shop;
  late final TextEditingController _memo;
  late String _equipmentId;
  late DateTime _performedAt;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _cost = TextEditingController(text: e != null ? '${e.cost}' : '0');
    _shop = TextEditingController(text: e?.shop ?? '');
    _memo = TextEditingController(text: e?.memo ?? '');
    _equipmentId = e?.equipmentId ?? widget.selectedId;
    _performedAt = e?.performedAt ?? DateTime.now();
  }

  @override
  void dispose() {
    _title.dispose();
    _cost.dispose();
    _shop.dispose();
    _memo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? '정비 기록 추가' : '정비 기록 수정'),
      content: SizedBox(
        width: 420,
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
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('작업일'),
                  subtitle: Text(DateFormat('yyyy.MM.dd').format(_performedAt)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _performedAt,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(const Duration(days: 1)),
                    );
                    if (picked != null) setState(() => _performedAt = picked);
                  },
                ),
                TextFormField(
                  controller: _cost,
                  decoration: const InputDecoration(labelText: '비용 (원)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  validator: (v) {
                    final n = double.tryParse(v ?? '');
                    if (n == null || n < 0) return '올바른 금액을 입력하세요';
                    return null;
                  },
                ),
                TextFormField(
                  controller: _shop,
                  decoration: const InputDecoration(labelText: '정비소 (선택)'),
                ),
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
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            final e = widget.existing;
            Navigator.pop(
              context,
              MaintenanceRecord(
                id: e?.id ?? widget.newId,
                equipmentId: _equipmentId,
                title: _title.text.trim(),
                performedAt: _performedAt,
                cost: double.parse(_cost.text),
                shop: _shop.text.trim().isEmpty ? null : _shop.text.trim(),
                memo: _memo.text.trim().isEmpty ? null : _memo.text.trim(),
                category: e?.category,
                mileageAtService: e?.mileageAtService,
                hoursAtService: e?.hoursAtService,
                parts: e?.parts ?? const [],
                nextDueAt: e?.nextDueAt,
                nextDueMileage: e?.nextDueMileage,
                nextDueHours: e?.nextDueHours,
              ),
            );
          },
          child: const Text('저장'),
        ),
      ],
    );
  }
}
