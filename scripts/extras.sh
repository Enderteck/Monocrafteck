#!/bin/bash

ROOTDIR=$(realpath .)/..
FONT_NAME=Monocrafteck

cd $(ROOTDIR)/generated
mkdir -p "$(ROOTDIR)/generated/${FONT_NAME}-ttf/weights"
mkdir -p "$(ROOTDIR)/generated/${FONT_NAME}-otf/weights"
mv "$(ROOTDIR)/generated/${FONT_NAME}.ttf" "$(ROOTDIR)/generated/${FONT_NAME}-ttf/${FONT_NAME}.ttf"
mv "$(ROOTDIR)/generated/${FONT_NAME}.otf" "$(ROOTDIR)/generated/${FONT_NAME}-otf/${FONT_NAME}.otf"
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
	cd $(ROOTDIR)/build
	fontforge --script FontPatcher/font-patcher --complete --careful --mono --makegroups -1 "$(ROOTDIR)/generated/${FONT_NAME}.ttc"
	mv "${FONT_NAME}.ttc" "$(ROOTDIR)/generated/${FONT_NAME}-nerd-fonts-patched.ttc"
	cd $(ROOTDIR)/generated
fi

echo "Crafting complete!"
