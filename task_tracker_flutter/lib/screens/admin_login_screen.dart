import 'package:flutter/material.dart';
import 'admin_dashboard.dart'; // Make sure this import is correct

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final ctrl = TextEditingController();
  String error = "";

  void login() {
    if (ctrl.text == "admin123") {
      // Clear error message on success
      setState(() => error = "");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboard()),
      );
    } else {
      setState(() => error = "Wrong password");
    }
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Login")),
      // Wrap the entire body content in a Center widget
      body: Center(
        // Wrap the contents in a Card for the desired visual style
        child: Card(
          // Optional: Add some styling to the card
          elevation: 8.0,
          margin: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              // Constrain the width of the card for a typical login form look
              width: 350,
              // Use a Column inside a SingleChildScrollView if content might overflow
              child: Column(
                // Make the column take minimum space so it centers naturally within the card
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Admin Portal",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: ctrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                      border:
                          OutlineInputBorder(), // Add border for a cleaner look
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    // Wrap button in SizedBox to make it stretch
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: login,
                      child: const Text("Enter"),
                    ),
                  ),
                  if (error.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        error,
                        style: const TextStyle(
                          color: Colors.red,
                          fontStyle: FontStyle.italic,
                        ),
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
