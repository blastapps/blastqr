import 'package:blast_qr/color_scheme.dart';
import 'package:blast_qr/l10n/extension.dart';
import 'package:blast_qr/platform_support.dart';
import 'package:blast_qr/theme.dart';
import 'package:blast_qr/widgets/blast_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';

class TextInputSheet extends StatelessWidget {
  const TextInputSheet({
    super.key,
    required this.title,
    required this.inputHintText,
    required this.confirmText,
    required this.onConfirm,
    required this.controller,
    this.keyboardType,
  });

  final String title;
  final String inputHintText;
  final String confirmText;
  final void Function(String text) onConfirm;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlastTextField(
          hintText: inputHintText,
          controller: controller,
          autofocus: true,
          keyboardType: keyboardType,
          onSubmitted: (val) {
            _confirm(context);
          },
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            _confirm(context);
          },
          child: Text(confirmText),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  void _confirm(BuildContext context) {
    Navigator.of(context).pop();
    onConfirm(controller.text);
  }
}

class PickerSheet extends StatelessWidget {
  const PickerSheet({
    super.key,
    required this.items,
    this.onItemTap,
    this.icons,
    this.itemHeight,
    this.selectedItemIndex,
  });

  final List<String> items;
  final List<Widget>? icons;
  final double? itemHeight;
  final int? selectedItemIndex;
  final void Function(int index)? onItemTap;

  double? get _height => itemHeight != null ? itemHeight! * items.length : null;

  ScrollPhysics? get scrollPhysics {
    if (itemHeight != null && items.length < 7) {
      return const NeverScrollableScrollPhysics();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height ?? MediaQuery.of(context).size.height / 2,
      child: Scrollbar(
        child: ListView.builder(
          physics: scrollPhysics,
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return ListTile(
              title: Text(item),
              leading: icons?.elementAtOrNull(index),
              trailing: selectedItemIndex == index
                  ? HugeIcon(
                      icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                      color: context.color.primary,
                    )
                  : null,
              onTap: () {
                Navigator.of(context).pop();
                onItemTap?.call(index);
              },
            );
          },
        ),
      ),
    );
  }
}

class SliderSheet extends StatefulWidget {
  const SliderSheet({
    super.key,
    required this.title,
    required this.confirmText,
    required this.onConfirm,
    required this.min,
    required this.max,
    required this.value,
    required this.defaultValue,
  });

  final String title;
  final String confirmText;
  final void Function(int val) onConfirm;
  final int min;
  final int max;
  final int value;
  final int defaultValue;

  @override
  State<SliderSheet> createState() => SliderSheetState();
}

class SliderSheetState extends State<SliderSheet> {
  int _value = 0;
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _value = widget.value.clamp(widget.min, widget.max);
    _textController = TextEditingController(text: _value.toString());
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onTextChanged(String text) {
    final parsed = int.tryParse(text);
    if (parsed == null) return;
    setState(() {
      _value = parsed.clamp(widget.min, widget.max);
      _textController.text = _value.toString();
    });
  }

  void reset() {
    setState(() {
      _value = widget.defaultValue;
      _textController.text = widget.defaultValue.toString();
      _textController.selection = TextSelection.collapsed(
        offset: _textController.text.length,
      );
    });
  }

