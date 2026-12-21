#!/usr/bin/env bash
# Copyright (C) 2026 Gaultier HUBERT
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Fail if a Linux x86_64 binary requires AVX in ring CPU detection.
# Some widely deployed x86_64 CPUs do not implement AVX; VEX opcodes in
# OPENSSL_cpuid_setup crash on the first TLS handshake.
set -euo pipefail

BINARY="${1:?usage: check-x86_64-cpu-baseline.sh <binary>}"

if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "Skipping CPU baseline check on $(uname -m)"
  exit 0
fi

if [[ ! -f "${BINARY}" ]]; then
  echo "binary not found: ${BINARY}" >&2
  exit 1
fi

if ! command -v objdump >/dev/null 2>&1; then
  echo "objdump is required for the CPU baseline check" >&2
  exit 1
fi

# Avoid grep -q on a pipe: with pipefail, SIGPIPE from objdump looks like a miss.
scan="$(
  objdump -d "${BINARY}" | awk '
    /OPENSSL_cpuid_setup/ { seen=1 }
    /<.*OPENSSL_cpuid_setup>:/ { in_fn=1; next }
    in_fn && /^[0-9a-f]+ </ { in_fn=0 }
    in_fn && /[[:space:]]v[a-z]/ { print }
    END {
      if (!seen) {
        print "NO_CPUID_SETUP"
      }
    }
  '
)"

if [[ "${scan}" == "NO_CPUID_SETUP" ]]; then
  echo "No OPENSSL_cpuid_setup symbol in ${BINARY}; skipping ring AVX check"
  exit 0
fi

if [[ -n "${scan}" ]]; then
  echo "AVX/VEX instructions found in OPENSSL_cpuid_setup of ${BINARY}:" >&2
  echo "${scan}" >&2
  echo "Rebuild with the x86-64-v2 CFLAGS baseline so the agent stays more compatible." >&2
  exit 1
fi

echo "CPU baseline check passed for ${BINARY} (no AVX in OPENSSL_cpuid_setup)"
