.PHONY: all README.md

all: README.md

README.md:
	echo "# Guessing Game in Bash" > README.md
	echo "" >> README.md
	echo "Date and time make was run: $$(date)" >> README.md
	echo "" >> README.md
	echo "Lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md