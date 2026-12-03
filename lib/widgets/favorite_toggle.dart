import 'package:blast_qr/color_scheme.dart';
import 'package:blast_qr/l10n/extension.dart';
import 'package:flutter/material.dart';

class FavoriteToggle extends StatelessWidget {
  const FavoriteToggle({
    super.key,
    required this.favorite,
    required this.onToggle,
    this.color,
    this.compact = false,
  });

  final bool favorite;
  final VoidCallback onToggle;

  /// The heart's color when not a favorite.
  final Color? color;

  /// Sized to fit a desktop list row.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    // Desktop rows are one focus stop, the arrow keys move inside them.
    return ExcludeFocus(
      excluding: compact,
      child: IconButton(
        onPressed: onToggle,
        tooltip: favorite
            ? context.l10n.remove_favorite
            : context.l10n.add_favorite,
        isSelected: favorite,
        color: color,
        selectedIcon: Icon(Icons.favorite, color: context.color.primary),
        icon: const Icon(Icons.favorite_border),
        iconSize: compact ? 18 : 20,
        visualDensity: compact ? VisualDensity.compact : null,
        padding: EdgeInsets.zero,
        constraints: compact
            ? const BoxConstraints.tightFor(width: 28, height: 28)
            : const BoxConstraints.tightFor(width: 40, height: 48),
      ),
    );
  }
}
