import 'package:sotong_car/models/content.dart';

/// 공통 출처 메타데이터.
final SourceReference kGeneralSource = SourceReference(
  id: 'src-general',
  title: '일반 정비 상식 / 제조사 설명서 우선',
  publisher: 'SotongCar',
  notes: '차종·기종·연식에 따라 규격과 주기가 다릅니다. 반드시 해당 장비의 제조사 설명서를 확인하세요.',
  reviewedAt: DateTime(2026, 1, 15),
);

final DateTime kWrittenAt = DateTime(2026, 1, 15);
final DateTime kReviewedAt = DateTime(2026, 1, 20);
