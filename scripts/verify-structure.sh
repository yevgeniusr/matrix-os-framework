#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "$root/README.md"
  "$root/AGENTS.md"
  "$root/frameworks/agent-os/README.md"
  "$root/frameworks/startup-os/README.md"
  "$root/frameworks/domain-os/README.md"
  "$root/frameworks/life-os/README.md"
  "$root/frameworks/civ-os/README.md"
  "$root/frameworks/cosmos-os/README.md"
  "$root/schemas/life-subsystem.schema.json"
  "$root/schemas/domain-score.schema.json"
  "$root/schemas/quest.schema.json"
  "$root/schemas/proposal.schema.json"
  "$root/templates/domain-os/domain.md"
  "$root/templates/startup-os/startup.md"
  "$root/templates/life-review/monthly-review.md"
  "$root/templates/civ-os/society.md"
  "$root/templates/cosmos-os/world.md"
  "$root/wiki/index.md"
  "$root/wiki/life-os/current-dashboard.md"
  "$root/wiki/synthesis/framework-stack.md"
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "missing required file: ${file#$root/}" >&2
    exit 1
  fi
done

framework_count="$(find "$root/frameworks" -name README.md | wc -l | tr -d ' ')"
if [[ "$framework_count" != "6" ]]; then
  echo "expected 6 framework README files, found $framework_count" >&2
  exit 1
fi

template_count="$(find "$root/templates" -type f | wc -l | tr -d ' ')"
if [[ "$template_count" != "5" ]]; then
  echo "expected 5 template files, found $template_count" >&2
  exit 1
fi

python3 -m json.tool "$root/schemas/life-subsystem.schema.json" >/dev/null
python3 -m json.tool "$root/schemas/domain-score.schema.json" >/dev/null
python3 -m json.tool "$root/schemas/quest.schema.json" >/dev/null
python3 -m json.tool "$root/schemas/proposal.schema.json" >/dev/null

echo "matrix-os-framework structure verified"
