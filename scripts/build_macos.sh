#!/usr/bin/env bash
# Build WallpaperChanger for macOS (.app bundle)
set -e
cd "$(dirname "$0")/.."
pip install -e ".[dev]"
python scripts/make_icon.py
python -m PyInstaller --noconfirm --onedir --windowed \
  --name WallpaperChanger --icon icon.icns \
  --hidden-import pystray._darwin \
  --collect-all customtkinter --optimize 2 \
  --exclude-module tkinter.test --exclude-module unittest \
  --exclude-module pydoc --exclude-module doctest \
  --exclude-module lib2to3 --exclude-module distutils \
  --exclude-module setuptools --exclude-module pip \
  --paths src scripts/launcher.py
echo
echo "OK: dist/WallpaperChanger.app"
