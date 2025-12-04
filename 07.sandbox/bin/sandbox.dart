import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:sandbox/sum_bindings.dart';

void main() {
  final dirPath = Directory.current.path;
  final libraryPath = path.join(dirPath, 'ffi_c', 'sum.dylib');
  final lib = NativeLibrary(ffi.DynamicLibrary.open(libraryPath));
  print('Sum: ${lib.sum(1, 2)}');
}
