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

linux:
	$(MAKE) build TARGETOS=linux TARGETARCH=amd64

linux_arm:
	$(MAKE) build TARGETOS=linux TARGETARCH=arm64

macos:
	$(MAKE) build TARGETOS=darwin TARGETARCH=arm64

windows:
	$(MAKE) build TARGETOS=windows TARGETARCH=amd64

windows_arm:
	$(MAKE) build TARGETOS=windows TARGETARCH=arm64

clean:
	rm app
