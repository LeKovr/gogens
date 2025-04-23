
GENS_IMG ?= gogens

docker:
	docker build --tag $(GENS_IMG) .
