import 'package:flutter/material.dart';
import 'dart:math' as math;

class ResultScreen extends StatefulWidget {
  final Map<String, dynamic> result;
  
  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with TickerProviderStateMixin {
  late AnimationController _blobController;
  late AnimationController _progressController;
  late AnimationController _entryController;
  late AnimationController _pulseController;
  
  late Animation<double> _progressAnimation;
  late Animation<double> _entryAnimation;

  @override
  void initState() {
    super.initState();
    
    _blobController = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    )..repeat();
    
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _entryController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _progressAnimation = Tween<double>(
      begin: 0,
      end: widget.result['risk_score'] / 100,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeOutCubic,
    ));
    
    _entryAnimation = CurvedAnimation(parent: _entryController, curve: Curves.easeOut);
    
    // Staggered entry
    _entryController.forward();
    Future.delayed(const Duration(milliseconds: 500), () => _progressController.forward());
  }

  @override
  void dispose() {
    _blobController.dispose();
    _progressController.dispose();
    _entryController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDiabetic = widget.result['prediction'] == 'Diabetic';
    final double riskScore = (widget.result['risk_score'] ?? 0).toDouble();
    
    String riskLevel;
    if (widget.result['risk_level'] != null) {
      riskLevel = widget.result['risk_level'];
    } else {
      if (riskScore < 35) {
        riskLevel = 'Low';
      } else if (riskScore < 65) {
        riskLevel = 'Moderate';
      } else {
        riskLevel = 'High';
      }
    }
    
    final String alert = widget.result['alert'] ?? 
        (isDiabetic ? 'High Risk - Consult a Doctor' : 'Low Risk - Maintain Healthy Lifestyle');

    final Color primaryColor = isDiabetic ? const Color(0xFFFF6B9D) : const Color(0xFF00F5D4);
    final Color secondaryColor = isDiabetic ? const Color(0xFFFF8E8E) : const Color(0xFF7B2FFF);

    return Scaffold(
      body: Stack(
        children: [
          // Animated blob background - color changes based on result
          AnimatedBuilder(
            animation: _blobController,
            builder: (context, child) {
              return CustomPaint(
                painter: _ResultBlobPainter(
                  animation: _blobController.value,
                  isDiabetic: isDiabetic,
                ),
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
                      const Expanded(
                        child: Text(
                          'Analysis Results',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: FadeTransition(
                      opacity: _entryAnimation,
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          
                          // Result Icon with pulse
                          AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                width: 130,
                                height: 130,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [primaryColor, secondaryColor],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: primaryColor.withOpacity(0.4 + _pulseController.value * 0.2),
                                      blurRadius: 40 + _pulseController.value * 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  isDiabetic ? Icons.warning_rounded : Icons.check_circle_rounded,
                                  size: 65,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 40),

                          // Prediction Text - Large
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [primaryColor, secondaryColor],
                            ).createShader(bounds),
                            child: Text(
                              widget.result['prediction'].toString().toUpperCase(),
                              style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          
                          // Risk Level Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: LinearGradient(
                                colors: [
                                  primaryColor.withOpacity(0.3),
                                  primaryColor.withOpacity(0.1),
                                ],
                              ),
                              border: Border.all(color: primaryColor.withOpacity(0.5)),
                            ),
                            child: Text(
                              '$riskLevel Risk',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: primaryColor,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 50),

                          // Risk Score Gauge
                          AnimatedBuilder(
                            animation: _progressAnimation,
                            builder: (context, child) {
                              return Column(
                                children: [
                                  Text(
                                    'RISK SCORE',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withOpacity(0.5),
                                      letterSpacing: 3,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  SizedBox(
                                    width: 200,
                                    height: 200,
                                    child: CustomPaint(
                                      painter: _PremiumGaugePainter(
                                        progress: _progressAnimation.value,
                                        color: primaryColor,
                                        secondaryColor: secondaryColor,
                                      ),
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            ShaderMask(
                                              shaderCallback: (bounds) => LinearGradient(
                                                colors: [primaryColor, secondaryColor],
                                              ).createShader(bounds),
                                              child: Text(
                                                '${(_progressAnimation.value * 100).toStringAsFixed(1)}%',
                                                style: const TextStyle(
                                                  fontSize: 44,
                                                  fontWeight: FontWeight.w900,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              'Probability',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white.withOpacity(0.4),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 50),

                          // Recommendation
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFF7B2FFF).withOpacity(0.3),
                                      const Color(0xFF7B2FFF).withOpacity(0.1),
                                    ],
                                  ),
                                ),
                                child: const Icon(Icons.lightbulb_rounded, color: Color(0xFF7B2FFF), size: 24),
                              ),
                              const SizedBox(width: 16),
                              const Text(
                                'RECOMMENDATION',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF7B2FFF),
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              alert,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withOpacity(0.8),
                                height: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),

                          // What's Next
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "WHAT'S NEXT?",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withOpacity(0.5),
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          _buildNextStep(icon: Icons.local_hospital_rounded, text: 'Consult a healthcare professional', color: const Color(0xFFFF6B9D)),
                          _buildNextStep(icon: Icons.restaurant_rounded, text: 'Maintain a balanced diet', color: const Color(0xFFFFD93D)),
                          _buildNextStep(icon: Icons.directions_run_rounded, text: 'Exercise regularly', color: const Color(0xFF00F5D4)),
                          _buildNextStep(icon: Icons.monitor_heart_rounded, text: 'Monitor blood sugar levels', color: const Color(0xFF7B2FFF)),
                          const SizedBox(height: 40),

                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: Container(
                                    height: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: const Color(0xFF00F5D4)),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.refresh_rounded, color: Color(0xFF00F5D4), size: 20),
                                        SizedBox(width: 8),
                                        Text('New Test', style: TextStyle(color: Color(0xFF00F5D4), fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => Navigator.popUntil(context, (route) => route.isFirst),
                                  child: Container(
                                    height: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFF00F5D4), Color(0xFF00D4AA)],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF00F5D4).withOpacity(0.4),
                                          blurRadius: 20,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.home_rounded, color: Color(0xFF0A0A1A), size: 20),
                                        SizedBox(width: 8),
                                        Text('Home', style: TextStyle(color: Color(0xFF0A0A1A), fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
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

  Widget _buildNextStep({required IconData icon, required String text, required Color color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [color.withOpacity(0.3), color.withOpacity(0.05)],
              ),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumGaugePainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color secondaryColor;

  _PremiumGaugePainter({
    required this.progress,
    required this.color,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Background arc
    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.7,
      math.pi * 1.6,
      false,
      bgPaint,
    );

    // Progress arc with gradient
    final progressPaint = Paint()
      ..shader = SweepGradient(
        startAngle: math.pi * 0.7,
        endAngle: math.pi * 2.3,
        colors: [color.withOpacity(0.6), color, secondaryColor],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.7,
      math.pi * 1.6 * progress,
      false,
      progressPaint,
    );

    // Glow effect
    final glowPaint = Paint()
      ..shader = SweepGradient(
        startAngle: math.pi * 0.7,
        endAngle: math.pi * 2.3,
        colors: [color.withOpacity(0.3), color.withOpacity(0.5), secondaryColor.withOpacity(0.3)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..strokeWidth = 30
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.7,
      math.pi * 1.6 * progress,
      false,
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _ResultBlobPainter extends CustomPainter {
  final double animation;
  final bool isDiabetic;

  _ResultBlobPainter({required this.animation, required this.isDiabetic});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A0A1A),
    );

    final Color primaryColor = isDiabetic ? const Color(0xFFFF6B9D) : const Color(0xFF00F5D4);
    final Color secondaryColor = isDiabetic ? const Color(0xFFFF8E8E) : const Color(0xFF7B2FFF);

    // Primary blob
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.5 + 0.2 * math.sin(animation * 2 * math.pi)),
        size.height * (0.15 + 0.1 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.7,
      primaryColor.withOpacity(0.2),
      animation,
    );

    // Secondary blob
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.2 + 0.15 * math.cos(animation * 2 * math.pi + 1)),
        size.height * (0.7 + 0.1 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.6,
      secondaryColor.withOpacity(0.15),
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
