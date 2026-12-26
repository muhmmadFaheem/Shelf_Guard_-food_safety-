class ScanResultModel {
  final String rawLabel;
  final String foodItem;
  final bool isFresh;
  final double confidence;
  final double estimatedDaysLeft;
  final double co2SavedKg;

  ScanResultModel({
    required this.rawLabel,
    required this.foodItem,
    required this.isFresh,
    required this.confidence,
    required this.estimatedDaysLeft,
    required this.co2SavedKg,
  });
}
