class Calculation {
  final String expression;
  final String result;
  final DateTime timestamp;

  const Calculation({
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  /// Creates a [Calculation] object from a JSON map (for local storage).
  factory Calculation.fromJson(Map<String, dynamic> json) {
    return Calculation(
      expression: json['expression'] as String,
      result: json['result'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Converts a [Calculation] object to a JSON map (for local storage).
  Map<String, dynamic> toJson() {
    return {
      'expression': expression,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Calculation &&
          runtimeType == other.runtimeType &&
          expression == other.expression &&
          result == other.result &&
          timestamp == other.timestamp;

  @override
  int get hashCode => expression.hashCode ^ result.hashCode ^ timestamp.hashCode;
}
