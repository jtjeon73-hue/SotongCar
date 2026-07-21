import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

/// 오프라인·PWA 안내 배너 (서버 동기화 없음 명시).
class OfflineNoticeBanner extends StatelessWidget {
  const OfflineNoticeBanner({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '오프라인에서도 로컬에 저장된 장비와 정비기록을 사용할 수 있습니다',
      child: Material(
        color: BrandColors.deepNavy.withValues(alpha: 0.06),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 12,
            vertical: compact ? 6 : 10,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.offline_pin_outlined,
                size: 18,
                color: BrandColors.teal,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  compact
                      ? '로컬 저장 · 오프라인 이용 가능 (서버 동기화 없음)'
                      : '장비·정비·체크리스트는 이 기기에 저장됩니다. 오프라인에서도 조회·기록이 가능하며, 클라우드 동기화는 아직 지원하지 않습니다. 백업을 권장합니다.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
