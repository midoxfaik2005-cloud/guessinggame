# Generate README.md automatically from project information.
.PHONY: all clean

all: README.md

README.md: guessinggame.sh makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash guessing game that asks the user to guess how many regular files are in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Build information" >> README.md
	@echo "" >> README.md
	@echo "- **Date and time of make execution:** $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "- **Lines of code in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## How to run" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md

clean:
	rm -f README.md