  void _onSliderChanged(double val) {
    final intVal = val.toInt();
    setState(() {
      _value = intVal;
      _textController.text = intVal.toString();
      _textController.selection = TextSelection.collapsed(
        offset: _textController.text.length,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: BlastTextField(
            controller: _textController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: _onTextChanged,
            textAlign: TextAlign.center,
            autofocus: false,
            style: pixelTextStyle.copyWith(fontSize: 32),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Slider(
            padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
            min: widget.min.toDouble(),
            max: widget.max.toDouble(),
            value: _value.toDouble(),
            onChanged: _onSliderChanged,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            _onTextChanged(_textController.text);
            _confirm(context);
          },
          child: Text(widget.confirmText),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  void _confirm(BuildContext context) {
    Navigator.of(context).pop();
    widget.onConfirm(_value);
  }
}

class StopSliderSheet<T> extends StatefulWidget {
  const StopSliderSheet({
    super.key,
    required this.confirmText,
    required this.onConfirm,
    required this.stops,
    required this.value,
    required this.defaultValue,
    required this.label,
  });

  final String confirmText;
  final void Function(T value) onConfirm;
  final List<T> stops;
  final T value;
  final T defaultValue;
  final String Function(T value) label;

  @override
  State<StopSliderSheet<T>> createState() => StopSliderSheetState<T>();
}

class StopSliderSheetState<T> extends State<StopSliderSheet<T>> {
  late int _index = _indexOf(widget.value);

  int _indexOf(T value) {
    final index = widget.stops.indexOf(value);
    if (index != -1) return index;
    final defaultIndex = widget.stops.indexOf(widget.defaultValue);
    return defaultIndex == -1 ? 0 : defaultIndex;
  }

  void reset() => setState(() => _index = _indexOf(widget.defaultValue));

  @override
  Widget build(BuildContext context) {
    final value = widget.stops[_index];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: InputDecorator(
            decoration: const InputDecoration(),
            child: Text(
              widget.label(value),
              textAlign: TextAlign.center,
              style: pixelTextStyle.copyWith(
                fontSize: 32,
                color: context.color.onSurface,
              ),
            ),
          ),
        ),
        if (widget.stops.length > 1)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Slider(
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
              max: (widget.stops.length - 1).toDouble(),
              divisions: widget.stops.length - 1,
              value: _index.toDouble(),
              onChanged: (val) {
                final index = val.round();
                if (index == _index) return;
                HapticFeedback.selectionClick();
                setState(() => _index = index);
              },
            ),
          )
        else
          const SizedBox(height: 16),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            widget.onConfirm(value);
          },
          child: Text(widget.confirmText),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

Future<void> showMessage({
  required BuildContext context,
  required String title,
  required String message,
  Icon? icon,
  Color? backgroundColor,
  String? confirmTitle = 'OK',
  String? secondaryTitle,
  ButtonStyle? confirmButtonStyle,
  ButtonStyle? secondaryButtonStyle,
  void Function()? onConfirmTap,
  void Function()? onSecondaryTap,
}) {
  return showSheet(
    context: context,
    title: title,
    backgroundColor: backgroundColor,
    // Closes with the sheet's own context: [context] can belong to a nested
    // navigator (the settings pane) while desktop dialogs open above it.
    body: Builder(
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            if (confirmTitle != null)
              ElevatedButton(
                onPressed: () {
                  onConfirmTap?.call();
                  Navigator.of(sheetContext).pop();
                },
                style: confirmButtonStyle,
                child: Text(confirmTitle),
              ),
            const SizedBox(height: 8),
            if (secondaryTitle != null)
              OutlinedButton(
                onPressed: () {
                  onSecondaryTap?.call();
                  Navigator.of(sheetContext).pop();
                },
                style: secondaryButtonStyle,
                child: Text(secondaryTitle),
              ),
          ],
        ),
      ),
    ),
  );
}

/// A bottom sheet on phones, a centered dialog on desktop.
Future<T?> showSheet<T>({
  required BuildContext context,
  required String title,
  String? message,
  required Widget body,
  Color? backgroundColor,
  Widget? titleTrailing,
  double messageBottomPadding = 24,
}) {
  // Closes the phone keyboard. On desktop focus stays, so it's restored when
  // the dialog closes, like the selection keys in a file list.
  if (!context.useDesktopLayout) FocusManager.instance.primaryFocus?.unfocus();
  final color =
      backgroundColor ?? Theme.of(context).colorScheme.primaryContainer;
  final content = _SheetContent(
    title: title,
    message: message,
    titleTrailing: titleTrailing,
    messageBottomPadding: messageBottomPadding,
    body: body,
    showClose: context.useDesktopLayout,
  );
  if (context.useDesktopLayout) {
    return showDialog<T>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: color,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            // The close button already adds room above the title.
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            child: content,
          ),
        ),
      ),
    );
  }
  // Our own controller, so pulling down on content scrolled to the top can
  // drag the sheet too, not just the handle.
  final controller = BottomSheet.createAnimationController(
    Navigator.of(context),
  );
  final result = showModalBottomSheet<T>(
    context: context,
    backgroundColor: color,
    enableDrag: true,
    isScrollControlled: true,
    useSafeArea: true,
    transitionAnimationController: controller,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(24),
        bottom: Radius.zero,
      ),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          0,
          0,
          0,
          MediaQuery.of(context).viewInsets.bottom +
              MediaQuery.of(context).viewPadding.bottom,
        ),
        child: _PullToDismiss(controller: controller, child: content),
      );
    },
  );
  // The route doesn't dispose a controller it was given. Wait for the closing
  // animation, if any, and for the route to let go of it.
  void disposeAfterFrame() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
  void disposeWhenClosed(AnimationStatus status) {
    if (status != AnimationStatus.dismissed) return;
    controller.removeStatusListener(disposeWhenClosed);
    disposeAfterFrame();
  }

  result.whenComplete(() {
    if (controller.isAnimating) {
      controller.addStatusListener(disposeWhenClosed);
    } else {
      disposeAfterFrame();
    }
  });
  return result;
}

