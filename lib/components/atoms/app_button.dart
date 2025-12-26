import 'package:flutter/material.dart';
import '../../../styles/app_button_styles.dart';

class AppButton extends StatefulWidget {
  final String text;
  final AppButtonType type;
  final AppButtonSize size;
  final AppButtonState state;
  final VoidCallback? onPressed;

  const AppButton({
    super.key,
    required this.text,
    this.type = AppButtonType.fill,
    this.size = AppButtonSize.medium,
    this.state = AppButtonState.normal,
    this.onPressed,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails _) {
    if (widget.state != AppButtonState.disabled &&
        widget.state != AppButtonState.loading) {
      setState(() => _isPressed = true);
    }
  }

  void _onTapUp(TapUpDetails _) {
    if (widget.state != AppButtonState.disabled &&
        widget.state != AppButtonState.loading) {
      setState(() => _isPressed = false);
    }
  }

  void _onTapCancel() {
    if (widget.state != AppButtonState.disabled &&
        widget.state != AppButtonState.loading) {
      setState(() => _isPressed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInteractive = widget.state != AppButtonState.disabled;
    final currentState = _isPressed
        ? AppButtonState.hover
        : widget.state == AppButtonState.loading
        ? AppButtonState.loading
        : widget.state;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: isInteractive && widget.onPressed != null
          ? widget.onPressed
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        transform: _isPressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        padding: AppButtonStyles.padding[widget.size],
        decoration: BoxDecoration(
          color: AppButtonStyles.background(widget.type, currentState),
          border: AppButtonStyles.border(widget.type, currentState),
          borderRadius: AppButtonStyles.radius,
        ),
        child: Center(child: _buildContent(currentState)),
      ),
    );
  }

  Widget _buildContent(AppButtonState currentState) {
    if (currentState == AppButtonState.loading) {
      return const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      );
    }

    return Text(
      widget.text,
      style: AppButtonStyles.textStyle[widget.size]!.copyWith(
        color: AppButtonStyles.textColor(widget.type, currentState),
      ),
    );
  }
}
