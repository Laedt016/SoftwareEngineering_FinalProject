// import 'package:flutter/material.dart';

// import '../presenters/assignment_presenter.dart';
// import '../presenters/course_presenter.dart';
// import '../widgets/add_fab.dart';

// import 'package:flutter/services.dart' show rootBundle;
// import 'package:csv/csv.dart';
// import '../models/job.dart';





// class SearchSection extends StatelessWidget {
//   const SearchSection({super.key, required this.name, required this.location});

//   final String name;
//   final String location;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(32),
//       child: Row(
//         children: [
//           Expanded(
//             /*1*/
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /*2*/
//                 Padding(
//                   padding: const EdgeInsets.only(bottom: 8),
//                   child: Text(
//                     name,
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                 ),
//                 Text(location, style: TextStyle(color: Colors.grey[500])),
//               ],
//             ),
//           ),
//           /*3*/
//           Icon(Icons.star, color: Colors.red[500]),
//           const Text('41'),
//         ],
//       ),
//     );
//   }
// }





// class AssignmentListScreen extends StatefulWidget {
//   const AssignmentListScreen({super.key});

//   @override
//   State<AssignmentListScreen> createState() => _AssignmentListScreenState();
// }

// class _AssignmentListScreenState extends State<AssignmentListScreen> {


//   late Future<List<Job>> _jobFuture;

//   @override
//   void initState() {
//     super.initState();
//     _jobFuture = _loadCsvData();
//   }

//   Future<List<Job>> _loadCsvData() async {
//     // 1. Load the raw string from assets
//     final rawData = await rootBundle.loadString('assets/salaries.csv');
    
//     // 2. Parse the CSV string into a list of rows
//     // Note: eol: '\n' ensures cross-platform line-ending compatibility
//     List<List<dynamic>> listData = csv.decode(rawData);

//     // 3. Skip the header row (index 0) and map the rest to Person objects
//     return listData.skip(1).map((row) => Job.fetchJobs_fromCsv(row)).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('CSV Data List')),
//       body: FutureBuilder<List<Job>>(
//         future: _jobFuture,
//         builder: (context, snapshot) {
//           // Loading state
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
          
//           // Error state
//           if (snapshot.hasError) {
//             return Center(child: Text('Error loading CSV: ${snapshot.error}'));
//           }

//           // Empty state
//           final jobs = snapshot.data ?? [];
//           if (jobs.isEmpty) {
//             return const Center(child: Text('No data found.'));
//           }

//           // Success state: Render the list
//           return ListView.builder(
//             itemCount: jobs.length,
//             itemBuilder: (context, index) {
//               final job = jobs[index];
//               return ListTile(
//                 leading: CircleAvatar(child: Text(job.jobTitle[0])),
//                 title: Text(job.jobTitle),
//                 subtitle: Text(job.companyName),
//                 trailing: Text('${job.companyRating}'),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
// //   final AssignmentPresenter _assignmentPresenter = AssignmentPresenter();
// //   final CoursePresenter _coursePresenter = CoursePresenter();

// //   bool _isLoading = true;
// //   String? _selectedCourseFilter;
// //   String? _newAssignmentCourse;
// //   final List<String> searchByOptions = ["Title", "Creator"];
// //   final List<String> sortByOptions = ["Rating", "Alphabetical", "Posted Date"];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadData();
// //   }

// //   Future<void> _loadData() async {
// //     await _coursePresenter.loadCourses();
// //     await _assignmentPresenter.loadAssignment();
// //     setState(() {
// //       _isLoading = false;
// //     });
// //   }

// //   void _showAddAssignmentDialog() {
// //     String newAssignmentTitle = '';
// //     _newAssignmentCourse = searchByOptions.isNotEmpty ? searchByOptions.first : null;

// //     showDialog(
// //       context: context,
// //       builder: (BuildContext dialogContext) {
// //         return StatefulBuilder(
// //           builder: (context, setDialogState) {
// //             return AlertDialog(
// //               title: const Text('Add Assignment'),

// //               content: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   TextField(
// //                     decoration: const InputDecoration(
// //                       hintText: 'Enter assignment title',
// //                     ),
// //                     onChanged: (value) => newAssignmentTitle = value,
// //                   ),
// //                   const SizedBox(height: 12),
// //                   DropdownButton<String>(
// //                     value: _newAssignmentCourse,
// //                     items: searchByOptions.map((name) {
// //                       return DropdownMenuItem(value: name, child: Text(name));
// //                     }).toList(),
// //                     onChanged: (value) =>
// //                         setDialogState(() => _newAssignmentCourse = value),
// //                   ),
// //                 ],
// //               ),
// //               actions: [
// //                 TextButton(
// //                   onPressed: () => Navigator.pop(context),
// //                   child: const Text('Cancel'),
// //                 ),
// //                 TextButton(
// //                   onPressed: () async {
// //                     if (newAssignmentTitle.trim().isNotEmpty &&
// //                         _newAssignmentCourse != null) {
// //                       await _assignmentPresenter.addAssignment(
// //                         newAssignmentTitle.trim(),
// //                         _newAssignmentCourse!,
// //                       );
// //                       setState(() {});
// //                       Navigator.pop(context); //Close dialog
// //                     }
// //                   },
// //                   child: const Text('Add'),
// //                 ),
// //               ],
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final assignments = _assignmentPresenter.assignments;
// //     final displayedAssignments = _selectedCourseFilter == null
// //         ? assignments
// //         : assignments
// //               .where((a) => a.courseName == _selectedCourseFilter)
// //               .toList();

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Assignments'),
// //         actions: [
// //           if (searchByOptions.isNotEmpty)
// //             DropdownButton<String>(
// //               hint: const Text(
// //                 'Filter by course',
// //                 style: TextStyle(color: Colors.white),
// //               ),
// //               dropdownColor: Colors.blue[100],
// //               value: _selectedCourseFilter,
// //               onChanged: (value) {
// //                 setState(() {
// //                   _selectedCourseFilter = value;
// //                 });
// //               },
// //               items: [
// //                 const DropdownMenuItem<String>(
// //                   value: null,
// //                   child: Text('All Courses'),
// //                 ),
// //                 ...searchByOptions.map(
// //                   (name) => DropdownMenuItem(value: name, child: Text(name)),
// //                 ),
// //               ],
// //             ),
// //         ],
// //       ),

// //       body: _isLoading
// //           ? const Center(child: CircularProgressIndicator())
// //           : ListView.builder(
// //               itemCount: displayedAssignments.length,
// //               itemBuilder: (context, index) {
// //                 final assignment = displayedAssignments[index];
// //                 return CheckboxListTile(
// //                   title: Text(assignment.title),
// //                   subtitle: Text('Course: ${assignment.courseName}'),
// //                   value: assignment.isCompleted,
// //                   onChanged: (_) async {
// //                     await _assignmentPresenter.toggleCompleted(index);
// //                     setState(() {});
// //                   },
// //                 );
// //               },
// //             ),
// //       floatingActionButton: AddFAB(onPressed: _showAddAssignmentDialog),
// //     );
// //   }
// // }


