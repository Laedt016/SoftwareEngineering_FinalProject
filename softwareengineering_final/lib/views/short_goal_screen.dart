import 'package:flutter/material.dart';

import '../presenters/short_goal_presenter.dart';
import '../widgets/add_fab.dart';

class ShortGoalScreen extends StatefulWidget {
  const ShortGoalScreen({super.key});

  @override
  State<ShortGoalScreen> createState() => _ShortGoalScreenState();
}

class _ShortGoalScreenState extends State<ShortGoalScreen> {
  final ShortGoalPresenter _shortGoalPresenter = ShortGoalPresenter();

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
    await _shortGoalPresenter.loadShortGoals();
    setState(() {
      _isLoading = false;
      // _courseNames = _coursePresenter.courses.map((c) => c.name).toList();
    });
  }

  void _showAddGoalDialog() {
    String newGoalTitle = '';
    // _newAssignmentCourse = _courseNames.isNotEmpty ? _courseNames.first : null;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Short Goal'),

              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Enter goal',
                    ),
                    onChanged: (value) => newGoalTitle = value,
                  ),
                  const SizedBox(height: 12),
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
                    TextButton(
                      onPressed: () async {
                        if (newGoalTitle.trim().isNotEmpty) {
                          await _shortGoalPresenter.addShortGoal(
                            newGoalTitle.trim(),
                          );
                          setState(() {});
                          Navigator.pop(context); //Close dialog
                        }
                      },
                      child: const Text('Add'),
                    ),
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
    final shortGoals = _shortGoalPresenter.shortGoals;
    // final displayedAssignments = _selectedCourseFilter == null
    //     ? shortGoals
    //     : shortGoals
    //           .where((a) => a.courseName == _selectedCourseFilter)
    //           .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Short Term Goals'),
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
              itemCount: shortGoals.length,
              itemBuilder: (context, index) {
                final shortGoal = shortGoals[index];
                return CheckboxListTile(
                  title: Text(
                    shortGoal.goal,
                    style: TextStyle(
                      decoration: shortGoal.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                      color: shortGoal.isCompleted ? Colors.grey : Colors.black, // Optional: dim text when checked
                    ),
                  ),
                  // subtitle: Text('Course: ${shortGoal.courseName}'),
                  value: shortGoal.isCompleted,
                  onChanged: (_) async {
                    await _shortGoalPresenter.toggleCompleted(index);
                    setState(() {});
                  },
                );
              },
            ),
      floatingActionButton: AddFAB(onPressed: _showAddGoalDialog),
    );
  }
}