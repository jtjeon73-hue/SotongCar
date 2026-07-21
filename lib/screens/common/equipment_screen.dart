import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/enums.dart';
import '../../models/equipment.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/meter_update_dialog.dart';
import '../../widgets/section_header.dart';

class EquipmentScreen extends StatefulWidget {
  const EquipmentScreen({super.key});

  @override
  State<EquipmentScreen> createState() => _EquipmentScreenState();
}

class _EquipmentScreenState extends State<EquipmentScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: SectionHeader(
            title: '장비 관리',
            subtitle:
                '자동차 ${state.vehicles.length}대 · 농기계 ${state.farmMachines.length}대',
            actionLabel: '추가',
            onAction: () => _showAddSheet(context),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Semantics(
                label: '맞춤 점검주기',
                button: true,
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () => context.go('/rules'),
                    icon: const Icon(Icons.rule_folder_outlined, size: 18),
                    label: const Text('점검주기'),
                  ),
                ),
              ),
              Semantics(
                label: '백업 복원',
                button: true,
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () => context.go('/backup'),
                    icon: const Icon(Icons.backup_outlined, size: 18),
                    label: const Text('백업·복원'),
                  ),
                ),
              ),
              SizedBox(
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () => _exportJson(context),
                  icon: const Icon(Icons.copy, size: 18),
                  label: const Text('빠른 내보내기'),
                ),
              ),
            ],
          ),
        ),
        TabBar(
          controller: _tabs,
          labelColor: BrandColors.deepNavy,
          tabs: const [
            Tab(text: '자동차'),
            Tab(text: '농기계'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              _VehicleList(
                onEdit: (v) => _editVehicle(context, v),
                onDelete: (v) => _confirmDelete(
                  context,
                  title: v.displayName,
                  onConfirm: () => state.deleteVehicle(v.id),
                ),
                onMileage: (v) => _updateMileage(context, v),
              ),
              _FarmList(
                onEdit: (m) => _editFarm(context, m),
                onDelete: (m) => _confirmDelete(
                  context,
                  title: m.displayName,
                  onConfirm: () => state.deleteFarmMachine(m.id),
                ),
                onHours: (m) => _updateHours(context, m),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _confirmDelete(
    BuildContext context, {
    required String title,
    required Future<void> Function() onConfirm,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('삭제 확인'),
        content: Text('"$title"을(를) 삭제할까요? 관련 정비·일정도 함께 삭제됩니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('취소'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: BrandColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
    if (ok == true) await onConfirm();
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.directions_car,
                color: BrandColors.autoBlue,
              ),
              title: const Text('자동차 추가'),
              onTap: () {
                Navigator.pop(ctx);
                _editVehicle(context, null);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.agriculture,
                color: BrandColors.agriGreen,
              ),
              title: const Text('농기계 추가'),
              onTap: () {
                Navigator.pop(ctx);
                _editFarm(context, null);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editVehicle(BuildContext context, Vehicle? existing) async {
    final state = AppScope.of(context);
    final result = await showDialog<Vehicle>(
      context: context,
      builder: (ctx) =>
          _VehicleFormDialog(existing: existing, newId: state.newId()),
    );
    if (result == null) return;
    if (existing == null) {
      await state.addVehicle(result);
    } else {
      await state.updateVehicle(result);
    }
  }

  Future<void> _editFarm(BuildContext context, FarmMachine? existing) async {
    final state = AppScope.of(context);
    final result = await showDialog<FarmMachine>(
      context: context,
      builder: (ctx) =>
          _FarmFormDialog(existing: existing, newId: state.newId()),
    );
    if (result == null) return;
    if (existing == null) {
      await state.addFarmMachine(result);
    } else {
      await state.updateFarmMachine(result);
    }
  }

  Future<void> _updateMileage(BuildContext context, Vehicle v) async {
    await MeterUpdateDialog.show(context, v);
  }

  Future<void> _updateHours(BuildContext context, FarmMachine m) async {
    await MeterUpdateDialog.show(context, m);
  }

  Future<void> _exportJson(BuildContext context) async {
    final json = AppScope.of(context).exportJson();
    await Clipboard.setData(ClipboardData(text: json));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('JSON을 클립보드에 복사했습니다.')));
    }
  }
}

class _VehicleList extends StatelessWidget {
  const _VehicleList({
    required this.onEdit,
    required this.onDelete,
    required this.onMileage,
  });

  final ValueChanged<Vehicle> onEdit;
  final ValueChanged<Vehicle> onDelete;
  final ValueChanged<Vehicle> onMileage;

  @override
  Widget build(BuildContext context) {
    final vehicles = AppScope.of(context).vehicles;
    if (vehicles.isEmpty) {
      return const EmptyState(
        message: '등록된 자동차가 없습니다.',
        icon: Icons.directions_car_outlined,
      );
    }
    final fmt = NumberFormat('#,###');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vehicles.length,
      itemBuilder: (context, i) {
        final v = vehicles[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0x1A1E5AA8),
              child: Icon(Icons.directions_car, color: BrandColors.autoBlue),
            ),
            title: Text(v.displayName),
            subtitle: Text(
              '${v.maker} ${v.model} (${v.year}) · ${fmt.format(v.currentMileage)} km',
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (a) {
                switch (a) {
                  case 'mileage':
                    onMileage(v);
                  case 'edit':
                    onEdit(v);
                  case 'delete':
                    onDelete(v);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'mileage', child: Text('주행거리')),
                PopupMenuItem(value: 'edit', child: Text('수정')),
                PopupMenuItem(value: 'delete', child: Text('삭제')),
              ],
            ),
            onTap: () => AppScope.of(context).selectEquipment(v.id),
          ),
        );
      },
    );
  }
}

