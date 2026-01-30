import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math' as math;
import 'result_screen.dart';

class PredictionScreen extends StatefulWidget {
  const PredictionScreen({super.key});

  @override
  State<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isScanning = false;
  
  String _selectedGender = 'Women';

  final _pregnanciesController = TextEditingController();
  final _glucoseController = TextEditingController();
  final _bpController = TextEditingController();
  final _skinController = TextEditingController();
  final _insulinController = TextEditingController();
  final _bmiController = TextEditingController();
  final _pedigreeController = TextEditingController();
  final _ageController = TextEditingController();

  // OCR scan feature (coming in future update)
  
  late AnimationController _blobController;

  @override
  void initState() {
    super.initState();
    _blobController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _blobController.dispose();
    _pregnanciesController.dispose();
    _glucoseController.dispose();
    _bpController.dispose();
    _skinController.dispose();
    _insulinController.dispose();
    _bmiController.dispose();
    _pedigreeController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _scanTestResults() {
    // Show coming soon message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.info_outline, color: Colors.white),
            SizedBox(width: 8),
            Text('OCR Scan coming in next update!'),
          ],
        ),
        backgroundColor: const Color(0xFF7B2FFF),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFF00F5D4),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _getPrediction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    int pregnancies = _selectedGender == 'Women' 
        ? int.parse(_pregnanciesController.text)
        : 0;

    final url = Uri.parse('https://mk6783336-ml.hf.space/predict');

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "pregnancies": pregnancies,
          "glucose": double.parse(_glucoseController.text),
          "blood_pressure": double.parse(_bpController.text),
          "skin_thickness": double.parse(_skinController.text),
          "insulin": double.parse(_insulinController.text),
          "bmi": double.parse(_bmiController.text),
          "pedigree": double.parse(_pedigreeController.text),
          "age": int.parse(_ageController.text),
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (mounted) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => ResultScreen(result: data),
              transitionDuration: const Duration(milliseconds: 600),
              transitionsBuilder: (_, animation, __, child) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                      CurvedAnimation(parent: animation, curve: Curves.easeOut),
                    ),
                    child: child,
                  ),
                );
              },
            ),
          );
        }
      } else {
        _showError("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      _showError("Connection Failed. Check your internet.");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFFFF6B9D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated blob background
          AnimatedBuilder(
            animation: _blobController,
            builder: (context, child) {
              return CustomPaint(
                painter: _PredictionBlobPainter(animation: _blobController.value),
                child: Container(),
              );
            },
          ),
          
          SafeArea(
            child: Column(
              children: [
                // App Bar
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF1A1A2E).withOpacity(0.8),
                            border: Border.all(color: Colors.white.withOpacity(0.1)),
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                          ).createShader(bounds),
                          child: const Text(
                            'Clinical Assessment',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                      // Scan Button
                      GestureDetector(
                        onTap: _isScanning ? null : _scanTestResults,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF00F5D4).withOpacity(0.4),
                                blurRadius: 15,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              _isScanning
                                  ? const SizedBox(
                                      width: 16, height: 16,
                                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                    )
                                  : const Icon(Icons.document_scanner_rounded, color: Colors.white, size: 18),
                              const SizedBox(width: 6),
                              const Text('Scan', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Form
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          
                          // Gender Selection
                          _buildSectionLabel('SELECT GENDER'),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              _buildGenderOption('Women', Icons.female_rounded, const Color(0xFFFF6B9D)),
                              const SizedBox(width: 12),
                              _buildGenderOption('Men', Icons.male_rounded, const Color(0xFF7B2FFF)),
                              const SizedBox(width: 12),
                              _buildGenderOption('Other', Icons.transgender_rounded, const Color(0xFF00F5D4)),
                            ],
                          ),
                          const SizedBox(height: 32),

                          // Patient Info
                          _buildSectionLabel('PATIENT INFORMATION'),
                          const SizedBox(height: 16),
                          
                          if (_selectedGender == 'Women') ...[
                            Row(
                              children: [
                                Expanded(child: _buildFloatingInput(
                                  controller: _pregnanciesController,
                                  label: 'Pregnancies',
                                  hint: '0-17',
                                  icon: Icons.pregnant_woman_rounded,
                                  color: const Color(0xFFFF6B9D),
                                )),
                                const SizedBox(width: 12),
                                Expanded(child: _buildFloatingInput(
                                  controller: _ageController,
                                  label: 'Age',
                                  hint: 'Years',
                                  icon: Icons.cake_rounded,
                                  color: const Color(0xFF00F5D4),
                                )),
                              ],
                            ),
                          ] else ...[
                            _buildFloatingInput(
                              controller: _ageController,
                              label: 'Age',
                              hint: 'Years',
                              icon: Icons.cake_rounded,
                              color: const Color(0xFF00F5D4),
                            ),
                          ],
                          const SizedBox(height: 32),

                          // Vital Signs
                          _buildSectionLabel('VITAL SIGNS'),
                          const SizedBox(height: 16),
                          _buildFloatingInput(
                            controller: _glucoseController,
                            label: 'Glucose Level',
                            hint: 'mg/dL',
                            icon: Icons.water_drop_rounded,
                            color: const Color(0xFFFF6B9D),
                          ),
                          const SizedBox(height: 16),
                          _buildFloatingInput(
                            controller: _bpController,
                            label: 'Blood Pressure',
                            hint: 'mm Hg',
                            icon: Icons.speed_rounded,
                            color: const Color(0xFFFFD93D),
                          ),
                          const SizedBox(height: 32),

                          // Body Measurements
                          _buildSectionLabel('BODY MEASUREMENTS'),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: _buildFloatingInput(
                                controller: _skinController,
                                label: 'Skin Thickness',
                                hint: 'mm',
                                icon: Icons.straighten_rounded,
                                color: const Color(0xFF7B2FFF),
                              )),
                              const SizedBox(width: 12),
                              Expanded(child: _buildFloatingInput(
                                controller: _bmiController,
                                label: 'BMI',
                                hint: 'kg/m²',
                                icon: Icons.monitor_weight_rounded,
                                color: const Color(0xFF00F5D4),
                              )),
                            ],
                          ),
                          const SizedBox(height: 32),

                          // Lab Results
                          _buildSectionLabel('LAB RESULTS'),
                          const SizedBox(height: 16),
                          _buildFloatingInput(
                            controller: _insulinController,
                            label: 'Insulin',
                            hint: 'μU/mL',
                            icon: Icons.vaccines_rounded,
                            color: const Color(0xFF7B2FFF),
                          ),
                          const SizedBox(height: 16),
                          _buildFloatingInput(
                            controller: _pedigreeController,
                            label: 'Diabetes Pedigree Function',
                            hint: '0.0 - 2.5',
                            icon: Icons.family_restroom_rounded,
                            color: const Color(0xFF00F5D4),
                          ),
                          const SizedBox(height: 40),

                          // Submit Button
                          GestureDetector(
                            onTap: _isLoading ? null : _getPrediction,
                            child: Container(
                              width: double.infinity,
                              height: 65,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: _isLoading ? null : const LinearGradient(
                                  colors: [Color(0xFF00F5D4), Color(0xFF00D4AA)],
                                ),
                                color: _isLoading ? const Color(0xFF1A1A2E) : null,
                                boxShadow: _isLoading ? [] : [
                                  BoxShadow(
                                    color: const Color(0xFF00F5D4).withOpacity(0.5),
                                    blurRadius: 25,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: _isLoading
                                    ? const SizedBox(
                                        height: 24, width: 24,
                                        child: CircularProgressIndicator(color: Color(0xFF00F5D4), strokeWidth: 3),
                                      )
                                    : const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.analytics_rounded, color: Color(0xFF0A0A1A), size: 24),
                                          SizedBox(width: 10),
                                          Text('Analyze Risk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0A0A1A))),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Disclaimer
                          Row(
                            children: [
                              Icon(Icons.info_outline, color: Colors.white.withOpacity(0.3), size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'This is an AI screening tool. Always consult healthcare professionals.',
                                  style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF00F5D4),
        letterSpacing: 2,
      ),
    );
  }

  Widget _buildGenderOption(String gender, IconData icon, Color color) {
    bool isSelected = _selectedGender == gender;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedGender = gender),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: isSelected ? LinearGradient(
              colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
            ) : null,
            color: isSelected ? null : const Color(0xFF1A1A2E).withOpacity(0.5),
            border: Border.all(
              color: isSelected ? color : Colors.white.withOpacity(0.1),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 20,
              ),
            ] : [],
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? color : Colors.white38, size: 28),
              const SizedBox(height: 6),
              Text(
                gender,
                style: TextStyle(
                  color: isSelected ? color : Colors.white38,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    Color color = const Color(0xFF00F5D4),
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF1A1A2E).withOpacity(0.7),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.2)),
          prefixIcon: Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Required';
          if (double.tryParse(value) == null) return 'Invalid';
          return null;
        },
      ),
    );
  }
}

