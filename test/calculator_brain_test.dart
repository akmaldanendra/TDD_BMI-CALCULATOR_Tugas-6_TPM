import 'package:flutter_test/flutter_test.dart';
import 'package:bmi_calculator/calculator_brain.dart';

void main() {
  // Group 1: Test perhitungan nilai BMI
  group('calculateBMI', () {
    test('berat normal 70kg tinggi 175cm hasilnya 22.9', () {
      final calc = CalculatorBrain(height: 175, weight: 70);
      expect(calc.calculateBMI(), equals('22.9'));
    });

    test('berat berlebih 90kg tinggi 170cm hasilnya 31.1', () {
      final calc = CalculatorBrain(height: 170, weight: 90);
      expect(calc.calculateBMI(), equals('31.1'));
    });

    test('berat kurang 45kg tinggi 165cm hasilnya 16.5', () {
      final calc = CalculatorBrain(height: 165, weight: 45);
      expect(calc.calculateBMI(), equals('16.5'));
    });

    test('hasil BMI harus berformat 1 angka desimal', () {
      final calc = CalculatorBrain(height: 180, weight: 80);
      expect(calc.calculateBMI(), matches(RegExp(r'^\d+\.\d{1}$')));
    });

    test('nilai BMI mentah harus bertipe double', () {
      final calc = CalculatorBrain(height: 175, weight: 70);
      calc.calculateBMI();
      expect(calc.getBMIValue(), isA<double>());
    });
  });

  // Group 2: Test kategori hasil BMI
  group('getResult', () {
    test('BMI >= 25 hasilnya Overweight', () {
      final calc = CalculatorBrain(height: 170, weight: 90);
      calc.calculateBMI();
      expect(calc.getResult(), equals('Overweight'));
    });

    test('BMI antara 18.5 dan 25 hasilnya Normal', () {
      final calc = CalculatorBrain(height: 175, weight: 70);
      calc.calculateBMI();
      expect(calc.getResult(), equals('Normal'));
    });

    test('BMI <= 18.5 hasilnya Underweight', () {
      final calc = CalculatorBrain(height: 165, weight: 45);
      calc.calculateBMI();
      expect(calc.getResult(), equals('Underweight'));
    });

    test('BMI tepat 25 hasilnya Overweight', () {
      final calc = CalculatorBrain(height: 180, weight: 81);
      calc.calculateBMI();
      expect(calc.getResult(), equals('Overweight'));
    });

    test('BMI tepat di atas 18.5 hasilnya Normal', () {
      final calc = CalculatorBrain(height: 180, weight: 60);
      calc.calculateBMI();
      expect(calc.getResult(), equals('Normal'));
    });
  });

  // Group 3: Test interpretasi/saran
  group('getInterpretation', () {
    test('Overweight dapat saran olahraga', () {
      final calc = CalculatorBrain(height: 170, weight: 90);
      calc.calculateBMI();
      expect(calc.getInterpretation(),
          equals('You have a higher than normal body weight. Try to exercise more.'));
    });

    test('Normal dapat pujian', () {
      final calc = CalculatorBrain(height: 175, weight: 70);
      calc.calculateBMI();
      expect(calc.getInterpretation(),
          equals('You have a normal body weight. Good job!'));
    });

    test('Underweight dapat saran makan lebih', () {
      final calc = CalculatorBrain(height: 165, weight: 45);
      calc.calculateBMI();
      expect(calc.getInterpretation(),
          equals('You have a lower than normal body weight. You can eat a bit more.'));
    });

    test('interpretasi tidak boleh kosong untuk semua kategori', () {
      final testCases = [
        CalculatorBrain(height: 165, weight: 45),
        CalculatorBrain(height: 175, weight: 70),
        CalculatorBrain(height: 170, weight: 90),
      ];
      for (final calc in testCases) {
        calc.calculateBMI();
        expect(calc.getInterpretation(), isNotEmpty);
      }
    });
  });

  // Group 4: Test integrasi alur lengkap
  group('Integrasi', () {
    test('alur lengkap Overweight konsisten', () {
      final calc = CalculatorBrain(height: 160, weight: 80);
      final bmi = calc.calculateBMI();
      expect(double.parse(bmi), greaterThanOrEqualTo(25.0));
      expect(calc.getResult(), equals('Overweight'));
      expect(calc.getInterpretation(), contains('exercise'));
    });

    test('alur lengkap Normal konsisten', () {
      final calc = CalculatorBrain(height: 175, weight: 65);
      final bmi = calc.calculateBMI();
      expect(double.parse(bmi), greaterThan(18.5));
      expect(double.parse(bmi), lessThan(25.0));
      expect(calc.getResult(), equals('Normal'));
      expect(calc.getInterpretation(), contains('Good job'));
    });

    test('alur lengkap Underweight konsisten', () {
      final calc = CalculatorBrain(height: 170, weight: 50);
      final bmi = calc.calculateBMI();
      expect(double.parse(bmi), lessThanOrEqualTo(18.5));
      expect(calc.getResult(), equals('Underweight'));
      expect(calc.getInterpretation(), contains('eat a bit more'));
    });

    test('input sama menghasilkan output yang sama', () {
      final calc1 = CalculatorBrain(height: 175, weight: 70);
      final calc2 = CalculatorBrain(height: 175, weight: 70);
      expect(calc1.calculateBMI(), equals(calc2.calculateBMI()));
      expect(calc1.getResult(), equals(calc2.getResult()));
    });
  });
}
