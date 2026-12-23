#!/bin/zsh
# Puts Sparkle.xcframework in vendor/ and the Sparkle tools (generate_appcast, sign_update) in vendor/sparkle-tools/.
set -euo pipefail
cd "${0:A:h}/.."
V=2.11.1
SPM_SHA=a2117a9371eae8058cee212525e16c0613b553ab068e66e70642e3b0a3ef9628
TOOLS_SHA=d1ab0b72bb04127d1bc3c530a65521a69399149c772d18937e4b5a18a73ade98
mkdir -p vendor
if [ ! -d vendor/Sparkle.xcframework ]; then
  curl -fsSL --max-time 300 -o vendor/spm.zip "https://github.com/sparkle-project/Sparkle/releases/download/$V/Sparkle-for-Swift-Package-Manager.zip"
  [ "$(shasum -a 256 vendor/spm.zip | awk '{print $1}')" = "$SPM_SHA" ] || { echo "Sparkle SPM zip checksum mismatch"; exit 1; }
  ditto -x -k vendor/spm.zip vendor/ && rm vendor/spm.zip
fi
if [ ! -x vendor/sparkle-tools/bin/generate_appcast ]; then
  curl -fsSL --max-time 300 -o vendor/tools.tar.xz "https://github.com/sparkle-project/Sparkle/releases/download/$V/Sparkle-$V.tar.xz"
  [ "$(shasum -a 256 vendor/tools.tar.xz | awk '{print $1}')" = "$TOOLS_SHA" ] || { echo "Sparkle tools checksum mismatch"; exit 1; }
  mkdir -p vendor/sparkle-tools && tar -xf vendor/tools.tar.xz -C vendor/sparkle-tools && rm vendor/tools.tar.xz
fi
