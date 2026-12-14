import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  PasswordField({
    super.key,
    required this.passwordController,
    required this.obscurePassword,
  });

  final TextEditingController passwordController;
  late bool obscurePassword;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  @override
  Widget build(BuildContext context) {
    const primaryPurple = Color(0xFF5442F5);
    return TextFormField(
      controller: widget.passwordController,
      obscureText: widget.obscurePassword,
      decoration: InputDecoration(
        hintText: 'Password',
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 15),
        prefixIcon: const Icon(
          Icons.lock_outline_rounded,
          color: Color(0xFF6B7280),
          size: 21,
        ),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              widget.obscurePassword = !widget.obscurePassword;
            });
          },
          icon: Icon(
            widget.obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryPurple, width: 1.5),
        ),
      ),
    );
  }
}
