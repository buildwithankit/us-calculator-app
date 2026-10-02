import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calculator/services/calculator_service.dart';

void main() {
  late CalculatorService service;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    service = CalculatorService(prefs);
  });

  group('CalculatorService - Core Math Logic', () {
    test('Initial state should be 0', () {
      expect(service.displayValue, '0');
    });

    test('Addition works correctly', () {
      service.onDigitPressed('5');
      service.onOperatorPressed(CalculatorOperator.add);
      service.onDigitPressed('3');
      service.calculate();
      expect(service.displayValue, '8');
    });

    test('Subtraction works correctly', () {
      service.onDigitPressed('1');
      service.onDigitPressed('0');
      service.onOperatorPressed(CalculatorOperator.subtract);
      service.onDigitPressed('4');
      service.calculate();
      expect(service.displayValue, '6');
    });

    test('Multiplication works correctly', () {
      service.onDigitPressed('6');
      service.onOperatorPressed(CalculatorOperator.multiply);
      service.onDigitPressed('7');
      service.calculate();
      expect(service.displayValue, '42');
    });

    test('Division works correctly', () {
      service.onDigitPressed('2');
      service.onDigitPressed('0');
      service.onOperatorPressed(CalculatorOperator.divide);
      service.onDigitPressed('4');
      service.calculate();
      expect(service.displayValue, '5');
    });

    test('Division by zero results in Error', () {
      service.onDigitPressed('8');
      service.onOperatorPressed(CalculatorOperator.divide);
      service.onDigitPressed('0');
      service.calculate();
      expect(service.displayValue, 'Error');
    });
  });

  group('CalculatorService - Formatting and Input Rules', () {
    test('Decimal points are handled correctly', () {
      service.onDigitPressed('2');
      service.onDigitPressed('.');
      service.onDigitPressed('5');
      expect(service.displayValue, '2.5');
      
      // Should not allow multiple decimals
      service.onDigitPressed('.');
      service.onDigitPressed('3');
      expect(service.displayValue, '2.53');
    });

    test('Starting with decimal adds leading zero', () {
      service.onDigitPressed('.');
      service.onDigitPressed('5');
      expect(service.displayValue, '0.5');
    });

    test('Backspace removes last character', () {
      service.onDigitPressed('1');
      service.onDigitPressed('2');
      service.onDigitPressed('3');
      service.onBackspacePressed();
      expect(service.displayValue, '12');
      service.onBackspacePressed();
      expect(service.displayValue, '1');
      service.onBackspacePressed();
      expect(service.displayValue, '0'); // Should default to 0 when empty
    });

    test('Toggle sign works correctly', () {
      service.onDigitPressed('5');
      service.toggleSign();
      expect(service.displayValue, '-5');
      service.toggleSign();
      expect(service.displayValue, '5');
    });

    test('Percentage works correctly', () {
      service.onDigitPressed('5');
      service.onDigitPressed('0');
      service.applyPercentage();
      expect(service.displayValue, '0.5');
    });

    test('Chaining operators works correctly', () {
      service.onDigitPressed('5');
      service.onOperatorPressed(CalculatorOperator.add);
      service.onDigitPressed('5');
      // Pressing multiply should first calculate 5 + 5
      service.onOperatorPressed(CalculatorOperator.multiply);
      expect(service.displayValue, '10');
      service.onDigitPressed('2');
      service.calculate();
      expect(service.displayValue, '20');
    });
    
    test('Clear resets all state', () {
      service.onDigitPressed('5');
      service.onOperatorPressed(CalculatorOperator.add);
      service.onDigitPressed('5');
      service.clear();
      expect(service.displayValue, '0');
      expect(service.expressionDisplay, '');
    });
  });
  
  group('CalculatorService - History Management', () {
    test('calculate() saves to history', () {
      service.onDigitPressed('5');
      service.onOperatorPressed(CalculatorOperator.add);
      service.onDigitPressed('5');
      service.calculate();
      
      expect(service.history.length, 1);
      expect(service.history.first.expression, '5 + 5');
      expect(service.history.first.result, '10');
    });
  });
}