/// Scrolls [child] under a drag handle, and moves the sheet with drags past
/// the top of it, closing it like a drag on the handle would.
class _PullToDismiss extends StatefulWidget {
  const _PullToDismiss({required this.controller, required this.child});

  final AnimationController controller;
  final Widget child;

  @override
  State<_PullToDismiss> createState() => _PullToDismissState();
}

class _PullToDismissState extends State<_PullToDismiss> {
  // The same as Material's sheet drag.
  static const _minFlingVelocity = 700.0;
  static const _closeThreshold = 0.5;

  late final _physics = _SheetPullPhysics(this);

  /// Whether a drag has moved the sheet off fully open.
  bool _pulled = false;

  AnimationController get _sheet => widget.controller;

  /// Moves the sheet by as much of a drag by [offset] as it takes: down
  /// while the content is at the top, and back up until fully open. Returns
  /// the rest, for the content to scroll by.
  double _pull(ScrollMetrics position, double offset) {
    final height = context.size?.height;
    if (height == null || height == 0) return offset;
    final down = offset > 0 && position.pixels <= position.minScrollExtent;
    final up = offset < 0 && _pulled;
    if (!down && !up) return offset;
    final before = _sheet.value;
    _sheet.value = before - offset / height;
    _pulled = _sheet.value < 1;
    return offset - (before - _sheet.value) * height;
  }

  bool _onScrollEnd(ScrollEndNotification notification) {
    if (!_pulled || notification.depth != 0) return false;
    _pulled = false;
    final velocity = notification.dragDetails?.primaryVelocity ?? 0;
    if (velocity > _minFlingVelocity || _sheet.value < _closeThreshold) {
      Navigator.of(context).pop();
    } else {
      _sheet.forward();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollEndNotification>(
      onNotification: _onScrollEnd,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _DragHandle(),
          Flexible(
            child: SingleChildScrollView(
              physics: _physics,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

/// Clamping, as bouncing would take the pull instead of the sheet.
class _SheetPullPhysics extends ClampingScrollPhysics {
  const _SheetPullPhysics(this.sheet, {super.parent});

  final _PullToDismissState sheet;

  @override
  _SheetPullPhysics applyTo(ScrollPhysics? ancestor) =>
      _SheetPullPhysics(sheet, parent: buildParent(ancestor));

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) =>
      super.applyPhysicsToUserOffset(position, sheet._pull(position, offset));

  // No fling of the content when the sheet settles instead.
  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) => sheet._pulled
      ? null
      : super.createBallisticSimulation(position, velocity);
}

/// Material's handle takes 48px, too much for short sheets.
class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Center(
        child: Container(
          width: 32,
          height: 4,
          decoration: BoxDecoration(
            color: context.color.onSurfaceVariant.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}

class _SheetContent extends StatelessWidget {
  const _SheetContent({
    required this.title,
    required this.message,
    required this.titleTrailing,
    required this.messageBottomPadding,
    required this.body,
    required this.showClose,
  });

  final String title;
  final String? message;
  final Widget? titleTrailing;
  final double messageBottomPadding;
  final Widget body;

  /// Dialogs on desktop, which can't be swiped away like sheets.
  final bool showClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16, 0, showClose ? 8 : 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ?titleTrailing,
              if (showClose)
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedCancel01,
                    color: context.color.onSurface,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (message?.isNotEmpty == true)
          Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, messageBottomPadding),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: context.color.surfaceContainer,
                border: Border.all(color: context.color.outline),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 12,
                children: [
                  const HugeIcon(
                    icon: HugeIcons.strokeRoundedInformationCircle,
                  ),
                  Expanded(child: Text(message!)),
                ],
              ),
            ),
          ),
        body,
      ],
    );
  }
}

