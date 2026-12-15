#!/usr/bin/env bash
# Applique ttfautohint sur chaque poids TTF et sur la collection TTC.
# À lancer AVANT organize.sh : les fichiers doivent encore être à la racine
# de generated/.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

require_cmd ttfautohint "Installe-le avec : sudo apt install ttfautohint (ou brew install ttfautohint)."

HINT_OPTS=(--fallback-stem-width=60 --stem-width-mode="nnn" --no-info)

# Hinte un fichier et remplace l'original. Le nom temporaire ne se termine pas
# par .ttf/.ttc, donc il ne peut jamais être repris par un des motifs plus bas.
hint_in_place() {
	local file="$1"
	local tmp="${file}.hinted"
	ttfautohint "${HINT_OPTS[@]}" "${file}" "${tmp}"
	mv -f "${tmp}" "${file}"
}

# Comme dans le script d'origine, Monocrafteck.ttf (le Regular seul) n'est pas
# concerné par ce motif : seuls les poids "Monocrafteck-*.ttf" sont hintés.
weights=("${GENERATED}/${FONT_NAME}"-*.ttf)
[ "${#weights[@]}" -gt 0 ] || die "aucun fichier ${FONT_NAME}-*.ttf dans ${GENERATED}."

for file in "${weights[@]}"; do
	echo "Hinting $(basename "${file}")"
	hint_in_place "${file}"
done

ttc="${GENERATED}/${FONT_NAME}.ttc"
[ -f "${ttc}" ] || die "${ttc} introuvable (le build a-t-il bien reçu --output-ttc ?)."
echo "Hinting $(basename "${ttc}")"
hint_in_place "${ttc}"
