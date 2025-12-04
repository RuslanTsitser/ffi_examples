import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:path/path.dart' as path;

/// Интерфейс функции на C
typedef SumFunc = ffi.Int Function(ffi.Int, ffi.Int);

/// Интерфейс функции на Dart
typedef Sum = int Function(int, int);

void main() {
  /// Имя библиотеки
  final library = 'sum.dylib';

  /// Текущая директория проекта (корень)
  final dirPath = Directory.current.path;

  /// Используем path для построения правильного пути к библиотеке
  /// `./ffi_c/sum.dylib`
  /// например, для Windows используем `\`
  /// для Linux или MacOS используем `/`
  final libraryPath = path.join(dirPath, 'ffi_c', library);

  /// Открываем библиотеку
  final cLib = ffi.DynamicLibrary.open(libraryPath);

  /// Ищем функцию `sum` в библиотеке
  /// Используем объявленные выше интерфейсы
  final Sum cSum = cLib.lookup<ffi.NativeFunction<SumFunc>>('sum').asFunction();
  print('C FFI Result: ${cSum(1, 2)}');
}
