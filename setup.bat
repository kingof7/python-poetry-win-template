@echo off
echo [1/4] Python 설치 확인 중...
where python >nul 2>nul
if errorlevel 1 (
    echo ❌ Python이 설치되어 있지 않습니다. 설치 후 다시 시도하세요.
    exit /b 1
)

echo [2/4] Poetry 설치 확인 중...
where poetry >nul 2>nul
if errorlevel 1 (
    echo Poetry가 설치되어 있지 않습니다. 설치를 시작합니다...
    powershell -Command "Invoke-WebRequest -Uri https://install.python-poetry.org -UseBasicParsing | %USERPROFILE%\\AppData\\Local\\Programs\\Python\\Python39\\python.exe -"
    setx PATH "%USERPROFILE%\\AppData\\Roaming\\Python\\Scripts;%PATH%"
    echo 📦 Poetry 설치 완료! setup.bat을 다시 실행해주세요.
    echo ⚠️ PATH 환경 변수가 업데이트되었습니다. 변경 사항을 적용하려면 터미널을 다시 시작하거나 시스템을 재부팅하세요.
    exit /b 0
)
echo [3/4] 가상환경을 프로젝트 내부에 생성하도록 설정...
where poetry >nul 2>nul
if errorlevel 1 (
    echo ❌ Poetry가 설치되어 있지 않습니다. 설치 후 다시 시도하세요.
echo [4/4] 의존성 설치 중...
if not exist pyproject.toml (
call poetry config virtualenvs.in-project true
)
call poetry install
call poetry config virtualenvs.in-project true
call poetry config virtualenvs.in-project true

echo ▶︎ 가상환경 진입: call poetry shell (가상환경에서 나가려면 exit를 입력하세요)
call poetry install

echo ✅ 개발환경이 준비되었습니다!
echo ▶︎ 가상환경 진입: call poetry shell
