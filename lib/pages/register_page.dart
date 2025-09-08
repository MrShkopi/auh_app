import 'package:flutter/material.dart';
import '../Widgets/my_textfield.dart';
import '../auth/auth_service.dart';
import '../Widgets/my_button.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // auth service instance
  final _authService = AuthService();

  // method to sign user in
  void register() async {
    //pepar the data
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();
    // confirming the password
    if (password != confirmPassword) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Password do not match')));
      return;
    }
    // atempt to register
    try {
      await _authService.signUpWithEmailAndPassword(email, password);
      // pop the register page
      if (mounted) {
        Navigator.of(context).pop();
      }
      
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error registering: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Register now " , style: TextStyle(color: Colors.blueGrey ),),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Mytextfiled(
              obscureText: false,
              controller: _emailController,
              label: "eamil",
            ),
            SizedBox(height: 10),
            Mytextfiled(
              obscureText: true,
              controller: _passwordController,
              label: "password",
            ),
            SizedBox(height: 10),
            Mytextfiled(
              obscureText: true,
              controller: _confirmPasswordController,
              label: "confirm Password ",
            ),
            SizedBox(height: 10),
            MyButton1(buttonText: "Register", ontap: register),
          ],
        ),
      ),
    );
  }
}
