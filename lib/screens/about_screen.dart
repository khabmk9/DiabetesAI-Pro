import 'package:flutter/material.dart';
import 'dart:math' as math;

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> with TickerProviderStateMixin {
  late AnimationController _blobController;
  late AnimationController _entryController;

  @override
  void initState() {
    super.initState();
    _blobController = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    )..repeat();
    
    _entryController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _blobController.dispose();
    _entryController.dispose();
    super.dispose();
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
                painter: _AboutBlobPainter(animation: _blobController.value),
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
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                        ).createShader(bounds),
                        child: const Text(
                          'About',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: FadeTransition(
                      opacity: CurvedAnimation(parent: _entryController, curve: Curves.easeOut),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          
                          // Developer Avatar
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF), Color(0xFFFF6B9D)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF00F5D4).withOpacity(0.4),
                                  blurRadius: 40,
                                  spreadRadius: 5,
                                ),
                                BoxShadow(
                                  color: const Color(0xFF7B2FFF).withOpacity(0.3),
                                  blurRadius: 60,
                                  offset: const Offset(20, 20),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.person_rounded, size: 60, color: Colors.white),
                          ),
                          const SizedBox(height: 24),
                          
                          // Developer Name
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                            ).createShader(bounds),
                            child: const Text(
                              'Mujahid',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFF7B2FFF).withOpacity(0.3),
                                  const Color(0xFF7B2FFF).withOpacity(0.1),
                                ],
                              ),
                              border: Border.all(color: const Color(0xFF7B2FFF).withOpacity(0.5)),
                            ),
                            child: const Text(
                              'BS Bioinformatics',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF7B2FFF),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.school_rounded, color: Colors.white.withOpacity(0.5), size: 16),
                              const SizedBox(width: 8),
                              Text(
                                'Hazara University',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 50),
                          
                          // App Info
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF00F5D4).withOpacity(0.3),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.bloodtype_rounded, color: Colors.white, size: 24),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShaderMask(
                                    shaderCallback: (bounds) => const LinearGradient(
                                      colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                                    ).createShader(bounds),
                                    child: const Text(
                                      'DiabetesAI Pro',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Version 1.0.0',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white.withOpacity(0.4),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          
                          Text(
                            'An AI-powered diabetes risk assessment application built using machine learning algorithms trained on clinical data.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withOpacity(0.6),
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Technology Stack
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'TECHNOLOGY STACK',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withOpacity(0.4),
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildTechIcon(Icons.phone_android_rounded, 'Flutter', const Color(0xFF02569B)),
                              _buildTechIcon(Icons.api_rounded, 'FastAPI', const Color(0xFF009688)),
                              _buildTechIcon(Icons.psychology_rounded, 'Scikit', const Color(0xFFFF6F00)),
                              _buildTechIcon(Icons.forest_rounded, 'RF', const Color(0xFF4CAF50)),
                            ],
                          ),
                          const SizedBox(height: 40),

                          // Disclaimer
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFFF6B9D).withOpacity(0.15),
                                  const Color(0xFFFF6B9D).withOpacity(0.05),
                                ],
                              ),
                              border: Border.all(color: const Color(0xFFFF6B9D).withOpacity(0.3)),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFFFF6B9D).withOpacity(0.2),
                                  ),
                                  child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFFF6B9D), size: 18),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Medical Disclaimer',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFF6B9D),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'This app is for educational purposes only. It is not intended to replace professional medical advice, diagnosis, or treatment.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white.withOpacity(0.5),
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Copyright
                          Text(
                            '© 2025 Mujahid | All Rights Reserved',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Hazara University | Pakistan',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.2),
                            ),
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

  Widget _buildTechIcon(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color.withOpacity(0.3), color.withOpacity(0.05)],
            ),
            border: Border.all(color: color.withOpacity(0.4)),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 15,
              ),
            ],
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}

class _AboutBlobPainter extends CustomPainter {
  final double animation;

  _AboutBlobPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A0A1A),
    );

    _drawBlob(
      canvas,
      Offset(
        size.width * (0.8 + 0.15 * math.sin(animation * 2 * math.pi)),
        size.height * (0.15 + 0.08 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.6,
      const Color(0xFF00F5D4).withOpacity(0.15),
      animation,
    );

    _drawBlob(
      canvas,
      Offset(
        size.width * (0.2 + 0.1 * math.cos(animation * 2 * math.pi + 1)),
        size.height * (0.6 + 0.1 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.5,
      const Color(0xFF7B2FFF).withOpacity(0.12),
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
