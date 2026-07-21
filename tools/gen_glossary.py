# -*- coding: utf-8 -*-
"""Generate glossary.dart with 80+ terms."""
from __future__ import annotations
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "lib" / "data"
HDR = """import 'package:sotong_car/models/content.dart';
import 'package:sotong_car/models/enums.dart';
import 'package:sotong_car/data/common_source.dart';

"""


def esc(s: str) -> str:
    return s.replace("\\", "\\\\").replace("'", "\\'")


def q(s: str) -> str:
    return f"'{esc(s)}'"


def domain(d: str) -> str:
    return f"ContentDomain.{d}"


def opt(field: str, val: str | None) -> str:
    return f"\n    {field}: {q(val)}," if val else ""


def opt_risk(r: str | None) -> str:
    return f"\n    riskLevel: RiskLevel.{r}," if r else ""


# (id, title, desc, domain, ko, en, abbr, risk, safetyNotes)
GLOSSARY = [
    ("gl-001", "ABS", "ABS는 급제동 시 바퀴가 잠기는 것을 센서로 감지해 브레이크 압력을 순간적으로 조절합니다. 잠긴 바퀴는 미끄러져 조향이 불가능해지므로 ABS는 조향 가능성을 유지하는 데 목적이 있습니다. ABS 작동 시 페달에서 진동·소음이 날 수 있으며 이는 정상입니다. ABS 경고등이 켜지면 일반 제동은 가능할 수 있으나 ABS 기능이 제한될 수 있어 점검이 필요합니다.", "vehicle", "안티록 브레이크 시스템", "Anti-lock Braking System", "ABS", "high", None),
    ("gl-002", "ESC", "ESC는 요잡기·횡가속·각속도 센서로 차량의 미끄러짐 징후를 감지합니다. 개별 바퀴에 브레이크를 걸거나 엔진 출력을 줄여 차체 자세를 안정화합니다. 눈·비 도로에서 특히 효과적이나 과속·과조향을 대체하지는 못합니다. ESC OFF 버튼이 있는 차량은 off-road 등 특수 상황에서만 제한적으로 사용합니다.", "vehicle", "전자식 차체 자세 제어", "Electronic Stability Control", "ESC", "high", None),
    ("gl-003", "ATF", "ATF(자동변속기 오일)는 변속기 내부 클러치·브레이크 밴드·유압 밸브를 윤활하고 열을 식힙니다. 색·냄새·변속 충격 변화는 교환 시기를 판단하는 단서가 됩니다. 차종마다 규격(Dexron, ATF WS 등)이 다르므로 임의 혼용은 금물입니다. 일부 차량은 밀폐형이라 사용자 점검이 제한됩니다.", "vehicle", "자동변속기 오일", "Automatic Transmission Fluid", "ATF", "medium", "고온 ATF는 화상 위험이 있습니다."),
    ("gl-004", "CVT", "CVT는 풀리 직경을 연속적으로 바꿔 무단 변속을 구현합니다. 벨트·체인과 전용 오일 상태가 수명에 큰 영향을 줍니다. 급가속·과적·고온 환경에서 슬립·소음이 늘 수 있습니다. 매뉴얼의 견인·주차 방법(일부는 견인 금지)을 반드시 확인하세요.", "vehicle", "무단 변속기", "Continuously Variable Transmission", "CVT", "medium", None),
    ("gl-005", "DCT", "DCT는 두 개의 클러치로 홀수·짝수 단을 미리 준비해 빠른 변속을 합니다. 도심 정체·언덕에서 클러치 열이 쌓이면 judder(떨림)가 날 수 있습니다. 듀얼 클러치 전용 오일과 기계식 클러치 오일이 분리된 모델도 있습니다. 경고등·변속 지연이 있으면 계속 주행하기보다 진단을 받으세요.", "vehicle", "듀얼 클러치 변속기", "Dual-Clutch Transmission", "DCT", "medium", None),
    ("gl-006", "DPF", "DPF(디젤 미세먼지 필터)는 배기 가스 속 그을음을 포집합니다. 일정 조건에서 재생(regeneration)으로 그을음을 태워 없앱니다. 짧은 거리만 반복하면 재생이 완료되지 않아 막힘·출력 제한이 올 수 있습니다. 경고등 시 매뉴얼의 재생·정비 절차를 따르고 임의로 필터를 제거하지 마세요.", "vehicle", "디젤 미세먼지 필터", "Diesel Particulate Filter", "DPF", "high", None),
    ("gl-007", "EGR", "EGR은 배기 가스 일부를 흡기측으로 되돌려 연소 온도를 낮추고 NOx 배출을 줄입니다. 카본 축적이 많으면 아이들 불안·출력 저하·매연 증가가 나타날 수 있습니다. 디젤 차량에서 EGR·DPF 문제는 함께 나타나는 경우가 많습니다. 청소·교환은 매뉴얼과 배출 규정을 고려해 진행합니다.", "vehicle", "배기 가스 재순환", "Exhaust Gas Recirculation", "EGR", "medium", None),
    ("gl-008", "ECU", "ECU(엔진 제어 유닛)는 센서 데이터를 받아 점화·연료·밸브 타이밍 등을 실시간 제어합니다. OBD 스캐너로 고장 코드를 읽을 수 있으나 원인은 센서·배선·기계적 문제 등 다양합니다. 코드만 지우는 것은 근본 해결이 아닙니다. ECU 리셋·업데이트는 매뉴얼 절차를 따르세요.", "vehicle", "엔진 제어 유닛", "Engine Control Unit", "ECU", "medium", None),
    ("gl-009", "EPS", "EPS(전동식 파워스티어링)는 모터로 조향 보조 토크를 제공합니다. 유압식과 달리 오일 대신 배터리·센서·모듈 상태가 중요합니다. 경고등이 켜지면 조향이 무거워질 수 있어 저속으로 안전한 곳으로 이동하세요. 충격·침수 후 EPS 이상은 즉시 점검이 필요합니다.", "vehicle", "전동식 파워스티어링", "Electric Power Steering", "EPS", "high", None),
    ("gl-010", "TPMS", "TPMS는 타이어 공기압을 실시간 또는 주기적으로 감시합니다. 공기압 저하 시 경고등·메시지로 알립니다. 겨울철 온도 하강으로 압력이 떨어져 경고가 뜰 수 있습니다. 센서 배터리 수명(약 5~10년)이 다하면 교체가 필요합니다. 스페어·겨울타이어 장착 후 재학습이 필요한 차종도 있습니다.", "vehicle", "타이어 공기압 경보", "Tire Pressure Monitoring System", "TPMS", "medium", None),
    ("gl-011", "OBD", "OBD-II는 차량 진단 표준으로 16핀 DLC 단자를 통해 ECU와 통신합니다. 고장 코드(DTC)와 실시간 데이터를 읽어 정비에 활용합니다. 코드는 가능한 원인이지 확정 진단이 아닙니다. 에미션·안전 관련 코드는 즉시 점검을 권합니다.", "vehicle", "자가진단", "On-Board Diagnostics", "OBD", "low", None),
    ("gl-012", "PTO", "PTO(Power Take-Off)는 트랙터·농기계 엔진 동력을 샤프트·벨트로 작업기에 전달합니다. 회전부 entanglement(말림) 사고가 빈번하므로 가드·의복·작업 습관이 중요합니다. PTO 정비·연결은 반드시 엔진 OFF·키 분리 후 합니다. RPM·토크 정격을 초과하면 샤프트·작업기가 파손될 수 있습니다.", "farm", "동력인출", "Power Take-Off", "PTO", "critical", "PTO 작업은 엔진 가동 중 금지합니다."),
    ("gl-013", "ROPS", "ROPS(Roll-Over Protective Structure)는 트랙터·농기계 전복 시 운전자 공간을 보호하는 강철 프레임입니다. 좌석벨트와 함께 사용해야 효과가 있습니다. ROPS를 절단·개조·용접하면 구조 강도가 떨어집니다. 캐빌·캐노피는 ROPS를 대체하지 못할 수 있습니다.", "farm", "전복 방지 구조", "Roll-Over Protective Structure", "ROPS", "critical", "ROPS와 안전벨트를 함께 착용하세요."),
    ("gl-014", "유압(Hydraulics)", "유압 시스템은 펌프로 액체를 고압 송출해 실린더·모터를 구동합니다. 트랙터 3점 히치·로더·콤바인 헤더 등에 널리 쓰입니다. 누유·공기 혼입·오일 오염이 성능 저하와 펌프 손상을 일으킵니다. 누출 확인을 손·장갑으로 하면 injection injury 위험이 있습니다.", "farm", "유압", "Hydraulics", None, "high", "유압 누출을 손으로 확인하지 마세요."),
    ("gl-015", "캐비테이션(Cavitation)", "캐비테이션은 유압 펌프·흡입측에서 압력 급강으로 기포가 생겨 금속 표면이 침식되는 현象입니다. 펌프 소음·진동·출력 저하의 원인이 됩니다. 오일 레벨·흡입 필터·에어 누입을 점검합니다. 방치하면 펌프 교체로 이어질 수 있습니다.", "farm", "공동 현상", "Cavitation", None, "medium", None),
    ("gl-016", "토크(Torque)", "토크는 회전축에 가해지는 '비틀림 힘'으로 N·m(뉴턴미터)로 표현합니다. 엔진·PTO·볼트 체결 모두 토크가 핵심입니다. 토크 렌치로 규정값을 맞추지 않으면 휠 이탈·누유·파손이 납니다. 과도한 토크는 나사산·플랜지를 손상시킵니다.", "common", "토크", "Torque", None, "medium", None),
    ("gl-017", "점도(Viscosity)", "점도는 유체(엔진오일·유압유·ATF)의 '걸쭉함'을 나타냅니다. SAE 5W-30 등 숫자는 온도별 흐름 특성을 뜻합니다. 규격에 맞지 않는 오일은 윤활·냉각 성능을 떨어뜨립니다. 고온·고부하 환경에서는 점도 선택이 더욱 중요합니다.", "common", "점도", "Viscosity", None, "low", None),
    ("gl-018", "캠버(Camber)", "캠버는 타이어가 수직선 대비 위·아래로 기울어진 각도입니다. 과도한 음(-) 캠버는 안쪽 마모, 양(+) 캠버는 바깥쪽 마모를 유발합니다. 서스펜션 충격·스프링 처짐 후 얼라인먼트 점검이 필요할 수 있습니다.", "vehicle", "캠버", "Camber", None, "low", None),
    ("gl-019", "캐스터(Caster)", "캐스터는 스티어링 축이 수직면에서 앞·뒤로 기울어진 각도입니다. 직진 안정성·핸들 복원력에 영향을 줍니다. 캐스터 불균형은 한쪽으로 쏠림을 만들 수 있습니다. 조정은 전문 얼라인먼트 장비가 필요합니다.", "vehicle", "캐스터", "Caster", None, "low", None),
    ("gl-020", "토(Toe)", "토(Toe)는 바퀴가 진행 방향 대비 안쪽(toe-in) 또는 바깥쪽(toe-out)으로 향하는 각도입니다. 토 불량은 타이어 편마모·직진 흔들림을 일으킵니다. 충격·서스펜션 수리 후 반드시 재측정하세요.", "vehicle", "토", "Toe", None, "low", None),
    ("gl-021", "회생 제동", "회생 제동은 전기차·하이브리드에서 모터를 발전기처럼 써 운동 에너지를 전기로 되돌립니다. 브레이크 패드 마모를 줄이지만 급제동은 마찰 브레이크가 보조합니다. 느낌이 갑자기 달라지면 시스템 점검이 필요합니다. 한파·고온에서 출력 제한과 함께 변화할 수 있습니다.", "vehicle", "회생 제동", "Regenerative Braking", None, "medium", "고전압 시스템 이상 시 전문가에게 맡기세요."),
    ("gl-022", "HV 배터리", "HV(High Voltage) 배터리는 전기차·하이브리드의 고전압(수백 V) 에너지 저장 장치입니다. 오렌지색 케이블·경고 라벨로 구분됩니다. DIY 분해·측정·수리는 금지됩니다. 충돌·침수·경고등 점등 시 제조사·자격 정비사에게 연락하세요.", "vehicle", "고전압 배터리", "High Voltage Battery", "HV", "critical", "고전압 배터리 DIY 작업 금지."),
    ("gl-023", "글로우 플러그", "글로우 플러그는 디젤 엔진 예열 시 흡기·연소실 온도를 올려 착화를 돕습니다. 겨울 시동 불량·경고등·흰 연기와 관련될 수 있습니다. 예열 표시등이 꺼진 뒤 시동하는 것이 일반적입니다. 전압·저항 측정은 엔진 OFF 상태에서 합니다.", "vehicle", "예열 플러그", "Glow Plug", None, "medium", None),
    ("gl-024", "터보차저", "터보는 배기 에너지로 흡기를 압축해 출력을 높입니다. 고온·고RPM 환경이라 오일 공급·냉각이 중요합니다. 급가속 후 시동 OFF 전 idle(공회전)로 터보를 식히는 차종도 있습니다. 'turbo lag'는 회전수 상승 전 지연을 뜻합니다.", "vehicle", "터보차저", "Turbocharger", None, "medium", None),
    ("gl-025", "인터쿨러", "인터쿨러는 터보·슈퍼차저로 압축된 공기를 식혀 밀도를 높입니다. 냉각 효율이 떨어지면 출력·연비가 나빠집니다. 누유·손상·막힘을 점검합니다. 전면 범퍼 뒤·측면 등 위치는 차종마다 다릅니다.", "vehicle", "인터쿨러", "Intercooler", None, "low", None),
    ("gl-026", "디퍼런셜", "디퍼런셜은 좌우(또는 전후) 바퀴에 다른 회전 속도를 허용합니다. 코너링 시 바깥 바퀴가 더 많이 돌아야 하므로 필수입니다. 기어 오일(디퍼런셜 오일) 교환 주기를 지키지 않으면 소음·마모가 커집니다. 4WD·AWD는 전후 디퍼런셜·센터 디퍼런셜가 추가됩니다.", "vehicle", "차동장치", "Differential", None, "medium", None),
    ("gl-027", "U-joint", "U-joint(유니버설 조인트)는 각도가 변하는 샤프트 사이 동력을 전달합니다. PTO 샤프트·드라이브샤프트에 사용됩니다. 각도·오버랩 한계를 넘으면 진동·이탈·파손이 납니다. 윤활·볼트 토크·가드 상태를 정기 점검하세요.", "common", "유니버설 조인트", "Universal Joint", "U-joint", "high", "PTO 샤프트는 엔진 OFF 상태에서 점검하세요."),
    ("gl-028", "3점 히치", "3점 히치는 트랙터 뒤의 상·하·드로우바 3개 링크로 작업기를 연결·들어 올립니다. Category I·II·III는 핀·링크 크기가 다릅니다. 들어 올린 상태에서 사람이 아래에 들어가면 낙하·협착 위험이 있습니다.", "farm", "3점 연결", "Three-Point Hitch", None, "high", "들어 올린 작업기 아래 작업 금지."),
    ("gl-029", "Float(플로트)", "Float 모드는 3점 히치가 지면 요철을 따라 부드럽게 움직이게 하는 유압 설정입니다. 경운·파종 시 작업 깊이 균일성에 도움이 됩니다. Draft(견인) 모드와 혼동하지 마세요. 매뉴얼의 레버·조절 순서를 따릅니다.", "farm", "플로트", "Float", None, "low", None),
    ("gl-030", "Swash Plate", "Swash plate(스워시 플레이트)는 축류형 유압 펌프·모터에서 플레이트 기울기로 토출량을 조절합니다. 트랙터·굴착기 유압에 흔히 쓰입니다. 오염·캐비테이션·과부하가 마모를 가속합니다. 이상 소음·느린 응답은 펌프 점검 신호입니다.", "farm", "스워시 플레이트", "Swash Plate", None, "medium", None),
    ("gl-031", "SMV 표지", "SMV(Slow Moving Vehicle) 삼각 표지는 40km/h 이하 저속 농기계의 후미에 부착합니다. 반사 재질·손상·오염을 점검합니다. 야간·안개에도 뒤차가 접근할 수 있게 합니다. 도로 이동 시 법규·지역 규정을 확인하세요.", "farm", "저속 차량 표지", "Slow Moving Vehicle", "SMV", "medium", None),
    ("gl-032", "Draft Control", "Draft control(견인력 제어)은 경운 저항에 따라 3점 히치 깊이를 자동 조절합니다. 단단한 지면·돌·뿌리에 걸리면 lift가 반응합니다. 조절률·민감도는 토양·작업기에 맞게 설정합니다.", "farm", "견인력 제어", "Draft Control", None, "low", None),
    ("gl-033", "Hydraulic Injection", "유압 injection injury는 미세 누출구에서 고압 유체가 피부·근육을 관통하는 부상입니다. 겉상처가 작아도 내부 조직 손상이 큽니다. 손·장갑으로 누출을 만지면 발생합니다. 의심 시 즉시 응급실—일반 창상처럼 방치하면 괴사 위험이 있습니다.", "farm", "유압 주입 손상", "Hydraulic Injection Injury", None, "critical", "유압 누출을 손으로 확인하지 마세요."),
    ("gl-034", "Kickback", "Kickback(킥백)은 회전 날·톱날·PTO가 장애물에 걸려 반대 방향으로 튀는 현상입니다. 예초기·체인톱·원형톱에서 치명적일 수 있습니다. 보호구·작업 자세·장애물 제거가 예방 핵심입니다.", "farm", "되튐", "Kickback", None, "critical", "예초기·체인톱 작업 시 보호구 필수."),
    ("gl-035", "Entanglement", "Entanglement(말림·끼임)는 회전축·벨트·PTO에 옷·머리카락·손가락이 감겨 끌려가는 사고입니다. 농기계 사고의 대표 유형입니다. 가드·의복·엔진 OFF 작업이 예방책입니다.", "farm", "말림", "Entanglement", None, "critical", "구동부 작업은 엔진·PTO OFF 후 진행."),
    ("gl-036", "Lockout/Tagout", "Lockout/Tagout은 정비 중 전원·PTO·밸브를 잠그고 태그로 경고하는 절차입니다. 오작동으로 인한 사고를 줄입니다. 본인 자물쇠·태그를 사용하고 해제도 본인만 합니다.", "common", "잠금·표시", "Lockout/Tagout", "LOTO", "high", None),
    ("gl-037", "Jack Stand", "Jack stand(잭 스탠드)는 잭으로 들어 올린 차량을 지지하는 강철 받침대입니다. 잭만으로 하부 작업을 하면 낙사·압사 위험이 있습니다. 정격 하중·지지점을 매뉴얼대로 선택하세요.", "common", "잭 스탠드", "Jack Stand", None, "critical", "잭 스탠드 없이 차량 밑 작업 금지."),
    ("gl-038", "Torque Wrench", "토크 렌치는 볼트·너트를 정확한 조임 힘으로 체결합니다. 휠·서스펜션·PTO 볼트에 필수입니다. 클릭 후 추가로 돌리면 과체결이 됩니다. 정기 교정이 필요합니다.", "common", "토크 렌치", "Torque Wrench", None, "medium", None),
    ("gl-039", "OBD-II DLC", "DLC(Data Link Connector)는 OBD-II 16핀 진단 단자입니다. 보통 운전석 하부 대시보드 근처에 있습니다. 시동 ON 상태에서 스캐너를 연결해 코드를 읽습니다. 핀 배선을 임의로 건드리면 ECU 손상 위험이 있습니다.", "vehicle", "진단 단자", "Data Link Connector", "DLC", "low", None),
    ("gl-040", "DTC", "DTC(Diagnostic Trouble Code)는 ECU가 저장하는 고장 코드입니다. P0xxx(파워트레인), C0xxx(섀시), B0xxx(바디), U0xxx(네트워크) 등 접두로 구분됩니다. 코드 설명만으로 부품 교체를 확정하지 마세요.", "vehicle", "고장 코드", "Diagnostic Trouble Code", "DTC", "low", None),
    ("gl-041", "Freeze Frame", "Freeze frame은 고장 코드 발생 순간의 엔진 RPM·속도·온도 등 스냅샷 데이터입니다. 간헐 고장 재현에 도움이 됩니다. 스캐너로 함께 읽어 정비사에게 제공하면 진단이 빨라집니다.", "vehicle", "프리즈 프레임", "Freeze Frame", None, "low", None),
    ("gl-042", "CAN Bus", "CAN bus는 ECU·센서·모듈 간 고속 통신 네트워크입니다. 배선·커넥터·종단 저항 이상 시 여러 경고등이 동시에 켜질 수 있습니다. U 코드(통신) 진단은 전문 장비가 유리합니다.", "vehicle", "CAN 버스", "Controller Area Network", "CAN", "medium", None),
    ("gl-043", "MAF", "MAF(질량 공기 유량) 센서는 흡입 공기량을 측정해 ECU가 연료 분사량을 결정하게 합니다. 오염·누설·배선 이상 시 공회전 불안·출력 저하·경고등이 납니다. 클리너 남용은 센서를 손상시킬 수 있습니다.", "vehicle", "질량 공기 유량", "Mass Air Flow", "MAF", "medium", None),
    ("gl-044", "MAP", "MAP(흡기 매니폴드 압력) 센서는 흡기 압력으로 부하를 추정합니다. 터보 차량은 MAF와 함께 쓰이기도 합니다. 진공 누설·호스 균열이 값 왜곡을 일으킵니다.", "vehicle", "흡기 압력", "Manifold Absolute Pressure", "MAP", "medium", None),
    ("gl-045", "O2 Sensor", "O2(산소) 센서는 배기 산소 농도로 연료 혼합비를 피드백합니다. 전·후 촉매 센서가 여러 개일 수 있습니다. 노후 시 연비·배출·경고등에 영향을 줍니다. 배기·배선 손상 시 즉시 점검합니다.", "vehicle", "산소 센서", "Oxygen Sensor", "O2", "medium", None),
    ("gl-046", "Catalytic Converter", "촉매 변환기는 CO·HC·NOx를 덜 유해한 물질로 전환합니다. 미연소 연료·오일·냉각수 유입 시 과열·용융될 수 있습니다. 촉매는 고온—배기계통 DIY 작업 시 화상 주의.", "vehicle", "촉매", "Catalytic Converter", None, "high", "촉매·배기계통은 고온입니다."),
    ("gl-047", "Serpentine Belt", "구동벨트(멀티리브 벨트)는 한 개의 벨트로 교류발전기·워터펌프·에어컨·파워스티어링 등을 구동합니다. 균열·번·오일 오염 시 파손 위험이 큽니다. 텐셔너·아이들러 베어링도 함께 점검하세요.", "vehicle", "구동벨트", "Serpentine Belt", None, "medium", "벨트 교환은 엔진 OFF 후."),
    ("gl-048", "Timing Belt/Chain", "타이밍 벨트·체인은 크랭크와 캠 샤프트 동기를 맞춥니다. 벨트 파손 시 간섭 엔진은 밸브·피스톤 충돌 위험이 있습니다. 교환 주기는 매뉴얼을 따르고, 교환 시 텐셔너·워터펌프도 점검합니다.", "vehicle", "타이밍 벨트·체인", "Timing Belt/Chain", None, "high", "타이밍 계통 DIY 분해는 위험합니다."),
    ("gl-049", "Water Pump", "워터펌프는 냉각수를 순환시킵니다. 벨트·체인 구동 또는 전동식입니다. 누유·베어링 소음·플레이트 마모가 교환 신호입니다. 타이밍 벨트와 같은 구동인 경우 벨트 교환 시 함께 교체하는 경우가 많습니다.", "vehicle", "워터펌프", "Water Pump", None, "medium", None),
    ("gl-050", "Radiator", "라디에이터는 냉각수 열을 공기로 방출합니다. 핀·코어 막힘·누설·팬 불량이 과열 원인입니다. 고온 상태 캡 개방은 화상·분출 위험—엔진 식힌 후 작업하세요.", "vehicle", "라디에이터", "Radiator", None, "high", "고온 냉각수 캡 개방 금지."),
    ("gl-051", "Thermostat", "온도조절장치(thermostat)는 냉각수 순환을 온도에 따라 열고 닫아 예열·정상 온도를 유지합니다. 고착 시 과열 또는 예열 지연이 됩니다. 겨울 히터 미약·여름 과열 모두 의심 대상입니다.", "vehicle", "온도조절장치", "Thermostat", None, "medium", None),
    ("gl-052", "Alternator", "교류발전기(alternator)는 엔진 동력으로 12V 전기를 생산·충전합니다. 출력 저하 시 배터리 방전·전장품 오작동이 납니다. 벨트·브러시·레귤레이터·배선을 점검합니다.", "vehicle", "교류발전기", "Alternator", None, "medium", None),
    ("gl-053", "Starter Motor", "시동 모터는 크랭크를 돌려 엔진을 시동합니다. 배터리·배선·솔레노이드·기어 마모가 원인 후보입니다. 반복 시동 시 스타터·배터리 과열에 주의하세요.", "vehicle", "시동 모터", "Starter Motor", None, "medium", None),
    ("gl-054", "Fuel Injector", "연료 인젝터는 ECU 신호로 정밀 분사합니다. 막힘·누유·코일 불량 시 실화·연비 악화·경고등이 납니다. 연료 품질·필터 관리가 예방에 중요합니다.", "vehicle", "연료 인젝터", "Fuel Injector", None, "medium", None),
    ("gl-055", "High Pressure Pump", "고압 펌프(HPFP)는 디젤·가솔린 직분사에서 연료를 고압으로 공급합니다. 연료 품질·오일 오염·마모가 출력·시동에 영향을 줍니다. DIY 분해는 전문 장비가 필요합니다.", "vehicle", "고압 펌프", "High Pressure Fuel Pump", "HPFP", "high", None),
    ("gl-056", "CV Joint", "CV(Constant Velocity) 조인트는 구동축이 각도를 바꿔도 균일한 속도로 동력을 전달합니다. 부트 파손 시 그리스 유실·조기 마모가 옵니다. 딸깍 소음은 점검 신호입니다.", "vehicle", "CV 조인트", "Constant Velocity Joint", "CV", "medium", None),
    ("gl-057", "Drive Shaft", "드라이브샤프트는 변속기·디퍼런셜과 바퀴 사이 동력을 전달합니다. 밸런스·U-joint·CV 상태가 진동·소음에 영향을 줍니다. 리프트·잭 스탠드로 안전 지지 후 점검하세요.", "vehicle", "드라이브샤프트", "Drive Shaft", None, "medium", "잭 스탠드 사용 필수."),
    ("gl-058", "Wheel Bearing", "휠 베어링은 바퀴 회전을 부드럽게 지지합니다. 마모 시 속도 비례 웅웅 소음·플레이가 생깁니다. 방치 시 휠 이탈 위험이 있어 즉시 점검합니다.", "vehicle", "휠 베어링", "Wheel Bearing", None, "high", None),
    ("gl-059", "Strut/Shock", "스트럿·쇼크업소버는 충격을 흡수해 승차감·접지력을 유지합니다. 오일 누유·체력 저하 시 코너링·제동 불안·타이어 편마모가 옵니다. 잭·스탠드로 안전하게 들어 올려 점검합니다.", "vehicle", "쇼크업소버", "Strut/Shock Absorber", None, "medium", "잭 스탠드 필수."),
    ("gl-060", "Control Arm", "컨트롤 암은 바퀴를 차체에 연결하고 얼라인먼트 각도의 기준점입니다. 부싱·볼조인트 마모 시 소음·쏠림·타이어 마모가 납니다. 충격 후 조기 점검을 권합니다.", "vehicle", "컨트롤 암", "Control Arm", None, "medium", None),
    ("gl-061", "Ball Joint", "볼조인트는 조향·서스펜션 관절로 다방향 움직임을 허용합니다. 유격·누유·파손 시 조향 불안·소음·분리 위험이 있습니다. 리프트 점검이 정확합니다.", "vehicle", "볼조인트", "Ball Joint", None, "high", None),
    ("gl-062", "Brake Pad/Rotor", "브레이크 패드·로터(디스크)는 마찰로 제동력을 만듭니다. 금속음·진동·편마모는 교환·점검 신호입니다. 패드 교환 시 피스톤 압입·토크·감압을 매뉴얼대로 하세요.", "vehicle", "브레이크 패드·디스크", "Brake Pad/Rotor", None, "high", None),
    ("gl-063", "Brake Fluid", "브레이크액은 흡습성이 있어 시간이 지나면 비등점이 낮아집니다. DOT 규격을 지키고 혼용하지 마세요. 눈·도장에 닿으면 즉시 세척합니다.", "vehicle", "브레이크액", "Brake Fluid", None, "high", "브레이크액은 부식성—피부·도장 보호."),
    ("gl-064", "Parking Brake", "주차 브레이크(손·전자)는 정차 시 바퀴 고정에 씁니다. 장기간 체결만으로 드럼·패드·모터가 고착될 수 있어 휠 체크 병행을 권합니다. 전자식은 교체·보정 절차가 있습니다.", "vehicle", "주차 브레이크", "Parking Brake", None, "medium", None),
    ("gl-065", "ADAS", "ADAS(첨단 운전자 보조)는 차선유지·자동긴급제동·적응형 순 cruise 등을 포함합니다. 카메라·레이더 오염·보정 오류 시 기능이 제한됩니다. 보조 장치일 뿐 운전자 책임이 우선입니다.", "vehicle", "운전자 보조", "Advanced Driver Assistance Systems", "ADAS", "medium", "ADAS는 보조—운전자 집중 필수."),
    ("gl-066", "Lane Keep Assist", "차선유지 보조는 차선 이탈 시 경고·조향 보조를 제공합니다. 페인트·눈·진흙에 센서가 가려지면 오작동·비작동할 수 있습니다. 핸들을 놓고 운전하지 마세요.", "vehicle", "차선유지 보조", "Lane Keep Assist", "LKA", "medium", None),
    ("gl-067", "AEB", "AEB(자동 긴급 제동)는 전방 충돌 위험 시 자동으로 브레이크를 보조합니다. 레이더·카메라 상태·속도·날씨에 따라 작동이 달라집니다. 항상 안전거리를 유지하세요.", "vehicle", "자동 긴급 제동", "Autonomous Emergency Braking", "AEB", "high", None),
    ("gl-068", "Blind Spot Monitor", "후측방 경보는 레이더·센서로 접근 차량을 감지합니다. 센서 오염·보정·속도 조건에 따라 한계가 있습니다. 어깨 너머 확인을 대체하지 못합니다.", "vehicle", "후측방 경보", "Blind Spot Monitor", "BSM", "medium", None),
    ("gl-069", "Hybrid System", "하이브리드는 엔진과 모터·배터리를 조합해 효율을 높입니다. 12V와 고전압(HV) 계통이 공존합니다. HV DIY 작업은 금지하고, 경고등·이상 소음은 즉시 점검하세요.", "vehicle", "하이브리드", "Hybrid System", None, "critical", "고전압 DIY 금지."),
    ("gl-070", "Onboard Charger", "온보드 충전기(OBC)는 AC 충전 전력을 HV 배터리가 받을 수 있는 DC로 변환합니다. 충전 속도·발열·커넥터 손상과 관련됩니다. 손상된 충전 케이블·포트는 사용 중단하세요.", "vehicle", "온보드 충전기", "Onboard Charger", "OBC", "high", "충전·고전압 DIY 금지."),
    ("gl-071", "BMS", "BMS(배터리 관리 시스템)는 셀 전압·온도·충방전을 감시·보호합니다. EV·HV의 수명·안전 핵심입니다. 사용자가 BMS를 우회·개조하면 화재·손상 위험이 큽니다.", "vehicle", "배터리 관리", "Battery Management System", "BMS", "critical", "BMS·HV 배터리 DIY 금지."),
    ("gl-072", "LPG Vaporizer", "LPG 베이퍼라이저는 액체 LPG를 기화해 엔진에 공급합니다. 동결·오염·누출 시 시동·출력 문제가 납니다. 가스 냄새 시 시동 금지·환기·전문 점검.", "vehicle", "LPG 기화기", "LPG Vaporizer", None, "critical", "LPG 누출 시 화기·시동 금지."),
    ("gl-073", "Canister/EVAP", "EVAP(증발가스) 시스템은 연료 증발가스를 캐니스터에 모아 연소합니다. 캡 미체결·누설·퍼지밸브 이상 시 경고등이 켜질 수 있습니다. 연료 냄새·경고등 시 점검하세요.", "vehicle", "증발가스", "Evaporative Emission", "EVAP", "medium", None),
    ("gl-074", "PCV Valve", "PCV(크랭크케이스 환기) 밸브는 블로우바이 가스를 흡기로 되돌려 배출·슬러지를 줄입니다. 막히면 오일 소모·누유·공회전 불안이 올 수 있습니다. 간단 교체 품목이나 위치·규격은 차종별 확인.", "vehicle", "크랭크케이스 환기", "Positive Crankcase Ventilation", "PCV", "low", None),
    ("gl-075", "Idle Air Control", "IAC(공회전 공기) 밸브는 공회전 RPM을 조절합니다. 오염·고장 시 공회전 불안·stall이 납니다. 스로틀 바디 청소만으로 해결되지 않는 경우가 많아 진단이 필요합니다.", "vehicle", "공회전 밸브", "Idle Air Control", "IAC", "medium", None),
    ("gl-076", "Throttle Body", "스로틀 바디는 흡기 공기량을 조절합니다. 카본 축적·센서 이상·누설 시 출력·공회전 문제가 됩니다. 청소 시 코팅·센서 손상에 주의하고 매뉴얼 절차를 따르세요.", "vehicle", "스로틀 바디", "Throttle Body", None, "medium", None),
    ("gl-077", "Clutch Disc", "클러치 디스크는 엔진과 변속기 동력을 접·단합니다. 슬립·냄새·진동은 마모 신호입니다. 반클러치·급출발은 수명을 단축합니다.", "vehicle", "클러치 디스크", "Clutch Disc", None, "medium", None),
    ("gl-078", "Flywheel", "플라이휠은 크랭크 관성을 저장하고 클러치 접촉면 역할을 합니다. 듀얼매스 플라이휠은 떨림 감소에 유리하나 교체 비용이 큽니다. 클러치 교환 시 상태 점검이 필수입니다.", "vehicle", "플라이휠", "Flywheel", None, "medium", None),
    ("gl-079", "Transfer Case", "트랜스퍼 케이스는 4WD에서 전후 동력을 분배합니다. 오일 교환·모드 전환·누유 점검이 중요합니다. 잘못된 견인(4WD lock 상태)은 손상을 일으킬 수 있습니다.", "vehicle", "트랜스퍼", "Transfer Case", None, "medium", None),
    ("gl-080", "Limited Slip Differential", "LSD(제한 미빠짐 디퍼런셜)는 한쪽 바퀴가 미끄러질 때 다른 쪽에 토크를 더 줍니다. 오일 종류·교환 주기가 성능에 영향을 줍니다.", "vehicle", "제한 미빠짐", "Limited Slip Differential", "LSD", "medium", None),
    ("gl-081", "Power Steering Fluid", "파워스티어링 오일은 유압식 조향 펌프·랙을 윤활합니다. 레벨·누유·규격 확인이 중요합니다. EPS 차량에는 해당 없습니다. 펌프 소음·무거운 핸들은 점검 신호입니다.", "vehicle", "파워스티어링 오일", "Power Steering Fluid", "PSF", "medium", None),
    ("gl-082", "Coolant Mixture", "냉각수는 물과 부동액(에틸렌·프로필렌 글리콜) 혼합으로 동결·끓음·부식을 방지합니다. 농도는 히드rometer로 확인합니다. 규격 다른 혼합·증류수만 장기 사용은 피하세요.", "common", "냉각수", "Coolant Mixture", None, "medium", "고온 캡 개방 금지."),
    ("gl-083", "Engine Oil Grade", "엔진오일 등급(API·ACEA·ILSAC)과 점도(5W-30 등)는 차량 승인 규격을 따라야 합니다. 저점도 오일은 연비에 유리하나 노후 엔진·고부하에는 맞지 않을 수 있습니다.", "common", "엔진오일 등급", "Engine Oil Grade", None, "low", None),
    ("gl-084", "Hydraulic Oil ISO VG", "유압유 ISO VG(예: VG46)는 점도 등급입니다. 펌프·밸브·실린더 규격과 온도 범위에 맞춰 선택합니다. 다른 유압유·엔진오일 혼용은 금물입니다.", "farm", "유압유 등급", "Hydraulic Oil ISO VG", "VG", "medium", None),
    ("gl-085", "Grease NLGI", "그리스 NLGI 등급(0~3 등)은 경도를 뜻합니다. 볼 조인트·PTO·베어링마다 규격이 다릅니다. 다른 그리스 혼합은 성능을 떨어뜨릴 수 있습니다.", "common", "그리스 등급", "Grease NLGI Grade", "NLGI", "low", None),
    ("gl-086", "PTO Shaft Guard", "PTO 샤프트 가드는 회전 샤프트·U-joint를 덮어 말림 사고를 줄입니다. 변형·제거·손상 시 즉시 교체합니다. 가드 없이 PTO 가동은 금지입니다.", "farm", "PTO 가드", "PTO Shaft Guard", None, "critical", "PTO 가드 필수—엔진 OFF 후 점검."),
    ("gl-087", "Drawbar", "드로우바는 트랙터와 트레일러·작업기를 견인 연결합니다. 안전핀·체인·정격 하중을 확인합니다. 과적·급가속·급정지는 분리·전복 위험.", "farm", "드로우바", "Drawbar", None, "high", None),
    ("gl-088", "Quick Hitch", "퀵 히치는 3점 작업기 연결·분리를 빠르게 합니다. 잠금·핀·스프링 상태를 매번 확인합니다. 불완전 잠금은 작업 중 이탈 사고로 이어집니다.", "farm", "퀵 히치", "Quick Hitch", None, "high", "연결 후 잠금·핀 반드시 확인."),
]


def gen_glossary() -> str:
    parts = []
    for g in GLOSSARY:
        gid, title, desc, dom, ko, en, abbr, risk, sn = g
        sn_line = f"\n    safetyNotes: {q(sn)}," if sn else ""
        parts.append(f"""  GlossaryTerm(
    id: {q(gid)},
    title: {q(title)},
    description: {q(desc)},
    domain: {domain(dom)},
    koreanName: {q(ko)},{opt('englishName', en)}{opt('abbreviation', abbr)}{opt_risk(risk)}
    source: kGeneralSource,
    writtenAt: kWrittenAt,
    reviewedAt: kReviewedAt,{sn_line}
    manufacturerManualPriority: true,
  ),""")
    return "\n".join(parts)


if __name__ == "__main__":
    path = ROOT / "glossary" / "glossary.dart"
    path.parent.mkdir(parents=True, exist_ok=True)
    body = gen_glossary()
    path.write_text(HDR + f"final List<GlossaryTerm> glossaryTerms = [\n{body}\n];\n", encoding="utf-8")
    print(f"wrote {path} ({path.stat().st_size} bytes, {len(GLOSSARY)} terms)")
