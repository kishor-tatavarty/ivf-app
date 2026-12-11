#!/bin/bash
# Push the browser-demo files made by export_app.py to the "assets" branch of kishor-tatavarty/ivf-app.
# Replace XXXXX with a GitHub token that can write to ivf-app (Contents: read and write).
G="XXXXX"
set -e
SRC="${PAHVP_IVF_ROOT:-/workspace/pahvp-ivf}/app"
rm -rf /tmp/app-assets && mkdir /tmp/app-assets
cp "$SRC"/seed?.onnx "$SRC"/ort* "$SRC"/example?.jpg "$SRC"/examples.json "$SRC"/validation.json /tmp/app-assets/
cd /tmp/app-assets
git init -q -b assets && git add .
git -c user.name="Kishor Tatavarty" -c user.email="kishor-tatavarty@users.noreply.github.com" commit -q -m "Browser demo assets: int8 ConvNeXt seeds, onnxruntime-web, examples

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q -f "https://kishor-tatavarty:${G}@github.com/kishor-tatavarty/ivf-app.git" assets
echo "pushed $(du -sh . | cut -f1) to ivf-app branch assets"
