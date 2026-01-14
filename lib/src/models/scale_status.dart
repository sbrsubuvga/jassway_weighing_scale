/// Scale status information
class ScaleStatus {
  /// Status character: 'F' (fault/overflow), 'S' (stable), 'U' (unstable)
  final String status;

  /// Sign: '+' or '-'
  final String sign;

  /// Weight string
  final String weight;

  /// Unit string
  final String unit;

  /// Flag value
  final int flag;

  ScaleStatus({
    required this.status,
    required this.sign,
    required this.weight,
    required this.unit,
    required this.flag,
  });

  factory ScaleStatus.fromMap(Map<dynamic, dynamic> map) {
    return ScaleStatus(
      status: map['status'] as String? ?? '',
      sign: map['sign'] as String? ?? '',
      weight: map['weight'] as String? ?? '',
      unit: map['unit'] as String? ?? '',
      flag: map['flag'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'sign': sign,
      'weight': weight,
      'unit': unit,
      'flag': flag,
    };
  }

  /// Check if weight is stable
  bool get isStable => status == 'S';

  /// Check if weight is unstable
  bool get isUnstable => status == 'U';

  /// Check if there's a fault or overflow
  bool get isFault => status == 'F';

  /// Get formatted weight string
  String get formattedWeight => '$sign$weight$unit';
}

