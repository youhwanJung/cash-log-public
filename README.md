<div align="center">
  <img src="assets/png/app_logo.png" width="90"/>
  
  # 정직
</div>

---

## 📌 프로젝트 소개

| | |
|---|---|
| 📅 개발 기간 | 2026.02 ~ 2026.05 (3개월) |
| 👥 팀 구성 | 모바일 1 · 서버 1 · 디자이너 1 |
| 📱 플랫폼 | iOS · Android |

일상에서 영수증은 자주 받지만 대부분 그냥 버려집니다.
영수증 안에는 날짜, 금액, 장소 등 지출을 기록하는 데 필요한 모든 정보가 이미 담겨 있는데,
이를 직접 텍스트로 옮기는 번거로움 때문에 가계부 앱을 꾸준히 쓰지 못하는 경우가 많습니다.

**정직**은 영수증 촬영 한 번으로 지출을 자동 등록하는 것을 목표로 시작한 프로젝트입니다.
ML Kit로 영수증 이미지에서 텍스트를 1차 추출하고, 서버 AI가 카테고리를 자동 분류합니다.
단순한 가계부를 넘어 함께 쓴 지출을 정산하고 송금까지 연결되는 흐름을 하나의 앱에서 제공합니다.

---

## 🛠 기술 스택

