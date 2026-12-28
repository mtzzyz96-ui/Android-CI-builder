#!/usr/bin/env bash
set -euo pipefail

CLANG_DIR="clang"
rm -rf "$CLANG_DIR"
mkdir -p "$CLANG_DIR"

echo "Downloading Clang toolchain..."

# المحاولة 1: استنساخ أداة Clang أحدث (يدعم فروع مثل main أو clang-18 حسب المتاح)
if git clone --depth=1 https://github.com/ZyCromerZ/Clang.git "$CLANG_DIR" 2>/dev/null; then
  echo "Cloned ZyCromerZ Clang successfully."
else
  echo "Fallback to proton-clang..."
  rm -rf "$CLANG_DIR"
  git clone --depth=1 https://github.com/kdrag0n/proton-clang.git "$CLANG_DIR"
fi

# التحقق من وجود clang داخل مجلد bin
if [ ! -x "$CLANG_DIR/bin/clang" ]; then
  echo "ERROR: clang binary not found in $CLANG_DIR/bin"
  exit 1
fi

echo "Clang ready at: $(pwd)/$CLANG_DIR/bin"
