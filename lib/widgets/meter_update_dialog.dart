import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../models/enums.dart';
import '../models/equipment.dart';
import '../theme/brand_colors.dart';
import 'app_scope.dart';

/// 주행거리·사용시간 갱신 다이얼로그.
/// 감소 시 예외 사유 필수 — [AppState.updateMileage] / [updateHours].
class MeterUpdateDialog extends StatefulWidget {
  const MeterUpdateDialog({super.key, required this.equipment});

  final Equipment equipment;

  static Future<bool> show(BuildContext context, Equipment equipment) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => MeterUpdateDialog(equipment: equipment),
    );
    return result == true;
  }

  @override
  State<MeterUpdateDialog> createState() => _MeterUpdateDialogState();
}

class _MeterUpdateDialogState extends State<MeterUpdateDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _value;
  late final TextEditingController _reason;
  late final TextEditingController _memo;
  bool _saving = false;

  bool get _isMileage => widget.equipment is Vehicle;

  double get _previous => _isMileage
      ? (widget.equipment as Vehicle).currentMileage.toDouble()
      : (widget.equipment as FarmMachine).currentHours;

  double? get _newValue {
    if (_isMileage) return int.tryParse(_value.text)?.toDouble();
    return double.tryParse(_value.text);
  }

  double get _delta {
    final n = _newValue;
    if (n == null) return 0;
    return n - _previous;
  }

  bool get _isDecrease {
    final n = _newValue;
    if (n == null) return false;
    return n < _previous;
  }

  @override
  void initState() {
    super.initState();
    _value = TextEditingController(
      text: _isMileage
          ? '${(widget.equipment as Vehicle).currentMileage}'
          : (widget.equipment as FarmMachine).currentHours.toStringAsFixed(1),
    );
    _reason = TextEditingController();
    _memo = TextEditingController();
    _value.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _value.dispose();
    _reason.dispose();
    _memo.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final state = AppScope.of(context);
    final reason = _reason.text.trim().isEmpty ? null : _reason.text.trim();
    final memo = _memo.text.trim().isEmpty ? null : _memo.text.trim();
    try {
      if (_isMileage) {
        await state.updateMileage(
          widget.equipment.id,
          int.parse(_value.text),
          exceptionReason: reason,
          memo: memo,
        );
      } else {
        await state.updateHours(
          widget.equipment.id,
          double.parse(_value.text),
          exceptionReason: reason,
          memo: memo,
        );
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,###.##');
    final unit = _isMileage ? 'km' : 'h';
    final title = _isMileage ? '주행거리 수정' : '사용시간 수정';
    final kind = _isMileage ? MeterKind.mileage : MeterKind.hours;

    return AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '이전 값: ${fmt.format(_previous)} $unit',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Semantics(
                  label: '새 ${kind == MeterKind.mileage ? '주행거리' : '사용시간'}',
                  child: TextFormField(
                    controller: _value,
                    decoration: InputDecoration(
                      labelText: '새 값 ($unit)',
                      suffixText: unit,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    validator: (v) {
                      if (v == null || v.isEmpty) return '값을 입력하세요';
                      if (_isMileage) {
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
                const SizedBox(height: 8),
                Text(
                  '변화량: ${_delta >= 0 ? '+' : ''}${fmt.format(_delta)} $unit',
                  style: TextStyle(
                    color: _isDecrease
                        ? BrandColors.danger
                        : BrandColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_isDecrease) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: BrandColors.danger.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: BrandColors.danger.withValues(alpha: 0.3),
                      ),
                    ),
                    child: const Text(
                      '값이 감소했습니다. 계기 교체·오류 수정 등 예외 사유를 입력하세요.',
                      style: TextStyle(color: BrandColors.danger),
                    ),
                  ),
                  Semantics(
                    label: '감소 예외 사유',
                    child: TextFormField(
                      controller: _reason,
                      decoration: const InputDecoration(
                        labelText: '예외 사유 (필수)',
                      ),
                      maxLines: 2,
                      validator: (v) {
                        if (!_isDecrease) return null;
                        if (v == null || v.trim().isEmpty) {
                          return '감소 시 예외 사유가 필요합니다';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
                Semantics(
                  label: '메모',
                  child: TextFormField(
                    controller: _memo,
                    decoration: const InputDecoration(labelText: '메모 (선택)'),
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context, false),
          child: const Text('취소'),
        ),
        Semantics(
          label: '계기 값 저장',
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
