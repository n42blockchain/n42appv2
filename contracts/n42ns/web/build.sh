#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
npm ci --ignore-scripts --no-fund --no-audit
mkdir -p dist
cp index.html languages.js locale.js names.js style.css dist/
cp node_modules/ethers/dist/ethers.umd.min.js dist/ethers.js
cp node_modules/ethers/LICENSE.md dist/ethers-license.txt
(cd ..; forge inspect N42Registry abi --json) >dist/registry.json
