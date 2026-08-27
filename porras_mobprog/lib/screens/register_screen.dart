import 'package:flutter/material.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_dialogs.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final mobile = _mobileController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        mobile.isEmpty ||
        username.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      CustomDialogs.showErrorDialog(context, "All fields are required.");
      return;
    }

    if (mobile.length != 10 || int.tryParse(mobile) == null) {
      CustomDialogs.showErrorDialog(context, "Mobile number must be exactly 10 digits.");
      return;
    }

    if (password.length < 6) {
      CustomDialogs.showErrorDialog(context, "Password must be at least 6 characters.");
      return;
    }

    if (password != confirmPassword) {
      CustomDialogs.showErrorDialog(context, "Passwords do not match.");
      return;
    }

    // Proceed with registration logic (e.g., API call)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registration Successful!")),
    );
    
    // Navigate back to login
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/hellstar.jpeg', height: 200),
              const SizedBox(height: 20),
              const Text(
                "Hello, Welcome to Hellstar",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              CustomTextFormField(
                controller: _firstNameController,
                labelText: "First Name",
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: 15),
              CustomTextFormField(
                controller: _lastNameController,
                labelText: "Last Name",
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 15),
              CustomTextFormField(
                controller: _mobileController,
                labelText: "Mobile Number",
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                maxLength: 10,
              ),
              const SizedBox(height: 15),
              CustomTextFormField(
                controller: _usernameController,
                labelText: "Username",
                prefixIcon: Icons.account_circle,
              ),
              const SizedBox(height: 15),
              CustomTextFormField(
                controller: _passwordController,
                labelText: "Password",
                prefixIcon: Icons.lock,
                isPassword: true,
              ),
              const SizedBox(height: 15),
              CustomTextFormField(
                controller: _confirmPasswordController,
                labelText: "Confirm Password",
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 30),
              CustomInkWellButton(
                onTap: _handleRegister,
                text: "Register",
                backgroundColor: const Color(0xFF8B0000),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                child: const Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}