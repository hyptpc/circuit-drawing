#!/bin/sh
set -eu

if [ "$#" -gt 2 ]; then
  printf 'Usage: %s [source [output.png]]\n' "$0" >&2
  exit 2
fi

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source_file=${1:-"$repo_dir/e72_2026nov_circuit.drawio"}
case "$source_file" in
  /*) ;;
  *) source_file="$PWD/$source_file" ;;
esac
output_file=${2:-"${source_file%.drawio}.png"}
case "$output_file" in
  /*) ;;
  *) output_file="$PWD/$output_file" ;;
esac

if [ ! -f "$source_file" ]; then
  printf 'Circuit source not found: %s\n' "$source_file" >&2
  exit 1
fi
if [ "$source_file" = "$output_file" ] || { [ -e "$output_file" ] && [ "$source_file" -ef "$output_file" ]; }; then
  printf 'The output must be separate from the circuit source.\n' >&2
  exit 1
fi

if command -v drawio >/dev/null 2>&1; then
  drawio_bin=drawio
elif [ -x "/Applications/draw.io.app/Contents/MacOS/draw.io" ]; then
  drawio_bin="/Applications/draw.io.app/Contents/MacOS/draw.io"
else
  printf 'Install draw.io Desktop and make drawio available on PATH.\n' >&2
  exit 1
fi

export_dir=$(mktemp -d)
trap 'rm -f "$export_dir/circuit.drawio" "$export_dir/circuit.png"; rmdir "$export_dir"' EXIT
cp "$source_file" "$export_dir/circuit.drawio"
"$drawio_bin" --export --format png --output "$export_dir/circuit.png" "$export_dir/circuit.drawio"

if [ ! -s "$export_dir/circuit.png" ]; then
  printf 'draw.io did not produce a PNG.\n' >&2
  exit 1
fi
if [ -d "$output_file" ]; then
  printf 'The output path is a directory: %s\n' "$output_file" >&2
  exit 1
fi
cp "$export_dir/circuit.png" "$output_file"
printf 'Exported %s\n' "$output_file"
