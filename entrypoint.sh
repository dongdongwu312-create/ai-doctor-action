#!/bin/sh
set -e

TARGET="${INPUT_TARGET:-.}"
JSON="${INPUT_JSON:-false}"

cd "${GITHUB_WORKSPACE}" || exit 1

if [ "$JSON" = "true" ]; then
    ai-doctor "$TARGET" --json
else
    ai-doctor "$TARGET"
fi

RESULT=$?

echo "score=$(grep -oP '(?<=score: )\d+' /tmp/ai-doctor-result.txt 2>/dev/null || echo '0')" >> "$GITHUB_OUTPUT"
echo "critical-count=$(grep -oP '(?<=critical: )\d+' /tmp/ai-doctor-result.txt 2>/dev/null || echo '0')" >> "$GITHUB_OUTPUT"
echo "high-count=$(grep -oP '(?<=high: )\d+' /tmp/ai-doctor-result.txt 2>/dev/null || echo '0')" >> "$GITHUB_OUTPUT"

exit $RESULT
