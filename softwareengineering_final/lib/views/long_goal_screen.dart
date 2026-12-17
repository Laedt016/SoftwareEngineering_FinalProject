import 'package:flutter/material.dart';

import '../presenters/long_goals_presenter.dart';
import '../widgets/add_fab.dart';
import 'package:intl/intl.dart';
import 'temp_goal_page.dart';

class LongGoalScreen extends StatefulWidget {
  const LongGoalScreen({super.key});

  @override
  State<LongGoalScreen> createState() => _LongGoalScreenState();
}

class _LongGoalScreenState extends State<LongGoalScreen> {
  final LongGoalPresenter _longGoalPresenter = LongGoalPresenter();

  bool _isLoading = true;
  // String? _selectedCourseFilter;
  // String? _newAssignmentCourse;
  // List<String> _courseNames = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _longGoalPresenter.loadLongGoals();
    setState(() {
      _isLoading = false;
      // _courseNames = _coursePresenter.courses.map((c) => c.name).toList();
    });
  }

  void _showAddGoalDialog() {
    String newGoalTitle = '';
  final _titleController = TextEditingController();
  DateTime? _selectedDueDate;
    // _newAssignmentCourse = _courseNames.isNotEmpty ? _courseNames.first : null;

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
    final newLongGoal = _longGoalPresenter.addLongGoal(
      _titleController.text.trim(), 
    _selectedDueDate, // Will be null if skipped
    );
    // Pass newLongGoal back or save to your database/state manager
    Navigator.pop(context, newLongGoal);
  }


    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Long Goal'),

              content: Column(
                mainAxisSize: MainAxisSize.min,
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
                  // const SizedBox(height: 12),
                  // TextField(
                  //   decoration: const InputDecoration(
                  //     hintText: 'Enter goal',
                  //   ),
                  //   onChanged: (value) => newGoalTitle = value,
                  // ),
                  // const SizedBox(height: 12),
                  // ListTile(
                  //   contentPadding: EdgeInsets.zero,
                  //   leading: const Icon(Icons.calendar_today),
                  //   title: Text(
                  //     _selectedDueDate == null
                  //         ? 'Due Date (Optional)'
                  //         : 'Due: ${_selectedDueDate!.month}/${_selectedDueDate!.day}/${_selectedDueDate!.year}',
                  //   ),
                  //   trailing: _selectedDueDate != null
                  //       ? IconButton(
                  //           icon: const Icon(Icons.clear),
                  //           tooltip: 'Remove due date',
                  //           onPressed: () => setState(() => _selectedDueDate = null),
                  //         )
                  //       : null,
                  //   onTap: _pickDueDate,
                  // ),
                  // DropdownButton<String>(
                  //   value: _newAssignmentCourse,
                  //   items: _courseNames.map((name) {
                  //     return DropdownMenuItem(value: name, child: Text(name));
                  //   }).toList(),
                  //   onChanged: (value) =>
                  //       setDialogState(() => _newAssignmentCourse = value),
                  // ),
                ],
              ),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // Centers the buttons horizontally
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    // TextButton(
                    //   onPressed: () async {
                    //     if (newGoalTitle.trim().isNotEmpty) {
                    //       await _longGoalPresenter.addLongGoal(
                    //         newGoalTitle.trim(),
                    //         _selectedDueDate,
                    //       );
                    //       setState(() {});
                    //       Navigator.pop(context); //Close dialog
                    //     }
                    //   },
                    //   child: const Text('Add'),
                    // ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override

  Widget build(BuildContext context) {
    final longGoals = _longGoalPresenter.longGoals;
    
    // final displayedAssignments = _selectedCourseFilter == null
    //     ? longGoals
    //     : longGoals
    //           .where((a) => a.courseName == _selectedCourseFilter)
    //           .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Long Term Goals'),
        actions: [
          // if (_courseNames.isNotEmpty)
          //   DropdownButton<String>(
          //     hint: const Text(
          //       'Filter by course',
          //       style: TextStyle(color: Colors.white),
          //     ),
          //     dropdownColor: Colors.blue[100],
          //     value: _selectedCourseFilter,
          //     onChanged: (value) {
          //       setState(() {
          //         _selectedCourseFilter = value;
          //       });
          //     },
          //     items: [
          //       const DropdownMenuItem<String>(
          //         value: null,
          //         child: Text('All Courses'),
          //       ),
          //       ..._courseNames.map(
          //         (name) => DropdownMenuItem(value: name, child: Text(name)),
          //       ),
          //     ],
          //   ),
        ],
      ),

      body: _isLoading
      
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: longGoals.length,
              itemBuilder: (context, index) {
                final longGoal = longGoals[index];
                final now = DateTime.now();
                final today = DateTime(now.year, now.month, now.day);

                final bool isLate = longGoal.dueDate != null &&
                    !longGoal.isCompleted &&
                    longGoal.dueDate!.isBefore(today);
                // Check if the goal is overdue
                // final bool isLate = longGoal.dueDate != null &&
                //     !longGoal.isCompleted &&
                //     longGoal.dueDate!.isBefore(DateTime.now());

                return CheckboxListTile(
                  title: Text(
                    longGoal.goal,
                    
                    style: TextStyle(
                      // Make title red if late, otherwise use default theme color
                      color: isLate ? Colors.red : null,
                      fontWeight: isLate ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  // Only show subtitle if a due date was set
                  subtitle: longGoal.dueDate != null
                      ? Text(
                          'Due: ${DateFormat('MMM d, yyyy').format(longGoal.dueDate!)}',
                          style: TextStyle(
                            color: isLate ? Colors.red : Colors.grey[600],
                          ),
                        )
                      : null,
                
                  // subtitle: Text('Course: ${longGoal.courseName}'),
                  value: longGoal.isCompleted,
                  onChanged: (_) async {
                    await _longGoalPresenter.toggleCompleted(index);
                    setState(() {});
                  },
                );
              },
            ),
      // floatingActionButton: AddFAB(onPressed: _showAddGoalDialog),
      floatingActionButton: AddFAB(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateGoalScreen()))),
    );
  }
}