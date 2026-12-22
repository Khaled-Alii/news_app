import 'package:flutter/material.dart';

class CustomTextFieldWidget extends StatefulWidget {
  const CustomTextFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.validate,
    this.obscure = false,
    required this.title,
  });

  final String title;
  final TextEditingController controller;
  final String? hintText;
  final int? maxLines;
  final String? Function(String? value)? validate;
  final bool obscure;

  @override
  State<CustomTextFieldWidget> createState() => _CustomTextFieldWidgetState();
}

class _CustomTextFieldWidgetState extends State<CustomTextFieldWidget> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 8),
        TextFormField(
          style: Theme.of(context).textTheme.labelMedium,
          controller: widget.controller,
          maxLines: widget.obscure ? 1 : widget.maxLines,
          validator: widget.validate,
          obscureText: _isObscured,
          decoration: InputDecoration(
            hintText: widget.hintText,
            suffixIcon: widget.obscure
                ? IconButton(
              onPressed: () {
                setState(() {
                  _isObscured = !_isObscured;
                });
              },
              icon: Icon(
                _isObscured ? Icons.visibility_off : Icons.visibility,
              ),
            )
                : null,
          ),
        ),
      ],
    );
  }
}