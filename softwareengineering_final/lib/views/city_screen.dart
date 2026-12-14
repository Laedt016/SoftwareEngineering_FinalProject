import 'package:flutter/material.dart';
import '../models/comparison_model.dart';
import '../presenters/city_presenter.dart';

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
      appBar: AppBar(title: const Text('Categories')),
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

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ElevatedButton(
            // Delegate button press to the Presenter
            onPressed: () => _presenter.onGroupSelected(groupName, itemsInGroup),
            child: Text('$groupName (${itemsInGroup.length})'),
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
            title: Text(item.jobTitle),
            subtitle: Text('Avg Salary: ${item.salaryMedianEst.toStringAsFixed(2)}'),
          );
        },
      ),
    );
  }
}
