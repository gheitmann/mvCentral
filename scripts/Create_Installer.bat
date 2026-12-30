@echo off
setlocal
set "ROOT=%~dp0.."
if not exist "%ROOT%\MPEI\Release" mkdir "%ROOT%\MPEI\Release"
python "%ROOT%\build-tools\build_mpe1.py" --config "%ROOT%\packaging\mpe1.json" --output "%ROOT%\MPEI\Release\mvCentral-2.2.0.0.mpe1"
if errorlevel 1 exit /b 1
python -c "import zipfile,sys; z=zipfile.ZipFile(sys.argv[1]); open(sys.argv[2],'wb').write(z.read('MediaPortalExtension.xml'))" "%ROOT%\MPEI\Release\mvCentral-2.2.0.0.mpe1" "%ROOT%\MPEI\Release\mvCentral.xml"
exit /b 0
