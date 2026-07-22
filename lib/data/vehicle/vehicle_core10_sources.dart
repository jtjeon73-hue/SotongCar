import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';

/// 대표 10개 글별 공식·참고 출처 (확인일: 2026-07-22).
/// verified는 해당 URL에서 기관/문서 존재를 실제로 확인한 항목만 사용한다.
final DateTime kCore10SourceCheckedAt = DateTime(2026, 7, 22);

SourceReference _src({
  required String id,
  required String title,
  required String publisher,
  required String url,
  required String supportsContent,
  required SourceVerificationStatus verificationStatus,
  String? notes,
}) {
  return SourceReference(
    id: id,
    title: title,
    publisher: publisher,
    url: url,
    supportsContent: supportsContent,
    verificationStatus: verificationStatus,
    reviewedAt: kCore10SourceCheckedAt,
    notes: notes,
  );
}

/// 제조사 취급설명서·정비지침 (차종별 수치 단정 금지).
final SourceReference kOemManualGeneral = _src(
  id: 'src-oem-manual-general',
  title: '자동차 제조사 공식 취급설명서·정비지침(해당 차종)',
  publisher: '해당 차량 제조사',
  url: 'https://www.car.go.kr/',
  supportsContent:
      '오일·냉각수 규격/주기, 조임 토크, 퓨즈 용량, 타이어 공기압, 변속기 오일, '
      '차종별 경고등·정비절차 등 범용값으로 단정하면 안 되는 항목',
  verificationStatus: SourceVerificationStatus.generalReference,
  notes:
      '차종별 PDF·포털은 제조사마다 다르다. 본 앱은 특정 OEM 수치를 인용하지 않으며 '
      '설명서 우선 원칙만 안내한다. car.go.kr는 차량 종합정보·리콜 포털 참고용.',
);

/// 자동차리콜센터 — 2026-07-22 https://www.car.go.kr/ 접속·기관 확인.
final SourceReference kCarRecallCenter = _src(
  id: 'src-car-recall-center',
  title: '자동차리콜센터(자동차 종합정보·결함신고·리콜 확인)',
  publisher: '국토교통부 자동차리콜센터',
  url: 'https://www.car.go.kr/',
  supportsContent: '제작결함·리콜 대상 확인, 결함신고 안내(개별 리콜 수치·대상은 해당 고시 확인)',
  verificationStatus: SourceVerificationStatus.verified,
  notes: '2026-07-22 공식 포털 접속 확인. 개별 차대번호 리콜 여부는 포털에서 별도 조회.',
);

/// 기후에너지환경부(구 환경부) 포털 — 배출·환경 정책 일반 참고.
final SourceReference kMePortal = _src(
  id: 'src-me-portal',
  title: '기후에너지환경부 공식 누리집',
  publisher: '기후에너지환경부',
  url: 'https://www.me.go.kr/home/web/main.do',
  supportsContent: '배출가스·환경 정책 일반 맥락(구체 배출 한도·검사 수치는 해당 고시 추가 확인 필요)',
  verificationStatus: SourceVerificationStatus.verified,
  notes:
      '2026-07-22 포털 접속 확인. 구체 배출가스 허용기준·종합검사 수치표는 '
      'needsReview 상태로 별도 고시 페이지를 재확인할 것.',
);

/// 배출·검사 수치용 — 포털만 확인, 기준표 미확인.
final SourceReference kEmissionCriteriaNeedsReview = _src(
  id: 'src-emission-criteria-nr',
  title: '자동차 배출가스·종합검사 관련 법령·고시(추가 확인 필요)',
  publisher: '기후에너지환경부 / 국토교통부',
  url: 'https://www.me.go.kr/home/web/main.do',
  supportsContent: '배출 관련 경고·검사 readiness 일반 설명의 법적 근거 위치 안내',
  verificationStatus: SourceVerificationStatus.needsReview,
  notes: '허용기준·적용 연식 표는 2026-07-22 기준 개별 고시 URL을 본문 수치로 인용하지 않음.',
);

/// 국가법령정보센터 — 자동차관리법 등 (본문 조문 수치 미인용).
final SourceReference kLawPortalNeedsReview = _src(
  id: 'src-law-go-kr-nr',
  title: '국가법령정보센터 — 자동차관리법 등',
  publisher: '법제처 국가법령정보센터',
  url: 'https://www.law.go.kr/',
  supportsContent: '자동차 관리·안전기준 관련 법령 존재 안내(조문·벌칙 수치 미단정)',
  verificationStatus: SourceVerificationStatus.needsReview,
  notes: '2026-07-22 특정 조문 페이지 타임아웃으로 조문 단위 verified 미부여.',
);

