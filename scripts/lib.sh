# shellcheck shell=bash
# Fonctions et variables communes, chargées par les autres scripts avec :
#   source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

# Arrêt au premier échec, variables non définies = erreur
set -euo pipefail

# Racine du dépôt : déduite de l'emplacement de CE fichier, donc indépendante
# du dossier depuis lequel on lance la commande. Le Makefile peut la surcharger.
ROOTDIR="${ROOTDIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
FONT_NAME="${FONT_NAME:-Monocrafteck}"
GENERATED="${GENERATED:-${ROOTDIR}/generated}"

# Un motif qui ne correspond à rien (ex: Monocrafteck-*.ttf) devient une liste
# vide au lieu de rester littéral.
shopt -s nullglob

die() {
	echo "Erreur : $*" >&2
	exit 1
}

require_cmd() {
	command -v "$1" >/dev/null 2>&1 || die "'$1' est introuvable dans le PATH. $2"
}

[ -d "${GENERATED}" ] || die "le dossier ${GENERATED} n'existe pas (lance d'abord 'make build')."
