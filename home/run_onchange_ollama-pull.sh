#!/bin/sh

# ollama is served by the launchd agent declared in nix/modules/system.nix, so
# there is nothing to start here — just wait for it to answer.
for i in $(seq 1 30); do
  if curl -fs http://localhost:11434/api/tags >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

if ! curl -fs http://localhost:11434/api/tags >/dev/null 2>&1; then
  echo "ollama is not responding on :11434; skipping model pull." >&2
  exit 0
fi

ollama pull qwen2.5:7b
