DOCKER_TAG=latest

all: build test

build: image

image:
	docker build -t philip/sample-azure-container-app-nginx:$(DOCKER_TAG) .

test:
	docker run --rm philip/sample-azure-container-app-nginx:$(DOCKER_TAG) ls -la /usr/share/nginx/html/

push:
	docker tag philip/sample-azure-container-app-nginx:$(DOCKER_TAG) $(DOCKER_REGISTRY)/$(DOCKER_USER)/sample-azure-container-app-nginx:$(DOCKER_TAG)
	docker push $(DOCKER_REGISTRY)/$(DOCKER_USER)/sample-azure-container-app-nginx:$(DOCKER_TAG)

clean:
	docker rmi -f philip/sample-azure-container-app-nginx:$(DOCKER_TAG) 2> /dev/null || true
