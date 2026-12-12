import 'package:flutter/material.dart';
import '../presenters/item_presenter.dart';

class ItemSearchScreen extends StatefulWidget {
  const ItemSearchScreen({super.key});

  @override
  State<ItemSearchScreen> createState() => _ItemSearchScreenState();
}

class _ItemSearchScreenState extends State<ItemSearchScreen> implements ItemSearchView {
  late final ItemSearchPresenter _presenter;
  List<Map<String, String>> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _presenter = ItemSearchPresenter(this);
    _presenter.initialize();
  }

  // --- ItemSearchView Contract Implementations ---

  @override
  void showLoading() => setState(() => _isLoading = true);

  @override
  void hideLoading() => setState(() => _isLoading = false);

  @override
  void updateResults(List<Map<String, String>> displayItems) {
    setState(() {
      _errorMessage = null;
      _items = displayItems;
    });
  }

  @override
  void showError(String message) => setState(() => _errorMessage = message);

  // --- UI Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CSV Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _presenter.onSearchQueryChanged(value),
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_errorMessage != null) return Center(child: Text(_errorMessage!));
    if (_items.isEmpty) return const Center(child: Text('No matching items found.'));

    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return ListTile(
          title: Text(item['title'] ?? ''),
          subtitle: Text(item['subtitle'] ?? ''),
        );
      },
    );
  }
}
