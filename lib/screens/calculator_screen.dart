import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/calculator_service.dart';
import '../widgets/calculator_button.dart';
import '../widgets/display.dart';
import '../widgets/history_panel.dart';

class CalculatorScreen extends StatefulWidget {
  final SharedPreferences prefs;

  const CalculatorScreen({super.key, required this.prefs});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late final CalculatorService _service;

  @override
  void initState() {
    super.initState();
    _service = CalculatorService(widget.prefs);
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  void _showHistory(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.7,
          child: ListenableBuilder(
            listenable: _service,
            builder: (context, _) {
              return HistoryPanel(
                history: _service.history,
                onRestore: _service.restoreCalculation,
                onDelete: _service.deleteHistoryItem,
                onClearAll: _service.clearHistory,
              );
            }
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    // Distinct button colors
    final operatorColor = colorScheme.primaryContainer;
    final operatorTextColor = colorScheme.onPrimaryContainer;
    
    final actionColor = colorScheme.secondaryContainer;
    final actionTextColor = colorScheme.onSecondaryContainer;
    
    final equalsColor = colorScheme.primary;
    final equalsTextColor = colorScheme.onPrimary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Us Calculator'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => _showHistory(context),
            tooltip: 'History',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Display Area
            Expanded(
              flex: 2,
              child: ListenableBuilder(
                listenable: _service,
                builder: (context, _) {
                  return Display(
                    expression: _service.expressionDisplay,
                    result: _service.displayValue,
                  );
                },
              ),
            ),
            
            // Divider
            Divider(
              height: 1,
              color: colorScheme.onSurface.withValues(alpha: 0.1),
            ),
            
            // Keypad Area
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Row 1: AC, +/-, %, ÷
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              label: 'AC',
                              backgroundColor: actionColor,
                              textColor: actionTextColor,
                              onTap: _service.clear,
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              label: '+/-',
                              backgroundColor: actionColor,
                              textColor: actionTextColor,
                              onTap: _service.toggleSign,
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              label: '%',
                              backgroundColor: actionColor,
                              textColor: actionTextColor,
                              onTap: _service.applyPercentage,
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              label: '÷',
                              backgroundColor: operatorColor,
                              textColor: operatorTextColor,
                              onTap: () => _service.onOperatorPressed(CalculatorOperator.divide),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Row 2: 7, 8, 9, ×
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: CalculatorButton(label: '7', onTap: () => _service.onDigitPressed('7'))),
                          Expanded(child: CalculatorButton(label: '8', onTap: () => _service.onDigitPressed('8'))),
                          Expanded(child: CalculatorButton(label: '9', onTap: () => _service.onDigitPressed('9'))),
                          Expanded(
                            child: CalculatorButton(
                              label: '×',
                              backgroundColor: operatorColor,
                              textColor: operatorTextColor,
                              onTap: () => _service.onOperatorPressed(CalculatorOperator.multiply),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Row 3: 4, 5, 6, -
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: CalculatorButton(label: '4', onTap: () => _service.onDigitPressed('4'))),
                          Expanded(child: CalculatorButton(label: '5', onTap: () => _service.onDigitPressed('5'))),
                          Expanded(child: CalculatorButton(label: '6', onTap: () => _service.onDigitPressed('6'))),
                          Expanded(
                            child: CalculatorButton(
                              label: '-',
                              backgroundColor: operatorColor,
                              textColor: operatorTextColor,
                              onTap: () => _service.onOperatorPressed(CalculatorOperator.subtract),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Row 4: 1, 2, 3, +
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: CalculatorButton(label: '1', onTap: () => _service.onDigitPressed('1'))),
                          Expanded(child: CalculatorButton(label: '2', onTap: () => _service.onDigitPressed('2'))),
                          Expanded(child: CalculatorButton(label: '3', onTap: () => _service.onDigitPressed('3'))),
                          Expanded(
                            child: CalculatorButton(
                              label: '+',
                              backgroundColor: operatorColor,
                              textColor: operatorTextColor,
                              onTap: () => _service.onOperatorPressed(CalculatorOperator.add),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Row 5: 0, ., ⌫, =
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: CalculatorButton(label: '0', onTap: () => _service.onDigitPressed('0')),
                          ),
                          Expanded(
                            child: CalculatorButton(label: '.', onTap: () => _service.onDigitPressed('.')),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              label: '',
                              icon: Icons.backspace_outlined,
                              onTap: _service.onBackspacePressed,
                            ),
                          ),
                          Expanded(
                            child: CalculatorButton(
                              label: '=',
                              backgroundColor: equalsColor,
                              textColor: equalsTextColor,
                              onTap: _service.calculate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
