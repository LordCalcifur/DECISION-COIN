#!/bin/zsh
# Builds dist-artifact/index.html: the same app, shaped for publishing as a claude.ai Artifact.
# The Artifact host supplies <html>/<head>/<body> and safe-area padding, and doesn't allow
# service workers, so those parts are stripped here. Images are published alongside from app/img.
cd "$(dirname "$0")"
mkdir -p dist-artifact
python3 - <<'PY'
import re
src = open('app/index.html', encoding='utf-8').read()
src = re.sub(r'<!--APP-HEAD-START-->.*?<!--APP-HEAD-END-->', '', src, flags=re.S)
for tag in [r'<!doctype html>', r'<html[^>]*>', r'</html>', r'<head>', r'</head>', r'<body>', r'</body>', r'<meta charset="utf-8">']:
    src = re.sub(tag, '', src, flags=re.I)
# Host already pads :root by the safe-area insets, so don't add them again.
src = src.replace('<style>', '<style>\n:root{--st:0px!important;--sb:0px!important}\n', 1)
src = src.replace('<script>', '<script>window.__DC_NO_SW=true;</script>\n<script>', 1)
open('dist-artifact/index.html', 'w', encoding='utf-8').write(src.strip() + '\n')
print('built dist-artifact/index.html', len(src), 'bytes')
PY
