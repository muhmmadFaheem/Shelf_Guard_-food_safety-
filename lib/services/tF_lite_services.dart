import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class TFLiteService {
  Interpreter? _interpreter;
  List<String> _labels = [];

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('assets/shelfguard_freshness.tflite');
    final labelData = await rootBundle.loadString('assets/labels.txt');
    _labels = labelData.split('\n').where((e) => e.trim().isNotEmpty).toList();
  }

  Future<Map<String, dynamic>> classifyImage(File imageFile) async {
    if (_interpreter == null) await loadModel();

    final rawBytes = await imageFile.readAsBytes();
    final decodedImage = img.decodeImage(rawBytes)!;
    final resizedImage = img.copyResize(decodedImage, width: 224, height: 224);

    var input = List.generate(
      1,
      (_) => List.generate(
        224,
        (y) => List.generate(
          224,
          (x) {
            final pixel = resizedImage.getPixel(x, y);
            return [pixel.r / 255.0, pixel.g / 255.0, pixel.b / 255.0];
          },
        ),
      ),
    );

    var output = List.filled(1 * _labels.length, 0.0).reshape([1, _labels.length]);
    _interpreter!.run(input, output);

    List<double> probs = List<double>.from(output[0]);
    int maxIndex = 0;
    for (int i = 1; i < probs.length; i++) {
      if (probs[i] > probs[maxIndex]) maxIndex = i;
    }

    return {
      'label': _labels[maxIndex].trim(),
      'confidence': probs[maxIndex] * 100,
    };
  }

  void dispose() {
    _interpreter?.close();
  }
}
