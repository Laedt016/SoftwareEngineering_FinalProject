// item_screen.dart
import 'package:flutter/material.dart';
import '../presenters/contracts.dart';
import '../presenters/item_presenter.dart';
import '../models/job.dart'; // Only imported here if you instantiate the repository inside initState; ideally injected via DI.

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> implements ViewContract {
  late PresenterContract _presenter;
  
  bool _isLoading = false;
  String? _errorMessage;
  List<ItemViewData> _items = [];

  @override
  void initState() {
    super.initState();
    // Initialize Presenter (In larger apps, inject this via constructor or get_it)
    _presenter = ItemPresenter(this, ItemRepository()) as PresenterContract;
    _presenter.loadItems();
  }

  @override
  void showLoading() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
  }

  @override
  void hideLoading() {
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void displayItems(List<ItemViewData> items) {
    setState(() {
      _items = items;
    });
  }

  @override
  void showError(String message) {
    setState(() {
      _errorMessage = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CSV Items (MVP)')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)));
    }

    if (_items.isEmpty) {
      return const Center(child: Text('No items found.'));
    }

    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return ListTile(
          title: Text(item.title),
          subtitle: Text(item.subtitle),
        );
      },
    );
  }
}
