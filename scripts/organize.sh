#!/usr/bin/env bash
# Range les fichiers générés :
#   generated/Monocrafteck-ttf/Monocrafteck.ttf          generated/Monocrafteck-ttf/weights/Monocrafteck-*.ttf
#   generated/Monocrafteck-otf/Monocrafteck.otf          generated/Monocrafteck-otf/weights/Monocrafteck-*.otf
# Le .ttc reste à la racine de generated/.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

for fmt in ttf otf; do
	dest="${GENERATED}/${FONT_NAME}-${fmt}"
	mkdir -p "${dest}/weights"

	# Police principale (Regular)
	if [ -f "${GENERATED}/${FONT_NAME}.${fmt}" ]; then
		mv -f "${GENERATED}/${FONT_NAME}.${fmt}" "${dest}/${FONT_NAME}.${fmt}"
	fi

	# Autres poids
	for file in "${GENERATED}/${FONT_NAME}"-*."${fmt}"; do
		mv -f "${file}" "${dest}/weights/$(basename "${file}")"
	done
done
