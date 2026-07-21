# -*- coding: utf-8 -*-
"""Generate tools.dart, safety_guides.dart, glossary.dart."""
from __future__ import annotations
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "lib" / "data"
HDR = """import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/data/common_source.dart';

"""
META = """    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,"""


def esc(s: str) -> str:
    return s.replace("\\", "\\\\").replace("'", "\\'")


def q(s: str) -> str:
    return f"'{esc(s)}'"


def slist(items: list[str]) -> str:
    if not items:
        return "[]"
    return "[\n      " + ",\n      ".join(q(x) for x in items) + ",\n    ]"


def risk(r: str) -> str:
    return f"\n    riskLevel: RiskLevel.{r},"


def safety(s: str | None) -> str:
    if not s:
        return ""
    return f"\n    safetyNotes: {q(s)},"


def domain(d: str) -> str:
    return f"ContentDomain.{d}"


def write(path: Path, var: str, decl: str, body: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(HDR + f"final List<{decl}> {var} = [\n" + body + "\n];\n", encoding="utf-8")
    print(f"wrote {path} ({path.stat().st_size} bytes)")


# ── TOOLS (22+) ──────────────────────────────────────────────────────────────
TOOLS = [
    dict(
        id="tg-001", title="유압 잭(차량용)", domain="common",
        desc="차량을 들어 올려 타이어·하체 작업을 할 때 쓰는 유압식 들어올림 장치입니다. 정비대·잭 스탠드와 함께 쓰는 것이 원칙입니다.",
        purpose="타이어 교체, 하체 점검, 오일 교환 등 차량을 잠시 들어 올릴 때 사용합니다.",
        beforeUse=["평탄·단단한 바닥인지 확인", "차량 매뉴얼의 잭 포인트 위치 확인", "주차 브레이크·기어(P·1단) 체결", "휠 체크(초크)로 굴러가지 않게 고정"],
        usage=["잭을 지정 포인트에 수평으로 밀착", "핸들을 천천히 돌려 차체를 들어 올림", "들어 올린 직후 잭 스탠드를 지지점에 설치", "작업 후 역순으로 내리고 토크 렌치로 휠 너트 조임"],
        misuse=["잭만으로 차 밑에 몸을 넣기", "경사면·모래·자갈 위에서 사용", "잭 포인트가 아닌 프레임 변형부에 걸기"],
        safety=["잭은 임시 지지용이며 반드시 잭 스탠드(서포트)를 병행", "차량 하중·잭 정격 하중 확인", "작업 중 차량 흔들림에 주의"],
        storage="수평 보관, 실린더 로드를 완전히 수납, 누유·녹 확인 후 건조한 곳에 보관",
        forVehicle=True, forFarm=True, risk="high",
        safetyNotes="잭만으로 차량 하부 작업을 하면 낙사·압사 위험이 있습니다. 반드시 잭 스탠드를 사용하세요.",
    ),
    dict(
        id="tg-002", title="잭 스탠드(서포트)", domain="common",
        desc="잭으로 들어 올린 차량·농기계를 안전하게 지지하는 강철 받침대입니다. 정비 안전의 필수 장비입니다.",
        purpose="들어 올린 차량이나 작업기를 안정적으로 지지해 하부 작업을 안전하게 합니다.",
        beforeUse=["지지점이 프레임·차축 등 견고한 부위인지 확인", "잭 스탠드 정격 하중 확인", "바닥이 평탄하고 미끄럽지 않은지 확인"],
        usage=["잭으로 적정 높이까지 들어 올린 뒤 지지점에 스탠드 설치", "양쪽 또는 매뉴얼 지정 위치에 2개 이상 사용 권장", "차체가 안정적으로 올라앉았는지 가볍게 흔들어 확인", "작업 완료 후 잭으로 살짝 들어 올려 스탠드 제거"],
        misuse=["잭 포인트가 아닌 얇은 판금에 설치", "한쪽만 지지하고 반대쪽 작업", "정격 하중 초과 차량에 사용"],
        safety=["잭과 스탠드를 동시에 지지 상태로 두고 작업", "들어 올린 상태에서 차량 흔들기 금지", "작업 중 어린이·반려동물 접근 차단"],
        storage="접이식은 잠금장치 확인 후 걸이·선반에 보관, 녹 발생 시 닦아 윤활",
        forVehicle=True, forFarm=True, risk="critical",
        safetyNotes="잭 스탠드 없이 차량·농기계 밑에 들어가는 것은 금지입니다.",
    ),
    dict(
        id="tg-003", title="토크 렌치", domain="common",
        desc="볼트·너트를 제조사가 정한 토크(조임 힘)로 체결하는 정밀 공구입니다. 휠·서스펜션 작업에 필수입니다.",
        purpose="휠 너트, 서스펜션 볼트, PTO 볼트 등 규정 토크가 필요한 체결에 사용합니다.",
        beforeUse=["렌치 정격 범위와 목표 토크값 확인", "매뉴얼의 N·m(뉴턴미터) 값 확인", "소켓·어댑터가 너트에 맞는지 확인"],
        usage=["너트를 손으로 대각선 순서로 예체결", "토크 렌치를 수평으로 체결", "클릭음(또는 디지털 표시)까지 일정하게 조임", "재사용 볼트는 매뉴얼의 재체결 토크 확인"],
        misuse=["토크 렌치를 일반 렌치처럼 더 돌려 힘주기", "토크 초과로 스터드·너트 파손", "캘리브레이션 만료된 렌치 사용"],
        safety=["휠 작업 후 단거리 시험 주행 후 재점검", "고토크 체결 시 손가락 끼임 주의"],
        storage="최소 토크 설정 후 전용 케이스 보관, 1~2년마다 교정 검사 권장",
        forVehicle=True, forFarm=True, risk="medium",
    ),
    dict(
        id="tg-004", title="OBD-II 스캐너", domain="vehicle",
        desc="차량 ECU에 저장된 고장 코드(DTC)와 실시간 데이터를 읽는 진단 장치입니다. 16핀 DLC 단자에 연결합니다.",
        purpose="경고등 원인 파악, 센서 값 확인, 정비 전 사전 진단에 활용합니다.",
        beforeUse=["시동 OFF 상태에서 DLC 커넥터 위치 확인", "스캐너와 차량·앱 호환 확인", "배터리 전압 12V 이상인지 확인"],
        usage=["DLC에 스캐너 연결 후 시동 ON(또는 매뉴얼 절차)", "고장 코드 읽기·프리즈 프레임 저장", "코드 설명과 가능한 원인 대조", "수리 후 클리어는 원인 해결 확인 후에만"],
        misuse=["코드만 지우고 재발 무시", "고전압·에어백 회로에 임의 배선", "호환되지 않는 저가 장비로 ECU 손상"],
        safety=["고전압 시스템(오렌지 케이블)에는 연결 금지", "주행 중 스캐너 조작 금지", "코드 해석은 매뉴얼·전문가와 병행"],
        storage="케이블 꼬임 방지, 건조한 서랍 보관",
        forVehicle=True, forFarm=False, expertOnly=False, risk="low",
    ),
    dict(
        id="tg-005", title="디지털 멀티미터", domain="common",
        desc="전압·전류·저항을 측정하는 기본 전기 측정기입니다. 12V 배터리·퓨즈·센서 점검에 사용합니다.",
        purpose="배터리 전압, 퓨즈 단선, 접지 불량, 센서 신호 등 저전압(12V) 회로 진단에 사용합니다.",
        beforeUse=["측정 범위·프로브 극성 확인", "고전압(400V+) 측정 금지—EV는 전문 장비 필요", "테스트 리드 절연 상태 확인"],
        usage=["DC 전압 모드로 배터리 단자 측정", "연속성(비프) 모드로 퓨즈·배선 단선 확인", "센서는 매뉴얼 기준값과 비교", "측정 후 프로브를 OFF·저항 모드에 두지 않기"],
        misuse=["EV·하이브리드 고전압 배터리에 직접 프로브", "AC 고전압 측정 시 보호장비 미착용", "엔진 가동 중 벨트·팬 근처 측정"],
        safety=["12V 계통만 DIY 대상, 고전압은 자격 있는 정비사에게", "배터리 근처 화기 금지", "젖은 손·젖은 바닥에서 측정 금지"],
        storage="건전지 교체 주기 확인, 프로브 선 감아 케이스 보관",
        forVehicle=True, forFarm=True, risk="medium",
        safetyNotes="전기차·하이브리드 고전압(오렌지색) 회로는 멀티미터 DIY 측정 대상이 아닙니다.",
    ),
    dict(
        id="tg-006", title="타이어 공기압 게이지", domain="common",
        desc="타이어 내부 공기압(PSI·kPa·bar)을 측정하는 장치입니다. 냉간(주행 전) 측정이 정확합니다.",
        purpose="적정 공기압 유지, 편마모 예방, 연비·제동 성능 확보에 사용합니다.",
        beforeUse=["게이지 정확도 확인(알려진 압력과 비교)", "밸브 캡 제거 후 먼지 제거", "매뉴얼·도어 필러의 권장 압력 확인"],
        usage=["밸브에 게이지를 수직으로 밀착", "딸깍 소리 후 눈금·디지털 값 읽기", "부족하면 공기 주입, 과다하면 천천히 방출", "4륜+스페어 모두 기록"],
        misuse=["뜨거운 타이어 직후 측정(값 상승)", "게이지를 비스듬히 끼워 공기 누출", "최대압력만 맞추고 권장압 무시"],
        safety=["고속도로 전 반드시 점검", "펑크·옆면 손상 시 게이지만으로 해결 시도 금지"],
        storage="충격 방지 케이스, 밸브 캡 분실 방지용 보관함",
        forVehicle=True, forFarm=True, risk="low",
    ),
    dict(
        id="tg-007", title="그리스 건(구리스 건)", domain="common",
        desc="NLGI 등급 그리스를 체크포인트·볼트 조인트에 주입하는 장치입니다. 농기계·차량 하부 윤활에 씁니다.",
        purpose="볼트 조인트, PTO 샤프트, 서스펜션 피팅 등 지정 윤활점에 그리스를 공급합니다.",
        beforeUse=["매뉴얼의 그리스 규격(NLGI·비누 종류) 확인", "피팅·니플 상태 확인", "기존 오염 그리스는 닦아낼지 매뉴얼 참고"],
        usage=["카트리지 또는 통 그리스를 건에 장착", "피팅에 노즐을 수직으로 밀착", "저항이 느껴질 때까지 천천히 압입", "과다 주입 시 닦아 과충전 방지"],
        misuse=["규격 다른 그리스 혼용", "손상된 피팅에 무리하게 압입", "PTO 가동 중 윤활"],
        safety=["PTO·구동부는 엔진 정지·키 분리 후 작업", "그리스가 눈·피부에 닿으면 세척"],
        storage="잔여 그리스 캡 밀봉, 건 헤드 청소 후 건조 보관",
        forVehicle=True, forFarm=True, risk="medium",
        safetyNotes="PTO·벨트·구동부 윤활은 반드시 엔진을 끄고 키를 분리한 뒤 진행하세요.",
    ),
    dict(
        id="tg-008", title="벨트 텐션 게이지", domain="common",
        desc="V벨트·PK(리브) 벨트의 처짐(deflection) 또는 텐션 값을 측정하는 공구입니다. 슬립·소음 예방에 도움이 됩니다.",
        purpose="팬벨트, 에어컨벨트, 농기계 구동벨트의 장력을 매뉴얼 기준에 맞출 때 사용합니다.",
        beforeUse=["엔진 OFF, 키 분리 확인", "벨트 균열·오일 오염 육안 점검", "매뉴얼의 텐션·처짐 기준 확인"],
        usage=["게이지를 벨트 중앙에 위치", "지정 힘(N)을 가해 처짐량 측정", "기준 벗어나면 텐셔너·조절 볼트 조정", "조정 후 재측정"],
        misuse=["엔진 가동 중 텐션 조정", "벨트에 윤활유 도포", "균열·번 벨트를 텐션만으로 보정"],
        safety=["벨트 근처 손·머리카락·옷단 끼임 주의", "농기계는 PTO 분리 후 작업"],
        storage="게이지 변형 방지를 위해 평평한 곳 보관",
        forVehicle=True, forFarm=True, risk="medium",
    ),
    dict(
        id="tg-009", title="오일 드레인 팬", domain="common",
        desc="엔진·변속기·유압 오일을 배출할 때 받치는 용기입니다. 용량·내열성을 확인해야 합니다.",
        purpose="오일 교환, 미니멈 누유 확인, 작업장 오염 방지에 사용합니다.",
        beforeUse=["팬 용량이 배출량보다 큰지 확인", "뜨거운 오일 대비 내열 팬 사용", "드레인 플러그·필터 위치 확인"],
        usage=["차량을 수평으로 세운 뒤 플러그 풀기", "팬을 드레인 구멍 바로 아래 배치", "완전히 배출 후 필터 교체·플러그 체결", "폐오일은 지정 수거함에"],
        misuse=["뜨거운 오일에 맨손", "용량 부족 팬으로 바닥 오염", "규격 다른 오일 재주입"],
        safety=["엔진·오일 온도 충분히 식힌 후 작업", "화기·담배 반경 10m 이상", "작업 후 누유 흔적 확인"],
        storage="세척·건조 후 뚜껑 닫아 보관, 냄새·변색 시 교체",
        forVehicle=True, forFarm=True, risk="medium",
    ),
    dict(
        id="tg-010", title="오일 깔때기(필터용)", domain="common",
        desc="엔진오일·ATF·유압유 등을 주입구에 넣을 때 사용하는 깔때기입니다. 이물질 유입 방지가 중요합니다.",
        purpose="오일·액체류를 깨끗하게 주입구에 넣을 때 사용합니다.",
        beforeUse=["깔때기 내부 먼지 제거", "주입구 규격(넓이) 확인", "사용할 오일 규격·용량 재확인"],
        usage=["깔때기를 주입구에 안정적으로 고정", "천천히 주입하며 과다 주입 방지", "딥스틱·게이지로 레벨 확인", "캡·플러그 규정 토크로 체결"],
        misuse=["ATF와 엔진오일 깔때기 혼용", "과다 주입 후 레벨 미확인", "이물질 묻은 깔때기 사용"],
        safety=["과다 주입은 씰·엔진 손상 유발", "뜨거운 오일 주입 시 화상 주의"],
        storage="먼지 방지 커버, 오일 종류별 분리 보관 권장",
        forVehicle=True, forFarm=True, risk="low",
    ),
    dict(
        id="tg-011", title="점프 스타터 케이블", domain="vehicle",
        desc="방전된 배터리를 다른 차량·점프팩으로 시동하기 위한 두꺼운 케이블입니다. 극성 연결이 핵심입니다.",
        purpose="배터리 방전 시 임시 시동 전원을 공급합니다.",
        beforeUse=["두 차량 모두 시동 OFF(또는 점프팩 OFF)", "클립 절연·케이블 손상 확인", "배터리 누액·균열 확인"],
        usage=["+(플러스)끼리, -(마이너스)는 시동 차 +, 피시동 차 엔진 블록 접지", "시동 차 시동 후 2~3분 충전", "피시동 차 시동 시도", "역순으로 분리—클립끼리 닿지 않게"],
        misuse=["극성 반대 연결", "케이블이 벨트·팬에 걸린 채 시동", "손상된 배터리에 점프"],
        safety=["스파크·가스 폭발 위험—통풍·화기 주의", "EV·하이브리드는 매뉴얼 절차 따름", "12V만 해당, 고전압 배터리 직접 연결 금지"],
        storage="클립 접촉면 녹 제거, 꼬임 방지 감아 보관",
        forVehicle=True, forFarm=True, risk="high",
        safetyNotes="배터리 가스는 폭발성이 있습니다. 보호안경 착용·화기 금지를 지키세요.",
    ),
    dict(
        id="tg-012", title="소화기(차량·작업장용)", domain="common",
        desc="초기 화재를 진압하는 필수 안전 장비입니다. 차량·농기계·작업장에 적합한 종류·용량을 갖추세요.",
        purpose="연료·오일·전기 화재 초기 진압, 대피 시간 확보에 사용합니다.",
        beforeUse=["압력 게이지 녹색 구간 확인", "유효기간·점검 스티커 확인", "고정 위치에서 즉시 꺼낼 수 있는지 확인"],
        usage=["화재 유형에 맞는 소화기 선택(ABC 분말 등)", "바람을 등지고 안전거리 유지", "손잡이·레버 조작 후 하부부터 분사", "진압 후 재발화 확인·119 신고"],
        misuse=["만료·압력 부족 소화기 방치", "연료 화재에 물 사용", "연기 속 깊숙이 무리하게 진입"],
        safety=["연료·유압유 화재 시 엔진·전원 차단 우선", "농기계 화재는 바람 방향 고려", "진압 불가 시 즉시 대피"],
        storage="직사광·고온 회피, 차량·트랙터 고정 브래킷 사용",
        forVehicle=True, forFarm=True, risk="critical",
    ),
    dict(
        id="tg-013", title="록아웃·태그아웃 키트", domain="common",
        desc="정비 중 장비가 의도치 않게 가동되는 것을 막는 잠금장치와 경고 태그입니다. 농기계·공장 안전 표준 장비입니다.",
        purpose="정비·청소 중 엔진·PTO·전원의 오작동을 방지합니다.",
        beforeUse=["작업 대상 스위치·배터리·PTO 위치 확인", "개인별 자물쇠·태그 준비", "잔류 압력·열 방출(매뉴얼) 확인"],
        usage=["배터리 단자(-) 분리 또는 스위치 OFF", "록아웃 장치로 스위치·밸브 잠금", "태그에 작업자·시간·사유 기록", "작업 완료 후 본인만 해제"],
        misuse=["태그만 걸고 실제 전원 차단 안 함", "다른 사람의 록 무단 해제", "PTO 가동 중 정비"],
        safety=["PTO·구동부 작업은 엔진 정지·키 분리·록아웃 필수", "여러 에너지원(전기·유압·열) 동시 차단"],
        storage="자물쇠·태그를 전용함에 분류 보관",
        forVehicle=True, forFarm=True, risk="critical",
        safetyNotes="PTO·구동부 정비는 엔진 가동 중 절대 금지입니다. 록아웃 후 작업하세요.",
    ),
    dict(
        id="tg-014", title="PTO 샤프트 정렬·길이 측정 공구", domain="farm",
        desc="트랙터 PTO와 작업기 사이 3점 연결 샤프트의 길이·각도·오버랩을 맞추는 데 쓰는 측정·정렬 도구입니다.",
        purpose="PTO 샤프트 과연장·각도 불량으로 인한 진동·이탈·꼬임 사고를 예방합니다.",
        beforeUse=["트랙터·작업기 시동 OFF, PTO OFF", "샤프트 가드·핀·볼트 상태 확인", "매뉴얼의 최소 오버랩·최대 각도 확인"],
        usage=["작업기 연결 높이에서 샤프트 길이 측정", "최소·최대 연장 범위 내인지 확인", "양쪽 유니버설 조인트 각도 균형 맞춤", "가드·볼트·핀 체결 후 수동 회전 테스트"],
        misuse=["엔진 가동·PTO ON 상태에서 샤프트 맞춤", "가드 없이 PTO 사용", "과연장 샤프트로 급회전"],
        safety=["PTO entanglement(말림) 사고 예방—느슨한 옷·머리카락 금지", "정렬 후 반드시 가드 장착", "시운전은 저속·무부하부터"],
        storage="측정자·게이지를 전용 파우치에 보관",
        forVehicle=False, forFarm=True, expertOnly=False, risk="critical",
        safetyNotes="PTO 작업·정렬은 엔진을 끄고 키를 분리한 상태에서만 하세요.",
    ),
    dict(
        id="tg-015", title="냉각수·전해액 비중계(히드rometer)", domain="common",
        desc="냉각수·배터리 전해액의 비중(농도)을 측정하는 유리·플라스틱 측정기입니다.",
        purpose="부동액 농도, 배터리 셀 상태(전통형 납축) 점검에 사용합니다.",
        beforeUse=["엔진·배터리 충분히 식힌 상태", "측정기 깨짐·오염 확인", "보호안경·장갑 착용"],
        usage=["깨끗한 시린지로 소량 채취", "히드rometer에 넣어 부력계 읽기", "매뉴얼 기준 농도와 비교", "부족 시 규격 부동액 보충"],
        misuse=["고온 냉각수 즉시 개봉", "서로 다른 액체 혼용", "깨진 유리 히드rometer 사용"],
        safety=["냉각액·전해액은 피부·눈 보호", "배터리 가스·산성—화기 금지", "EV 배터리는 이 도구로 DIY 점검 금지"],
        storage="세척·건조 후 케이스 보관",
        forVehicle=True, forFarm=True, risk="medium",
    ),
    dict(
        id="tg-016", title="휠 체크(초크)", domain="common",
        desc="차량·농기계 바퀴를 굴러가지 않게 막는 쐐기형 고정 장치입니다. 잭 작업·경사 주차에 필수입니다.",
        purpose="잭·리프트 작업 중 및 경사면 주차 시 차량 이동을 방지합니다.",
        beforeUse=["경사 방향 반대편 바퀴에 배치", "쐐기가 바닥에 밀착하는지 확인", "체크 용량·크기가 차량에 적합한지 확인"],
        usage=["주차 브레이크 체결 후 반대쪽 바퀴에 체크 삽입", "잭 작업 전 양쪽 중 한쪽 이상 고정", "작업 후 체크 제거 전 차량 안정 확인"],
        misuse=["평지에서 체크 없이 잭만 사용", "플라스틱 경량 체크로 대형 트랙터 고정", "브레이크만 믿고 체크 생략"],
        safety=["경사·미끄러운 바닥에서는 2개 이상 사용", "잭 들어 올리기 전 반드시 체크"],
        storage="차량·트랙터에 고정 보관, 균열·마모 시 교체",
        forVehicle=True, forFarm=True, risk="high",
    ),
    dict(
        id="tg-017", title="브레이크 클램프·피스톤 압입기", domain="vehicle",
        desc="패드 교환 시 캘리퍼 피스톤을 안전하게 되돌리는 공구입니다. 디스크 브레이크 작업에 사용합니다.",
        purpose="브레이크 패드 교환 시 피스톤을 균일하게 압입해 새 패드 장착 공간을 확보합니다.",
        beforeUse=["브레이크액 리저버 MAX 넘지 않게 확인", "매뉴얼의 전자 주차브레이크 해제 절차", "차량을 잭·스탠드로 안전 지지"],
        usage=["캘리퍼 볼트 풀어 피스톤 노출", "압입기로 피스톤을 천천히 균일 압입", "새 패드·클립 장착", "토크 렌치로 볼트 체결·페달 감압"],
        misuse=["피스톤을 끼워넣은 채 망치로 두드리기", "리저버 넘침으로 브레이크액 누출", "잭만으로 하부 작업"],
        safety=["브레이크액이 도장·피부에 닿지 않게", "작업 후 페달 여러 번 밟아 감압", "시험 주행 전 제동 확인"],
        storage="나사·플레이트 분실 방지 케이스 보관",
        forVehicle=True, forFarm=False, risk="high",
        safetyNotes="차량을 들어 올릴 때는 잭 스탠드를 반드시 사용하세요.",
    ),
    dict(
        id="tg-018", title="스파크 플러그 소켓·토크 렌치 세트", domain="vehicle",
        desc="점화플러그를 손상 없이 장착·탈거하는 전용 소켓과 토크 렌치 조합입니다.",
        purpose="가솔린·LPG 엔진 점화플러그 교환 시 사용합니다.",
        beforeUse=["엔진 식힌 후 작업", "플러그 규격·갭·토크 확인", "이물질이 실린더에 들어가지 않게 주의"],
        usage=["냉각된 엔진에서 플러그 선·코일 분리", "전용 소켓으로 반시계 방향 탈거", "새 플러그 갭 조정 후 손으로 예체결", "규정 토크로 시계 방향 체결"],
        misuse=["엔진 가동 중 작업", "토크 과다로 실린더 헤드 나사산 손상", "규격 다른 플러그 장착"],
        safety=["고압·고온 주의", "디젤은 글로우 플러그 별도 공구 사용"],
        storage="소켓·익스텐션 세트를 전용함에",
        forVehicle=True, forFarm=False, risk="medium",
    ),
    dict(
        id="tg-019", title="유압 호스·피팅 스패너", domain="farm",
        desc="유압 호스 너트·피팅을 손상 없이 조이거나 풀 때 쓰는 전용 스패너입니다.",
        purpose="농기계·트랙터 유압 라인 연결·교체 시 사용합니다.",
        beforeUse=["시스템 압력 완전 방출", "엔진·PTO OFF, 키 분리", "누유·손상 호스 교체 여부 확인"],
        usage=["피팅 크기에 맞는 스패너 선택", "호스를 비틀지 않고 너트만 조임", "새 호스·ORing 규격 확인 후 조립", "기동 전 저속으로 누유·압력 확인"],
        misuse=["손으로 누유 위치를 만지며 누출 확인", "압력 잔류 상태에서 호스 분리", "일반 스패너로 피팅 면 손상"],
        safety=["유압 injection injury(고압 유체 주입) 위험—손·얼굴 대지 말 것", "누유는 흰 종이·거리 두고 확인", "보호안경·장갑 필수"],
        storage="크기별 정리, 녹 방지 오일 가볍게 도포",
        forVehicle=False, forFarm=True, expertOnly=True, risk="critical",
        safetyNotes="유압 누출을 손·장갑으로 만져 확인하지 마세요. 고압 유체가 피부를 관통할 수 있습니다.",
    ),
    dict(
        id="tg-020", title="체인 톱 연마·장력 조정 키트", domain="farm",
        desc="체인톱 체인 텐션·연마·오일 공급을 점검·조정하는 공구 모음입니다.",
        purpose="예초·벌목 작업 전 체인톱을 안전하게 준비합니다.",
        beforeUse=["엔진 OFF, 스파크 플러그 분리 또는 스위치 LOCK", "체인 브레이크 작동 확인", "보호복·헬멧·고글·장갑 착용"],
        usage=["체인 텐션을 손으로 살짝 당길 정도로 조정", "이빨 방향·마모·균열 확인", "바 오일 탱크·자동 급유 확인", "연마는 규격 파일·가이드 사용"],
        misuse=["가동 중 체인 조정", "둔날·느슨한 체인으로 작업", "킥백 방향에 서서 시동"],
        safety=["킥백·절단 위험—양손 Firm grip", "연료·바 오일 화기 금지", "작업 반경 내 사람·동물 없음"],
        storage="날이 드러나지 않게 커버, 연료 배출 후 보관",
        forVehicle=False, forFarm=True, risk="critical",
    ),
    dict(
        id="tg-021", title="3점 히치 정렬·핀 게이지", domain="farm",
        desc="트랙터 3점 링크·드로우바 핀·볼트의 마모·간극을 점검하는 게이지·정렬 도구입니다.",
        purpose="작업기 연결부 마모·이탈을 조기에 발견해 PTO·샤프트 사고를 예방합니다.",
        beforeUse=["트랙터 시동 OFF, 작업기 지면 안착", "링크·핀 육안 균열 확인", "리프트 레버 중립·잠금"],
        usage=["핀·볼트 직경·간극 게이지로 측정", "링크 길이 좌우 균형 확인", "마모 한계 초과 시 교체", "연결 후 리프트·PTO 수동 점검"],
        misuse=["마모된 핀을 망치로 때려 끼우기", "엔진 가동 중 작업기 연결 해제", "안전핀·클립 생략"],
        safety=["작업기 낙하 방지—지지대·블록 사용", "들어 올린 상태에서 사람이 작업기 아래 금지"],
        storage="게이지 세트를 방습함에 보관",
        forVehicle=False, forFarm=True, risk="high",
    ),
    dict(
        id="tg-022", title="타이어 공기 주입기(휴대용)", domain="common",
        desc="12V 컴프레서 또는 수동 펌프로 타이어에 공기를 넣는 장치입니다.",
        purpose="공기압 보충, 펑크 임시 대응(실런트와 병행)에 사용합니다.",
        beforeUse=["타이어 손상·옆면 균열 확인", "컴프레서 정격·퓨즈 확인", "밸브 캡·게이지 준비"],
        usage=["게이지로 현재 압력 확인", "권장 압력까지 천천히 주입", "주입 후 게이지로 재확인", "과압 시 밸브로 천천히 방출"],
        misuse=["옆면 파손 타이어에 무리하게 공기", "고속 주행 중 사용", "최대압력만 맞추기"],
        safety=["고속도로 갓길 작업 시 비상등·삼각대", "컴프레서 과열 시 휴식"],
        storage="호스·케이블 꼬임 방지, 차량 트렁크 고정",
        forVehicle=True, forFarm=True, risk="low",
    ),
    dict(
        id="tg-023", title="엔진 오일 필터 스패너", domain="common",
        desc="오일 필터 캔을 손상 없이 풀고 조이는 전용 공구입니다. 벨트·캡·체인 타입이 있습니다.",
        purpose="엔진오일·유압 필터 교환 시 필터 캔 탈착·장착에 사용합니다.",
        beforeUse=["엔진·유압 시스템 식힌 상태", "드레인 팬·깔때기 준비", "필터 규격·토크(손조임+3/4턴 등) 확인"],
        usage=["드레인 후 필터 스패너로 반시계 탈거", "시aling 면·O링 깨끗이", "새 필터에 소량 오일 도포 후 장착", "매뉴얼 체결 방법 적용"],
        misuse=["망치·드라이버로 캔 찌그러뜨리기", "오래된 O링 재사용", "뜨거운 상태 작업"],
        safety=["뜨거운 오일 화상 주의", "필터 누유 확인 후 시동"],
        storage="크기별 스패너 세트 보관",
        forVehicle=True, forFarm=True, risk="medium",
    ),
    dict(
        id="tg-024", title="비상 삼각대·LED 경광등", domain="common",
        desc="도로·논두렁에서 고장·작업 시 다른 차량에게 위치를 알리는 안전 장비입니다.",
        purpose="갓길·농로 정차 시 후방·측면 접근 차량에 경고합니다.",
        beforeUse=["삼각대·등화 작동·배터리 확인", "법정 거리(고속도로 100m 등) 확인", "안전한 위치 선정"],
        usage=["차량에서 충분히 떨어진 곳에 삼각대 설치", "야간·안개 시 LED 경광등 추가", "모든 탑승자 안전한 곳 대기", "견인·수리 완료 후 회수"],
        misuse=["차선 중앙·커브 blind spot에 설치", "삼각대 없이 문만 열고 작업", "어두운 옷만 입고 도로에 서기"],
        safety=["교통량 많은 곳에서 타이어·잭 작업 최소화", "견인은 전문 업체 이용 권장"],
        storage="차량·트랙터 운전석 근처 고정 보관",
        forVehicle=True, forFarm=True, risk="high",
    ),
]


def gen_tools() -> str:
    parts = []
    for t in TOOLS:
        expert = f"\n    expertOnly: {str(t.get('expertOnly', False)).lower()}," if t.get("expertOnly") else ""
        storage = f"\n    storage: {q(t['storage'])}," if t.get("storage") else ""
        sn = f"\n    safetyNotes: {q(t['safetyNotes'])}," if t.get("safetyNotes") else ""
        parts.append(f"""  ToolGuide(
    id: {q(t['id'])},
    title: {q(t['title'])},
    description: {q(t['desc'])},
    domain: {domain(t['domain'])},
    purpose: {q(t['purpose'])},
    beforeUse: {slist(t['beforeUse'])},
    usage: {slist(t['usage'])},
    misuse: {slist(t['misuse'])},
    safety: {slist(t['safety'])},{storage}
    forVehicle: {str(t.get('forVehicle', True)).lower()},
    forFarm: {str(t.get('forFarm', True)).lower()},{expert}
    riskLevel: RiskLevel.{t['risk']},{sn}
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,
    manufacturerManualPriority: true,
  ),""")
    return "\n".join(parts)


if __name__ == "__main__":
    write(ROOT / "tools" / "tools.dart", "tools", "ToolGuide", gen_tools())
