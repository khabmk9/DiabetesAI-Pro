import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _blobController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _textController;
  
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _textAnimation;

  @override
  void initState() {
    super.initState();
    
    // Blob animation - continuous
    _blobController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
    
    // Fade in animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    // Scale animation for logo
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    // Text reveal animation
    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    _textAnimation = CurvedAnimation(parent: _textController, curve: Curves.easeOut);

    // Staggered animations
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 300), () => _scaleController.forward());
    Future.delayed(const Duration(milliseconds: 800), () => _textController.forward());

    // Navigate after delay
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionDuration: const Duration(milliseconds: 1000),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.05),
                  end: Offset.zero,
                ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
                child: child,
              ),
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _blobController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    _textController.dispose();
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
                painter: _SplashBlobPainter(
                  animation: _blobController.value,
                ),
                child: Container(),
              );
            },
          ),
          
          // Content
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated Logo
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF00F5D4),
                            Color(0xFF7B2FFF),
                            Color(0xFFFF6B9D),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00F5D4).withOpacity(0.5),
                            blurRadius: 50,
                            spreadRadius: 10,
                          ),
                          BoxShadow(
                            color: const Color(0xFF7B2FFF).withOpacity(0.4),
                            blurRadius: 80,
                            spreadRadius: 5,
                            offset: const Offset(20, 20),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.bloodtype_rounded,
                        size: 75,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  
                  // App Name with gradient
                  FadeTransition(
                    opacity: _textAnimation,
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF), Color(0xFFFF6B9D)],
                      ).createShader(bounds),
                      child: const Text(
                        'DiabetesAI',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  FadeTransition(
                    opacity: _textAnimation,
                    child: const Text(
                      'PRO',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFF00F5D4),
                        letterSpacing: 15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  FadeTransition(
                    opacity: _textAnimation,
                    child: Text(
                      'AI-Powered Risk Assessment',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.6),
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                  
                  // Premium loading indicator
                  FadeTransition(
                    opacity: _textAnimation,
                    child: _buildPremiumLoader(),
                  ),
                  
                  const SizedBox(height: 100),
                  
                  // Developer credit
                  FadeTransition(
                    opacity: _textAnimation,
                    child: Column(
                      children: [
                        Text(
                          'Developed by',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white.withOpacity(0.4),
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
                          ).createShader(bounds),
                          child: const Text(
                            'Mujahid',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Bioinformatics | Hazara University',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white.withOpacity(0.4),
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumLoader() {
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer ring
          SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                const Color(0xFF00F5D4).withOpacity(0.3),
              ),
            ),
          ),
          // Inner ring
          SizedBox(
            width: 45,
            height: 45,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                const Color(0xFF7B2FFF).withOpacity(0.5),
              ),
            ),
          ),
          // Center dot
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00F5D4).withOpacity(0.5),
                  blurRadius: 10,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashBlobPainter extends CustomPainter {
  final double animation;

  _SplashBlobPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Deep background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A0A1A),
    );

    // Cyan blob top
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.2 + 0.15 * math.sin(animation * 2 * math.pi)),
        size.height * (0.1 + 0.1 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.7,
      const Color(0xFF00F5D4).withOpacity(0.25),
      animation,
    );

    // Purple blob center-right
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.9 + 0.1 * math.cos(animation * 2 * math.pi)),
        size.height * (0.4 + 0.1 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.8,
      const Color(0xFF7B2FFF).withOpacity(0.2),
      animation + 0.4,
    );

    // Pink blob bottom
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.3 + 0.15 * math.sin(animation * 2 * math.pi + 2)),
        size.height * (0.85 + 0.08 * math.cos(animation * 2 * math.pi + 2)),
      ),
      size.width * 0.65,
      const Color(0xFFFF6B9D).withOpacity(0.15),
      animation + 0.7,
    );
  }

  void _drawBlob(Canvas canvas, Offset center, double radius, Color color, double phase) {
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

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
