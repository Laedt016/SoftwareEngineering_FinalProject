import 'package:flutter/material.dart';
import '../models/job_model.dart';

class GroupDetailScreen extends StatelessWidget {
  final String listName;
  final List<Job> items;

  const GroupDetailScreen({
    super.key,
    required this.listName,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
          title: Text(item.jobTitle, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Makes boxes full-width
              children: [
                // _buildInfoBox('Company Rating: ${item.companyName}, ★${item.companyRating}', 14),
                // const SizedBox(height: 6), // Space between boxes
                _buildInfoBox(item.companyName, 16, true),
                _buildInfoBox('Company Rating: ${item.companyRating} ★', 14, false),
                _buildInfoBox('Salary: \$${item.salaryLowEst.toStringAsFixed(0)}K - \$${item.salaryHighEst.toStringAsFixed(0)}K', 14, false),
                _buildInfoBox('Posted ${item.postAge} days ago', 14, false),
              ],
            ),
          ),

            // subtitle: Text('Avg Salary: ${item.salaryMedianEst.toStringAsFixed(2)}'),
          );
        },
      );
  }
Widget _buildInfoBox(String text, double fontSize, bool isBold) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text, 
      style: TextStyle(
        color: isBold ? Colors.black87 : null, // Text color
        fontSize: fontSize, 
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal
      )
    ),
  );
}
}