class _PredictionBlobPainter extends CustomPainter {
  final double animation;

  _PredictionBlobPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A0A1A),
    );

    // Purple blob top-right
    _drawBlob(
      canvas,
      Offset(
        size.width * (1.1 + 0.1 * math.sin(animation * 2 * math.pi)),
        size.height * (0.1 + 0.05 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.5,
      const Color(0xFF7B2FFF).withOpacity(0.2),
      animation,
    );

    // Cyan blob bottom-left
    _drawBlob(
      canvas,
      Offset(
        size.width * (-0.1 + 0.1 * math.cos(animation * 2 * math.pi + 1)),
        size.height * (0.9 + 0.05 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.55,
      const Color(0xFF00F5D4).withOpacity(0.15),
      animation + 0.5,
    );
  }

  void _drawBlob(Canvas canvas, Offset center, double radius, Color color, double phase) {
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100);

    final path = Path();
    const points = 8;
    
    for (int i = 0; i <= points; i++) {
      final angle = (i / points) * 2 * math.pi;
      final wobble = math.sin(angle * 3 + phase * 2 * math.pi) * 0.2;
      final r = radius * (1 + wobble);
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        final prevAngle = ((i - 1) / points) * 2 * math.pi;
        final prevWobble = math.sin(prevAngle * 3 + phase * 2 * math.pi) * 0.2;
        final prevR = radius * (1 + prevWobble);
        final prevX = center.dx + prevR * math.cos(prevAngle);
        final prevY = center.dy + prevR * math.sin(prevAngle);
        
        final cpX = (prevX + x) / 2 + (y - prevY) * 0.25;
        final cpY = (prevY + y) / 2 - (x - prevX) * 0.25;
        
        path.quadraticBezierTo(cpX, cpY, x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
