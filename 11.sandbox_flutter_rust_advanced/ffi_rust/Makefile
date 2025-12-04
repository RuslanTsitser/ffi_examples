generate-headers:
	cargo install cbindgen --force
	cbindgen --config cbindgen.toml --output android_image_ffi.h

build-android: generate-headers
	cargo ndk -t armeabi-v7a -t arm64-v8a -t x86_64 -o ../android/app/src/main/jniLibs build --release
	mkdir -p ../android/app/src/main/cpp/include
	cp android_image_ffi.h ../android/app/src/main/cpp/include/