import 'package:flutter/material.dart';

class Mytextfiled extends StatelessWidget {
  final bool obscureText;
  
  final TextEditingController controller;
  final String label;
  const Mytextfiled({
    super.key,
  
    required this.obscureText,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        decoration: InputDecoration(
          label: Text(label),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.deepPurple),
            borderRadius: BorderRadius.circular(12),
          ),
          fillColor: Colors.grey[250],
          filled: true,
          
          hintStyle: TextStyle(color: Colors.grey[700] , fontSize: 14)
        ),
        controller: controller,
        obscureText: obscureText,
        
      ),
    );
  }
}