Future<void> showTextInputSheet(
  BuildContext context, {
  required title,
  String prefilledText = '',
  String? confirmText,
  TextSelection? selection,
  TextInputType? keyboardType,
  required hintText,
  required void Function(String text) onConfirm,
}) {
  final controller = TextEditingController(text: prefilledText);
  controller.selection =
      selection ??
      TextSelection(baseOffset: 0, extentOffset: prefilledText.length);
  return showSheet(
    context: context,
    title: title,
    body: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: TextInputSheet(
        title: title,
        controller: controller,
        inputHintText: hintText,
        confirmText: confirmText ?? context.l10n.save,
        keyboardType: keyboardType,
        onConfirm: onConfirm,
      ),
    ),
  );
}

Future<void> showPickerSheet(
  BuildContext context, {
  required title,
  String? message,
  required List<String> items,
  List<Widget>? icons,
  double? itemHeight = 56,
  int? selectedItemIndex,
  required void Function(int index) onItemTap,
}) {
  return showSheet(
    context: context,
    title: title,
    message: message,
    messageBottomPadding: 0,
    body: PickerSheet(
      items: items,
      onItemTap: onItemTap,
      icons: icons,
      itemHeight: itemHeight,
      selectedItemIndex: selectedItemIndex,
    ),
  );
}

Future<void> showSliderSheet(
  BuildContext context, {
  required String title,
  String? confirmText,
  String? message,
  required int value,
  required int min,
  required int max,
  required int defaultValue,
  required void Function(int val) onConfirm,
}) {
  final sliderKey = GlobalKey<SliderSheetState>();
  return showSheet(
    context: context,
    title: title,
    message: message,
    titleTrailing: IconButton(
      tooltip: context.l10n.reset_to_default,
      onPressed: () => sliderKey.currentState?.reset(),
      icon: HugeIcon(
        icon: HugeIcons.strokeRoundedUndo,
        color: context.color.onSurface,
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: SliderSheet(
        key: sliderKey,
        title: title,
        confirmText: confirmText ?? context.l10n.save,
        onConfirm: onConfirm,
        value: value,
        min: min,
        max: max,
        defaultValue: defaultValue,
      ),
    ),
  );
}

/// A slider that only stops at [stops], showing each one's [label].
Future<void> showStopSliderSheet<T>(
  BuildContext context, {
  required String title,
  String? confirmText,
  String? message,
  required List<T> stops,
  required T value,
  required T defaultValue,
  required String Function(T value) label,
  required void Function(T value) onConfirm,
}) {
  final sliderKey = GlobalKey<StopSliderSheetState<T>>();
  return showSheet(
    context: context,
    title: title,
    message: message,
    titleTrailing: IconButton(
      tooltip: context.l10n.reset_to_default,
      onPressed: () => sliderKey.currentState?.reset(),
      icon: HugeIcon(
        icon: HugeIcons.strokeRoundedUndo,
        color: context.color.onSurface,
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: StopSliderSheet<T>(
        key: sliderKey,
        confirmText: confirmText ?? context.l10n.save,
        onConfirm: onConfirm,
        stops: stops,
        value: value,
        defaultValue: defaultValue,
        label: label,
      ),
    ),
  );
}
