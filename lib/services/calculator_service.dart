import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/calculation.dart';

enum CalculatorOperator {
  add('+'),
  subtract('-'),
  multiply('×'),
  divide('÷'),
  none('');

  final String symbol;
  const CalculatorOperator(this.symbol);

  static CalculatorOperator fromSymbol(String symbol) {
    return CalculatorOperator.values.firstWhere(
      (op) => op.symbol == symbol,
      orElse: () => CalculatorOperator.none,
    );
  }
}

class CalculatorService extends ChangeNotifier {
  static const String _historyKey = 'calculator_history';
  final SharedPreferences _prefs;

  String _currentInput = '0';
  String _previousInput = '';
  CalculatorOperator _currentOperator = CalculatorOperator.none;
  bool _isNewInput = true; // Indicates if the next number should replace current input

  List<Calculation> _history = [];

  CalculatorService(this._prefs) {
    _loadHistory();
  }

  String get displayValue => _currentInput;
  String get expressionDisplay {
    if (_currentOperator == CalculatorOperator.none) return '';
    return '$_previousInput ${_currentOperator.symbol}';
  }
  
  bool get hasError => _currentInput == 'Error' || _currentInput == 'NaN';
  List<Calculation> get history => List.unmodifiable(_history);

  void _loadHistory() {
    final String? historyJson = _prefs.getString(_historyKey);
    if (historyJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(historyJson);
        _history = decoded.map((item) => Calculation.fromJson(item)).toList();
        notifyListeners();
      } catch (e) {
        debugPrint('Failed to load history: $e');
      }
    }
  }

  Future<void> _saveHistory() async {
    final String encoded = jsonEncode(_history.map((c) => c.toJson()).toList());
    await _prefs.setString(_historyKey, encoded);
  }

  void onDigitPressed(String digit) {
    if (hasError) _clear();
    
    if (_isNewInput) {
      if (digit == '.') {
        _currentInput = '0.';
      } else {
        _currentInput = digit;
      }
      _isNewInput = false;
    } else {
      if (digit == '.' && _currentInput.contains('.')) return;
      
      // Prevent massive inputs that break layout or number formatting
      if (_currentInput.length >= 15) return;
      
      if (_currentInput == '0' && digit != '.') {
        _currentInput = digit;
      } else {
        _currentInput += digit;
      }
    }
    notifyListeners();
  }

  void onOperatorPressed(CalculatorOperator op) {
    if (hasError) _clear();

    if (_currentOperator != CalculatorOperator.none && !_isNewInput) {
      // Chain calculations
      calculate();
    }

    _previousInput = _currentInput;
    _currentOperator = op;
    _isNewInput = true;
    notifyListeners();
  }

  void calculate() {
    if (_currentOperator == CalculatorOperator.none || _isNewInput) return;

    final double num1 = double.tryParse(_previousInput) ?? 0.0;
    final double num2 = double.tryParse(_currentInput) ?? 0.0;
    double result = 0.0;

    // Capture the expression for history
    final String expressionStr = '$_previousInput ${_currentOperator.symbol} $_currentInput';

    switch (_currentOperator) {
      case CalculatorOperator.add:
        result = num1 + num2;
        break;
      case CalculatorOperator.subtract:
        result = num1 - num2;
        break;
      case CalculatorOperator.multiply:
        result = num1 * num2;
        break;
      case CalculatorOperator.divide:
        if (num2 == 0) {
          _currentInput = 'Error';
          _currentOperator = CalculatorOperator.none;
          _isNewInput = true;
          notifyListeners();
          return;
        }
        result = num1 / num2;
        break;
      case CalculatorOperator.none:
        return;
    }

    _currentInput = _formatResult(result);
    
    // Save to history
    final calculation = Calculation(
      expression: expressionStr,
      result: _currentInput,
      timestamp: DateTime.now(),
    );
    
    // Keep history reasonably sized (e.g., last 100 items)
    _history.insert(0, calculation);
    if (_history.length > 100) {
      _history.removeLast();
    }
    _saveHistory();

    _previousInput = '';
    _currentOperator = CalculatorOperator.none;
    _isNewInput = true;
    notifyListeners();
  }

  void toggleSign() {
    if (hasError || _currentInput == '0') return;

    if (_currentInput.startsWith('-')) {
      _currentInput = _currentInput.substring(1);
    } else {
      _currentInput = '-$_currentInput';
    }
    notifyListeners();
  }

  void applyPercentage() {
    if (hasError) return;
    
    final double value = double.tryParse(_currentInput) ?? 0.0;
    _currentInput = _formatResult(value / 100);
    notifyListeners();
  }

  void onBackspacePressed() {
    if (hasError || _isNewInput) return;

    if (_currentInput.length > 1) {
      _currentInput = _currentInput.substring(0, _currentInput.length - 1);
      // If we backspaced down to just a minus sign, set it to 0
      if (_currentInput == '-') {
        _currentInput = '0';
        _isNewInput = true;
      }
    } else {
      _currentInput = '0';
      _isNewInput = true;
    }
    notifyListeners();
  }

  void clear() {
    _clear();
    notifyListeners();
  }
  
  void _clear() {
    _currentInput = '0';
    _previousInput = '';
    _currentOperator = CalculatorOperator.none;
    _isNewInput = true;
  }

  String _formatResult(double result) {
    if (result.isInfinite || result.isNaN) return 'Error';

    // Remove trailing `.0` for whole numbers
    String formatted = result.toString();
    if (formatted.endsWith('.0')) {
      formatted = formatted.substring(0, formatted.length - 2);
    }
    
    // Simple rounding for extremely long decimal results to avoid overflow
    if (formatted.length > 15 && formatted.contains('.')) {
        return double.parse(result.toStringAsPrecision(12)).toString().replaceAll(RegExp(r'\.0*$'), '');
    }
    
    return formatted;
  }

  // --- History Management ---

  void restoreCalculation(Calculation calc) {
    _clear();
    _currentInput = calc.result;
    notifyListeners();
  }

  void deleteHistoryItem(Calculation calc) {
    _history.remove(calc);
    _saveHistory();
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    _saveHistory();
    notifyListeners();
  }
}
