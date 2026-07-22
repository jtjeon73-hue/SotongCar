import 'package:sotong_car/models/content.dart';

/// 대표 10개 자동차 교재형 콘텐츠 전용 출처 (확인일: 2026-07-22).
final SourceReference kVehicleTechSource = SourceReference(
  id: 'src-vehicle-tech-2026-07',
  title: '일반 자동차 기술 참고 / 제조사 취급설명서·정비지침 우선',
  publisher: 'SotongCar 편집',
  url: 'https://www.law.go.kr',
  notes:
      '확인일 2026-07-22. 국토교통부·한국교통안전공단·환경부·자동차리콜센터·국가법령정보센터 및 '
      'OBD-II(SAE J1979 계열) 일반 규격 설명을 참고하되, 차종별 수치·토크·오일규격·DTC 정의는 '
      '해당 제조사 공식 자료로 확인해야 합니다. 확인되지 않은 값은 단정하지 않습니다.',
  reviewedAt: DateTime(2026, 7, 22),
);

final DateTime kCore10WrittenAt = DateTime(2026, 7, 22);
final DateTime kCore10ReviewedAt = DateTime(2026, 7, 22);
