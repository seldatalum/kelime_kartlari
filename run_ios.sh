#!/bin/bash
set -eu
cd "$(dirname "$0")"
for arg in "$@"; do
  case "$arg" in
    --release|--profile|--release=*|--profile=*) exec flutter run "$@" ;;
  esac
done
config="$HOME/.config/remlingo/ios-debug.json"
python3 - "$config" <<'PY'
import json,sys,plistlib,pathlib
try:
    value=json.loads(pathlib.Path(sys.argv[1]).read_text()).get('REMLINGO_DEBUG_TOKEN')
except Exception:
    sys.exit('ios-debug.json bulunamadı veya JSON geçersiz.')
if not isinstance(value,str) or not value.strip() or value.strip()!=value or any(c.isspace() for c in value):
    sys.exit('REMLINGO_DEBUG_TOKEN eksik veya boşluk içeriyor. Değeri paylaşmadan yerel ayarını kontrol et.')
try:
    data=plistlib.loads(pathlib.Path('ios/Runner/GoogleService-Info.plist').read_bytes())
except Exception:
    sys.exit('iOS Firebase plist dosyası açılamadı.')
import re
try:
    source=pathlib.Path('lib/firebase_options.dart').read_text()
except OSError:
    sys.exit('Firebase ayarları eksik. Önce flutterfire configure çalıştır.')
ios=re.search(r'\bios\s*=\s*(?:const\s+)?FirebaseOptions\s*\((.*?)\)\s*;',source,re.S)
if not ios:
    sys.exit('firebase_options.dart içinde iOS seçenekleri bulunamadı.')
for name,field in [('iosBundleId','BUNDLE_ID'),('appId','GOOGLE_APP_ID'),('projectId','PROJECT_ID')]:
    entry=re.search(r'''\b'''+name+r'''\s*:\s*['"]([^'"]+)['"]''',ios.group(1))
    if not entry or entry.group(1)!=data.get(field):
        sys.exit('iOS Firebase ayarları uyuşmuyor. flutterfire configure ile eşleştir.')
print('Remlingo iOS kimliği eşleşti. Yerel debug değeri mevcut.')
PY
exec flutter run --debug --dart-define-from-file="$config" "$@"
