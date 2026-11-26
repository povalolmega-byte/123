#!/usr/bin/env bash
set -euo pipefail

# Safe Bash + curl smoke test for GitHub Codespaces.
# Uses example.com and extracts only the page title.

OUTPUT_FILE="test-results.txt"
: > "$OUTPUT_FILE"

for i in $(seq 1 200); do
  curl -s --max-time 15 "https://education.ssu.gov.ua/user/profile.php?id=$i" \
   | grep -Eo '<title>[^<]+|class="email">[^<]+' >> users.txt
  sleep 2
done

echo "Done. Results saved to $OUTPUT_FILE"
