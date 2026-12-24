#!/bin/sh
# Builds the Blood engine to WebAssembly and puts it inside one HTML file.
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist
blood build --target wasm32-unknown-unknown --emit cdylib -o dist/drop.wasm
node -e 'const f=require("fs");f.writeFileSync("index.html",f.readFileSync("web/page.html","utf8").replace("@@WASM@@",()=>f.readFileSync("dist/drop.wasm").toString("base64")))'
ls -l dist index.html
