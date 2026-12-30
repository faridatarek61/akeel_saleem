import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';


class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final int maxLines;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.suffixIcon,
    this.maxLines = 1,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 370,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
     
      ),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword && _hidden,
        keyboardType: widget.keyboardType,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        validator: widget.validator,
        onChanged: widget.onChanged,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        decoration: _fieldDecoration(
          hint: widget.hint,
          suffixIcon: widget.isPassword
              ? IconButton(
            icon: Icon(
              _hidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.grey,
            ),
            onPressed: () => setState(() => _hidden = !_hidden),
          )
              : widget.suffixIcon,
        ),
      ),
    );
  }
}

InputDecoration _fieldDecoration({String? hint, Widget? suffixIcon}) {
  OutlineInputBorder border(Color color) => OutlineInputBorder(

    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: color),
  );

  return InputDecoration(
    hintText: hint,
    hintStyle: AppTextStyles.font16W500gray66(),

    suffixIcon: suffixIcon,
    filled: true,
    fillColor: ColorManager.whiteFF,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: border(ColorManager.whiteFF),
    enabledBorder: border( ColorManager.whiteFF),
    focusedBorder: border(ColorManager.primary),
    errorBorder: border(Colors.red),
    focusedErrorBorder: border(Colors.red),
  );
}
