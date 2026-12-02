@echo off
setlocal
for %%I in ("%~dp0.") do set "REPO_DIR=%%~fI"
set "GIT_EXE=C:/Users/HP/.cache/codex-runtimes/codex-primary-runtime/dependencies/native/git/cmd/git.exe"
set "GCM_EXE=C:/Users/HP/.cache/codex-runtimes/codex-primary-runtime/dependencies/native/git/ucrt64/bin/git-credential-manager.exe"
if not exist "%GIT_EXE%" (
  echo Git could not be found at the expected location.
  pause
  exit /b 1
)
"%GIT_EXE%" -c safe.directory="%REPO_DIR%" -c credential.helper="%GCM_EXE%" -C "%REPO_DIR%" push -u origin main
if errorlevel 1 (
  echo.
  echo Upload did not complete. If GitHub asks you to sign in, complete the prompt and retry.
  pause
  exit /b 1
)
echo.
echo Portfolio files uploaded successfully.
echo Return to Codex so the Pages link can be enabled.
pause
