import 'package:flutter/material.dart';

class SolverController extends ChangeNotifier {
  // --- Molarity Calculator States ---
  double? _calculatedMolarity;
  double get calculatedMolarity => _calculatedMolarity ?? 0.0;

  // Molarity ගණනය කිරීමේ ශ්‍රිතය (Moles සහ Volume ඇසුරෙන්)
  void calculateMolarity({
    required double moles,
    required double volumeLiters,
  }) {
    if (volumeLiters <= 0) {
      _calculatedMolarity = 0.0;
    } else {
      // Molarity = Moles / Volume (L)
      _calculatedMolarity = moles / volumeLiters;
    }
    notifyListeners();
  }

  // --- Ideal Gas Law Calculator States ($PV = nRT$) ---
  // $R = 0.0821$ L·atm/(mol·K) (Universal Gas Constant)
  static const double gasConstantR = 0.0821;
  double? _calculatedGasValue;
  double get calculatedGasValue => _calculatedGasValue ?? 0.0;

  /// Ideal Gas Law එකෙහි අපට අවශ්‍ය ඕනෑම එක් Variable එකක් ගණනය කිරීමේ ශ්‍රිතය
  /// [target] මඟින් සෙවිය යුතු අගය තීරණය කරයි ("P" - Pressure, "V" - Volume, "N" - Moles, "T" - Temperature)
  void calculateIdealGas({
    required String target,
    double? pressure,
    double? volume,
    double? moles,
    double? temperature,
  }) {
    try {
      switch (target) {
        case "P": // Pressure සෙවීම ($P = \frac{nRT}{V}$)
          if (volume != null &&
              moles != null &&
              temperature != null &&
              volume > 0) {
            _calculatedGasValue = (moles * gasConstantR * temperature) / volume;
          }
          break;
        case "V": // Volume සෙවීම ($V = \frac{nRT}{P}$)
          if (pressure != null &&
              moles != null &&
              temperature != null &&
              pressure > 0) {
            _calculatedGasValue =
                (moles * gasConstantR * temperature) / pressure;
          }
          break;
        case "N": // Moles සෙවීම ($n = \frac{PV}{RT}$)
          if (pressure != null &&
              volume != null &&
              temperature != null &&
              temperature > 0) {
            _calculatedGasValue =
                (pressure * volume) / (gasConstantR * temperature);
          }
          break;
        case "T": // Temperature සෙවීම ($T = \frac{PV}{nR}$)
          if (pressure != null &&
              volume != null &&
              moles != null &&
              moles > 0) {
            _calculatedGasValue = (pressure * volume) / (moles * gasConstantR);
          }
          break;
        default:
          _calculatedGasValue = 0.0;
      }
    } catch (e) {
      debugPrint("Gas Law ගණනය කිරීමේදී දෝෂයක් ඇතිවිය: $e");
      _calculatedGasValue = 0.0;
    }
    notifyListeners();
  }

  // --- Reset Function ---
  void clearOutputs() {
    _calculatedMolarity = null;
    _calculatedGasValue = null;
    notifyListeners();
  }
}
