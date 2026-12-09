#!/bin/bash

FONT_NAME="Monocrafteck"

echo "Beginning to craft ${FONT_NAME}..."
cd ../src

rm -rf ../dist
mkdir -p ../dist

python ../src/monocrafteck.py -a --output-ttc

cd ../dist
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

zip -r "${FONT_NAME}-ttf.zip" "${FONT_NAME}-ttf"
zip -r "${FONT_NAME}-otf.zip" "${FONT_NAME}-otf"

ttfautohint --fallback-stem-width=60  --stem-width-mode="nnn" --no-info "${FONT_NAME}.ttc" "hinted-${FONT_NAME}.ttc"
mv "hinted-${FONT_NAME}.ttc" "${FONT_NAME}.ttc"

if [ $# -ne 0 ] && [ "$1" = "nerd" ]
then
	echo "Building Nerd Fonts"
	cd ../build
	fontforge --script FontPatcher/font-patcher --complete --careful --mono --makegroups -1 "../dist/${FONT_NAME}.ttc"
	mv "${FONT_NAME}.ttc" "../dist/${FONT_NAME}-nerd-fonts-patched.ttc"
	cd ../dist
fi

echo "Crafting complete!"
