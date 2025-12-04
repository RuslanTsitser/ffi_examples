# Компиляция библиотеки
compile:
	gcc ffi_c/sum.c -fPIC -shared -o ffi_c/sum.dylib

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
