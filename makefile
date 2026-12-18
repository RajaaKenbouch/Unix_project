README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "- **Date and time:** $$(date)" >> README.md
	@echo "- **Number of lines of code:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "A Bash game where the user guesses the number of files in the current directory." >> README.md

clean:
	rm -f README.md