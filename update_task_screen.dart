import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/firebase_service.dart';

class UpdateTaskScreen extends StatefulWidget {
  final Task task;
  const UpdateTaskScreen({super.key, required this.task});

  @override
  State<UpdateTaskScreen> createState() => _UpdateTaskScreenState();
}

class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
  late TextEditingController titleController;
  late TextEditingController descController;
  late bool isCompleted;
  DateTime? dueDate;

  final FirebaseService service = FirebaseService();

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descController = TextEditingController(text: widget.task.description);
    isCompleted = widget.task.isCompleted;
    dueDate = widget.task.dueDate;
  }

  void updateTask() {
    service.updateTask(
      Task(
        id: widget.task.id,
        title: titleController.text,
        description: descController.text,
        isCompleted: isCompleted,
        dueDate: dueDate,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 10),

            CheckboxListTile(
              title: const Text('Completed'),
              value: isCompleted,
              onChanged: (value) {
                setState(() {
                  isCompleted = value!;
                });
              },
            ),

             ElevatedButton(
              onPressed: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: dueDate ?? DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  setState(() {
                    dueDate = picked;
                  });
                }
              },
              child: Text(
                dueDate == null
                    ? 'Select Due Date'
                    : 'Due: ${dueDate!.toLocal().toString().split(' ')[0]}',
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateTask,
              child: const Text('Update Task'),
            ),
          ],
        ),
      ),
    );
  }
}
