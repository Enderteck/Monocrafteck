#!/usr/bin/env bash
# Produit generated/Monocrafteck-nerd-fonts-patched.ttc à partir de
# generated/Monocrafteck.ttc avec le font-patcher de Nerd Fonts.
#
# Prérequis :
#   - fontforge dans le PATH
#   - le dossier FontPatcher/ (archive FontPatcher.zip des releases de
#     nerd-fonts) décompressé dans scripts/FontPatcher/
#     ou, ailleurs, indiqué via la variable FONT_PATCHER=/chemin/vers/font-patcher

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

FONT_PATCHER="${FONT_PATCHER:-${ROOTDIR}/scripts/FontPatcher/font-patcher}"
SOURCE_TTC="${GENERATED}/${FONT_NAME}.ttc"
FINAL_TTC="${GENERATED}/${FONT_NAME}-nerd-fonts-patched.ttc"

require_cmd fontforge "Installe-le avec : sudo apt install fontforge (ou brew install fontforge)."
[ -f "${FONT_PATCHER}" ] || die "font-patcher introuvable : ${FONT_PATCHER}
Télécharge FontPatcher.zip depuis les releases de nerd-fonts, décompresse-le dans scripts/FontPatcher/,
ou définis FONT_PATCHER=/chemin/vers/font-patcher."
[ -f "${SOURCE_TTC}" ] || die "${SOURCE_TTC} introuvable (lance d'abord 'make build')."

# On patche dans un dossier temporaire : font-patcher écrit par défaut dans le
# dossier courant, et avec --makegroups -1 il garde le nom d'origine. Écrire
# directement dans generated/ écraserait donc Monocrafteck.ttc.
tmpdir="$(mktemp -d)"
trap 'rm -rf "${tmpdir}"' EXIT

echo "Building Nerd Fonts"
fontforge --script "${FONT_PATCHER}" --complete --careful --mono --makegroups -1 \
	--outputdir "${tmpdir}" "${SOURCE_TTC}"

patched="${tmpdir}/${FONT_NAME}.ttc"
if [ ! -f "${patched}" ]; then
	echo "Contenu produit par font-patcher :" >&2
	ls -la "${tmpdir}" >&2
	die "font-patcher n'a pas produit ${FONT_NAME}.ttc."
fi

mv -f "${patched}" "${FINAL_TTC}"
echo "Nerd Fonts : ${FINAL_TTC}"
