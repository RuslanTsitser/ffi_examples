import 'dart:ffi' as ffi;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sandbox/sum_bindings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            try {
              final libName = Platform.isIOS ? 'sum.framework/sum' : 'sum.so';
              final lib = NativeLibrary(ffi.DynamicLibrary.open(libName));
              final result = lib.sum(1, 2);
              print('result: $result');
            } catch (e) {
              print('Error loading library: $e');
            }
          },
          child: const Icon(Icons.add),
        ),
        body: Center(child: Text('Hello World!')),
      ),
    );
  }
}
