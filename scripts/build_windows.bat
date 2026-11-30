@echo off
REM Build WallpaperChanger for Windows (portable folder)
cd /d "%~dp0.."
pip install -e ".[dev]"
python scripts\make_icon.py
python -m PyInstaller --noconfirm --onedir --windowed ^
  --name WallpaperChanger --icon icon.ico ^
  --hidden-import pystray._win32 ^
  --collect-all customtkinter --optimize 2 ^
  --exclude-module tkinter.test --exclude-module unittest ^
  --exclude-module pydoc --exclude-module doctest ^
  --exclude-module lib2to3 --exclude-module distutils ^
  --exclude-module setuptools --exclude-module pip ^
  --paths src scripts\launcher.py
if exist "dist\WallpaperChanger\WallpaperChanger.exe" (
    echo.
    echo OK: dist\WallpaperChanger\WallpaperChanger.exe created.
) else (
    echo.
    echo ERROR: the build failed.
)
pause
