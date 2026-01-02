import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class TaskFormScreen extends StatefulWidget {
  final String userId;
  final Task? task;

  const TaskFormScreen({super.key, required this.userId, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final _formKey =
      GlobalKey<FormState>(); // Added GlobalKey for form validation

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      titleCtrl.text = widget.task!.title;
      descCtrl.text = widget.task!.description;
    }
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  void save() async {
    // Basic validation check
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final body = {
      "title": titleCtrl.text.trim(),
      "description": descCtrl.text.trim(),
      "userId": widget.userId,
    };

    if (widget.task == null) {
      await ApiService.createTask(body);
    } else {
      await ApiService.updateTask(widget.task!.id, body);
    }

    // Pass 'true' back to the previous screen to indicate a successful save/update
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? "Add Task" : "Edit Task"),
      ),
      // Use a Center widget to align the card in the middle of the screen
      body: Center(
        // Constrain the width on large screens (e.g. web/desktop)
        child: SizedBox(
          width: 500, // Max width of the form card
          // Wrap content in a Card with the specific background color
          child: Card(
            color: const Color(0xFFFFF6E5), // Creamy background color
            elevation: 4.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            // Add padding inside the card
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              // Use SingleChildScrollView to prevent overflow if the keyboard appears
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey, // Attach the form key
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min, // Take minimum space vertically
                    children: [
                      TextFormField(
                        controller: titleCtrl,
                        decoration: const InputDecoration(
                          labelText: "Title",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: descCtrl,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: "Description",
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a description';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width:
                            double.infinity, // Make button full width of card
                        child: ElevatedButton(
                          onPressed: save,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text("Save"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
