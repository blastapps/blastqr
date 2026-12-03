import 'dart:io';

import 'package:blast_qr/app_settings.dart';
import 'package:blast_qr/color_scheme.dart';
import 'package:blast_qr/features/send/send_options.dart';
import 'package:blast_qr/l10n/extension.dart';
import 'package:blast_qr/model/file_extension.dart';
import 'package:blast_qr/model/file_wrapper.dart';
import 'package:blast_qr/platform_support.dart';
import 'package:blast_qr/temp_files.dart';
import 'package:blast_qr/widgets/bottom_sheets.dart';
import 'package:blast_qr/widgets/file_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mime/mime.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:provider/provider.dart';

sealed class ClipboardContent {}

final class ClipboardFiles implements ClipboardContent {
  const ClipboardFiles(this.files);

  final List<FileWrapper> files;
}

final class ClipboardImage implements ClipboardContent {
  const ClipboardImage(this.bytes);

  final Uint8List bytes;
}

final class ClipboardText implements ClipboardContent {
  const ClipboardText(this.text);

  final String text;
}

/// Copied files first, as copying a file also puts its name and icon on the
/// clipboard. Null if there's nothing to send.
Future<ClipboardContent?> readClipboard() async {
  // Android gives content URIs and iOS nothing, so only desktop has paths.
  if (isDesktopOS) {
    final paths = await Pasteboard.files();
    final files = [
      for (final path in paths)
        if (await FileSystemEntity.isFile(path)) File(path),
    ];
    if (files.isNotEmpty) {
      return ClipboardFiles(
        await Future.wait(files.map((f) => f.toFileWrapper())),
      );
    }
  }
  // Each read on iOS can ask the user to allow pasting, so read only one.
  final hasText = await Clipboard.hasStrings();
  if (!(Platform.isIOS && hasText)) {
    final image = await Pasteboard.image;
    if (image != null && image.isNotEmpty) return ClipboardImage(image);
  }
  if (!hasText) return null;
  final text = await Pasteboard.text;
  if (text == null || text.trim().isEmpty) return null;
  return ClipboardText(text);
}

/// The files to send for [content], writing pasted images and text to
/// temporary files.
Future<List<FileWrapper>> clipboardContentFiles(
  ClipboardContent content,
) async {
  switch (content) {
    case ClipboardFiles(:final files):
      return files;
    case ClipboardImage(:final bytes):
      final dir = await createSharedFilesDirectory();
      final mime = lookupMimeType('', headerBytes: bytes);
      final ext = (mime == null ? null : extensionFromMime(mime)) ?? 'png';
      final stamp = DateFormat('yyyyMMdd-HHmmss').format(DateTime.now());
      final file = File('${dir.path}/IMG_$stamp.$ext');
      await file.writeAsBytes(bytes);
      return [await file.toFileWrapper()];
    case ClipboardText(:final text):
      final dir = await createSharedFilesDirectory();
      return [await (await writeSharedText(text, dir)).toFileWrapper()];
  }
}

/// Shows a preview of [content] with the ways to send it. Returns null if the
/// user cancelled.
Future<SendOptions?> chooseClipboardSendOptions(
  BuildContext context,
  ClipboardContent content,
) async {
  final compressMedia = Provider.of<AppSettings>(
    context,
    listen: false,
  ).compressMediaByDefault;
  final mode = await showSheet<SendMode>(
    context: context,
    title: context.l10n.send_clipboard,
    body: Builder(
      builder: (sheetContext) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _ClipboardPreview(content: content),
          ),
          const SizedBox(height: 8),
          SendButtons(onSend: (mode) => Navigator.of(sheetContext).pop(mode)),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
  if (mode == null || !context.mounted) return null;
  return sendOptionsFor(context, mode, compressMedia: compressMedia);
}

class _ClipboardPreview extends StatelessWidget {
  const _ClipboardPreview({required this.content});

  final ClipboardContent content;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    return switch (content) {
      ClipboardFiles(:final files) => FilesPreview(files: files),
      ClipboardImage(:final bytes) => Center(
        child: ClipRRect(
          borderRadius: radius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: Image.memory(bytes, fit: BoxFit.contain),
          ),
        ),
      ),
      ClipboardText(:final text) => Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxHeight: 240),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: radius,
          color: context.color.surfaceContainer,
          border: Border.all(color: context.color.outline),
        ),
        child: SingleChildScrollView(child: Text(text.trim())),
      ),
    };
  }
}
