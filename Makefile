DOCKER_TAG=latest

all: build test

build:
	(cd static-nginx && make build)

test:
	(cd static-nginx && make test)

push:
	docker login "$(DOCKER_REGISTRY)" -u "$(DOCKER_USER)" -p "$(DOCKER_TOKEN)"
	(cd static-nginx && make push)
	docker logout "$(DOCKER_REGISTRY)"

clean:
	(cd static-nginx && make clean)
