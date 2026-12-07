DOCKER_IMAGE ?= gogens
DOCKER_TAG   ?= latest

build:
	docker buildx build --platform linux/amd64,linux/arm64 \
		--tag $(DOCKER_IMAGE):$(DOCKER_TAG) .
