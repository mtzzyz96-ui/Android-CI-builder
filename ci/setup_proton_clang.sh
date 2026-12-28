#!/usr/bin/env bash
set -euo pipefail

CLANG_DIR="clang"
rm -rf "$CLANG_DIR"
mkdir -p "$CLANG_DIR"

echo "Downloading Clang toolchain..."

if git clone --depth=1 https://github.com/ZyCromerZ/Clang.git clang_repo 2>/dev/null; then
  # فك أي أرشيف مضغوط إن وجد داخل المستودع
  for archive in clang_repo/*.tar.* clang_repo/*.zip; do
    if [ -f "$archive" ]; then
      case "$archive" in
        *.zip) unzip -q "$archive" -d clang_repo ;;
        *) tar -xf "$archive" -C clang_repo ;;
      esac
    fi
  done

  # البحث عن مسار bin الذي يحتوي على clang
  FOUND_BIN="$(find clang_repo -maxdepth 4 -type f -name "clang" -executable 2>/dev/null | head -n 1 | xargs -r dirname || true)"
  if [ -n "$FOUND_BIN" ]; then
    ROOT_DIR="$(dirname "$FOUND_BIN")"
    rm -rf "$CLANG_DIR"
    mv "$ROOT_DIR" "$CLANG_DIR"
    rm -rf clang_repo
  else
    echo "ZyCromerZ repo has no clang binary; falling back to proton-clang..."
    rm -rf clang_repo "$CLANG_DIR"
    git clone --depth=1 https://github.com/kdrag0n/proton-clang.git "$CLANG_DIR"
  fi
else
  echo "Fallback to proton-clang..."
  rm -rf clang_repo "$CLANG_DIR"
  git clone --depth=1 https://github.com/kdrag0n/proton-clang.git "$CLANG_DIR"
fi

if [ ! -x "$CLANG_DIR/bin/clang" ]; then
  echo "ERROR: clang binary not found in $CLANG_DIR/bin"
  exit 1
fi

echo "Clang ready at: $(pwd)/$CLANG_DIR/bin"
