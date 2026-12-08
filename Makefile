SCRIPT_PATH = build/
SCRIPT_NAME = build.sh

dist/Monocraft.ttc: 
	./$(SCRIPT_PATH)$(SCRIPT_NAME)

clean:
	rm -rf dist/*