class _FarmList extends StatelessWidget {
  const _FarmList({
    required this.onEdit,
    required this.onDelete,
    required this.onHours,
  });

  final ValueChanged<FarmMachine> onEdit;
  final ValueChanged<FarmMachine> onDelete;
  final ValueChanged<FarmMachine> onHours;

  @override
  Widget build(BuildContext context) {
    final machines = AppScope.of(context).farmMachines;
    if (machines.isEmpty) {
      return const EmptyState(
        message: '등록된 농기계가 없습니다.',
        icon: Icons.agriculture_outlined,
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: machines.length,
      itemBuilder: (context, i) {
        final m = machines[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0x1A2E7D32),
              child: Icon(Icons.agriculture, color: BrandColors.agriGreen),
            ),
            title: Text(m.displayName),
            subtitle: Text(
              '${m.maker} ${m.model} · ${m.currentHours.toStringAsFixed(1)} h',
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (a) {
                switch (a) {
                  case 'hours':
                    onHours(m);
                  case 'edit':
                    onEdit(m);
                  case 'delete':
                    onDelete(m);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'hours', child: Text('사용시간')),
                PopupMenuItem(value: 'edit', child: Text('수정')),
                PopupMenuItem(value: 'delete', child: Text('삭제')),
              ],
            ),
            onTap: () => AppScope.of(context).selectEquipment(m.id),
          ),
        );
      },
    );
  }
}

class _VehicleFormDialog extends StatefulWidget {
  const _VehicleFormDialog({required this.existing, required this.newId});

  final Vehicle? existing;
  final String newId;

  @override
  State<_VehicleFormDialog> createState() => _VehicleFormDialogState();
}

