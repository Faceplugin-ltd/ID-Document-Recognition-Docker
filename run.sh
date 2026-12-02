#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Runtime libs are not on GitHub — download into ./lib/cpu/ from:
LIB_DRIVE="https://drive.google.com/drive/folders/1z_qboeWWD8OoNaxPm379lruy937-2h-Y?usp=sharing"

need_lib() {
  [[ -f lib/cpu/libDocumentReaderSDK.so ]] || return 0
  [[ -f lib/cpu/libdcf-eng.so ]] || return 0
  [[ -f lib/cpu/dcf.fpk ]] || return 0
  return 1
}

if need_lib; then
  echo "ERROR: ./lib/cpu/ is empty."
  echo "Download all files from Google Drive into ./lib/cpu/:"
  echo "  $LIB_DRIVE"
  exit 1
fi

export LICENSE="${LICENSE:-$(pwd)/license.txt}"
# Default API port 8082 (Docker and native use the same PORT).
export PORT="${PORT:-${DOCSDK_PORT:-8082}}"
exec python3 app.py
