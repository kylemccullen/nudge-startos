PKG_ID := $(shell yq e ".id" manifest.yaml)
PKG_VERSION := $(shell yq e ".version" manifest.yaml)
ARCH ?= amd64

# delete the target of a rule if it has changed and its recipe exits with a nonzero exit status
.DELETE_ON_ERROR:

all: verify

verify: $(PKG_ID).s9pk
	start-sdk verify s9pk $(PKG_ID).s9pk

install:
	start-cli package install $(PKG_ID).s9pk

clean:
	rm -f image.tar
	rm -f $(PKG_ID).s9pk

image.tar: Dockerfile docker_entrypoint.sh
	docker buildx build -f Dockerfile --tag start9/$(PKG_ID)/main:$(PKG_VERSION) --platform=linux/$(ARCH) -o type=docker,dest=image.tar .

$(PKG_ID).s9pk: manifest.yaml instructions.md icon.png LICENSE image.tar
	start-sdk pack