class _VehicleFormDialogState extends State<_VehicleFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nick;
  late final TextEditingController _maker;
  late final TextEditingController _model;
  late final TextEditingController _year;
  late final TextEditingController _mileage;
  late VehicleType _type;
  late FuelType _fuel;
  late TransmissionType _trans;
  DateTime? _inspectionDueAt;
  DateTime? _insuranceExpiresAt;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nick = TextEditingController(text: e?.nickname ?? '');
    _maker = TextEditingController(text: e?.maker ?? '');
    _model = TextEditingController(text: e?.model ?? '');
    _year = TextEditingController(text: '${e?.year ?? DateTime.now().year}');
    _mileage = TextEditingController(text: '${e?.currentMileage ?? 0}');
    _type = e?.vehicleType ?? VehicleType.passenger;
    _fuel = e?.fuelType ?? FuelType.gasoline;
    _trans = e?.transmission ?? TransmissionType.automatic;
    _inspectionDueAt = e?.inspectionDueAt;
    _insuranceExpiresAt = e?.insuranceExpiresAt;
  }

  @override
  void dispose() {
    _nick.dispose();
    _maker.dispose();
    _model.dispose();
    _year.dispose();
    _mileage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? '자동차 추가' : '자동차 수정'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nick,
                  decoration: const InputDecoration(labelText: '별칭'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '별칭을 입력하세요' : null,
                ),
                TextFormField(
                  controller: _maker,
                  decoration: const InputDecoration(labelText: '제조사'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '제조사를 입력하세요' : null,
                ),
                TextFormField(
                  controller: _model,
                  decoration: const InputDecoration(labelText: '모델'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '모델을 입력하세요' : null,
                ),
                TextFormField(
                  controller: _year,
                  decoration: const InputDecoration(labelText: '연식'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 1970 || n > DateTime.now().year + 1) {
                      return '올바른 연식을 입력하세요';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _mileage,
                  decoration: const InputDecoration(labelText: '주행거리 (km)'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 0) return '올바른 숫자를 입력하세요';
                    return null;
                  },
                ),
                DropdownButtonFormField<VehicleType>(
                  key: ValueKey(_type),
                  initialValue: _type,
                  decoration: const InputDecoration(labelText: '차종'),
                  items: VehicleType.values
                      .map(
                        (t) =>
                            DropdownMenuItem(value: t, child: Text(t.labelKo)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _type = v!),
                ),
                DropdownButtonFormField<FuelType>(
                  key: ValueKey(_fuel),
                  initialValue: _fuel,
                  decoration: const InputDecoration(labelText: '연료'),
                  items: FuelType.values
                      .map(
                        (t) =>
                            DropdownMenuItem(value: t, child: Text(t.labelKo)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _fuel = v!),
                ),
                DropdownButtonFormField<TransmissionType>(
                  key: ValueKey(_trans),
                  initialValue: _trans,
                  decoration: const InputDecoration(labelText: '변속기'),
                  items: TransmissionType.values
                      .map(
                        (t) =>
                            DropdownMenuItem(value: t, child: Text(t.labelKo)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _trans = v!),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('검사 만료일'),
                  subtitle: Text(
                    _inspectionDueAt != null
                        ? DateFormat('yyyy.MM.dd').format(_inspectionDueAt!)
                        : '미설정',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_inspectionDueAt != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () =>
                              setState(() => _inspectionDueAt = null),
                        ),
                      const Icon(Icons.calendar_today),
                    ],
                  ),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _inspectionDueAt ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(
                        const Duration(days: 365 * 10),
                      ),
                    );
                    if (picked != null) {
                      setState(() => _inspectionDueAt = picked);
                    }
                  },
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('보험 만료일'),
                  subtitle: Text(
                    _insuranceExpiresAt != null
                        ? DateFormat('yyyy.MM.dd').format(_insuranceExpiresAt!)
                        : '미설정',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_insuranceExpiresAt != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () =>
                              setState(() => _insuranceExpiresAt = null),
                        ),
                      const Icon(Icons.calendar_today),
                    ],
                  ),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _insuranceExpiresAt ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now().add(
                        const Duration(days: 365 * 10),
                      ),
                    );
                    if (picked != null) {
                      setState(() => _insuranceExpiresAt = picked);
                    }
                  },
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
              Vehicle(
                id: e?.id ?? widget.newId,
                nickname: _nick.text.trim(),
                maker: _maker.text.trim(),
                model: _model.text.trim(),
                year: int.parse(_year.text),
                vehicleType: _type,
                fuelType: _fuel,
                transmission: _trans,
                currentMileage: int.parse(_mileage.text),
                registeredAt: e?.registeredAt ?? DateTime.now(),
                lastInspectionAt: e?.lastInspectionAt,
                inspectionDueAt: _inspectionDueAt,
                insuranceExpiresAt: _insuranceExpiresAt,
                memo: e?.memo,
              ),
            );
          },
          child: const Text('저장'),
        ),
      ],
    );
  }
}

class _FarmFormDialog extends StatefulWidget {
  const _FarmFormDialog({required this.existing, required this.newId});

  final FarmMachine? existing;
  final String newId;

  @override
  State<_FarmFormDialog> createState() => _FarmFormDialogState();
}

