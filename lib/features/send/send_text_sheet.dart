import 'package:blast_qr/features/send/send_options.dart';
import 'package:blast_qr/l10n/extension.dart';
import 'package:blast_qr/widgets/blast_text_field.dart';
import 'package:blast_qr/widgets/bottom_sheets.dart';
import 'package:flutter/material.dart';

typedef ChosenText = ({String text, SendOptions options});

/// Lets the user type text and choose how to send it. Returns null if the
/// user cancelled.
Future<ChosenText?> chooseTextAndSendOptions(BuildContext context) async {
  final result = await showSheet<({String text, SendMode mode})>(
    context: context,
    title: context.l10n.send_text,
    body: const _SendTextSheet(),
  );
  if (result == null || !context.mounted) return null;
  // Media compression doesn't apply to text.
  final options = await sendOptionsFor(
    context,
    result.mode,
    compressMedia: false,
  );
  return options == null ? null : (text: result.text, options: options);
}

class _SendTextSheet extends StatefulWidget {
  const _SendTextSheet();

  @override
  State<_SendTextSheet> createState() => _SendTextSheetState();
}

class _SendTextSheetState extends State<_SendTextSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: BlastTextField(
            controller: _controller,
            hintText: context.l10n.type_or_paste_text,
            autofocus: true,
            multiline: true,
            minLines: 3,
            maxLines: 8,
          ),
        ),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: _controller,
          builder: (context, _) {
            final text = _controller.text;
            return SendButtons(
              onSend: text.trim().isEmpty
                  ? null
                  : (mode) =>
                        Navigator.of(context).pop((text: text, mode: mode)),
            );
          },
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
