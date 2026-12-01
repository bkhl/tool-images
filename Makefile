MAKEFLAGS += --always-make

RUNNER := podman

REGISTRY := ghcr.io/bkhl/tool-images
IMAGES := $(patsubst %/Containerfile,%,$(wildcard */Containerfile))

help:
	make --print-targets

pull:
	$(RUNNER) pull $(IMAGES:%=$(REGISTRY)/%:latest)
