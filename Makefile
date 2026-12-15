ROOTDIR=$(realpath .)
FONT_NAME=Monocrafteck

all: clean
	echo "Beginning to craft ${FONT_NAME}..."
	cd $(ROOTDIR)/src; \
	python $(ROOTDIR)/src/monocrafteck.py -a --output-ttc
	./scripts/extras.sh

clean:
	rm -rf generated/*
