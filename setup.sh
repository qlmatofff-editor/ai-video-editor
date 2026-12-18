#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ "$(id -u)" = 0 ]; then SUDO=(); else SUDO=(sudo); fi
"${SUDO[@]}" apt-get update
"${SUDO[@]}" apt-get install -y ffmpeg blender python3 python3-venv
python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt
npm install --no-audit --no-fund
npx remotion browser ensure
ffmpeg -version
blender --version
.venv/bin/python -c 'import whisper, faster_whisper, cv2; print(cv2.__version__)'
npx remotion --version
