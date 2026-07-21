import 'package:flutter/material.dart';

import '../theme/brand_colors.dart';

/// SotongCar 브랜드 로고 (CustomPainter, 외부 의존성 없음).
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.compact = false,
    this.onDark = true,
    this.size = 40,
  });

  final bool compact;
  final bool onDark;
  final double size;

  @override
  Widget build(BuildContext context) {
    final titleColor = onDark ? BrandColors.white : BrandColors.deepNavy;
    final subtitleColor = onDark
        ? const Color(0xFFB0C0D0)
        : BrandColors.textSecondary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(painter: _SotongMarkPainter()),
        ),
        if (!compact) ...[
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'SotongCar',
                  style: TextStyle(
                    color: titleColor,
                    fontSize: size * 0.42,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    height: 1.1,
                  ),
                ),
                Text(
                  '자동차·농기계 관리정보',
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: size * 0.24,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SotongMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // 원형 배경
    final bg = Paint()
      ..color = BrandColors.autoBlue
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), w * 0.48, bg);

    // 자동차 실루엣
    final car = Path()
      ..moveTo(w * 0.18, h * 0.58)
      ..lineTo(w * 0.28, h * 0.58)
      ..lineTo(w * 0.34, h * 0.42)
      ..lineTo(w * 0.58, h * 0.42)
      ..lineTo(w * 0.68, h * 0.55)
      ..lineTo(w * 0.82, h * 0.55)
      ..lineTo(w * 0.82, h * 0.66)
      ..lineTo(w * 0.18, h * 0.66)
      ..close();
    canvas.drawPath(
      car,
      Paint()..color = BrandColors.white.withValues(alpha: 0.95),
    );

    // 바퀴
    final wheel = Paint()..color = BrandColors.deepNavy;
    canvas.drawCircle(Offset(w * 0.32, h * 0.68), w * 0.07, wheel);
    canvas.drawCircle(Offset(w * 0.68, h * 0.68), w * 0.07, wheel);

    // 렌치 (대각선)
    final wrench = Paint()
      ..color = BrandColors.teal
      ..strokeWidth = w * 0.06
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(w * 0.55, h * 0.22),
      Offset(w * 0.78, h * 0.42),
      wrench,
    );
    canvas.drawCircle(
      Offset(w * 0.52, h * 0.20),
      w * 0.06,
      Paint()
        ..color = BrandColors.teal
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.045,
    );

    // 잎사귀 (농기계)
    final leaf = Path()
      ..moveTo(w * 0.22, h * 0.28)
      ..quadraticBezierTo(w * 0.12, h * 0.18, w * 0.28, h * 0.12)
      ..quadraticBezierTo(w * 0.38, h * 0.22, w * 0.22, h * 0.28)
      ..close();
    canvas.drawPath(leaf, Paint()..color = BrandColors.agriGreen);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
