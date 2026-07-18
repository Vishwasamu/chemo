import 'dart:async';
import 'package:flutter/material.dart';
import 'package:chemverse/core/constants/app_colors.dart';

class TitrationSetup extends StatefulWidget {
  final Color buretteLiquidColor;
  final Color initialFlaskColor;
  final Color finalFlaskColor;
  final double endPointVolume; // അන්ත ලක්ෂ්‍යයට අවශ්‍ය පරිමාව (e.g., 25.0)
  final VoidCallback onEndPointReached;

  const TitrationSetup({
    super.key, // 🔥 Key? key වෙනුවට super.key ලෙස වෙනස් කරන ලදී
    this.buretteLiquidColor = const Color(0xAA06B6D4), // Transparent Cyan
    this.initialFlaskColor = Colors.transparent, // මුලින් පවතින පැහැය
    this.finalFlaskColor = const Color(
      0xAAEC4899,
    ), // රෝස පැහැය (Phenolphthalein end point)
    this.endPointVolume = 25.0,
    required this.onEndPointReached,
  }); // 🔥 : super(key: key) ඉවත් කරන ලදී

  @override
  State<TitrationSetup> createState() => _TitrationSetupState();
}

class _TitrationSetupState extends State<TitrationSetup> {
  double _buretteReading = 0.0; // 0.0 ml සිට 50.0 ml දක්වා
  bool _isDripping = false;
  Timer? _drippingTimer;
  bool _showDrip = false;
  Color _currentFlaskColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _currentFlaskColor = widget.initialFlaskColor;
  }

  // කරාමය හැරවූ විට ද්‍රාවණය බින්දු වශයෙන් වැටීමේ ක්‍රියාවලිය පාලනය කරන ශ්‍රිතය
  void _toggleValve() {
    setState(() {
      _isDripping = !_isDripping;
    });

    if (_isDripping) {
      _drippingTimer = Timer.periodic(const Duration(milliseconds: 150), (
        timer,
      ) {
        setState(() {
          if (_buretteReading < 50.0) {
            _buretteReading += 0.2; // බින්දු වශයෙන් පරිමාව එකතු වීම
            _showDrip = !_showDrip; // බින්දුව වැටෙන Animation Effect එක

            // අන්ත ලක්ෂ්‍යයට (End Point) පැමිණි විට වර්ණය වෙනස් වීම ආරම්භ කිරීම
            if (_buretteReading >= widget.endPointVolume) {
              _currentFlaskColor = Color.lerp(
                widget.initialFlaskColor,
                widget.finalFlaskColor,
                ((_buretteReading - widget.endPointVolume) / 5).clamp(0.0, 1.0),
              )!;

              if (_buretteReading == widget.endPointVolume) {
                widget.onEndPointReached();
              }
            }
          } else {
            _stopDripping();
          }
        });
      });
    } else {
      _stopDripping();
    }
  }

  void _stopDripping() {
    _drippingTimer?.cancel();
    setState(() {
      _isDripping = false;
      _showDrip = false;
    });
  }

  @override
  void dispose() {
    _drippingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 1. Live Digital Readings Display
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          child: Text(
            "Burette Reading: ${_buretteReading.toStringAsFixed(1)} mL",
            style: const TextStyle(
              color: AppColors.primaryCyan,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // 2. Main Visual Titration Assembly (Burette + Stand + Flask)
        SizedBox(
          width: 200,
          height: 380,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // Stand Background Line
              Positioned(
                left: 140,
                top: 20,
                child: Container(
                  width: 6,
                  height: 340,
                  color: Colors.grey.shade700,
                ),
              ),
              Positioned(
                left: 90,
                bottom: 10,
                child: Container(
                  width: 100,
                  height: 8,
                  color: Colors.grey.shade700,
                ),
              ),

              // Burette Custom Painter
              Positioned(
                top: 0,
                left: 50,
                child: CustomPaint(
                  size: const Size(40, 240),
                  painter: BurettePainter(
                    liquidColor: widget.buretteLiquidColor,
                    liquidLevel: _buretteReading / 50.0,
                  ),
                ),
              ),

              // Dynamic Falling Drop Animation
              if (_isDripping && _showDrip)
                Positioned(
                  top: 242,
                  left: 67,
                  child: Container(
                    width: 6,
                    height: 10,
                    decoration: BoxDecoration(
                      color: widget.buretteLiquidColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),

              // Conical Flask Custom Painter
              Positioned(
                bottom: 15,
                left: 35,
                child: CustomPaint(
                  size: const Size(70, 90),
                  painter: FlaskPainter(liquidColor: _currentFlaskColor),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),

        // 3. Valve Control Button (Tap Handle)
        SizedBox(
          width: 140,
          height: 45,
          child: ElevatedButton.icon(
            icon: Icon(
              _isDripping
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_filled,
              color: Colors.black,
            ),
            label: Text(
              _isDripping ? "STOP" : "START TAP",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _isDripping
                  ? AppColors.errorRed
                  : AppColors.successEmerald,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _toggleValve,
          ),
        ),
      ],
    );
  }
}

// --- Burette Graphic Engine ---
class BurettePainter extends CustomPainter {
  final Color liquidColor;
  final double liquidLevel; // 0.0 to 1.0

  BurettePainter({required this.liquidColor, required this.liquidLevel});

  @override
  void paint(Canvas canvas, Size size) {
    final paintOut = Paint()
      ..color = Colors.white60
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final paintLiquid = Paint()
      ..color = liquidColor
      ..style = PaintingStyle.fill;

    // 1. Draw Liquid Inside
    if (liquidLevel < 1.0) {
      double fillTop = size.height * 0.1 + (size.height * 0.7 * liquidLevel);
      double fillBottom = size.height * 0.8;
      canvas.drawRect(
        Rect.fromLTRB(
          size.width * 0.35,
          fillTop,
          size.width * 0.65,
          fillBottom,
        ),
        paintLiquid,
      );
    }

    // 2. Draw Glass Burette Body Outer Frame
    final glassPath = Path()
      ..moveTo(size.width * 0.35, size.height * 0.05)
      ..lineTo(size.width * 0.35, size.height * 0.8)
      ..lineTo(
        size.width * 0.45,
        size.height * 0.85,
      ) // Tapering towards the valve
      ..lineTo(size.width * 0.45, size.height * 0.95)
      ..moveTo(size.width * 0.65, size.height * 0.05)
      ..lineTo(size.width * 0.65, size.height * 0.8)
      ..lineTo(size.width * 0.55, size.height * 0.85)
      ..lineTo(size.width * 0.55, size.height * 0.95);

    canvas.drawPath(glassPath, paintOut);

    // 3. Draw Calibration Markings (Graduation lines)
    final paintMarking = Paint()
      ..color = Colors.white38
      ..strokeWidth = 1.0;
    for (int i = 0; i <= 10; i++) {
      double yPos = size.height * 0.1 + (size.height * 0.7 * (i / 10));
      canvas.drawLine(
        Offset(size.width * 0.35, yPos),
        Offset(size.width * (i % 2 == 0 ? 0.5 : 0.43), yPos),
        paintMarking,
      );
    }
  }

  @override
  bool shouldRepaint(covariant BurettePainter oldDelegate) =>
      oldDelegate.liquidLevel != liquidLevel;
}

// --- Conical Flask Graphic Engine ---
class FlaskPainter extends CustomPainter {
  final Color liquidColor;

  FlaskPainter({required this.liquidColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paintGlass = Paint()
      ..color = Colors.white70
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final paintLiquid = Paint()
      ..color = liquidColor
      ..style = PaintingStyle.fill;

    // 1. Liquid Fill Path (පතුල පළල් වන ප්ලාස්කුවේ ද්‍රව මට්ටම)
    final liquidPath = Path()
      ..moveTo(size.width * 0.38, size.height * 0.55)
      ..lineTo(size.width * 0.12, size.height * 0.88)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.93,
        size.width * 0.88,
        size.height * 0.88,
      )
      ..lineTo(size.width * 0.62, size.height * 0.55)
      ..close();

    canvas.drawPath(liquidPath, paintLiquid);

    // 2. Flask Outer Frame Path (කෝණික ප්ලාස්කුවේ වීදුරු රාමුව)
    final flaskPath = Path()
      ..moveTo(size.width * 0.35, size.height * 0.1)
      ..lineTo(size.width * 0.35, size.height * 0.35) // Neck
      ..lineTo(size.width * 0.05, size.height * 0.9) // Left slant
      ..lineTo(size.width * 0.95, size.height * 0.9) // Base
      ..lineTo(size.width * 0.65, size.height * 0.35) // Right slant
      ..lineTo(size.width * 0.65, size.height * 0.1); // Neck right

    canvas.drawPath(flaskPath, paintGlass);
  }

  @override
  bool shouldRepaint(covariant FlaskPainter oldDelegate) =>
      oldDelegate.liquidColor != liquidColor;
}
