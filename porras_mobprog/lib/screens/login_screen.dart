import 'package:flutter/material.dart';
import 'package:porras_mobprog/models/user_model.dart';
import 'package:porras_mobprog/services/user_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllers to retrieve text input
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // State to toggle password visibility
  bool _isObscure = true;

  // Loading state to block repeated button presses during API requests
  bool _isLoading = false;

  @override
void dispose() {
  _usernameController.dispose();
  _passwordController.dispose();
  super.dispose();
}

  // Asynchronous validation logic using DummyJSON
  void _handleLogin() async {
  final username = _usernameController.text.trim().toLowerCase();
  final password = _passwordController.text.trim();

    // Validation 1: Check for empty fields
    if (username.isEmpty || password.isEmpty) {
      _showErrorDialog("Username and Password cannot be empty.");
      return;
    }

    // Validation 2: Check password length
    if (password.length < 6) {
      _showErrorDialog("Password must be at least 6 characters long.");
      return;
    }

    // Start background loading animation
    setState(() {
      _isLoading = true;
    });

    try {
      // Execute the actual DummyJSON network request via your UserService
      User? authenticatedUser = await UserService().login(username, password);

      // Stop loading animation once response is processed
      setState(() {
        _isLoading = false;
      });

      if (authenticatedUser != null) {
        // Build readable full name from user model payload
        String profileName = "${authenticatedUser.firstName} ${authenticatedUser.lastName}".trim();
        if (profileName.isEmpty) profileName = authenticatedUser.username;

        // Clear password field for security
        _passwordController.clear();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Welcome, $profileName!")),
          );

          // Route to home dashboard, transferring full dynamic name forward
          Navigator.pushReplacementNamed(
            context, 
            '/home', 
            arguments: {
              'name': profileName,
              'userId': authenticatedUser.id,
              'userImage': authenticatedUser.image,
            },
          );
        }
      } else {
        _showErrorDialog("Invalid username or password. Please try again.");
      }
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog("Connection failed. Check your network connection.");
    }
  }

  // Helper method to show customized alert messages
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Authentication Alert"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Login Page"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Image.asset('assets/images/hellstar.jpeg', height: 200),
              const SizedBox(height: 10),
              const Text(
                "Hello, Welcome to Hellstar",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              // Username Field
              TextFormField(
                controller: _usernameController,
                enabled: !_isLoading, // Block field input when loading
                style: const TextStyle(color: Colors.white),
                cursorColor: const Color(0xFF8B0000),
                decoration: InputDecoration(
                  labelText: "Username",
                  labelStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.person, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF121212),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade900)),
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF8B0000))),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Password Field with Toggle
              TextFormField(
                controller: _passwordController,
                enabled: !_isLoading, // Block field input when loading
                style: const TextStyle(color: Colors.white),
                cursorColor: const Color(0xFF8B0000),
                obscureText: _isObscure,
                decoration: InputDecoration(
                  labelText: "Password",
                  labelStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF121212),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade900)),
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF8B0000))),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscure ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B0000),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade900,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text("Login"),
                ),
              ),
              const SizedBox(height: 15),
              // Register Button
              TextButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        Navigator.pushNamed(context, '/register');
                      },
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                child: const Text("Don't have an account? Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
