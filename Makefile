SHELL := /bin/bash

QS ?= qs
ENTRY := shell.qml

.PHONY: all run dev lint

all: run

## run: sobe o shell via Quickshell (requer Quickshell + Hyprland)
run:
	@$(QS) -p $(ENTRY)

## dev: alias para run
dev: run

## lint: validação de QML (best effort; placeholder até integrar qmllint)
lint:
	@echo "lint: placeholder — integrar qmllint em fase futura"
