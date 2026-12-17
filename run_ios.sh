#!/bin/bash
set -eu
cd "$(dirname "$0")"
config="$HOME/.config/remlingo/ios-debug.json"
if test -s "$config"; then
  exec flutter run --dart-define-from-file="$config" "$@"
fi
echo 'App Check ayar dosyası bulunamadı. Otomatik debug sağlayıcısı kullanılacak.'
exec flutter run "$@"
