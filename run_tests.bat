@echo off
echo Running tests...
REM Check if the previous command failed (ERRORLEVEL not equal to 0 indicates an error).
REM Define the error message for Poetry not being installed or in PATH.
set "POETRY_ERROR=\"Poetry is not installed or not in PATH. Please install Poetry and ensure it is in your PATH.\""

REM Define the error message for Poetry not being installed or in PATH.
set "POETRY_ERROR=Poetry is not installed or not in PATH. Please install Poetry and ensure it is in your PATH."

REM Run the test suite using Poetry and pytest.
call poetry run pytest
if %ERRORLEVEL% NEQ 0 (
	echo Failed to execute tests using Poetry. Please check your Poetry configuration, ensure pytest is installed, and verify your pyproject.toml file or virtual environment setup.
	exit /b 1
)