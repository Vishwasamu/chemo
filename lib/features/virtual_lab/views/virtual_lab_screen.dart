import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chemverse/core/constants/app_colors.dart';
import 'package:chemverse/features/virtual_lab/widgets/ph_meter_widget.dart';
import 'package:chemverse/features/virtual_lab/widgets/beaker_widget.dart';

class VirtualLabScreen extends StatefulWidget {
  const VirtualLabScreen({super.key});

  @override
  State<VirtualLabScreen> createState() => _VirtualLabScreenState();
}

class _VirtualLabScreenState extends State<VirtualLabScreen> {
  List<String> _chemicalList = [];
  List<dynamic> _reactionList = [];
  bool _isDataLoading = true;

  String? _selectedChemicalA;
  String? _selectedChemicalB;

  Color _beakerSolutionColor = const Color(0xffffffff).withValues(alpha: 0.15);
  double _currentPH = 7.0;
  String _reactionStatus = "රසායනික ද්‍රව්‍ය තෝරා මිශ්‍ර කරන්න (Mix) කරන්න.";
  bool _hasPrecipitate = false;
  Color _precipitateColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _loadReactionData();
  }

  Future<void> _loadReactionData() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/json/lab.json',
      );
      final Map<String, dynamic> data = json.decode(response);

      setState(() {
        _chemicalList = List<String>.from(data['chemicals']);
        _reactionList = data['reactions'];
        _isDataLoading = false;
      });
    } catch (e) {
      debugPrint("❌ VirtualLab - JSON Loading Error: $e");
      setState(() {
        _chemicalList = ["HCl", "NaOH", "CuSO4"];
        _isDataLoading = false;
      });
    }
  }

  void _runLabSimulation() {
    if (_selectedChemicalA == null || _selectedChemicalB == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("කරුණාකර ද්‍රව්‍ය දෙකම තෝරන්න!"),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red.shade900.withOpacity(0.9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    var matchedReaction = _reactionList.firstWhere(
      (reaction) =>
          (reaction['chemicalA'] == _selectedChemicalA &&
              reaction['chemicalB'] == _selectedChemicalB) ||
          (reaction['chemicalA'] == _selectedChemicalB &&
              reaction['chemicalB'] == _selectedChemicalA),
      orElse: () => null,
    );

    setState(() {
      if (matchedReaction != null) {
        _beakerSolutionColor = Color(
          int.parse(matchedReaction['solutionColor']),
        );
        _currentPH = (matchedReaction['pH'] as num).toDouble();
        _hasPrecipitate = matchedReaction['hasPrecipitate'] as bool;
        _precipitateColor = Color(
          int.parse(matchedReaction['precipitateColor']),
        );
        _reactionStatus = matchedReaction['status'] as String;
      } else {
        _beakerSolutionColor = const Color(0xffffffff).withValues(alpha: 0.15);
        _currentPH = 7.0;
        _hasPrecipitate = false;
        _precipitateColor = Colors.transparent;
        _reactionStatus =
            "රසායනික ප්‍රතික්‍රියාවක් සිදු නොවේ. ද්‍රාවණයන් එකිනෙක මිශ්‍ර වී පවතී.";
      }
    });
  }

  void _resetLab() {
    setState(() {
      _selectedChemicalA = null;
      _selectedChemicalB = null;
      _beakerSolutionColor = const Color(0xffffffff).withValues(alpha: 0.15);
      _currentPH = 7.0;
      _reactionStatus = "රසායනික ද්‍රව්‍ය තෝරා මිශ්‍ර කරන්න (Mix) කරන්න.";
      _hasPrecipitate = false;
      _precipitateColor = Colors.transparent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: _buildAppBar(),
      body: _isDataLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFE50914),
                strokeWidth: 3,
              ),
            )
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                children: [
                  _buildChemicalSelectionSection(),
                  const SizedBox(height: 16),
                  _buildPHMeterSection(),
                  const SizedBox(height: 16),
                  _buildBeakerSection(),
                  const SizedBox(height: 16),
                  _buildStatusBoard(),
                  const SizedBox(height: 14),
                  _buildMixButton(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
    );
  }

  // ============ APP BAR - NETFLIX STYLE ============
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE50914),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              "CHEMVERSE",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            "LAB",
            style: TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 16,
              letterSpacing: 1,
              color: Colors.white70,
            ),
          ),
        ],
      ),
      backgroundColor: const Color(0xFF141414),
      elevation: 0,
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white70),
            onPressed: _resetLab,
            tooltip: "Reset Lab",
            iconSize: 22,
          ),
        ),
      ],
    );
  }

  // ============ CHEMICAL SELECTION - NETFLIX CARD ============
  Widget _buildChemicalSelectionSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 3, height: 16, color: const Color(0xFFE50914)),
              const SizedBox(width: 8),
              Text(
                "SELECT REAGENTS",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildChemicalDropdown(
                  hint: "Chemical A",
                  value: _selectedChemicalA,
                  onChanged: (val) => setState(() => _selectedChemicalA = val),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFE50914).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFE50914).withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.add,
                  color: Color(0xFFE50914),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildChemicalDropdown(
                  hint: "Chemical B",
                  value: _selectedChemicalB,
                  onChanged: (val) => setState(() => _selectedChemicalB = val),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChemicalDropdown({
    required String hint,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: value != null
              ? const Color(0xFFE50914).withOpacity(0.3)
              : Colors.white.withOpacity(0.05),
          width: 1.5,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Text(
            hint,
            style: TextStyle(
              color: Colors.white.withOpacity(0.3),
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          value: value,
          isExpanded: true,
          dropdownColor: const Color(0xFF1F1F1F),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: value != null ? const Color(0xFFE50914) : Colors.white24,
            size: 20,
          ),
          items: _chemicalList.map((String chem) {
            return DropdownMenuItem<String>(
              value: chem,
              child: Text(
                chem,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ============ PH METER - NETFLIX STYLE ============
  Widget _buildPHMeterSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE50914).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.water_drop,
                      color: const Color(0xFFE50914),
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "PH LEVEL",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          PHMeterWidget(phValue: _currentPH),
        ],
      ),
    );
  }

  // ============ BEAKER - NETFLIX STYLE ============
  Widget _buildBeakerSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: BeakerWidget(
        solutionColor: _beakerSolutionColor,
        hasPrecipitate: _hasPrecipitate,
        precipitateColor: _precipitateColor,
      ),
    );
  }

  // ============ STATUS BOARD - NETFLIX STYLE ============
  Widget _buildStatusBoard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: Row(
        children: [
          Container(width: 3, height: 32, color: const Color(0xFFE50914)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _reactionStatus,
              style: TextStyle(
                color: Colors.white.withOpacity(0.85),
                fontSize: 13,
                height: 1.4,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============ MIX BUTTON - NETFLIX STYLE ============
  Widget _buildMixButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE50914),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 1.5,
          ),
        ),
        onPressed: _runLabSimulation,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.play_arrow, size: 20),
            SizedBox(width: 8),
            Text("MIX CHEMICALS"),
          ],
        ),
      ),
    );
  }
}
