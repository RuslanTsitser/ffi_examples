# Build for macOS
build-macos:
	CGO_ENABLED=1 GOOS=darwin GOARCH=arm64 go build -buildmode=c-shared -o macos/my_great_library.dylib src_go/plugin_ffi_go.go

