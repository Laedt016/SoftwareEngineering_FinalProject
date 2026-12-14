import 'package:flutter/material.dart';
import '../models/comparison_model.dart';
import '../presenters/city_presenter.dart';
import 'package:collection/collection.dart';

class GroupListScreen extends StatefulWidget {
  const GroupListScreen({super.key});

  @override
  State<GroupListScreen> createState() => _GroupListScreenState();
}

class _GroupListScreenState extends State<GroupListScreen>
    implements GroupViewContract {
  late GroupPresenterContract _presenter;
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, List<ProductItem>> _groupedItems = {};

  @override
  void initState() {
    super.initState();
    // Initialize Presenter (In production, inject this via a locator/factory)
    _presenter = GroupPresenter(this, ProductRepository());
    _presenter.loadAndGroupItems();
  }

  // --- GroupViewContract Methods ---

  @override
  void showLoading() => setState(() => _isLoading = true);

  @override
  void hideLoading() => setState(() => _isLoading = false);

  @override
  void showError(String message) => setState(() => _errorMessage = message);

  @override
  void showGroups(Map<String, List<ProductItem>> groupedItems) {
    setState(() {
      _groupedItems = groupedItems;
      _errorMessage = null;
    });
  }

  @override
  void navigateToDetail(String groupName, List<ProductItem> items) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GroupDetailScreen(
          groupName: groupName,
          items: items,
        ),
      ),
    );
  }

  // --- UI Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Average Salary by City')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!));
    }

    final groupKeys = _groupedItems.keys.toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: groupKeys.length,
      itemBuilder: (context, index) {
        final groupName = groupKeys[index];
        final itemsInGroup = _groupedItems[groupName]!;
        final double avgSalary = itemsInGroup.isEmpty
            ? 0.0 
            : itemsInGroup.map((p) => p.salaryMedianEst).average;

        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: ElevatedButton(
            onPressed: () => _presenter.onGroupSelected(groupName, itemsInGroup),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              // Optional: ensure the button takes up the full available width
              minimumSize: const Size(double.infinity, 48), 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6), // Rounded corners
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(groupName), // Left side (in LTR)
                Text('${avgSalary.toStringAsFixed(0)}K')
              ],
            ),
            // child: Text('$groupName (${itemsInGroup.length})'),
            // Delegate button press to the Presenter
          ),
        );
      },
    );
  }
}

// --- Second Screen: Displays Objects in the Selected Group ---

class GroupDetailScreen extends StatelessWidget {
  final String groupName;
  final List<ProductItem> items;

  const GroupDetailScreen({
    super.key,
    required this.groupName,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(groupName)),
      body: ListView.builder(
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
      ),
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
