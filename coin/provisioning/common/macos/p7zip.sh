#!/usr/bin/env bash
#Copyright (C) 2025 The Qt Company Ltd
#SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
# Install 7z to be used from command line
#
# Installs the official 7-Zip console binary (7zz) from 7-zip.org, verified
# against a pinned SHA-256, and exposes it as /usr/local/bin/7z.
# Homebrew is not used.

set -ex

source "$(dirname "$0")"/../../common/unix/DownloadURL.sh

P7ZIP_VERSION="2301"
P7ZIP_URL="https://ci-files01-hki.ci.qt.io/input/mac/7z${P7ZIP_VERSION}-mac.tar.xz"
P7ZIP_URL2="https://www.7-zip.org/a/7z${P7ZIP_VERSION}-mac.tar.xz"
P7ZIP_SHA256="343eae9ccbbd8f68320adaaa3c87e0244cf39fad0fbec6b9d2cd3e5b0f8a5fbf"
P7ZIP_ARCHIVE="/tmp/7z${P7ZIP_VERSION}-mac.tar.xz"
P7ZIP_EXTRACT_DIR="/tmp/7z${P7ZIP_VERSION}-mac"

DownloadURL \
    "$P7ZIP_URL" \
    "$P7ZIP_URL2" \
    "$P7ZIP_SHA256" \
    "$P7ZIP_ARCHIVE"

rm -rf "$P7ZIP_EXTRACT_DIR"
mkdir -p "$P7ZIP_EXTRACT_DIR"
tar -xJf "$P7ZIP_ARCHIVE" -C "$P7ZIP_EXTRACT_DIR"

sudo mkdir -p /usr/local/bin
sudo install -m 755 "$P7ZIP_EXTRACT_DIR/7zz" /usr/local/bin/7z

# Sanity check: the installed binary must run
/usr/local/bin/7z i > /dev/null

echo "7-Zip = $P7ZIP_VERSION (official binary)" >> ~/versions.txt
