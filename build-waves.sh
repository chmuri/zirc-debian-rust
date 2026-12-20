#!/usr/bin/env bash
# Topological wave builder for the zirc-debian-rust debcargo overlay.
# Run inside a clean debian:trixie, ubuntu:26.04, or debian:sid container with
# debcargo, debhelper, dh-cargo, dpkg-dev, and build-essential installed.
#
# Usage:
#   ./build-waves.sh [WAVE]   # WAVE: 1, 2, 3, or all (default: all)

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"
REPO_DIR="$ROOT_DIR/local-repo"
BUILD_DIR="$ROOT_DIR/build"
WAVE="${1:-all}"

export DEBFULLNAME="${DEBFULLNAME:-zirc contributors}"
export DEBEMAIL="${DEBEMAIL:-maintainers@example.org}"

mkdir -p "$REPO_DIR" "$BUILD_DIR"

WAVE1=(
  "longest-increasing-subsequence:0.1.0"
  "warnings-macro:0.2.0"
  "warnings:0.2.1"
  "dlopen2_derive:0.4.3"
  "dlopen2:0.7.0"
  "keyboard-types:0.7"
  "gdkwayland-sys:0.18.0"
  "gtk:0.18"
)

WAVE2=(
  "tao:0.34.0"
  "muda:0.17.0"
  "global-hotkey:0.7.0"
  "tray-icon:0.21.0"
  "wry:0.53.5"
)

WAVE3=(
  "rustc-hash:2.1.1"
  "generational-box:0.7.10"
  "dioxus-core-types:0.7.10"
  "subsecond-types:0.7.10"
  "subsecond:0.7.10"
  "dioxus-core:0.7.10"
  "dioxus-signals:0.7.10"
  "dioxus-config-macros:0.7.10"
  "dioxus-rsx:0.7.10"
  "dioxus-core-macro:0.7.10"
  "dioxus-html-internal-macro:0.7.10"
  "dioxus-hooks:0.7.10"
  "dioxus-history:0.7.10"
  "dioxus-cli-config:0.7.10"
  "dioxus-asset-resolver:0.7.10"
  "lazy-js-bundle:0.7.10"
  "dioxus-interpreter-js:0.7.10"
  "dioxus-document:0.7.10"
  "dioxus-html:0.7.10"
  "dioxus-desktop:0.7.10"
  "dioxus:0.7.10"
)

refresh_repo() {
  if command -v dpkg-scanpackages >/dev/null 2>&1; then
    (cd "$REPO_DIR" && dpkg-scanpackages -m . | gzip -9c > Packages.gz)
    if [[ -d /etc/apt/sources.list.d ]]; then
      echo "deb [trusted=yes] file:$REPO_DIR ./" > /etc/apt/sources.list.d/zirc-local.list
      apt-get update -qq || true
    fi
  fi
}

build_wave() {
  local name="$1"
  shift
  echo "=== Building $name ==="
  for entry in "$@"; do
    local crate="${entry%%:*}"
    local ver="${entry##*:}"
    local cfg="$ROOT_DIR/src/$crate/debian/debcargo.toml"
    local out="$BUILD_DIR/$crate"
    local deb_name="librust-${crate//_/-}-dev"
    if ls "$REPO_DIR/${deb_name}_"*.deb >/dev/null 2>&1; then
      echo "--> [$name] SKIP $crate (already built in local-repo)"
      continue
    fi
    echo "--> [$name] $crate $ver"
    rm -rf "$out"
    mkdir -p "$out"
    debcargo package --config "$cfg" --directory "$out" "$crate" "$ver"
    (cd "$out" && apt-get build-dep -y . || true)
    (cd "$out" && if [[ -f debian/patches/series ]]; then QUILT_PATCHES=debian/patches quilt push -a || true; fi)
    (cd "$out" && dpkg-buildpackage -us -uc -b)
    cp -f "$BUILD_DIR"/*.deb "$REPO_DIR/" 2>/dev/null || true
    refresh_repo
  done
}

case "$WAVE" in
  1) build_wave "Wave 1" "${WAVE1[@]}" ;;
  2) build_wave "Wave 2" "${WAVE2[@]}" ;;
  3) build_wave "Wave 3" "${WAVE3[@]}" ;;
  all)
    build_wave "Wave 1" "${WAVE1[@]}"
    build_wave "Wave 2" "${WAVE2[@]}"
    build_wave "Wave 3" "${WAVE3[@]}"
    ;;
  *)
    echo "Usage: $0 [1|2|3|all]" >&2
    exit 1
    ;;
esac

echo "Done. Local APT repository updated at: $REPO_DIR"
