# 📦 Windows 개발 환경 자동 설정 템플릿

## ✅ 사용법

1. Python 설치 여부 확인
2. `setup.bat` 실행 → Poetry 설치 및 가상환경 생성
3. `call poetry shell`로 가상환경 진입
4. `run_tests.bat`로 테스트 실행

## 🔁 반복 사용 명령

```cmd
call poetry shell      :: 개발 시작 시 가상환경 진입
poetry add xxx         :: 패키지 추가
poetry lock            :: 의존성 잠금 파일 갱신
poetry install         :: 의존성 설치
```
