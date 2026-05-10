import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_manager_app/services/quote_service.dart';
import '../widgets/task_tile.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';

import 'add_task_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> _quoteFuture;

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  void _loadQuote() {
    setState(() {
      _quoteFuture = QuoteService().fetchQuote();
    });
  }

  logout(BuildContext context) async {
    await AuthService().logout();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Task Manager",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.deepPurple,
          elevation: 4,
          actions: [
            IconButton(
              onPressed: () => logout(context),
              icon: const Icon(Icons.logout),
              tooltip: "Logout",
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: Colors.deepPurple,
          icon: const Icon(Icons.add),
          label: const Text("Add Task"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddTaskScreen(),
              ),
            );
          },
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // QUOTE CARD
                FutureBuilder<Map<String, dynamic>>(
                  future: _quoteFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.deepPurple, Colors.purple],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    }

                    final data = snapshot.data;

                    if (data == null ||
                        !data.containsKey('content') ||
                        !data.containsKey('author')) {
                      return Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.red.shade300,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "Could not load quote. Please retry.",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    }

                    return Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.deepPurple, Colors.purple],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Motivational Quote ✨",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _loadQuote,
                                  icon: const Icon(
                                    Icons.refresh,
                                    color: Colors.white70,
                                  ),
                                  tooltip: "Refresh Quote",
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Text(
                              data['content'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "- ${data['author']}",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 25),

                // TASK LIST
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirestoreService().getTasks(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(
                          child: Text(
                            "No Tasks Yet",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (context, index) {
                          var task = snapshot.data!.docs[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: TaskTile(
                              title: task['title'],
                              description: task['description'],
                              date: task['date'],
                              completed: task['isCompleted'],

                              // DELETE
                              onDelete: () async {
                                await FirestoreService().deleteTask(task.id);
                              },

                              // EDIT
                              onEdit: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    TextEditingController titleController =
                                        TextEditingController(
                                      text: task['title'],
                                    );

                                    TextEditingController descController =
                                        TextEditingController(
                                      text: task['description'],
                                    );

                                    return AlertDialog(
                                      title: const Text("Edit Task"),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TextField(
                                            controller: titleController,
                                            decoration: const InputDecoration(
                                              hintText: "Title",
                                            ),
                                          ),
                                          TextField(
                                            controller: descController,
                                            decoration: const InputDecoration(
                                              hintText: "Description",
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () async {
                                            await FirestoreService().updateTask(
                                              task.id,
                                              {
                                                'title': titleController.text,
                                                'description':
                                                    descController.text,
                                              },
                                            );

                                            Navigator.pop(context);
                                          },
                                          child: const Text("Update"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },

                              // MARK COMPLETE
                              onChanged: (value) async {
                                await FirestoreService().updateTask(
                                  task.id,
                                  {
                                    'isCompleted': value,
                                  },
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
