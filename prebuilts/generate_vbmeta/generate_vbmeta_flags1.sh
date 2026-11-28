#!/usr/bin/env bash

# Generate an empty AVB vbmeta image with the HASHTREE_DISABLED flag.
# The LineageOS make rule passes the intermediate output path as argument 1.

set -euo pipefail

fail() {
    echo "Error: $1" >&2
    exit 1
}

BUILD_TOP="${ANDROID_BUILD_TOP:-${TOP:-}}"
[[ -n "$BUILD_TOP" ]] || fail "ANDROID_BUILD_TOP (or TOP) is not set."
[[ $# -eq 1 ]] || fail "Usage: $0 <output-vbmeta-path>"

OUTPUT="$1"
AVBTOOL="$BUILD_TOP/external/avb/avbtool.py"
AVB_KEY="$BUILD_TOP/external/avb/test/data/testkey_rsa4096.pem"
AVB_ALGORITHM="${AVB_ALGORITHM:-SHA256_RSA4096}"

[[ -f "$AVBTOOL" ]] || fail "Missing LineageOS AVB tool: $AVBTOOL"
[[ -s "$AVB_KEY" ]] || fail "Missing LineageOS AVB signing key: $AVB_KEY"
command -v python3 >/dev/null 2>&1 || fail "python3 is required to run avbtool.py."

mkdir -p "$(dirname -- "$OUTPUT")" || fail "Could not create the output directory."
python3 "$AVBTOOL" make_vbmeta_image \
    --output "$OUTPUT" \
    --key "$AVB_KEY" \
    --algorithm "$AVB_ALGORITHM" \
    --flags 1 \
    || fail "avbtool could not generate vbmeta.img."

[[ -s "$OUTPUT" ]] || fail "avbtool did not create the output file."
IMAGE_INFO="$(python3 "$AVBTOOL" info_image --image "$OUTPUT")" \
    || fail "Could not inspect the generated vbmeta image."
grep -Eqi '^[[:space:]]*Flags:[[:space:]]*(1|0x0*1)[[:space:]]*$' <<< "$IMAGE_INFO" \
    || fail "Generated vbmeta does not have exactly flags 1."
grep -q '(none)' <<< "$IMAGE_INFO" \
    || fail "Generated vbmeta unexpectedly contains descriptors."

echo "Generated flags-1 vbmeta: $OUTPUT"
