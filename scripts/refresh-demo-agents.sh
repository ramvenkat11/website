#!/usr/bin/env bash
# Copies the demo agents from s2oserver into the website, ready to commit.
#
#   scripts/refresh-demo-agents.sh
#
# html/demo-agents.json       <- s2oserver docs/demo/agents.json, then docs/demo/publicapi/agents.json
#                                (the list demo-agents.html draws: the mock agents, then the public data agents)
# html/demo-agents/*.jsonc    <- the *.jsonc files of docs/demo/definitions and docs/demo/publicapi/definitions
# html/demo-agents/*.prompts.json <- the *.prompts.json files of the same two folders
#
# The definitions folder is mirrored: a file that is in neither s2oserver folder is removed here.
# S2OSERVER overrides the location of the s2oserver checkout.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER="${S2OSERVER:-$ROOT/../s2oserver}"
SOURCE="$SERVER/docs/demo"
PUBLIC="$SOURCE/publicapi"
HTML="$ROOT/html"

[ -f "$SOURCE/agents.json" ] || { echo "Not found: $SOURCE/agents.json (set S2OSERVER)" >&2; exit 1; }
[ -d "$SOURCE/definitions" ] || { echo "Not found: $SOURCE/definitions" >&2; exit 1; }

[ -f "$PUBLIC/agents.json" ] || { echo "Not found: $PUBLIC/agents.json" >&2; exit 1; }
[ -d "$PUBLIC/definitions" ] || { echo "Not found: $PUBLIC/definitions" >&2; exit 1; }

python3 - "$SOURCE/agents.json" "$PUBLIC/agents.json" "$HTML/demo-agents.json" <<'PY'
import json, sys

LISTED_FIELDS = ("group", "agentName", "title", "description", "model")
mock_path, public_path, out_path = sys.argv[1:4]
with open(mock_path) as f:
    mock_agents = json.load(f)
with open(public_path) as f:
    public_agents = json.load(f)["agents"]
listed = [{field: agent[field] for field in LISTED_FIELDS if field in agent}
          for agent in mock_agents + public_agents]
names = [agent["agentName"] for agent in listed]
repeated = sorted({name for name in names if names.count(name) > 1})
if repeated:
    sys.exit("Agent names in both lists: " + ", ".join(repeated))
with open(out_path, "w") as f:
    json.dump(listed, f, indent=2, ensure_ascii=False)
    f.write("\n")
PY
rsync -a --delete --itemize-changes --include "*.jsonc" --include "*.prompts.json" --exclude "*" \
    "$SOURCE/definitions/" "$PUBLIC/definitions/" "$HTML/demo-agents/"

echo
echo "Changes to commit:"
git -C "$ROOT" status --short -- html/demo-agents.json html/demo-agents
