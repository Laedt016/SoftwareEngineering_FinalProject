import 'package:flutter/material.dart';

class Goal {
  final String title;
  final DateTime? dueDate; // Nullable makes it optional

  Goal({required this.title, this.dueDate});
}


class CreateGoalScreen extends StatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  State<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends State<CreateGoalScreen> {
  final _titleController = TextEditingController();
  DateTime? _selectedDueDate;

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? now,
      firstDate: now, // Prevents picking past dates
      lastDate: DateTime(now.year + 10),
    );

    if (picked != null) {
      setState(() {
        _selectedDueDate = picked;
      });
    }
  }

  void _saveGoal() {
    final newGoal = Goal(
      title: _titleController.text.trim(),
      dueDate: _selectedDueDate, // Will be null if skipped
    );
    // Pass newGoal back or save to your database/state manager
    Navigator.pop(context, newGoal);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Goal')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Goal Title'),
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today),
              title: Text(
                _selectedDueDate == null
                    ? 'Due Date (Optional)'
                    : 'Due: ${_selectedDueDate!.month}/${_selectedDueDate!.day}/${_selectedDueDate!.year}',
              ),
              trailing: _selectedDueDate != null
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: 'Remove due date',
                      onPressed: () => setState(() => _selectedDueDate = null),
                    )
                  : null,
              onTap: _pickDueDate,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _saveGoal,
              child: const Text('Create Goal'),
            ),
          ],
        ),
      ),
    );
  }
}
