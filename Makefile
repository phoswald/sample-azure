DOCKER_TAG=latest

all: build test

build:
	(cd container-app-nginx && make build)

test:
	(cd container-app-nginx && make test)

push:
	docker login "$(DOCKER_REGISTRY)" -u "$(DOCKER_USER)" -p "$(DOCKER_TOKEN)"
	(cd container-app-nginx && make push)
	docker logout "$(DOCKER_REGISTRY)"

clean:
	(cd container-app-nginx && make clean)
