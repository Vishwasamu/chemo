import 'package:flutter/material.dart';

/// මුළු lab.json ගොනුවම එකවර Object එකක් ලෙස කියවා ගැනීමට භාවිත වන ප්‍රධාන මාදිලිය
class LabDataModel {
  final List<String> chemicals;
  final List<ReactionModel> reactions;

  LabDataModel({required this.chemicals, required this.reactions});

  factory LabDataModel.fromJson(Map<String, dynamic> json) {
    return LabDataModel(
      chemicals: List<String>.from(json['chemicals'] ?? []),
      reactions:
          (json['reactions'] as List<dynamic>?)
              ?.map(
                (item) => ReactionModel.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }
}

/// තනි තනි රසායනික ප්‍රතික්‍රියාවල දත්ත රඳවා ගන්නා උප-මාදිලිය
class ReactionModel {
  final String chemicalA;
  final String chemicalB;
  final String solutionColorHex;
  final double ph;
  final bool hasPrecipitate;
  final String precipitateColorHex;
  final String status;

  ReactionModel({
    required this.chemicalA,
    required this.chemicalB,
    required this.solutionColorHex,
    required this.ph,
    required this.hasPrecipitate,
    required this.precipitateColorHex,
    required this.status,
  });

  /// JSON සිතියම (Map) Object එකක් බවට පරිවර්තනය කරන factory ශ්‍රිතය
  factory ReactionModel.fromJson(Map<String, dynamic> json) {
    return ReactionModel(
      chemicalA: json['chemicalA'] as String? ?? '',
      chemicalB: json['chemicalB'] as String? ?? '',
      solutionColorHex: json['solutionColor'] as String? ?? '0x33FFFFFF',
      ph: (json['pH'] as num? ?? 7.0).toDouble(),
      hasPrecipitate: json['hasPrecipitate'] as bool? ?? false,
      precipitateColorHex: json['precipitateColor'] as String? ?? '0x00000000',
      status: json['status'] as String? ?? '',
    );
  }

  /// 🧪 UI එකේදී කෙලින්ම Color Object එකක් ලෙස solutionColor ලබාගැනීමට ඇති Getter එකක්
  Color get solutionColor {
    return Color(int.parse(solutionColorHex));
  }

  /// 🧪 UI එකේදී කෙලින්ම Color Object එකක් ලෙස precipitateColor ලබාගැනීමට ඇති Getter එකක්
  Color get precipitateColor {
    return Color(int.parse(precipitateColorHex));
  }
}
