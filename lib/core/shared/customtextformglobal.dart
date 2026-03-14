import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Customtextformglobal extends StatefulWidget {
  const Customtextformglobal({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.suffixIcon,
    required this.mycontroller,
    required this.validator,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  final String hintText;
  final String labelText;
  final IconData suffixIcon;
  final TextEditingController mycontroller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextInputType keyboardType;

  @override
  State<Customtextformglobal> createState() => _CustomtextformfieldState();
}

class _CustomtextformfieldState extends State<Customtextformglobal> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.mycontroller,
      validator: widget.validator,
      obscureText: widget.isPassword ? !isPasswordVisible : false,
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(widget.suffixIcon),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              )
            : null,
        hintText: widget.hintText,
        hintStyle: const TextStyle(fontSize: 14),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        label: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(widget.labelText),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: colorApp.primary, width: 2),
        ),
        focusColor: colorApp.primary,
      ),
    );
  }
}
