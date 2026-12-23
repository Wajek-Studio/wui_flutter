import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';
import 'package:wui_flutter/buttons/button_sizes.dart';

class WuiNumberStepper extends StatefulWidget {
  final Widget? decreaseIcon;
  final Widget? increaseIcon;
  final double value;
  final double min;
  final double? max;
  final double step;
  final ValueChanged<double> onChanged;
  final Color? bgColor;
  final WuiButtonSize size;

  const WuiNumberStepper({
    super.key,
    this.decreaseIcon,
    this.increaseIcon,
    required this.value,
    this.min = 1,
    this.max,
    this.step = 1,
    required this.onChanged,
    this.bgColor,
    this.size = WuiButtonSize.small,
  });

  @override
  State<WuiNumberStepper> createState() => _WuiNumberStepperState();
}

class _WuiNumberStepperState extends State<WuiNumberStepper> {
  late final TextEditingController _controller;

  String _formatValue(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatValue(widget.value));
  }

  @override
  void didUpdateWidget(covariant WuiNumberStepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      final parsedCurrent =
          double.tryParse(_controller.text.replaceAll(',', '.'));
      if (parsedCurrent != widget.value) {
        final formatted = _formatValue(widget.value);
        _controller.value = TextEditingValue(
          text: formatted,
          selection: TextSelection.collapsed(offset: formatted.length),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateValue(double newValue) {
    if (newValue < widget.min) return;
    if (widget.max != null && newValue > widget.max!) return;
    widget.onChanged(newValue);
  }

  ButtonStyle _buttonStyle({
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    return WuiButtonSizes.getIcon(widget.size).merge(ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(backgroundColor),
      foregroundColor: WidgetStatePropertyAll(foregroundColor),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        return foregroundColor.withAlpha(
          states.contains(WidgetState.pressed) ? 25 : 20,
        );
      }),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      )),
    ));
  }

  Widget _buildButton({
    required Widget icon,
    required Color backgroundColor,
    required Color foregroundColor,
    required void Function() onPressed,
  }) {
    return IconButton.filled(
      style: _buttonStyle(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
      onPressed: onPressed,
      icon: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: widget.bgColor ?? colorScheme.onSurface.withAlpha(20),
      ),
      child: Row(
        children: [
          _buildButton(
            icon: widget.decreaseIcon ?? const Icon(Icons.remove),
            backgroundColor: colorScheme.onSurface,
            foregroundColor: colorScheme.surface,
            onPressed: () => _updateValue(widget.value - widget.step),
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              textAlign: TextAlign.center,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              ),
              onChanged: (text) {
                final parsed = double.tryParse(text.replaceAll(',', '.'));
                if (parsed == null) return;
                if (parsed < widget.min) return;
                if (widget.max != null && parsed > widget.max!) return;
                widget.onChanged(parsed);
              },
            ),
          ),
          _buildButton(
            icon: widget.increaseIcon ?? const Icon(Icons.add),
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            onPressed: () => _updateValue(widget.value + widget.step),
          ),
        ],
      ),
    );
  }
}
