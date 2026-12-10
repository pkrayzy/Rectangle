#!/usr/bin/env bash
#
# Build Rectangle (macOS) with Release optimizations.
#
# Optimizations applied in Rectangle.xcodeproj/project.pbxproj:
#   COPY_PHASE_STRIP          -> YES   (strip symbols from shipped binary; dSYM keeps them)
#   LLVM_LTO                  -> THIN  (Thin Link-Time Optimization)
#   SWIFT_COMPILATION_MODE    -> wholemodule
#   SWIFT_OPTIMIZATION_LEVEL  -> "-O"
#
# Pre-existing Release settings (left as-is):
#   GCC_OPTIMIZATION_LEVEL = fast
#   DEAD_CODE_STRIPPING = YES
#   CLANG_USE_OPTIMIZATION_PROFILE = YES  (PGO via OptimizationProfiles/Rectangle.profdata)
#   MTL_FAST_MATH = YES
#   ENABLE_HARDENED_RUNTIME = YES
#   ENABLE_NS_ASSERTIONS = NO
set -euo pipefail

cd "$(dirname "$0")"

xcodebuild -scheme Rectangle -configuration Release build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGN_IDENTITY=""

echo
echo "Build artifacts at:"
ls -la ~/Library/Developer/Xcode/DerivedData/Rectangle-*/Build/Products/Release/Rectangle.app/Contents/MacOS/Rectangle 2>/dev/null || true
