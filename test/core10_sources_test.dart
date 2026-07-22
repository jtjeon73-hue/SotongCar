import 'package:flutter_test/flutter_test.dart';
import 'package:sotong_car/data/vehicle/vehicle_core10.dart';
import 'package:sotong_car/models/enums.dart';

void main() {
  test('대표 10개 글별 출처가 구분되고 verified는 실제 확인분만', () {
    const ids = [
      'va-030',
      'va-001',
      'va-010',
      'va-005',
      'va-019',
      'va-004',
      'va-033',
      'va-029',
      'va-024',
      'va-021',
    ];

    var verified = 0;
    var needsReview = 0;
    var general = 0;
    final allIds = <String>{};
    final fingerprints = <String>{};

    for (final id in ids) {
      final article = vehicleCore10ById[id]!;
      final sources = article.resolvedSources;
      expect(sources, isNotEmpty, reason: id);
      expect(sources.length, greaterThanOrEqualTo(2), reason: id);
      fingerprints.add(sources.map((e) => e.id).join('|'));

      for (final s in sources) {
        allIds.add(s.id);
        expect(s.url, isNotNull);
        expect(s.supportsContent, isNotNull);
        expect(s.reviewedAt, isNotNull);
        switch (s.verificationStatus) {
          case SourceVerificationStatus.verified:
            verified++;
            expect(
              s.url,
              anyOf(
                'https://www.car.go.kr/',
                'https://www.me.go.kr/home/web/main.do',
                'https://saemobilus.sae.org/standards/j1979_202505-e-e-diagnostic-test-modes',
              ),
            );
          case SourceVerificationStatus.needsReview:
            needsReview++;
          case SourceVerificationStatus.generalReference:
            general++;
        }
      }
    }

    expect(fingerprints.length, greaterThan(1), reason: '글마다 출처 조합이 달라야 함');
    expect(allIds.length, greaterThan(5));
    expect(verified, greaterThan(0));
    expect(needsReview, greaterThan(0));
    expect(general, greaterThan(0));
  });

  test('대표 10개 단정 진단 금지 표현 부재', () {
    const banned = [
      '반드시 이 부품이 고장이다',
      '무조건 교체한다',
      '계속 운행해도 된다',
      '모든 차량에 동일하다',
      '경고등을 삭제하면 해결된다',
      '고장코드가 해당 부품의 고장을 의미한다',
    ];
    for (final a in vehicleCore10Articles) {
      final text = '${a.body}\n${a.description}\n${a.safetyNotes ?? ''}';
      for (final b in banned) {
        expect(text.contains(b), isFalse, reason: '${a.id}: $b');
      }
      expect(
        text.contains('단정') ||
            text.contains('복수') ||
            text.contains('다중') ||
            text.contains('DIY 금지'),
        isTrue,
        reason: '${a.id} 다중원인·안전 안내',
      );
    }
  });
}
