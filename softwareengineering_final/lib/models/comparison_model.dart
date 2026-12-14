import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';


class ProductItem {
  final String companyName;
  final double companyRating;
  final String jobTitle;
  final String jobLocation;
  final int postAge; // Days since the job was posted or upated
  final double salaryLowEst;
  final double salaryHighEst;
  final String estimateSource;

  ProductItem({
    required this.companyName,
    required this.companyRating,
    required this.jobTitle,
    required this.jobLocation,
    required this.postAge,
    required this.salaryLowEst,
    required this.salaryHighEst,
    required this.estimateSource,
  });

  // Calculated attribute (Getter)
  double get salaryMedianEst => (salaryLowEst + salaryHighEst) / 2;


  factory ProductItem.fromCsvRow(List<dynamic> row) {
    return ProductItem(
      companyName: row[0].toString(),
      companyRating: double.tryParse(row[1].toString()) ?? 0.0,
      jobTitle: row[2].toString(),
      jobLocation: row[3].toString(),
      postAge: int.tryParse(row[4].toString()) ?? 0,
      salaryLowEst: double.tryParse(row[5].toString()) ?? 0.0,
      salaryHighEst: double.tryParse(row[6].toString()) ?? 0.0,
      estimateSource: row[7].toString(),
    );
  }

}

class ProductRepository {
  Future<List<ProductItem>> loadProductsFromCsv(String assetPath) async {
    final rawCsv = await rootBundle.loadString(assetPath);
   final List<List<dynamic>> rows = csv.decode(rawCsv);
    
    // Skip header row (index 0) and convert remaining rows to objects
    return rows.skip(1).map((row) => ProductItem.fromCsvRow(row)).toList();
  }
}
