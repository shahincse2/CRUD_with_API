import 'package:flutter/material.dart';

class BuildTextField extends StatefulWidget {
  const BuildTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.errorText,
    required this.controller,
    required this.keyboardType,
  });

  final String hintText;
  final String labelText;
  final String errorText;
  final TextEditingController controller;
  final TextInputType keyboardType;


  @override
  State<BuildTextField> createState() => _BuildTextFieldState();
}

class _BuildTextFieldState extends State<BuildTextField> {
  final TextEditingController _nameTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextFormField(
        controller: _nameTEController,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return widget.errorText;
          }
          return null;
        },
        keyboardType: widget.keyboardType,
        cursorColor: Color(0xffE6733A),
        style: TextStyle(color: Color(0xffE6733A)),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(color: Colors.grey),
          labelText: widget.labelText,
          labelStyle: TextStyle(color: Color(0xffE6733A)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xffE6733A), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xffE6733A), width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
        ),
      ),
    );
  }
}
