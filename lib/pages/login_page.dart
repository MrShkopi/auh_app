import 'package:auh_app/pages/register_page.dart';
import 'package:flutter/material.dart';
import '../Widgets/my_textfield.dart';
import '../Widgets/my_button.dart';
import '../Widgets/text_dvider.dart';
import '../auth/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailControler = TextEditingController();
  final TextEditingController _passwordControler = TextEditingController();
  // auth service instance
  final _authService = AuthService();

  // method to sign user in
  void signIn() async {
    final String email = _emailControler.text.trim();
    final String password = _passwordControler.text.trim();
    // method to attempt to sign in
    if (email == null ||
        email.isEmpty ||
        password == null ||
        password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    try {
      await _authService.signInWithEmailAndPassword(email, password);
      // Navigate to the next page or show success message
    } catch (e) {
      // Handle sign-in error (e.g., show error message)
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error signing in: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),

            //logo pic here
            Image.asset('asstes/icons/omar.png', height: 100, width: 100),
            SizedBox(height: 20),

            //wlecome back
            Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 10),

            //email text field
            Mytextfiled(
              label: "Email",

              obscureText: false,
              controller: _emailControler,
            ),
            SizedBox(height: 10),

            //password text field
            Mytextfiled(
              label: "Password",

              obscureText: true,
              controller: _passwordControler,
            ),
            SizedBox(height: 10),
            //forgot password ?
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account ? ",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  GestureDetector(
                    child: Text(
                      "register here ",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            //login button
            MyButton1(buttonText: "sign in", ontap: signIn),
            SizedBox(height: 30),

            //continue with google / apple button
            MyTextDvider(text: "Or continue with ", color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
