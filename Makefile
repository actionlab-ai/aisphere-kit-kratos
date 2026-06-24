.PHONY: tidy test build fmt vet ci

tidy:
	go mod tidy

fmt:
	gofmt -w .

vet:
	go vet ./...

test:
	go test ./...

build:
	go build ./...

ci: tidy fmt vet test build