| 분류 | 기술 |
|------|------|
| **Language** | ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) |
| **Framework** | ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) |
| **Architecture** | Clean Architecture (Data / Domain / Presentation) |
| **State Management** | Provider + ChangeNotifier (MVVM) |
| **DI** | get_it · injectable |
| **Network** | Dio · Retrofit · pretty_dio_logger |
| **Auth / Social** | Google Sign-In · Kakao · Naver · Apple |
| **Storage** | flutter_secure_storage · shared_preferences · flutter_dotenv |
| **AI / ML** | Google ML Kit Text Recognition |
| **Navigation** | go_router |
| **UI** | flutter_screenutil · flutter_svg · lottie · fl_chart · table_calendar · animations · flutter_slidable |
| **Camera / Image** | image_picker · camera · permission_handler · image |
| **Push / Share** | firebase_core · share_plus · url_launcher |
| **Code Gen** | build_runner · injectable_generator · retrofit_generator · json_serializable |
| **Environment** | ![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=flat-square&logo=xcode&logoColor=white) ![Android Studio](https://img.shields.io/badge/Android_Studio-3DDC84?style=flat-square&logo=androidstudio&logoColor=white) |
| **협업** | ![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white) ![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white) |

---

## ✨ 주요 기능

| 기능 | 설명 |
|------|------|
| 📄 영수증 OCR 자동 인식 | 영수증 촬영 한 번으로 금액·장소·날짜 자동 추출. ML Kit 1차 정제 후 서버 AI 2차 카테고리화 |
| 🏷 카테고리 자동 분류 | 식비·교통·카페 등 지출 성격에 맞게 자동 태그 |
| 🧮 지출 정산 | 개인/정산 지출 구분 등록, 팀원별 정산 금액 자동 계산 |
| 👥 친구 추가 및 관리 | 정산을 자주 함께하는 친구 추가 및 관리 |
| 📅 캘린더 지출 뷰 | 날짜별 소비 금액을 달력 위에 표시, 오늘의 지출 실시간 리스트업 |
| 🔐 소셜 로그인 | Google · Kakao · Naver · Apple 4종 지원 |

---

## 📸 화면 구성

<div align="center">
  <img src="assets/screenshot/jeongjik_1.png" width="180"/>
  <img src="assets/screenshot/jeongjik_2.png" width="180"/>
  <img src="assets/screenshot/jeongjik_3.png" width="180"/>
  <img src="assets/screenshot/jeongjik_4.png" width="180"/>
  <img src="assets/screenshot/jeongjik_5.png" width="180"/>
  <img src="assets/screenshot/jeongjik_6.png" width="180"/>
  <img src="assets/screenshot/jeongjik_7.png" width="180"/>
  <img src="assets/screenshot/jeongjik_8.png" width="180"/>
  <img src="assets/screenshot/jeongjik_9.png" width="180"/>
</div>

---

## 🏗 아키텍처

Clean Architecture 기반으로 `Data / Domain / Presentation` 3계층으로 분리했습니다.
의존성은 항상 바깥(Data) → 안쪽(Domain) 방향으로만 흐르며, Domain 계층은 Flutter/외부 라이브러리에 의존하지 않습니다.

### 계층 간 의존성

```mermaid
graph LR
    A["🖥 Presentation\nViewModel · Screen"] -->|UseCase 호출| B["⚙️ Domain\nUseCase · Repository Interface · Model"]
    C["🗄 Data\nRepository Impl · DTO · Mapper"] -->|인터페이스 구현| B

    style A fill:#2D3748,stroke:#90CDF4,color:#90CDF4
    style B fill:#1A202C,stroke:#68D391,color:#68D391
    style C fill:#2D3748,stroke:#F6AD55,color:#F6AD55
```

### 디렉토리 구조

```
lib/
├── core/
│   ├── common_widget/       # 디자인 시스템 컴포넌트 (Button, BottomSheet, Input, Dialog 등 30+)
│   ├── theme/
│   │   ├── colors/
│   │   │   └── semantic/    # accent, background, border 등 시맨틱 컬러 토큰 (라이트/다크 대응)
│   │   └── typography/      # FontFamily, Size, Weight, LineHeight 토큰
│   ├── network/             # Dio 클라이언트, JWT Interceptor, Retrofit API 서비스
│   ├── error/               # sealed class ApiResult (Success/Failure), SafeApiCall 래퍼
│   ├── navigation/          # go_router 선언 (StatefulShellRoute 탭별 독립 스택)
│   ├── di/                  # get_it + injectable DI 설정
│   ├── storage/             # flutter_secure_storage 래퍼
│   └── util/                # ErrorState, Logger, 전화번호 포매터 등
│
├── enum/                    # 결제 상태, 정산 타입 등 앱 공통 열거형
│
└── feature/
    ├── data/
    │   ├── dto/
    │   │   ├── request_dto/  # 서버 요청 DTO (json_serializable, 30개+)
    │   │   └── response_dto/ # 서버 응답 DTO (json_serializable, 40개+)
    │   ├── mapper/           # DTO → Domain Model 변환 (parse_expense, user)
    │   └── repository/       # Repository 구현체 (auth, expense, settlement, friend 등 9개)
    │
    ├── domain/
    │   ├── model/            # 도메인 모델 (Flutter 비의존)
    │   ├── repository/       # Repository 인터페이스 (9개)
    │   └── use_case/         # 기능 단위 UseCase (50개+)
    │                         # auth: login, signup, social_login, refresh_token
    │                         # expense: create, modify, get_list, get_stats, parse(OCR)
    │                         # settlement: create, update, confirm, search
    │                         # friend: send_request, accept, reject, delete
    │
    └── presentation/
        ├── auth/             # 로그인 · 회원가입(멀티스텝) · 소셜로그인 · 이메일/비밀번호 찾기
        ├── main/             # 홈 (소비 요약, 정산 캐러셀, 일별 리스트)
        ├── expense/          # 지출 내역 (캘린더 뷰, 일별 리스트)
        ├── expense_form/     # 영수증 등록 플로우
        │   ├── image_crop_screen/      # ML Kit OCR 영역 지정 크롭 (CustomPainter)
        │   ├── expense_form_screen/    # 영수증 선택 진입
        │   ├── expense_input_screen/   # 지출 정보 입력 폼
        │   └── expense_confirm_screen/ # 최종 확인
        ├── settlement/       # 정산 목록 · 상세 · 수정 · 검색
        ├── friend/           # 친구 목록 · 추가 · 요청 관리
        ├── notification/     # 알림 목록
        ├── announcement/     # 공지사항
        ├── inquiry/          # 문의 목록 · 작성 · 수정
        ├── edit_my_info/     # 프로필 수정
        ├── my_menu/          # 마이페이지
        └── splash/           # 스플래시 (토큰 유효성 검사 후 라우팅)
```

### 주요 흐름도

#### 📄 영수증 OCR 흐름

```mermaid
flowchart LR
    A([카메라 / 갤러리]) --> B[이미지 크롭\nCustomPainter 영역 지정]
    B --> C[ML Kit TextRecognizer\n텍스트 1차 추출]
    C --> D[텍스트 정규화\n서버 전송 포맷 변환]
    D --> E[서버 AI\n카테고리 2차 분류]
    E --> F[지출 입력 폼\n자동 채워진 데이터 검토]
    F --> G([지출 등록 완료])
```

#### 🧮 정산 흐름

```mermaid
flowchart LR
    A([지출 등록]) --> B{정산 여부 선택}
    B -->|개인 지출| C([개인 내역 저장])
    B -->|정산 지출| D[친구 선택\n참여자 지정]
    D --> E[정산 생성\n1/N 금액 자동 계산]
    E --> F[참여자 알림 발송\nFCM 푸시]
    F --> G{참여자 확인}
    G -->|미완료| H[메인 화면\n미완료 정산 노출]
    G -->|수락| I{송금 앱 선택}
    I -->|토스| J([토스 앱 실행])
    I -->|카카오페이| K([카카오페이 앱 실행])
    I -->|미설치| L([웹 fallback])
```

---

### 🔗 링크

- [App Store 다운로드](https://apps.apple.com/kr/app/정직/id6761602990)
- [앱 가이드 보기](https://cashlog-main.duckdns.org/guide/)