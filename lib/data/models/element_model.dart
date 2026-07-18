import 'dart:convert';

class ElementModel {
  final int atomicNumber; // පරමාණුක ක්‍රමාංකය (e.g., 1)
  final String name; // මූලද්‍රව්‍යයේ නම (e.g., "Hydrogen")
  final String symbol; // සංකේතය (e.g., "H")
  final double atomicMass; // පරමාණුක ස්කන්ධය (e.g., 1.008)
  final String category; // කාණ්ඩය (e.g., "Non-metal", "Noble Gas")
  final String electronConfig; // ඉලෙක්ට්‍රෝන වින්‍යාසය (e.g., "1s1")
  final int period; // ආවර්තය
  final int group; // සමූහය/කාණ්ඩය (Group number)
  final double? meltingPoint; // ද්‍රවාංකය (Kelvin) - Null විය හැක
  final double? boilingPoint; // තාපාංකය (Kelvin) - Null විය හැක
  final String summary; // මූලද්‍රව්‍යය ගැන කෙටි හැඳින්වීමක්
  final String
  hexColor; // UI එකේ කාණ්ඩ අනුව පාට කිරීමට Hex Code එක (e.g., "#FF6666")

  ElementModel({
    required this.atomicNumber,
    required this.name,
    required this.symbol,
    required this.atomicMass,
    required this.category,
    required this.electronConfig,
    required this.period,
    required this.group,
    this.meltingPoint,
    this.boilingPoint,
    required this.summary,
    required this.hexColor,
  });

  // JSON Map එකක් කෙලින්ම ElementModel Object එකක් බවට පත් කරන Factory ශ්‍රිතය
  factory ElementModel.fromJson(Map<String, dynamic> json) {
    return ElementModel(
      atomicNumber: json['atomicNumber'] as int,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      atomicMass: (json['atomicMass'] as num).toDouble(),
      category: json['category'] as String,
      electronConfig: json['electronConfig'] as String,
      period: json['period'] as int,
      group: json['group'] as int,
      meltingPoint: json['meltingPoint'] != null
          ? (json['meltingPoint'] as num).toDouble()
          : null,
      boilingPoint: json['boilingPoint'] != null
          ? (json['boilingPoint'] as num).toDouble()
          : null,
      summary: json['summary'] as String,
      hexColor: json['hexColor'] as String,
    );
  }

  // ElementModel Object එකක් නැවත JSON (Map) එකක් බවට හරවන ශ්‍රිතය (Offline Storage වලට සුරැකීමට)
  Map<String, dynamic> toJson() {
    return {
      'atomicNumber': atomicNumber,
      'name': name,
      'symbol': symbol,
      'atomicMass': atomicMass,
      'category': category,
      'electronConfig': electronConfig,
      'period': period,
      'group': group,
      'meltingPoint': meltingPoint,
      'boilingPoint': boilingPoint,
      'summary': summary,
      'hexColor': hexColor,
    };
  }
}

// JSON Array String එකක් කෙලින්ම ElementModel List එකක් බවට පත් කිරීමට උදව් වන Helper Method එකක්
List<ElementModel> elementModelFromJson(String str) => List<ElementModel>.from(
  json.decode(str).map((x) => ElementModel.fromJson(x)),
);

// ElementModel List එකක් නැවත JSON String එකක් බවට හරවන Helper Method එක
String elementModelToJson(List<ElementModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
