import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../models/equipment.dart';
import '../models/maintenance.dart';
import 'app_scope.dart';

/// 정비 완료 등록 다이얼로그 — [AppState.completeMaintenance] 호출.
class CompleteMaintenanceDialog extends StatefulWidget {
  const CompleteMaintenanceDialog({
    super.key,
    required this.equipmentId,
    this.title,
    this.scheduleId,
    this.ruleId,
    this.category,
    this.consumableId,
  });

  final String equipmentId;
  final String? title;
  final String? scheduleId;
  final String? ruleId;
  final String? category;
  final String? consumableId;

  static Future<MaintenanceRecord?> show(
    BuildContext context, {
    required String equipmentId,
    String? title,
    String? scheduleId,
    String? ruleId,
    String? category,
    String? consumableId,
  }) {
    return showDialog<MaintenanceRecord>(
      context: context,
      builder: (ctx) => CompleteMaintenanceDialog(
        equipmentId: equipmentId,
        title: title,
        scheduleId: scheduleId,
        ruleId: ruleId,
        category: category,
        consumableId: consumableId,
      ),
    );
  }

  @override
  State<CompleteMaintenanceDialog> createState() =>
      _CompleteMaintenanceDialogState();
}

class _CompleteMaintenanceDialogState extends State<CompleteMaintenanceDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _meter;
  late final TextEditingController _parts;
  late final TextEditingController _cost;
  late final TextEditingController _shop;
  late final TextEditingController _memo;
  late final TextEditingController _intervalDays;
  late final TextEditingController _intervalKm;
  late final TextEditingController _intervalHours;
  late DateTime _performedAt;
  late String _equipmentId;
  bool _createNext = true;
  bool _diy = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _equipmentId = widget.equipmentId;
    _title = TextEditingController(text: widget.title ?? '');
    _meter = TextEditingController();
    _parts = TextEditingController();
    _cost = TextEditingController(text: '0');
    _shop = TextEditingController();
    _memo = TextEditingController();
    _intervalDays = TextEditingController();
    _intervalKm = TextEditingController();
    _intervalHours = TextEditingController();
    _performedAt = DateTime.now();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_meter.text.isEmpty) {
      final eq = _equipment;
      if (eq is Vehicle) {
        _meter.text = '${eq.currentMileage}';
      } else if (eq is FarmMachine) {
        _meter.text = eq.currentHours.toStringAsFixed(1);
      }
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _meter.dispose();
    _parts.dispose();
    _cost.dispose();
    _shop.dispose();
    _memo.dispose();
    _intervalDays.dispose();
    _intervalKm.dispose();
    _intervalHours.dispose();
    super.dispose();
  }

  Equipment? get _equipment {
    final state = AppScope.of(context);
    for (final e in state.allEquipment) {
      if (e.id == _equipmentId) return e;
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final state = AppScope.of(context);
    final eq = _equipment;
    final parts = _parts.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final shop = _diy
        ? '자가정비'
        : (_shop.text.trim().isEmpty ? null : _shop.text.trim());
    try {
      final record = await state.completeMaintenance(
        equipmentId: _equipmentId,
        title: _title.text.trim(),
        performedAt: _performedAt,
        mileageAtService: eq is Vehicle ? int.tryParse(_meter.text) : null,
        hoursAtService: eq is FarmMachine ? double.tryParse(_meter.text) : null,
        cost: double.tryParse(_cost.text) ?? 0,
        parts: parts,
        shop: shop,
        memo: _memo.text.trim().isEmpty ? null : _memo.text.trim(),
        category: widget.category,
        consumableId: widget.consumableId,
        ruleId: widget.ruleId,
        scheduleId: widget.scheduleId,
        createNext: _createNext,
        overrideIntervalDays: int.tryParse(_intervalDays.text),
        overrideIntervalKm: int.tryParse(_intervalKm.text),
        overrideIntervalHours: double.tryParse(_intervalHours.text),
      );
      if (mounted) Navigator.pop(context, record);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('저장 실패: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final eq = _equipment;
    final isVehicle = eq is Vehicle;
    final meterLabel = isVehicle ? '주행거리 (km)' : '사용시간 (h)';

    return AlertDialog(
      title: const Text('정비 완료 등록'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Semantics(
                  label: '장비 선택',
                  child: DropdownButtonFormField<String>(
                    key: ValueKey(_equipmentId),
                    initialValue: _equipmentId,
                    decoration: const InputDecoration(labelText: '장비'),
                    items: state.allEquipment
                        .map(
                          (e) => DropdownMenuItem(
                            value: e.id,
                            child: Text(e.displayName),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _equipmentId = v;
                        final next = state.allEquipment.firstWhere(
                          (e) => e.id == v,
                        );
                        _meter.text = next is Vehicle
                            ? '${next.currentMileage}'
                            : (next as FarmMachine).currentHours
                                  .toStringAsFixed(1);
                      });
                    },
                  ),
                ),
                Semantics(
                  label: '정비 제목',
                  child: TextFormField(
                    controller: _title,
                    decoration: const InputDecoration(labelText: '제목'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? '제목을 입력하세요' : null,
                  ),
                ),
                Semantics(
                  label: '작업일',
                  button: true,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    minVerticalPadding: 12,
                    title: const Text('작업일'),
                    subtitle: Text(
                      DateFormat('yyyy.MM.dd').format(_performedAt),
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _performedAt,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now().add(const Duration(days: 1)),
                      );
                      if (picked != null) {
                        setState(() => _performedAt = picked);
                      }
                    },
                  ),
                ),
                Semantics(
                  label: meterLabel,
                  child: TextFormField(
                    controller: _meter,
                    decoration: InputDecoration(labelText: meterLabel),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    validator: (v) {
                      if (v == null || v.isEmpty) return '값을 입력하세요';
                      if (isVehicle) {
                        final n = int.tryParse(v);
                        if (n == null || n < 0) return '올바른 숫자를 입력하세요';
                      } else {
                        final n = double.tryParse(v);
                        if (n == null || n < 0) return '올바른 숫자를 입력하세요';
                      }
                      return null;
                    },
                  ),
                ),
                Semantics(
                  label: '부품 목록 쉼표로 구분',
                  child: TextFormField(
                    controller: _parts,
                    decoration: const InputDecoration(
                      labelText: '부품 (쉼표로 구분)',
                      hintText: '예: 오일필터, 엔진오일',
                    ),
                  ),
                ),
                Semantics(
                  label: '비용',
                  child: TextFormField(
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
                ),
                Semantics(
                  label: '자가정비 여부',
                  child: CheckboxListTile(
                    value: _diy,
                    onChanged: (v) => setState(() => _diy = v ?? false),
                    title: const Text('자가정비'),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                if (!_diy)
                  Semantics(
                    label: '정비소',
                    child: TextFormField(
                      controller: _shop,
                      decoration: const InputDecoration(labelText: '정비소 (선택)'),
                    ),
                  ),
                Semantics(
                  label: '메모',
                  child: TextFormField(
                    controller: _memo,
                    decoration: const InputDecoration(labelText: '메모'),
                    maxLines: 2,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '다음 주기 재정의 (선택)',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        label: '주기 일수',
                        child: TextFormField(
                          controller: _intervalDays,
                          decoration: const InputDecoration(labelText: '일'),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Semantics(
                        label: '주기 킬로미터',
                        child: TextFormField(
                          controller: _intervalKm,
                          decoration: const InputDecoration(labelText: 'km'),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Semantics(
                        label: '주기 시간',
                        child: TextFormField(
                          controller: _intervalHours,
                          decoration: const InputDecoration(labelText: 'h'),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Semantics(
                  label: '다음 일정 자동 생성',
                  child: CheckboxListTile(
                    value: _createNext,
                    onChanged: (v) => setState(() => _createNext = v ?? true),
                    title: const Text('다음 일정 자동 생성'),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('취소'),
        ),
        Semantics(
          label: '정비 완료 저장',
          button: true,
          child: FilledButton(
            onPressed: _saving ? null : _submit,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('저장'),
          ),
        ),
      ],
    );
  }
}
