import 'dart:async';

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

/// Web-safe universal file picker.
/// Uses native browser HTML5 file input on Web and FilePicker on Mobile/Desktop.
class UniversalFilePicker {
  UniversalFilePicker._();

  static Future<PlatformFile?> pickFile() async {
    if (kIsWeb) {
      final completer = Completer<PlatformFile?>();
      final input = html.FileUploadInputElement()..accept = '*/*';

      input.onChange.listen((e) {
        final files = input.files;
        if (files == null || files.isEmpty) {
          if (!completer.isCompleted) completer.complete(null);
          return;
        }

        final file = files[0];
        final reader = html.FileReader();

        reader.onLoadEnd.listen((e) {
          try {
            final result = reader.result;
            if (result is Uint8List) {
              completer.complete(
                PlatformFile(
                  name: file.name,
                  size: file.size,
                  bytes: result,
                ),
              );
            } else if (result is List<int>) {
              completer.complete(
                PlatformFile(
                  name: file.name,
                  size: file.size,
                  bytes: Uint8List.fromList(result),
                ),
              );
            } else {
              completer.complete(null);
            }
          } catch (err) {
            completer.completeError(err);
          }
        });

        reader.onError.listen((err) {
          if (!completer.isCompleted) completer.completeError(err);
        });

        reader.readAsArrayBuffer(file);
      });

      input.click();
      return completer.future;
    } else {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        withData: true,
      );
      if (result == null || result.files.isEmpty) return null;
      return result.files.first;
    }
  }
}
