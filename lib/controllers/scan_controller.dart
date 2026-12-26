import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shelf_guard_app/services/tF_lite_services.dart';
import '../models/scan_result_model.dart';

class ScanController extends ChangeNotifier {
  final TFLiteService _tfliteService = TFLiteService();
  final ImagePicker _picker = ImagePicker();

  File? selectedImage;
  ScanResultModel? currentResult;
  bool isLoading = false;
  bool isColdStorage = false; // Room Temp (25°C) vs Fridge (4°C)
  double totalCo2Saved = 0.0;
  int itemsSavedCount = 0;

  ScanController() {
    _tfliteService.loadModel();
  }

  void toggleStorageMode(bool isFridge) {
    isColdStorage = isFridge;
    if (selectedImage != null && currentResult != null) {
      _recalculateShelfLife();
    }
    notifyListeners();
  }

  Future<void> pickAndAnalyzeImage(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(source: source);
    if (picked == null) return;

    selectedImage = File(picked.path);
    isLoading = true;
    notifyListeners();

    final prediction = await _tfliteService.classifyImage(selectedImage!);
    final String label = prediction['label'];
    final double confidence = prediction['confidence'];

    final bool isFresh = label.toLowerCase().startsWith('fresh');
    final String item = label.replaceAll('fresh', '').replaceAll('rotten', '').toUpperCase();

    double shelfLife = isFresh ? _calculateQ10ShelfLife(item) : 0.0;
    double co2 = isFresh ? 0.45 : 0.0; // Avg 0.45 kg CO2e saved per prevented fruit waste

    if (isFresh) {
      totalCo2Saved += co2;
      itemsSavedCount++;
    }

    currentResult = ScanResultModel(
      rawLabel: label,
      foodItem: item,
      isFresh: isFresh,
      confidence: confidence,
      estimatedDaysLeft: shelfLife,
      co2SavedKg: co2,
    );

    isLoading = false;
    notifyListeners();
  }

  // Food Science Q10 Equation: R2 = R1 * Q10^((T1 - T2)/10)
  double _calculateQ10ShelfLife(String item) {
    const double q10 = 2.2; // Standard biological spoilage Q10 for produce
    const double refTemp = 25.0; // Ambient temperature (°C)
    final double storageTemp = isColdStorage ? 4.0 : 25.0;

    double baseDaysAt25C = 3.0;
    if (item == 'APPLES') baseDaysAt25C = 7.0;
    if (item == 'ORANGES') baseDaysAt25C = 6.0;
    if (item == 'BANANA') baseDaysAt25C = 3.0;

    double factor = pow(q10, (refTemp - storageTemp) / 10.0).toDouble();
    return double.parse((baseDaysAt25C * factor).toStringAsFixed(1));
  }

  void _recalculateShelfLife() {
    if (currentResult == null || !currentResult!.isFresh) return;
    currentResult = ScanResultModel(
      rawLabel: currentResult!.rawLabel,
      foodItem: currentResult!.foodItem,
      isFresh: currentResult!.isFresh,
      confidence: currentResult!.confidence,
      estimatedDaysLeft: _calculateQ10ShelfLife(currentResult!.foodItem),
      co2SavedKg: currentResult!.co2SavedKg,
    );
  }
}
