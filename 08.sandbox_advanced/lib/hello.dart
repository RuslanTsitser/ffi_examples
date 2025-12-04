import 'dart:io';

void main() async {
  final process = await Process.start('./raylib_app', []);

  // Подписка на stdout
  process.stdout.transform(SystemEncoding().decoder).listen((line) {
    print('[C OUT] $line');
  });

  // Подписка на stderr
  process.stderr.transform(SystemEncoding().decoder).listen((line) {
    print('[C ERR] $line');
  });

  // Ждём завершения
  final exitCode = await process.exitCode;
  print('[Dart] Процесс завершился с кодом $exitCode');
}
