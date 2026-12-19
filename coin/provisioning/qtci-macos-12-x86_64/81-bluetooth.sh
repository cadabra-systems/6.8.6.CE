#!/usr/bin/env bash
#Copyright (C) 2026 The Qt Company Ltd
#SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only

set -ex

# Installs blueutil from upstream source (no Homebrew), builds it with the
# Xcode command line tools, and installs the binary to /usr/local/bin/blueutil.

BLUEUTIL_VERSION="2.14.0"
BLUEUTIL_URL="https://ci-files01-hki.ci.qt.io/input/mac/blueutil-2.14.0.tar.gz"
BLUEUTIL_URL_ALT="https://github.com/toy/blueutil/archive/refs/tags/v${BLUEUTIL_VERSION}.tar.gz"
BLUEUTIL_SHA256="8749883d52be4630c0b557656a487432050cc6e5d125f60d5b1efe646797d152"
INSTALL_DIR="/usr/local/bin"

# Path to the shared helper; adjust if the provisioning tree is laid out differently.
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "${SCRIPT_DIR}/../common/unix/DownloadURL.sh"

if ! xcode-select -p >/dev/null 2>&1; then
    echo "Xcode command line tools are required to build blueutil." >&2
    exit 1
fi

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

TARBALL="${WORK_DIR}/blueutil-${BLUEUTIL_VERSION}.tar.gz"
# DownloadURL verifies the hash and returns non-zero on failure.
DownloadURL "$BLUEUTIL_URL" "$BLUEUTIL_URL_ALT" "$BLUEUTIL_SHA256" "$TARBALL"

tar -xzf "$TARBALL" -C "$WORK_DIR"
SRC_DIR="$(find "$WORK_DIR" -mindepth 1 -maxdepth 1 -type d -name 'blueutil-*' | head -n 1)"
make -C "$SRC_DIR"

mkdir -p "$INSTALL_DIR"
install -m 0755 "${SRC_DIR}/blueutil" "${INSTALL_DIR}/blueutil"

#Disable Bluetooth
"${INSTALL_DIR}/blueutil" -p 0
