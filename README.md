# BBangBook

Flutter 기반의 **MonoRepo 구조**와 **클린 아키텍처**를 적용한 모바일 애플리케이션 프로젝트입니다.

## 🏗️ 프로젝트 구조

### MonoRepo 아키텍처
이 프로젝트는 **MonoRepo** 구조를 채택하여 여러 패키지와 모듈을 하나의 저장소에서 관리합니다:

```
test_project/
├── packages/           # 공유 패키지들
│   └── core/           # 공통 모듈, Model, Entity, Enum
│   └── feature/        # Clean Architecture 구조
│       └── service/      # API 통신, 데이터 소스 관리
│       └── domain/       # 데이터 접근 추상화, 비즈니스 규칙
│       └── presenter/    # Bloc, Presenter 등 상태 관리, 비즈니스 로직 처리  
│   └── screen/         # 공통 UI 컴포넌트, 화면 UI
├── lib/
│   └── src/
├── android/           
├── ios/              
└── melos.yaml        # MonoRepo 관리 도구 설정
```

## 📝 사용 가능한 명령어

### 필수 도구
- Flutter SDK (^3.6.0)
- Dart SDK
- Melos (MonoRepo 관리)

### Melos 설정한 명령어
```bash
# 의존성 설치
melos pub

# 코드 포맷팅
melos format
```

## 🧪 테스트

```bash
# 단위 테스트
flutter test

# 통합 테스트
flutter test integration_test/
```

## 🤝 기여하기

1. 이슈 생성 또는 기존 이슈 확인
2. 기능 브랜치 생성
3. 코드 작성 및 테스트
4. Pull Request 생성

## 📚 추가 리소스

- [Flutter 공식 문서](https://docs.flutter.dev)
- [MonoRepo 가이드](https://melos.invertase.dev)
- [클린 아키텍처](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Firebase Flutter 문서](https://firebase.flutter.dev)
