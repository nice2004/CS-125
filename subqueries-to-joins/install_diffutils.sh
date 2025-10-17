#!/usr/bin/env bash
# Installs diffutils (which provides diff + cmp) inside a container or host.
# Works with microdnf (MySQL official images), dnf, yum, apt-get, or apk.

set -euo pipefail

echo "[INFO] Detecting package manager..."

if command -v microdnf >/dev/null 2>&1; then
  echo "[INFO] Using microdnf (Oracle Linux / MySQL base image)"
  microdnf install -y diffutils && microdnf clean all

elif command -v dnf >/dev/null 2>&1; then
  echo "[INFO] Using dnf (RHEL/Fedora-based image)"
  dnf install -y diffutils && dnf clean all

elif command -v yum >/dev/null 2>&1; then
  echo "[INFO] Using yum (CentOS/RHEL older image)"
  yum install -y diffutils && yum clean all

elif command -v apt-get >/dev/null 2>&1; then
  echo "[INFO] Using apt-get (Debian/Ubuntu-based image)"
  apt-get update && apt-get install -y diffutils && rm -rf /var/lib/apt/lists/*

elif command -v apk >/dev/null 2>&1; then
  echo "[INFO] Using apk (Alpine-based image)"
  apk add --no-cache diffutils

else
  echo "[ERROR] No supported package manager found. Install diffutils manually."
  exit 1
fi

echo "[DONE] diffutils (diff + cmp) installed successfully!"
diff --version | head -n 1 || true