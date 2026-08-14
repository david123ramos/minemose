#!/usr/bin/env bash

# Placeholder script to generate a knowledge graph.
# Usage: ./knowledge-graph-gen.sh <input> <output>

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <input> <output>" >&2
  exit 2
fi

input="$1"
output="$2"

echo "Generating knowledge graph from $input to $output..."
# TODO: implement real generation. For now create a minimal JSON.
jq -n --arg src "$input" '{source: $src, nodes: [], edges: []}' > "$output" 2>/dev/null || echo '{"source":"'$input'","nodes":[],"edges":[]}' > "$output"

echo "Wrote $output"
