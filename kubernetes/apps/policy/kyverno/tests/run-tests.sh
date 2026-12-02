#!/usr/bin/env bash
# Run all Kyverno CEL policy tests.
# Requires the kyverno CLI (v1.16+; tested with v1.20.0).
# The CLI has no schema for CRDs such as Velero's and logs "no schema for ..."
# errors. They are harmless (the CLI falls back to unstructured handling), so
# they are filtered out here. All other stderr output is kept.
set -euo pipefail
cd "$(dirname "$0")"
kyverno test . --detailed-results "$@" 2> >(grep -v 'no schema for' >&2)
