import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/firebase_service.dart';
import '../screens/update_task_screen.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final FirebaseService service = FirebaseService();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      elevation: 3,
      child: ListTile(
         title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration:
            task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),

         subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(task.description),
            if (task.dueDate != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Due: ${task.dueDate!.toLocal().toString().split(' ')[0]}',
                  style: TextStyle(
                    fontSize: 12,
                    color: task.isCompleted
                        ? Colors.grey
                        : Colors.redAccent,
                  ),
                ),
              ),
          ],
        ),

         trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: task.isCompleted,
              onChanged: (value) {
                service.updateTask(
                  Task(
                    id: task.id,
                    title: task.title,
                    description: task.description,
                    isCompleted: value!,
                    dueDate: task.dueDate,
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => service.deleteTask(task.id),
            ),
          ],
        ),

         onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => UpdateTaskScreen(task: task),
            ),
          );
        },
      ),
    );
  }
}
