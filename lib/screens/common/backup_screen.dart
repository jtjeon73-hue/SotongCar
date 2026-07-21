import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../services/export_service.dart';
import '../../theme/brand_colors.dart';
import '../../widgets/app_scope.dart';
import '../../widgets/section_header.dart';

/// 백업 내보내기·가져오기 (미리보기, 병합/대체).
class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  final _importCtrl = TextEditingController();
  BackupPreview? _preview;
  bool _replace = false;
  bool _busy = false;
  String? _previewError;

  @override
  void dispose() {
    _importCtrl.dispose();
    super.dispose();
  }

  Future<void> _export() async {
    final json = AppScope.of(context).exportJson();
    await Clipboard.setData(ClipboardData(text: json));
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('백업 JSON을 클립보드에 복사했습니다.')));
    }
  }

  Future<void> _restorePreImport() async {
    final state = AppScope.of(context);
    final has = await state.hasPreImportBackup();
    if (!mounted) return;
    if (!has) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('복원할 가져오기 직전 백업이 없습니다.')));
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('직전 백업 복원'),
        content: const Text('가져오기 직전에 저장된 데이터로 되돌립니다. 현재 데이터는 덮어씁니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('복원'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final restored = await state.restorePreImportBackup();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(restored ? '직전 백업으로 복원했습니다.' : '복원에 실패했습니다.')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _runPreview() {
    final raw = _importCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() {
        _preview = null;
        _previewError = 'JSON을 붙여넣으세요.';
      });
      return;
    }
    final preview = AppScope.of(context).previewImport(raw);
    setState(() {
      _preview = preview;
      _previewError = preview.valid ? null : (preview.error ?? '미리보기 실패');
    });
  }

  Future<bool> _confirmReplaceTwice() async {
    final first = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('대체 가져오기 확인'),
        content: const Text('기존 데이터를 모두 대체합니다. 계속할까요?\n(가져오기 전 자동 백업이 생성됩니다.)'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('취소'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: BrandColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('계속'),
          ),
        ],
      ),
    );
    if (first != true || !mounted) return false;

    final second = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('최종 확인'),
        content: const Text('정말로 현재 데이터를 대체할까요? 이 작업은 되돌리기 어렵습니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('취소'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: BrandColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('대체 실행'),
          ),
        ],
      ),
    );
    return second == true;
  }

  Future<void> _import() async {
    final raw = _importCtrl.text.trim();
    if (raw.isEmpty) return;
    final preview = AppScope.of(context).previewImport(raw);
    setState(() {
      _preview = preview;
      _previewError = preview.valid ? null : preview.error;
    });
    if (!preview.valid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(preview.error ?? '가져올 수 없는 데이터입니다.')),
      );
      return;
    }
    if (_replace) {
      final ok = await _confirmReplaceTwice();
      if (!ok || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      await AppScope.of(context).importJson(raw, replace: _replace);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_replace ? '대체 가져오기가 완료되었습니다.' : '병합 가져오기가 완료되었습니다.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('가져오기 실패: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionHeader(
          title: '백업·복원',
          subtitle: '데이터를 JSON으로 내보내거나 가져옵니다',
          icon: Icons.backup_outlined,
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('내보내기', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                const Text('현재 데이터를 클립보드에 JSON으로 복사합니다.'),
                const SizedBox(height: 12),
                Semantics(
                  label: '백업 내보내기 클립보드 복사',
                  button: true,
                  child: SizedBox(
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: _export,
                      icon: const Icon(Icons.copy),
                      label: const Text('클립보드로 내보내기'),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Semantics(
                  label: '가져오기 직전 자동 백업 복원',
                  button: true,
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _busy ? null : _restorePreImport,
                      icon: const Icon(Icons.restore),
                      label: const Text('가져오기 직전 백업 복원'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('가져오기', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Semantics(
                  label: '가져올 JSON 붙여넣기',
                  child: TextField(
                    controller: _importCtrl,
                    maxLines: 8,
                    decoration: const InputDecoration(
                      hintText: '내보낸 JSON을 붙여넣으세요',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) {
                      if (_preview != null) {
                        setState(() {
                          _preview = null;
                          _previewError = null;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Text('가져오기 방식', style: Theme.of(context).textTheme.titleSmall),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _replace
                        ? Icons.radio_button_unchecked
                        : Icons.radio_button_checked,
                    color: BrandColors.teal,
                  ),
                  title: const Text('병합'),
                  subtitle: const Text('기존 데이터에 추가·병합'),
                  onTap: () => setState(() => _replace = false),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _replace
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: BrandColors.danger,
                  ),
                  title: const Text('대체'),
                  subtitle: const Text('기존 데이터를 전부 교체 (이중 확인)'),
                  onTap: () => setState(() => _replace = true),
                ),
                Row(
                  children: [
                    Semantics(
                      label: '가져오기 미리보기',
                      button: true,
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _runPreview,
                          icon: const Icon(Icons.preview_outlined),
                          label: const Text('미리보기'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Semantics(
                      label: '백업 가져오기 실행',
                      button: true,
                      child: SizedBox(
                        height: 48,
                        child: FilledButton.icon(
                          onPressed: _busy ? null : _import,
                          icon: _busy
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.download),
                          label: const Text('가져오기'),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_previewError != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _previewError!,
                    style: const TextStyle(color: BrandColors.danger),
                  ),
                ],
                if (_preview != null) ...[
                  const SizedBox(height: 16),
                  _PreviewPanel(preview: _preview!),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PreviewPanel extends StatelessWidget {
  const _PreviewPanel({required this.preview});

  final BackupPreview preview;

  @override
  Widget build(BuildContext context) {
    final counts = preview.dataCounts.entries.toList();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: BrandColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: BrandColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                preview.valid ? Icons.check_circle : Icons.error,
                color: preview.valid ? BrandColors.success : BrandColors.danger,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                preview.valid ? '미리보기 유효' : '미리보기 오류',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('스키마 버전: ${preview.schemaVersion}'),
          if (preview.appName.isNotEmpty) Text('앱: ${preview.appName}'),
          if (preview.exportDate != null) Text('내보내기: ${preview.exportDate}'),
          if (preview.checksum.isNotEmpty)
            Text(
              '체크섬: ${preview.checksum.length > 16 ? '${preview.checksum.substring(0, 16)}…' : preview.checksum}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          if (counts.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('데이터 건수', style: Theme.of(context).textTheme.titleSmall),
            ...counts.map(
              (e) => Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text('· ${e.key}: ${e.value}'),
              ),
            ),
          ],
          if (preview.error != null) ...[
            const SizedBox(height: 8),
            Text(
              preview.error!,
              style: const TextStyle(color: BrandColors.danger),
            ),
          ],
        ],
      ),
    );
  }
}
