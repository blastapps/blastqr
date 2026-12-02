import 'dart:io';

import 'package:flutter/services.dart';

const _channel = MethodChannel('blastqr/files');

/// Android: copies [files] into Downloads. Android 9 and older ask the user
/// where to save instead. Returns where each saved file went, empty if the
/// user cancelled.
Future<List<String>> saveToDownloads(List<File> files) async {
  final saved = await _channel.invokeListMethod<String>('saveToDownloads', [
    for (final f in files) f.absolute.path,
  ]);
  return saved ?? [];
}
