import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

class Item {
  final String companyName;
  final double companyRating;
  final String jobTitle;
  final String jobLocation;
  final int postAge; // Days since the job was posted or upated
  final double salaryLowEst;
  final double salaryHighEst;
  final String estimateSource;

  Item({
    required this.companyName,
    required this.companyRating,
    required this.jobTitle,
    required this.jobLocation,
    required this.postAge,
    required this.salaryLowEst,
    required this.salaryHighEst,
    required this.estimateSource,
  });
}

class ItemRepository {
  List<Item> _allItems = [];

  Future<void> loadCsvData(String assetPath) async {
    final rawData = await rootBundle.loadString(assetPath);
   List<List<dynamic>> listData = csv.decode(rawData);

    // Skip header row (index 0) and map to objects
    _allItems = listData.skip(1).map((row) {
      return Item(
        companyName: row[0].toString(),
        companyRating: double.parse(row[1].toString()),
        jobTitle: row[2].toString(),
        jobLocation: row[3].toString(),
        postAge: int.parse(row[4].toString()),
        salaryLowEst: double.parse(row[5].toString()),
        salaryHighEst: double.parse(row[6].toString()),
        estimateSource: row[7].toString(),
      );
    }).toList();
  }

  List<Item> searchItems(String query) {
    if (query.isEmpty) return _allItems;
    
    final lowerQuery = query.toLowerCase();
    return _allItems.where((item) {
      return item.jobTitle.toLowerCase().contains(lowerQuery) ||
             item.companyName.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