/// 국토교통부 포털 — 일반 정책 참고.
final SourceReference kMolitNeedsReview = _src(
  id: 'src-molit-nr',
  title: '국토교통부 공식 누리집(자동차·교통 정책)',
  publisher: '국토교통부',
  url: 'https://www.molit.go.kr/',
  supportsContent: '자동차·교통 안전 정책 일반 맥락',
  verificationStatus: SourceVerificationStatus.needsReview,
  notes: '2026-07-22 상세 페이지 타임아웃. 기관 존재는 공지되나 본문 수치 인용 없음.',
);

/// 한국교통안전공단 사이버검사소 — 검사 예약 포털(수치 미인용).
final SourceReference kKotsaCybertsNeedsReview = _src(
  id: 'src-kotsa-cyberts-nr',
  title: '한국교통안전공단 사이버검사소(자동차 검사 예약)',
  publisher: '한국교통안전공단',
  url: 'https://www.cyberts.kr/',
  supportsContent: '정기·종합검사 예약·검사 제도 존재 안내(합격 판정 수치 미단정)',
  verificationStatus: SourceVerificationStatus.needsReview,
  notes: '2026-07-22 페이지 타임아웃으로 verified 미부여. 검사 기준값은 단정하지 않음.',
);

/// SAE J1979 — 2026-07-22 SAE Mobilus 표준 페이지 확인.
final SourceReference kSaeJ1979 = _src(
  id: 'src-sae-j1979-202505',
  title: 'SAE J1979_202505 E/E Diagnostic Test Modes (OBD)',
  publisher: 'SAE International',
  url:
      'https://saemobilus.sae.org/standards/j1979_202505-e-e-diagnostic-test-modes',
  supportsContent:
      '배출 관련 OBD 진단 통신·모드의 국제 표준 체계 존재(개별 DTC 정의·PID 값은 차종/DA·제조사 확인)',
  verificationStatus: SourceVerificationStatus.verified,
  notes:
      '2026-07-22 SAE Mobilus에서 J1979_202505(Reaffirmed May 2025) 페이지 확인. '
      '유료 전문·DTC 목록을 본문에 복사하지 않음.',
);

/// HV 안전 일반 — 제조사/자격 작업 원칙.
final SourceReference kHvSafetyGeneral = _src(
  id: 'src-hv-safety-general',
  title: '하이브리드·전기차 고전압 안전(제조사 지침·자격 작업)',
  publisher: '해당 차량 제조사 / 공인 정비 교육 자료',
  url: 'https://www.car.go.kr/',
  supportsContent: '주황 HV 케이블·고전압 배터리 DIY 금지, 침수·충돌 후 전문가 조치',
  verificationStatus: SourceVerificationStatus.generalReference,
  notes: '차종별 차단 절차·견인 방법은 취급설명서만 따름. 범용 전압·토크 미제시.',
);

/// 글 ID → 출처 목록 (공통 한 문구 반복 금지).
final Map<String, List<SourceReference>> kCore10SourcesById = {
  'va-030': [kOemManualGeneral, kSaeJ1979, kLawPortalNeedsReview],
  'va-001': [kOemManualGeneral, kCarRecallCenter, kMolitNeedsReview],
  'va-010': [kOemManualGeneral, kCarRecallCenter, kLawPortalNeedsReview],
  'va-005': [
    kOemManualGeneral,
    kCarRecallCenter,
    kKotsaCybertsNeedsReview,
    kMolitNeedsReview,
  ],
  'va-019': [kOemManualGeneral, kCarRecallCenter, kKotsaCybertsNeedsReview],
  'va-004': [kOemManualGeneral, kCarRecallCenter, kHvSafetyGeneral],
  'va-033': [kOemManualGeneral, kSaeJ1979, kCarRecallCenter],
  'va-029': [
    kSaeJ1979,
    kOemManualGeneral,
    kMePortal,
    kEmissionCriteriaNeedsReview,
  ],
  'va-024': [
    kOemManualGeneral,
    kCarRecallCenter,
    kKotsaCybertsNeedsReview,
    kMolitNeedsReview,
  ],
  'va-021': [
    kOemManualGeneral,
    kHvSafetyGeneral,
    kCarRecallCenter,
    kMolitNeedsReview,
  ],
};

List<SourceReference> core10SourcesFor(String articleId) =>
    List<SourceReference>.unmodifiable(
      kCore10SourcesById[articleId] ?? const <SourceReference>[],
    );

SourceReference? core10PrimarySource(String articleId) {
  final list = kCore10SourcesById[articleId];
  if (list == null || list.isEmpty) return null;
  return list.first;
}
