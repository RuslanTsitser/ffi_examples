import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:path/path.dart' as path;

typedef c_run_window_loop = ffi.Void Function();
typedef DartRunWindowLoop = void Function();

void main() {
  const libName = 'libraylibwrapper.dylib';

  final dirPath = Directory.current.path;

  final libraryPath = path.join(dirPath, 'ffi_c', libName);

  final dylib = ffi.DynamicLibrary.open(libraryPath);

  final runWindowLoop = dylib.lookupFunction<c_run_window_loop, DartRunWindowLoop>('run_window_loop');

  runWindowLoop(); // вызывает C-код и запускает окно
}
