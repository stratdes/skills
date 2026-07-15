#!/usr/bin/env bash
# Renders a Mermaid source file to PNG, for pasting into tools that can't render Mermaid natively.
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: render_diagram.sh <input.mmd> <output.png>" >&2
  exit 1
fi

npx -y @mermaid-js/mermaid-cli mmdc -i "$1" -o "$2" -b transparent
