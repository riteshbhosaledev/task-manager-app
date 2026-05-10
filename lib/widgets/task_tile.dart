import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {

  final String title;
  final String description;
  final String date;
  final bool completed;

  final VoidCallback onDelete;
  final VoidCallback onEdit;

  final Function(bool?) onChanged;

  const TaskTile({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.completed,
    required this.onDelete,
    required this.onEdit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          Checkbox(
            value: completed,
            onChanged: onChanged,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,

                    decoration: completed
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  date,

                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit),
          ),

          IconButton(
            onPressed: onDelete,
            icon: const Icon(
              Icons.delete,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}