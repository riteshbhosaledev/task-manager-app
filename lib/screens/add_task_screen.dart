import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import '../services/firestore_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();

  bool isLoading = false;

  addTask() async {

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        dateController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    await FirestoreService().addTask({
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'date': dateController.text.trim(),
      'isCompleted': false,
    });

    setState(() {
      isLoading = false;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Task"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            CustomTextField(
              hint: "Task Title",
              icon: Icons.task,
              controller: titleController,
            ),

            const SizedBox(height: 20),

            CustomTextField(
              hint: "Description",
              icon: Icons.description,
              controller: descriptionController,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: dateController,
              readOnly: true,

              decoration: InputDecoration(
                hintText: "Select Date",

                prefixIcon: const Icon(Icons.calendar_month),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),

              onTap: () async {

                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                  initialDate: DateTime.now(),
                );

                if (pickedDate != null) {

                  dateController.text =
                      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                }
              },
            ),

            const SizedBox(height: 30),

            isLoading
                ? const CircularProgressIndicator()
                : CustomButton(
                    text: "Save Task",
                    onTap: addTask,
                  ),
          ],
        ),
      ),
    );
  }
}