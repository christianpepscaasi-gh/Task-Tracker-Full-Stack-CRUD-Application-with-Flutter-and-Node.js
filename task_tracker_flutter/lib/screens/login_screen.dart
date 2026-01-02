import 'package:flutter/material.dart';
import 'user_list_screen.dart';
import 'admin_dashboard.dart'; // Ensure this file exists for navigation

// Convert to a StatefulWidget to manage state (text input, error message)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Define the necessary variables and controllers
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = "";

  // 2. Define the login logic
  void _handleLogin() {
    const String correctPassword =
        "adminpassword123"; // Replace with actual validation logic (e.g., API call)

    if (_passwordController.text == correctPassword) {
      // Clear error message
      setState(() {
        _errorMessage = "";
      });

      // Navigate to the dashboard or user list screen upon success
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AdminDashboard(),
        ), // Navigate to admin dashboard
        // If you prefer to navigate to the UserListScreen directly:
        // MaterialPageRoute(builder: (context) => const UserListScreen()),
      );
    } else {
      // Set error message and rebuild the UI
      setState(() {
        _errorMessage = "Invalid password";
      });
    }
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is removed from the tree
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Center(
        child: Card(
          color: const Color(0xFFFFF6E5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: 320,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Admin Login",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    // 3. Use the defined controller
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: "Password"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    // 4. Reference the defined login function
                    onPressed: _handleLogin,
                    child: const Text("Enter"),
                  ),
                  // 5. Check the defined error variable
                  if (_errorMessage.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        _errorMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
