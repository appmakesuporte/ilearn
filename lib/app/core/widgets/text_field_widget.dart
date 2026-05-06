import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../themes/app_colors.dart';

class TextFieldWidget extends StatefulWidget {
  final IconData? icon;
  final String label;
  final bool isSecret;
  final bool isLoadingAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? initialValue;
  final bool readOnly;
  final void Function()? onTap;
  final void Function()? onAction;
  final Icon? iconAction;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final TextEditingController? controller;
  final bool border;
  final TextInputType? textInputType;
  final int? maxLines;
  final TapRegionCallback? onTapOutside;

  // 🔹 Novas propriedades para custom suffix
  final Widget? suffixIcon;
  final VoidCallback? onSuffixTap;

  const TextFieldWidget({
    super.key,
    this.icon,
    required this.label,
    this.isSecret = false,
    this.inputFormatters,
    this.initialValue,
    this.readOnly = false,
    this.validator,
    this.controller,
    this.border = true,
    this.textInputType,
    this.onSaved,
    this.onTap,
    this.onAction,
    this.iconAction,
    this.isLoadingAction = false,
    this.maxLines = 1,
    this.onTapOutside,
    this.suffixIcon, // Novo
    this.onSuffixTap, // Novo
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  bool isObscure = false;

  @override
  void initState() {
    super.initState();
    isObscure = widget.isSecret;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        onTapOutside: widget.onTapOutside,
        controller: widget.controller,
        readOnly: widget.readOnly,
        initialValue: widget.initialValue,
        inputFormatters: widget.inputFormatters,
        obscureText: isObscure,
        validator: widget.validator,
        onSaved: widget.onSaved,
        onTap: widget.onTap,
        keyboardType: widget.textInputType,
        maxLines: widget.maxLines,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
          prefixIcon: widget.icon != null ? Icon(widget.icon, color: AppColors.primaryDark) : null,

          // 🔹 Lógica do suffixIcon (prioridade: isSecret > suffixIcon > onAction)
          suffixIcon: widget.isSecret
              ? IconButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      isObscure = !isObscure;
                    });
                  },
                  icon: Icon(
                    isObscure ? Icons.visibility : Icons.visibility_off,
                    color: AppColors.primaryDark,
                  ),
                )
              : widget.suffixIcon != null
              ? InkWell(
                  borderRadius: BorderRadius.circular(14),
                  splashColor: AppColors.primary.withOpacity(0.2),
                  highlightColor: Colors.transparent,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    widget.onSuffixTap?.call();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: widget.suffixIcon,
                  ),
                )
              : widget.onAction != null
              ? IconButton(
                  icon: widget.isLoadingAction == false
                      ? widget.iconAction ??
                            const Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primaryDark,
                            )
                      : const Icon(Icons.circle, color: Colors.grey),
                  onPressed: widget.isLoadingAction
                      ? null
                      : () {
                          HapticFeedback.lightImpact();
                          widget.onAction?.call();
                        },
                )
              : null,

          labelText: widget.label,
          labelStyle: const TextStyle(color: AppColors.primaryDark),
          isDense: true,
          border: widget.border
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18.0),
                )
              : null,
          focusedBorder: widget.border
              ? OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(18.0),
                )
              : null,
        ),
      ),
    );
  }
}
