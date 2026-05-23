import 'dart:math';

class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height;
  final int weight;

  late double _bmi;

  /// Menghitung nilai BMI berdasarkan tinggi (cm) dan berat (kg)
  /// Rumus: berat / (tinggi_dalam_meter ^ 2)
  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  /// Mengembalikan kategori hasil BMI
  String getResult() {
    if (_bmi >= 25) {
      return 'Overweight';
    } else if (_bmi > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  /// Mengembalikan interpretasi/saran berdasarkan nilai BMI
  String getInterpretation() {
    if (_bmi >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (_bmi >= 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
  }

  /// Mengembalikan nilai BMI mentah (untuk keperluan testing)
  double getBMIValue() {
    return _bmi;
  }
}
