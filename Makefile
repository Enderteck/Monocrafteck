# --- Configuration -----------------------------------------------------------
ROOTDIR   := $(abspath $(dir $(firstword $(MAKEFILE_LIST))))
FONT_NAME := Monocrafteck
PYTHON    ?= python
GENERATED := $(ROOTDIR)/generated
SCRIPTS   := $(ROOTDIR)/scripts

# Transmis aux scripts de scripts/ pour qu'ils utilisent les mêmes valeurs
export ROOTDIR FONT_NAME

# Utilisation :
#   make              build complet (TTF/OTF/TTC, hinting, rangement)
#   make NERD=1       idem + version patchée Nerd Fonts
#   make nerd         uniquement le patch Nerd Fonts (après un build)
#   make hint         uniquement le hinting (après 'make build')
#   make clean        vide generated/

.PHONY: all build hint organize nerd clean
# L'ordre des étapes compte (hint avant organize) : pas de parallélisme.
.NOTPARALLEL:

all: clean build hint organize $(if $(filter 1,$(NERD)),nerd)
	@echo "Crafting complete!"

build:
	@echo "Beginning to craft $(FONT_NAME)..."
	cd "$(ROOTDIR)/src" && $(PYTHON) "$(ROOTDIR)/src/monocrafteck.py" -a --output-ttc

hint:
	bash "$(SCRIPTS)/hint.sh"

organize:
	bash "$(SCRIPTS)/organize.sh"

nerd:
	bash "$(SCRIPTS)/nerd.sh"

clean:
	rm -rf "$(GENERATED)"/*
