import 'package:flutter/material.dart';
import 'package:souqna/screens/category_screen.dart';
import '../db/database.dart';
import '../models/user.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> validateAndNavigate(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showError(context, 'Email and password are required');
      return;
    }

    if (!email.contains('@')) {
      _showError(context, 'Invalid email format');
      return;
    }

    final User? user = await DBHelper.instance.getUserByEmail(email);

    if (user == null) {
      _showError(context, 'No account found with this email');
      return;
    }

    if (user.password != password) {
      _showError(context, 'Incorrect password');
      return;
    }

    // ✅ SIGN IN SUCCESS
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => CategoryScreen()),
      (route) => false,
    );
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: const TextStyle(
            color: Color.fromARGB(255, 245, 245, 215),
          ),
        ),
        backgroundColor: Colors.brown,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 245, 245, 215),
        appBar: AppBar(
          title: const Text(
            "Hello Again!",
            style: TextStyle(
                color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
          ),
          backgroundColor: Colors.brown,
        ),
        body: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/Images/logo1.png',
                    ),
                    Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField("Email", emailController),
                    const SizedBox(height: 5),
                    _buildTextField("Password", passwordController,
                        obscure: true),
                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => validateAndNavigate(context),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(250, 35),
                          backgroundColor:
                              const Color.fromARGB(255, 83, 38, 21),
                          foregroundColor:
                              const Color.fromARGB(255, 245, 245, 215),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Sign In",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ])));
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return SizedBox(
      width: 320,
      height: 35,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(
          color: Colors.brown,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            fontStyle: FontStyle.italic,
            color: Colors.brown,
          ),
          border: const OutlineInputBorder(),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.brown, width: 3),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.brown, width: 3),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }
}
