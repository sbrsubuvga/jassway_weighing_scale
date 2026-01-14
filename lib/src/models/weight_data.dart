/// Weight data model containing weight information from the scale
class WeightData {
  /// Net weight (weight after tare)
  final double netWeight;

  /// Tare weight
  final double tare;

  /// Gross weight (total weight including tare)
  final double grossWeight;

  /// Weight mode (0: normal, 1: tare, 2: preset tare)
  final int mode;

  /// Decimal digits
  final int decimalDigit;

  /// Unit character index
  final int unitChar;

  /// Old AD value
  final int oldAd;

  /// Filtered AD value
  final int filterAd;

  /// Zero AD value
  final int zeroAd;

  /// Weight AD value
  final int weightAd;

  /// Status flags
  final int flag;

  WeightData({
    required this.netWeight,
    required this.tare,
    required this.grossWeight,
    required this.mode,
    required this.decimalDigit,
    required this.unitChar,
    required this.oldAd,
    required this.filterAd,
    required this.zeroAd,
    required this.weightAd,
    required this.flag,
  });

  factory WeightData.fromMap(Map<dynamic, dynamic> map) {
    return WeightData(
      netWeight: (map['netWeight'] as num?)?.toDouble() ?? 0.0,
      tare: (map['tare'] as num?)?.toDouble() ?? 0.0,
      grossWeight: (map['grossWeight'] as num?)?.toDouble() ?? 0.0,
      mode: map['mode'] as int? ?? 0,
      decimalDigit: map['decimalDigit'] as int? ?? 0,
      unitChar: map['unitChar'] as int? ?? 0,
      oldAd: map['oldAd'] as int? ?? 0,
      filterAd: map['filterAd'] as int? ?? 0,
      zeroAd: map['zeroAd'] as int? ?? 0,
      weightAd: map['weightAd'] as int? ?? 0,
      flag: map['flag'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'netWeight': netWeight,
      'tare': tare,
      'grossWeight': grossWeight,
      'mode': mode,
      'decimalDigit': decimalDigit,
      'unitChar': unitChar,
      'oldAd': oldAd,
      'filterAd': filterAd,
      'zeroAd': zeroAd,
      'weightAd': weightAd,
      'flag': flag,
    };
  }
}

