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
	docker build -t $(REGISTRY)/$(APP):$(VERSION)-$(TARGETARCH) --platform $(PLATFORM) --build-arg TARGETARCH=$(TARGETARCH) --build-arg TARGETOS=$(TARGETOS) .

image-linux-amd64:
	$(MAKE) image TARGETARCH=amd64 TARGETOS="linux" PLATFORM=$(TARGETOS)/$(TARGETARCH)

image-linux-arm64:
	$(MAKE) image TARGETARCH=arm64 TARGETOS="linux" PLATFORM=$(TARGETOS)/$(TARGETARCH)

image-macos:
	$(MAKE) image TARGETARCH=arm64 TARGETOS="linux" PLATFORM=$(TARGETOS)/$(TARGETARCH)

windows-amd64:
	$(MAKE) image TARGETARCH=amd64 TARGETOS="windows" PLATFORM=$(TARGETOS)/$(TARGETARCH)

windows-arm64:
	$(MAKE) image TARGETARCH=arm64 TARGETOS="windows" PLATFORM=$(TARGETOS)/$(TARGETARCH)

clean:
	rm app
