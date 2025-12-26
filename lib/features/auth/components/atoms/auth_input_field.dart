import 'package:flutter/material.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_radii.dart';
import '../../../../styles/app_text_styles.dart';

class AuthInputField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool isDark;
  final bool isPassword;
  final TextInputType keyboardType;
  final Function(String)? onChanged;

  const AuthInputField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.isDark = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
  });

  @override
  State<AuthInputField> createState() => _AuthInputFieldState();
}

class _AuthInputFieldState extends State<AuthInputField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isDark ? AppColors.white : AppColors.gray9;
    final hintColor = widget.isDark ? AppColors.gray3 : AppColors.gray5;
    final background = widget.isDark ? AppColors.gray8 : AppColors.white;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.bodyS400.copyWith(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        TextField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          obscureText: widget.isPassword ? _obscureText : false,
          keyboardType: widget.keyboardType,
          style: AppTextStyles.bodyM500.copyWith(color: textColor),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppTextStyles.bodyS400.copyWith(color: hintColor),
            filled: true,
            fillColor: background,

            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide(color: AppColors.gray4, width: 1),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide(color: Colors.red.shade400, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: AppRadii.innerElement,
              borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
            ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),

            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: hintColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
