// view/comparison_screen.dart
import 'package:flutter/material.dart';
import '../presenters/comparison_presenter.dart';
// Note: Repository is injected or instantiated at app root; View does not use Model classes.

class ComparisonScreen extends StatefulWidget {

  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen>
    implements ComparisonViewContract {
  late final ComparisonPresenter _presenter;

  bool _isLoading = true;
  String? _errorMessage;
  List<ItemDisplayData> _allItems = [];
  List<ItemDisplayData> _selectedItems = [];

  @override
  void initState() {
    super.initState();
    _presenter = ComparisonPresenter(this,);
    _presenter.loadData();
  }

  // --- Contract Implementations ---
  @override
  void showLoading() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
  }

  @override
  void updateItems(List<ItemDisplayData> all, List<ItemDisplayData> selected) {
    setState(() {
      _isLoading = false;
      _allItems = all;
      _selectedItems = selected;
    });
  }

  @override
  void showError(String message) {
    setState(() {
      _isLoading = false;
      _errorMessage = message;
    });
  }

  // --- UI Rendering ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare Items')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_errorMessage != null) return Center(child: Text(_errorMessage!));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.all(12.0),
          child: Text('Select up to 3 items to compare:', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        // Horizontal Chip Selector
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: _allItems.map((item) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilterChip(
                  label: Text(item.title),
                  selected: item.isSelected,
                  onSelected: (_) => _presenter.toggleSelection(item.id),
                ),
              );
            }).toList(),
          ),
        ),
        const Divider(height: 24),
        // Side-by-Side Comparison Table
        Expanded(
          child: _selectedItems.isEmpty
              ? const Center(child: Text('Tap items above to compare them.'))
              : _buildComparisonTable(),
        ),
      ],
    );
  }

  Widget _buildComparisonTable() {
    final attributeKeys = _selectedItems.first.attributes.keys.toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          const DataColumn(label: Text('Feature', style: TextStyle(fontWeight: FontWeight.bold))),
          ..._selectedItems.map((item) => DataColumn(
                label: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              )),
        ],
        rows: attributeKeys.map((key) {
          return DataRow(
            cells: [
              DataCell(Text(key)),
              ..._selectedItems.map((item) => DataCell(Text(item.attributes[key] ?? '-'))),
            ],
          );
        }).toList(),
      ),
    );
  }
}
