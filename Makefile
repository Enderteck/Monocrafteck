ROOTDIR=$(realpath .)
FONT_NAME="Monocrafteck"

generated/Monocraft.ttc: clean
	echo "Beginning to craft ${FONT_NAME}..."
	cd $(ROOTDIR)/src; \
	python $(ROOTDIR)/src/monocrafteck.py -a --output-ttc
	if [ ! -d "$(ROOTDIR)/generated" ];
	then
		mkdir $(ROOTDIR)/generated
	fi
	cd $(ROOTDIR)/generated; \
	mkdir -p "${FONT_NAME}-otf/weights"
	mkdir -p "${FONT_NAME}-ttf/weights"
	mv "${FONT_NAME}.ttf" "${FONT_NAME}-ttf/${FONT_NAME}.ttf"
	mv "${FONT_NAME}.otf" "${FONT_NAME}-otf/${FONT_NAME}.otf"
	for file in "${FONT_NAME}"-*.ttf; do
		ttfautohint --fallback-stem-width=60  --stem-width-mode="nnn" --no-info "$file" "hinted-$file"
		mv "hinted-$file" "$file"
		mv "$file" "${FONT_NAME}-ttf/weights/$file"
	done
	for file in "${FONT_NAME}"-*.otf; do
		mv "$file" "${FONT_NAME}-otf/weights/$file"
	done
	ttfautohint --fallback-stem-width=60  --stem-width-mode="nnn" --no-info "${FONT_NAME}.ttc" "hinted-${FONT_NAME}.ttc"
	mv "hinted-${FONT_NAME}.ttc" "${FONT_NAME}.ttc"
	if [ $# -ne 0 ] && [ "$1" = "nerd" ]
	then
		echo "Building Nerd Fonts"
		cd $(ROOTDIR)/build; \
		fontforge --script FontPatcher/font-patcher --complete --careful --mono --makegroups -1 "$(ROOTDIR)/generated/${FONT_NAME}.ttc"
		mv "${FONT_NAME}.ttc" "$(ROOTDIR)/generated/${FONT_NAME}-nerd-fonts-patched.ttc"
		cd $(ROOTDIR)/generated; \
	fi

	echo "Crafting complete!"

clean:
	rm -rf generated/*
