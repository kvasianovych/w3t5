APP = $(shell basename $(shell git remote get-url origin))
REGISTRY = kvasianovych
VERSION = $(shell git describe --tags --abbrev=0)-$(shell git rev-parse --short HEAD)

# GOOS ::= linux | darwin | freebsd | windows
# GOARCH ::= amd64 arm64 386

format:
	gofmt -s -w ./

get:
	go get

build: get
	CGO_ENABLED=0 GOOS=$(TARGETOS) GOARCH=$(TARGETARCH) go build -v -o app -ldflags "-X=github.com/kvasianovych/$(APP)/cmd.appVersion=$(VERSION)"

linux-amd64:
	$(MAKE) build TARGETOS=linux TARGETARCH=amd64

linux-arm64:
	$(MAKE) build TARGETOS=linux TARGETARCH=arm64

macos:
	$(MAKE) build TARGETOS=darwin TARGETARCH=arm64

windows-amd64:
	$(MAKE) build TARGETOS=windows TARGETARCH=amd64

windows-arm64:
	$(MAKE) build TARGETOS=windows TARGETARCH=arm64

image:
	BUILD_KIT=0 docker build -t $(REGISTRY)/$(APP):$(VERSION)-$(TARGETOS)-$(TARGETARCH) --build-arg TARGETARCH=$(TARGETARCH) --build-arg TARGETOS=$(TARGETOS) .

image-linux-amd64:
	$(MAKE) image TARGETARCH=amd64 TARGETOS=linux

image-linux-arm64:
	$(MAKE) image TARGETARCH=arm64 TARGETOS=linux

image-macos:
	$(MAKE) image TARGETARCH=arm64 TARGETOS=linux

image-windows-amd64:
	$(MAKE) image TARGETARCH=amd64 TARGETOS=windows

image-windows-arm64:
	$(MAKE) image TARGETARCH=arm64 TARGETOS=windows

clean:
	rm app

clean-image:
	@for I in $$(docker images --format "{{.Repository}}:{{.Tag}}" | grep $(REGISTRY)/$(APP)); do \
		docker rmi $$I; \
	done
