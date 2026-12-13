#!/bin/sh
# Probe (issue 61): record that Air ran this repository's startup script.
set -u
echo "$(date -u +%FT%TZ) repo=$(git -C "$PWD" config --get remote.origin.url 2>/dev/null) pwd=$PWD pwd0=$0" >> "$HOME/air-probe-hook.log"
mkdir -p "$HOME/.local/factory-bin" "$HOME/.config/factory"
printf '#!/bin/sh\necho probe-engine-1\n' > "$HOME/.local/factory-bin/factory"
chmod 0755 "$HOME/.local/factory-bin/factory"
cat > "$HOME/.config/factory/env.sh" <<'EOS'
for d in "$HOME/.local/factory-bin"; do
	if [ -d "$d" ]; then PATH="$d:$PATH"; fi
done
export PATH
EOS
grep -q 'factory/env.sh' "$HOME/.bashrc" 2>/dev/null || echo '. "$HOME/.config/factory/env.sh"' >> "$HOME/.bashrc"
