import 'package:flutter/material.dart';
import 'package:souqna/screens/category_screen.dart';
import 'package:souqna/screens/signin_screen.dart';
import '../db/database.dart';
import '../models/user.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> validateAndNavigate(BuildContext context) async {
    String firstName = firstNameController.text.trim();
    String lastName = lastNameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill all required fields',
            style: TextStyle(color: Color.fromARGB(255, 245, 245, 215)),
          ),
        ),
      );
      return;
    }

    if (!email.contains('@') || !email.contains('.com')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a valid email',
            style: TextStyle(color: Color.fromARGB(255, 245, 245, 215)),
          ),
        ),
      );
      return;
    }

    // Create User object
    final user = User(
      name: '$firstName $lastName',
      email: email,
      password: password, // keep password for sign-in check
      address: '',
      phone: '',
    );

    // Insert or update user in DB
    await DBHelper.instance.insertOrUpdateUser(user);

    // Navigate safely to CategoryScreen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => CategoryScreen()),
      (route) => false, // remove all previous screens
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 245, 245, 215),
        appBar: AppBar(
          title: const Text(
            "Welcome",
            style: TextStyle(
                color: Color.fromARGB(255, 245, 245, 215), fontSize: 18),
          ),
          backgroundColor: Colors.brown,
        ),
        body: Padding(
          padding: const EdgeInsets.all(5),
          child: SingleChildScrollView(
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
                      "Create Account",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTextField("First Name", firstNameController),
                    const SizedBox(height: 5),
                    _buildTextField("Last Name", lastNameController),
                    const SizedBox(height: 5),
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
                          backgroundColor: Colors.brown,
                          foregroundColor:
                              const Color.fromARGB(255, 245, 245, 215),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ]),
            )
          ])),
        ));
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool obscure = false}) {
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
