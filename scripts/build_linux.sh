#!/usr/bin/env bash
# Build WallpaperChanger for Linux (portable folder + tar.gz)
set -e
cd "$(dirname "$0")/.."
pip install -e ".[dev]"
python scripts/make_icon.py
python -m PyInstaller --noconfirm --onedir \
  --name wallpaper-changer \
  --hidden-import pystray._xorg \
  --collect-all customtkinter --optimize 2 \
  --exclude-module tkinter.test --exclude-module unittest \
  --exclude-module pydoc --exclude-module doctest \
  --exclude-module lib2to3 --exclude-module distutils \
  --exclude-module setuptools --exclude-module pip \
  --paths src scripts/launcher.py
chmod +x dist/wallpaper-changer/wallpaper-changer
tar -C dist -czf dist/WallpaperChanger-linux.tar.gz wallpaper-changer
echo
echo "OK: dist/wallpaper-changer/ (archive: dist/WallpaperChanger-linux.tar.gz)"