class _FarmFormDialogState extends State<_FarmFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nick;
  late final TextEditingController _maker;
  late final TextEditingController _model;
  late final TextEditingController _year;
  late final TextEditingController _hours;
  late final TextEditingController _storage;
  late FarmMachineType _type;
  late FuelType _fuel;
  late Set<Season> _workSeasons;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nick = TextEditingController(text: e?.nickname ?? '');
    _maker = TextEditingController(text: e?.maker ?? '');
    _model = TextEditingController(text: e?.model ?? '');
    _year = TextEditingController(text: '${e?.year ?? DateTime.now().year}');
    _hours = TextEditingController(text: '${e?.currentHours ?? 0}');
    _storage = TextEditingController(text: e?.storagePlace ?? '');
    _type = e?.farmMachineType ?? FarmMachineType.tractor;
    _fuel = e?.fuelType ?? FuelType.diesel;
    _workSeasons = {...(e?.workSeasons ?? const <Season>[])};
  }

  @override
  void dispose() {
    _nick.dispose();
    _maker.dispose();
    _model.dispose();
    _year.dispose();
    _hours.dispose();
    _storage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? '농기계 추가' : '농기계 수정'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nick,
                  decoration: const InputDecoration(labelText: '별칭'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '별칭을 입력하세요' : null,
                ),
                TextFormField(
                  controller: _maker,
                  decoration: const InputDecoration(labelText: '제조사'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '제조사를 입력하세요' : null,
                ),
                TextFormField(
                  controller: _model,
                  decoration: const InputDecoration(labelText: '모델'),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? '모델을 입력하세요' : null,
                ),
                TextFormField(
                  controller: _year,
                  decoration: const InputDecoration(labelText: '연식'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 1970 || n > DateTime.now().year + 1) {
                      return '올바른 연식을 입력하세요';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _hours,
                  decoration: const InputDecoration(labelText: '사용시간 (h)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (v) {
                    final n = double.tryParse(v ?? '');
                    if (n == null || n < 0) return '올바른 숫자를 입력하세요';
                    return null;
                  },
                ),
                DropdownButtonFormField<FarmMachineType>(
                  key: ValueKey(_type),
                  initialValue: _type,
                  decoration: const InputDecoration(labelText: '기종'),
                  items: FarmMachineType.values
                      .map(
                        (t) =>
                            DropdownMenuItem(value: t, child: Text(t.labelKo)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _type = v!),
                ),
                DropdownButtonFormField<FuelType>(
                  key: ValueKey(_fuel),
                  initialValue: _fuel,
                  decoration: const InputDecoration(labelText: '연료'),
                  items: FuelType.values
                      .map(
                        (t) =>
                            DropdownMenuItem(value: t, child: Text(t.labelKo)),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _fuel = v!),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '작업 계절',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Wrap(
                  spacing: 6,
                  children: [
                    for (final s in [
                      Season.spring,
                      Season.summer,
                      Season.autumn,
                      Season.winter,
                      Season.rainy,
                    ])
                      FilterChip(
                        label: Text(s.labelKo),
                        selected: _workSeasons.contains(s),
                        onSelected: (sel) {
                          setState(() {
                            if (sel) {
                              _workSeasons.add(s);
                            } else {
                              _workSeasons.remove(s);
                            }
                          });
                        },
                      ),
                  ],
                ),
                TextFormField(
                  controller: _storage,
                  decoration: const InputDecoration(labelText: '보관 장소'),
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
              FarmMachine(
                id: e?.id ?? widget.newId,
                nickname: _nick.text.trim(),
                farmMachineType: _type,
                maker: _maker.text.trim(),
                model: _model.text.trim(),
                year: int.parse(_year.text),
                fuelType: _fuel,
                currentHours: double.parse(_hours.text),
                purchasedAt: e?.purchasedAt ?? DateTime.now(),
                lastInspectionAt: e?.lastInspectionAt,
                workSeasons: _workSeasons.toList(),
                storagePlace: _storage.text.trim().isEmpty
                    ? null
                    : _storage.text.trim(),
                attachments: e?.attachments ?? const [],
                memo: e?.memo,
              ),
            );
          },
          child: const Text('저장'),
        ),
      ],
    );
  }
}
