#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
GITCONFIG="${HOME}/.gitconfig"
ZSHRC="${HOME}/.zshrc"

mkdir -p "$BIN_DIR"

echo "Linking scripts into ${BIN_DIR}..."
for script in "${ROOT}/bin/"*; do
	[[ -f "$script" ]] || continue
	name="$(basename "$script")"
	target="${BIN_DIR}/${name}"
	if [[ -e "$target" && ! -L "$target" ]]; then
		echo "  replace ${name}: ${target} was a regular file"
		rm "$target"
	fi
	ln -sf "$script" "$target"
	chmod +x "$script"
	echo "  ${name} -> ${script}"
done

GIT_INCLUDE="[include]
	path = ${ROOT}/git/config"

if [[ -f "${ROOT}/git/config" ]]; then
	marker="# custom-dev-env git include"
	if [[ -f "$GITCONFIG" ]] && grep -Fq "$marker" "$GITCONFIG"; then
		echo "Git include already configured."
	elif [[ -f "$GITCONFIG" ]]; then
		{
			echo ""
			echo "$marker"
			echo "$GIT_INCLUDE"
		} >> "$GITCONFIG"
		echo "Added git config include to ${GITCONFIG}"
	else
		printf '%s\n\n%s\n%s\n' "$marker" "$GIT_INCLUDE" > "$GITCONFIG"
		echo "Created ${GITCONFIG} with git config include"
	fi
fi

SHELL_MARKER="# custom-dev-env shell include"
SHELL_SOURCE="[[ -f ${ROOT}/bash/env.sh ]] && source ${ROOT}/bash/env.sh"

if [[ -f "${ROOT}/bash/env.sh" && -f "$ZSHRC" ]] && ! grep -Fq "$SHELL_MARKER" "$ZSHRC"; then
	{
		echo ""
		echo "$SHELL_MARKER"
		echo "$SHELL_SOURCE"
	} >> "$ZSHRC"
	echo "Added shell include to ${ZSHRC}"
fi

echo "Done."
