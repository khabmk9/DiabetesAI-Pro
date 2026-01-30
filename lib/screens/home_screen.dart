import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'prediction_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _blobController;
  late AnimationController _entryController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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
    
    _fadeAnimation = CurvedAnimation(parent: _entryController, curve: Curves.easeOut);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entryController, curve: Curves.easeOut));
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
                painter: _HomeBlobPainter(animation: _blobController.value),
                child: Container(),
              );
            },
          ),
          
          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome to',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.5),
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                                ).createShader(bounds),
                                child: const Text(
                                  'DiabetesAI Pro',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          // Info button
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (_, __, ___) => const AboutScreen(),
                                transitionDuration: const Duration(milliseconds: 500),
                                transitionsBuilder: (_, animation, __, child) {
                                  return FadeTransition(opacity: animation, child: child);
                                },
                              ),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFF1A1A2E).withOpacity(0.8),
                                    const Color(0xFF1A1A2E).withOpacity(0.6),
                                  ],
                                ),
                                border: Border.all(
                                  color: const Color(0xFF00F5D4).withOpacity(0.3),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF00F5D4).withOpacity(0.2),
                                    blurRadius: 15,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.info_outline_rounded,
                                color: Color(0xFF00F5D4),
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 50),
                      
                      // Hero Section - Large Typography
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF), Color(0xFFFF6B9D)],
                        ).createShader(bounds),
                        child: const Text(
                          'AI-Powered',
                          style: TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                      ),
                      const Text(
                        'Diabetes',
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      const Text(
                        'Risk Assessment',
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      Text(
                        'Get instant health insights using advanced\nmachine learning algorithms.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.6),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 50),
                      
                      // Features - Floating icons style
                      const Text(
                        'FEATURES',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF00F5D4),
                          letterSpacing: 3,
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildFeatureIcon(Icons.psychology_rounded, 'AI Model', const Color(0xFF7B2FFF)),
                          _buildFeatureIcon(Icons.speed_rounded, 'Instant', const Color(0xFFFF6B9D)),
                          _buildFeatureIcon(Icons.verified_rounded, 'Accurate', const Color(0xFFFFD93D)),
                          _buildFeatureIcon(Icons.security_rounded, 'Secure', const Color(0xFF00F5D4)),
                        ],
                      ),
                      const SizedBox(height: 50),
                      
                      // How it works - Minimal
                      const Text(
                        'HOW IT WORKS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF00F5D4),
                          letterSpacing: 3,
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      _buildStep('01', 'Enter Data', 'Input 8 clinical parameters'),
                      _buildStep('02', 'AI Analysis', 'ML model processes your data'),
                      _buildStep('03', 'Get Results', 'Receive risk score & guidance'),
                      const SizedBox(height: 50),
                      
                      // CTA Button - Premium neumorphic style
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (_, __, ___) => const PredictionScreen(),
                            transitionDuration: const Duration(milliseconds: 500),
                            transitionsBuilder: (_, animation, __, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0.05, 0),
                                    end: Offset.zero,
                                  ).animate(CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeOut,
                                  )),
                                  child: child,
                                ),
                              );
                            },
                          ),
                        ),
                        child: Container(
                          width: double.infinity,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF00F5D4), Color(0xFF00D4AA)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF00F5D4).withOpacity(0.5),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Start Analysis',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0A0A1A),
                                ),
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: Color(0xFF0A0A1A),
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withOpacity(0.3),
                color.withOpacity(0.05),
              ],
            ),
            border: Border.all(color: color.withOpacity(0.4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 20,
              ),
            ],
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildStep(String number, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
            ).createShader(bounds),
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeBlobPainter extends CustomPainter {
  final double animation;

  _HomeBlobPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Deep background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A0A1A),
    );

    // Top-right cyan blob
    _drawBlob(
      canvas,
      Offset(
        size.width * (1.0 + 0.1 * math.sin(animation * 2 * math.pi)),
        size.height * (0.05 + 0.05 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.6,
      const Color(0xFF00F5D4).withOpacity(0.15),
      animation,
    );

    // Center-left purple blob
    _drawBlob(
      canvas,
      Offset(
        size.width * (-0.1 + 0.1 * math.cos(animation * 2 * math.pi + 1)),
        size.height * (0.45 + 0.1 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.7,
      const Color(0xFF7B2FFF).withOpacity(0.12),
      animation + 0.3,
    );

    // Bottom pink blob
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.7 + 0.15 * math.sin(animation * 2 * math.pi + 2)),
        size.height * (0.95 + 0.05 * math.cos(animation * 2 * math.pi + 2)),
      ),
      size.width * 0.5,
      const Color(0xFFFF6B9D).withOpacity(0.1),
      animation + 0.6,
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
