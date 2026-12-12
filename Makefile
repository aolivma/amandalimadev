.PHONY: run

PORT ?= 8000

run:
	@echo "Servindo o portfólio em http://localhost:$(PORT)"
	python3 -m http.server $(PORT)
