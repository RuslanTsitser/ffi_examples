# Компиляция для macos Apple
compile-macos-apple:
	mkdir -p ffi_c/bin/macos/apple
	clang ffi_c/sum.c \
	-install_name @rpath/sum.framework/sum \
	-fPIC -shared -o ffi_c/bin/macos/apple/sum

# Компиляция для iOS
compile-ios-device:
	mkdir -p ffi_c/bin/ios/device
	xcrun --sdk iphoneos clang ffi_c/sum.c \
	-install_name @rpath/sum.framework/sum \
	-arch arm64 -fPIC -shared -o ffi_c/bin/ios/device/sum

# Компиляция для iOS Simulator
compile-ios-simulator:
	mkdir -p ffi_c/bin/ios/simulator
	xcrun --sdk iphonesimulator clang ffi_c/sum.c \
	-install_name @rpath/sum.framework/sum \
	-arch arm64 -fPIC -shared -o ffi_c/bin/ios/simulator/sum

compile-ios: compile-ios-device compile-ios-simulator

NDK := $(HOME)/Library/Android/sdk/ndk/27.0.12077973
ANDROID_CLANG := $(NDK)/toolchains/llvm/prebuilt/darwin-x86_64/bin

# Компиляция для Android arm64-v8a
compile-android-arm64-v8a:
	mkdir -p ffi_c/bin/android/arm64-v8a
	$(ANDROID_CLANG)/aarch64-linux-android21-clang ffi_c/sum.c \
	-fPIC -shared -o ffi_c/bin/android/arm64-v8a/sum.so

# Компиляция для Android x86_64
compile-android-x86_64:
	mkdir -p ffi_c/bin/android/x86_64
	$(ANDROID_CLANG)/x86_64-linux-android21-clang ffi_c/sum.c \
	-fPIC -shared -o ffi_c/bin/android/x86_64/sum.so

compile-android: compile-android-arm64-v8a compile-android-x86_64

compile: compile-macos-apple compile-ios compile-android

# Не забыть проверить существует ли sum.framework в папке macos/sum и добавить его в Podfile
move-to-macos:
	rm -rf macos/sum
	mkdir -p macos/sum
	mkdir -p macos/sum/sum.framework
	cp ffi_c/bin/macos/apple/sum macos/sum/sum.framework/sum
	cp ffi_c/bin/macos/sum.podspec macos/sum/sum.podspec
	cp ffi_c/bin/macos/Info.plist macos/sum/sum.framework/Info.plist
	cd macos && rm -rf Pods Podfile.lock || true && pod install --repo-update && cd ..

# Не забыть проверить существует ли sum.framework в папке ios/sum и добавить его в Podfile
move-to-ios-simulator:
	rm -rf ios/sum
	mkdir -p ios/sum
	mkdir -p ios/sum/sum.framework
	cp ffi_c/bin/ios/simulator/sum ios/sum/sum.framework/sum
	cp ffi_c/bin/ios/sum.podspec ios/sum/sum.podspec
	cp ffi_c/bin/ios/Info.plist ios/sum/sum.framework/Info.plist
	cd ios && rm -rf Pods Podfile.lock || true && pod install --repo-update && cd ..

# Не забыть проверить существует ли sum.framework в папке ios/sum и добавить его в Podfile
move-to-ios-device:
	rm -rf ios/sum
	mkdir -p ios/sum
	mkdir -p ios/sum/sum.framework
	cp ffi_c/bin/ios/device/sum ios/sum/sum.framework/sum
	cp ffi_c/bin/ios/sum.podspec ios/sum/sum.podspec
	cp ffi_c/bin/ios/Info.plist ios/sum/sum.framework/Info.plist
	cd ios && rm -rf Pods Podfile.lock || true && pod install --repo-update && cd ..

# Не забыть проверить существует ли sum.so в папке android/app/src/main/jniLibs и добавить его в build.gradle
move-to-android:
	mkdir -p android/app/src/main/jniLibs/arm64-v8a
	cp ffi_c/bin/android/arm64-v8a/sum.so android/app/src/main/jniLibs/arm64-v8a/sum.so
	mkdir -p android/app/src/main/jniLibs/x86_64
	cp ffi_c/bin/android/x86_64/sum.so android/app/src/main/jniLibs/x86_64/sum.so

# Генерация dart bindings
ffigen:
	dart run ffigen --config ffigen.yaml

# Подготавливаем сборку
prebuild: compile ffigen

# Запуск приложения
run:
	dart run bin/sandbox.dart

# Очистка
clean:
	rm -rf ffi_c/sum.dylib
	rm -rf lib/sum_bindings.dart
