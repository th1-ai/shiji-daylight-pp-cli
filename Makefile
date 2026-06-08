.PHONY: build test lint install clean

build:
	go build -o bin/shiji-daylight-pp-cli ./cmd/shiji-daylight-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/shiji-daylight-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/shiji-daylight-pp-mcp ./cmd/shiji-daylight-pp-mcp

install-mcp:
	go install ./cmd/shiji-daylight-pp-mcp

build-all: build build-mcp
