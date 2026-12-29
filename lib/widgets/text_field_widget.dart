import 'package:cine_book/theme/app_colors.dart';
import 'package:cine_book/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    required this.hint,
    this.icon,
    this.obscure = false,
    this.keyboardType,
    this.error,
  });

  final TextEditingController? controller;
  final String hint;
  final IconData? icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final String? error;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscured = widget.obscure;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide.none,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (widget.icon != null) ...[
              Icon(widget.icon, size: 24, color: AppColors.muted),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: TextField(
                controller: widget.controller,
                obscureText: _obscured,
                keyboardType: widget.keyboardType,
                style: AppTextStyles.field,
                cursorColor: AppColors.accent,
                decoration: InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: AppColors.card,
                  contentPadding: const EdgeInsets.all(16),
                  hintText: widget.hint,
                  hintStyle: AppTextStyles.fieldHint,
                  suffixIcon: widget.obscure
                      ? IconButton(
                          onPressed: () =>
                              setState(() => _obscured = !_obscured),
                          icon: Icon(
                            _obscured
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 22,
                            color: AppColors.muted,
                          ),
                        )
                      : null,
                  enabledBorder: border.copyWith(
                    borderSide: BorderSide(
                      color: widget.error == null
                          ? AppColors.line
                          : AppColors.error,
                    ),
                  ),
                  focusedBorder: border.copyWith(
                    borderSide: BorderSide(color: AppColors.accent),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (widget.error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              widget.error!,
              style: AppTextStyles.error,
            ),
          ),
      ],
    );
  }
}
