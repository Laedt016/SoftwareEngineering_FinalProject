import 'package:flutter/material.dart';
import '../presenters/comparing_presenter.dart';
import '../models/comparing_model.dart';

class ComparisonScreen extends StatefulWidget {
  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen>
    implements ComparisonViewContract {
  late final ComparisonPresenter _presenter;
  List<Product> _displayedProducts = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Initialize Presenter and inject the View (this) and Model
    _presenter = ComparisonPresenter(this, ProductRepository());
    _presenter.loadData();
  }

  // --- Contract Implementations ---
  @override
  void showLoading(bool isLoading) {
    setState(() => _isLoading = isLoading);
  }

  @override
  void updateProductList(List<Product> products) {
    setState(() {
      _errorMessage = null;
      _displayedProducts = products;
    });
  }

  @override
  void showError(String message) {
    setState(() => _errorMessage = message);
  }

  // --- UI Rendering ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Compare Products')),
      body: Column(
        children: [
          // Attribute Comparison Controls
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 8.0,
              children: [
                // ElevatedButton(
                //   onPressed: () =>
                //       _presenter.onAttributeSelected(SortAttribute.companyName),
                //   child: const Text('Sort by Company Name'),
                // ),
                ElevatedButton(
                  onPressed: () =>
                      _presenter.onAttributeSelected(SortAttribute.companyRating),
                  child: const Text('Sort by Company Rating'),
                ),
                // ElevatedButton(
                //   onPressed: () =>
                //       _presenter.onAttributeSelected(SortAttribute.jobTitle),
                //   child: const Text('Sort by Job Title'),
                // ),
                ElevatedButton(
                  onPressed: () =>
                      _presenter.onAttributeSelected(SortAttribute.jobLocation),
                  child: const Text('Sort by Job Location'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      _presenter.onAttributeSelected(SortAttribute.postAge),
                  child: const Text('Sort by Post Age'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      _presenter.onAttributeSelected(SortAttribute.salaryLowEst),
                  child: const Text('Sort by Salary Low Est'),
                ),
                ElevatedButton(
                  onPressed: () =>
                      _presenter.onAttributeSelected(SortAttribute.salaryHighEst),
                  child: const Text('Sort by Salary High Est'),
                ),
              ],
            ),
          ),
          const Divider(),
          // Data Display
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage != null
                    ? Center(child: Text(_errorMessage!))
                    : ListView.builder(
                        itemCount: _displayedProducts.length,
                        itemBuilder: (context, index) {
                          final item = _displayedProducts[index];
                          return ListTile(
                            title: Text(item.jobTitle),
                            subtitle: Text('Rating: ${item.companyRating} ★'),
                            trailing: Text(
                              '\$${item.salaryLowEst.toStringAsFixed(2)} - \$${item.salaryHighEst.toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
