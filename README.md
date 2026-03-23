# 로컬 팝업 나우 (Local Popup Now)

주변의 팝업 스토어와 이벤트를 지도와 리스트로 확인하는 Flutter 크로스플랫폼 앱입니다.

## 개요

로컬 팝업 나우는 현재 위치 기반으로 주변 팝업 스토어를 탐색할 수 있는 앱입니다. 다음 기능을 제공합니다:

- 📍 지도 기반 팝업 위치 확인
- 📋 리스트 형태의 팝업 목록
- 🔍 카테고리, 거리, 기간 필터링
- 🗺️ Google Maps 통합
- 🎨 Material Design 3 기반 UI

## 기술 스택

- **Flutter SDK**: 3.3.0 이상
- **Dart**: SDK 3.3.0 이상
- **상태 관리**: Provider
- **지도**: Google Maps Flutter
- **네트워킹**: http 패키지
- **위치 서비스**: geolocator

## 설치 방법

### 사전 요구사항

1. **Flutter SDK** 설치
   - [Flutter 공식 홈페이지](https://flutter.dev/docs/get-started/install)에서 다운로드
   - Flutter SDK 버전: 3.3.0 이상
   - 환경 변수 PATH에 Flutter 경로 추가

2. **IDE 선택**
   - Android Studio (권장) 또는 VS Code

3. **개발 도구**

#### Android 개발 (Windows/Mac/Linux)
```bash
# Flutter 설치 확인
flutter doctor

# Android Studio 설치
# Android Studio에서 Android SDK, Android SDK Platform-Tools, Android SDK Build-Tools 설치
# Flutter 플러그인 설치
```

#### iOS 개발 (Mac만 가능)
```bash
# Xcode 설치 (App Store)
# CocoaPods 설치
sudo gem install cocoapods

# iOS 시뮬레이터 설정
open -a Simulator
```

### 프로젝트 설정

```bash
# 프로젝트 경로로 이동
cd local_popup_now

# 의존성 설치
flutter pub get

# Flutter 환경 확인
flutter doctor
```

## 실행 방법

### 에뮬레이터/시뮬레이터 실행

#### Android
```bash
# Android 에뮬레이터 시작
flutter emulators --launch <emulator_id>
# 또는 Android Studio에서 에뮬레이터 실행

# 앱 실행
flutter run
```

#### iOS (Mac만 가능)
```bash
# iOS 시뮬레이터 시작
open -a Simulator

# 앱 실행
flutter run
```

### 실제 기기에서 실행

#### Android
1. 기기의 USB 디버깅 활성화
2. USB로 기기 연결
3. `flutter devices`로 기기 확인
4. `flutter run` 실행

#### iOS (Mac만 가능)
1. 기기의 USB로 Mac 연결
2. Xcode에서 신뢰 설정
3. `flutter run` 실행

## 빌드 방법

### Android APK 빌드
```bash
# APK 빌드
flutter build apk

# 릴리즈 APK 빌드 (서명 필요)
flutter build apk --release

# App Bundle 빌드 (Google Play용)
flutter build appbundle --release
```

빌드된 파일 위치:
- APK: `build/app/outputs/flutter-apk/`
- App Bundle: `build/app/outputs/bundle/release/`

### iOS 빌드 (Mac만 가능)
```bash
# iOS 빌드
flutter build ios

# Xcode로 열기
open ios/Runner.xcworkspace
```

### 테스트 빌드
```bash
# 단위 테스트 실행
flutter test

# 통합 테스트
flutter drive --target=test_driver/app.dart
```

## 프로젝트 구조

```
local_popup_now/
├── lib/
│   ├── main.dart                 # 앱 진입점
│   ├── models/
│   │   └── popup.dart            # Popup 데이터 모델
│   ├── providers/
│   │   └── popup_provider.dart   # 상태 관리 (Provider)
│   ├── screens/
│   │   ├── list_screen.dart      # 리스트 화면
│   │   └── map_screen.dart       # 지도 화면
│   ├── services/
│   │   └── api_service.dart      # API 통신
│   └── widgets/
│       └── popup_card.dart       # 팝업 카드 위젯
├── docs/
│   ├── INSTALL.md                # 상세 설치 가이드
│   └── ARCHITECTURE.md           # 아키텍처 설명
└── pubspec.yaml                  # 프로젝트 설정
```

## 라이선스

Copyright © 2026 Local Popup Now. All rights reserved.
