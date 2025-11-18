# Makefile for Guessing Game Project

.PHONY: all clean

all: README.md

README.md:
	@echo "# Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "## Project Details" >> README.md
	@echo "- **Date and time**: $$(date)" >> README.md
	@echo "- **Number of lines in guessinggame.sh**: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "This project contains a Bash guessing game where users try to guess the number of files in the current directory." >> README.md

clean:
	rm -f README.md