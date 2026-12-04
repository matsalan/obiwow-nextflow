#!/usr/bin/env bash
# Sets up the Codespace: Nextflow, Java and Python, at the exact versions in pixi.lock.
set -euo pipefail
cd "$(dirname "$0")"

PIXI_VERSION="0.81.0"
PIXI_SHA256="7aa3ec39aecceff9062fa2ed4d42cbaa0bdc25ddea727d048e061cf188d434f6"  # x86_64-unknown-linux-musl
bin="$HOME/.local/bin"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "https://github.com/prefix-dev/pixi/releases/download/v${PIXI_VERSION}/pixi-x86_64-unknown-linux-musl.tar.gz" \
  -o "$tmp/pixi.tar.gz"
echo "$PIXI_SHA256  $tmp/pixi.tar.gz" | sha256sum --check --quiet
tar -xzf "$tmp/pixi.tar.gz" -C "$tmp" pixi
mkdir -p "$bin"
install -m 0755 "$tmp/pixi" "$bin/pixi"

"$bin/pixi" install --locked --manifest-path pixi.toml

if ! grep -q "# nextflow-workshop" "$HOME/.bashrc" 2>/dev/null; then
  cat >> "$HOME/.bashrc" <<BASHRC

# nextflow-workshop
eval "\$("$bin/pixi" shell-hook --manifest-path "$PWD/pixi.toml")"
BASHRC
fi
