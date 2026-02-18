import 'package:flutter/material.dart';

class FormInput extends StatefulWidget {
  final String label;
  final bool obscure;
  final TextEditingController controller;

  const FormInput({
    super.key,
    required this.label,
    required this.controller,
    this.obscure = false,
  });

  @override
  State<FormInput> createState() => _FormInputState();
}

class _FormInputState extends State<FormInput> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.obscure ? _obscureText : false,
      decoration: InputDecoration(
        labelText: widget.label,
        border: const UnderlineInputBorder(),

        suffixIcon: widget.obscure
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
      ),
    );
  }
}
