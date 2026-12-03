import 'package:blast_qr/color_scheme.dart';
import 'package:flutter/material.dart';

class BlastChip extends StatelessWidget {
  const BlastChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.avatar,
  });

  final Widget label;
  final bool selected;
  final void Function(bool)? onSelected;

  /// Replaces the checkmark, which then doesn't show when selected.
  final Widget? avatar;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      labelStyle: TextStyle(color: selected ? null : context.color.onSurface),
      label: label,
      avatar: avatar,
      showCheckmark: avatar == null,
      labelPadding: const EdgeInsetsDirectional.only(start: 6, end: 6),
      selected: selected,
      onSelected: onSelected,
    );
  }
}
