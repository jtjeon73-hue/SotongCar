import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

class SafetyBanner extends StatelessWidget {
  const SafetyBanner({
    super.key,
    this.message = '본 정보는 일반적인 참고용입니다. 실제 작업 전 제조사 매뉴얼을 우선하세요.',
    this.dense = false,
  });

  final String message;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 12 : 16,
        vertical: dense ? 10 : 14,
      ),
      decoration: BoxDecoration(
        color: BrandColors.safetyOrange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: BrandColors.safetyOrange.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: BrandColors.safetyOrange,
            size: dense ? 20 : 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: BrandColors.deepNavy,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
