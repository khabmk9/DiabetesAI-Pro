import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Premium animated liquid blob background
class LiquidBackground extends StatefulWidget {
  final List<Color> colors;
  final Widget child;
  
  const LiquidBackground({
    super.key,
    this.colors = const [
      Color(0xFF00F5D4),
      Color(0xFF7B2FFF),
      Color(0xFFFF6B9D),
    ],
    required this.child,
  });

  @override
  State<LiquidBackground> createState() => _LiquidBackgroundState();
}

class _LiquidBackgroundState extends State<LiquidBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _colorController;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    
    _colorController = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Deep gradient base
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0A0A1A),
                Color(0xFF0F0F2D),
                Color(0xFF0A0A1A),
              ],
            ),
          ),
        ),
        // Animated blobs
        AnimatedBuilder(
          animation: Listenable.merge([_controller, _colorController]),
          builder: (context, child) {
            return CustomPaint(
              painter: _LiquidBlobPainter(
                animation: _controller.value,
                colorAnimation: _colorController.value,
                colors: widget.colors,
              ),
              child: Container(),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class _LiquidBlobPainter extends CustomPainter {
  final double animation;
  final double colorAnimation;
  final List<Color> colors;

  _LiquidBlobPainter({
    required this.animation,
    required this.colorAnimation,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Blob 1 - Cyan
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.2 + 0.1 * math.sin(animation * 2 * math.pi)),
        size.height * (0.15 + 0.08 * math.cos(animation * 2 * math.pi)),
      ),
      size.width * 0.5,
      colors[0].withOpacity(0.3 + 0.1 * colorAnimation),
      animation,
    );

    // Blob 2 - Purple  
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.8 + 0.1 * math.cos(animation * 2 * math.pi + 1)),
        size.height * (0.3 + 0.1 * math.sin(animation * 2 * math.pi + 1)),
      ),
      size.width * 0.6,
      colors[1].withOpacity(0.25 + 0.1 * colorAnimation),
      animation + 0.3,
    );

    // Blob 3 - Pink
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.5 + 0.15 * math.sin(animation * 2 * math.pi + 2)),
        size.height * (0.7 + 0.1 * math.cos(animation * 2 * math.pi + 2)),
      ),
      size.width * 0.55,
      colors[2].withOpacity(0.2 + 0.1 * colorAnimation),
      animation + 0.6,
    );
  }

  void _drawBlob(Canvas canvas, Offset center, double radius, Color color, double phase) {
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60);

    final path = Path();
    const points = 8;
    
    for (int i = 0; i <= points; i++) {
      final angle = (i / points) * 2 * math.pi;
      final wobble = math.sin(angle * 3 + phase * 2 * math.pi) * 0.15;
      final r = radius * (1 + wobble);
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        // Bezier curve for smooth organic shape
        final prevAngle = ((i - 1) / points) * 2 * math.pi;
        final prevWobble = math.sin(prevAngle * 3 + phase * 2 * math.pi) * 0.15;
        final prevR = radius * (1 + prevWobble);
        final prevX = center.dx + prevR * math.cos(prevAngle);
        final prevY = center.dy + prevR * math.sin(prevAngle);
        
        final cpX = (prevX + x) / 2 + (y - prevY) * 0.2;
        final cpY = (prevY + y) / 2 - (x - prevX) * 0.2;
        
        path.quadraticBezierTo(cpX, cpY, x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Neumorphic button with soft depth effect
class NeumorphicButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final Color color;
  final Color glowColor;
  final BorderRadius borderRadius;

  const NeumorphicButton({
    super.key,
    required this.child,
    this.onPressed,
    this.width = double.infinity,
    this.height = 60,
    this.color = const Color(0xFF1A1A2E),
    this.glowColor = const Color(0xFF00F5D4),
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
  });

  @override
  State<NeumorphicButton> createState() => _NeumorphicButtonState();
}

class _NeumorphicButtonState extends State<NeumorphicButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) {
            setState(() => _isPressed = false);
            widget.onPressed?.call();
          },
          onTapCancel: () => setState(() => _isPressed = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: widget.borderRadius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  widget.glowColor.withOpacity(0.8),
                  widget.glowColor.withOpacity(0.6),
                ],
              ),
              boxShadow: _isPressed
                  ? []
                  : [
                      // Outer glow
                      BoxShadow(
                        color: widget.glowColor.withOpacity(_glowAnimation.value),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                      // Bottom shadow for depth
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
            ),
            transform: _isPressed
                ? (Matrix4.identity()..scale(0.96))
                : Matrix4.identity(),
            transformAlignment: Alignment.center,
            child: Center(child: widget.child),
          ),
        );
      },
    );
  }
}

/// Floating input field with glow effect
class FloatingInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final Color accentColor;
  final String? Function(String?)? validator;

  const FloatingInput({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.accentColor = const Color(0xFF00F5D4),
    this.validator,
  });

  @override
  State<FloatingInput> createState() => _FloatingInputState();
}

class _FloatingInputState extends State<FloatingInput> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1A1A2E).withOpacity(0.9),
            const Color(0xFF16162A).withOpacity(0.9),
          ],
        ),
        border: Border.all(
          color: _isFocused 
              ? widget.accentColor.withOpacity(0.7) 
              : Colors.white.withOpacity(0.1),
          width: _isFocused ? 2 : 1,
        ),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: widget.accentColor.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 0,
                ),
              ]
            : [],
      ),
      child: Focus(
        onFocusChange: (focused) => setState(() => _isFocused = focused),
        child: TextFormField(
          controller: widget.controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
          validator: widget.validator,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint,
            labelStyle: TextStyle(
              color: _isFocused ? widget.accentColor : Colors.white60,
              fontWeight: FontWeight.w500,
            ),
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: widget.accentColor.withOpacity(_isFocused ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                widget.icon,
                color: _isFocused ? widget.accentColor : Colors.white60,
                size: 20,
              ),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }
}

/// Gradient text widget
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;

  const GradientText({
    super.key,
    required this.text,
    required this.style,
    this.gradient = const LinearGradient(
      colors: [Color(0xFF00F5D4), Color(0xFF7B2FFF)],
    ),
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: Text(
        text,
        style: style.copyWith(color: Colors.white),
      ),
    );
  }
}

/// Premium color constants
class PremiumColors {
  static const cyan = Color(0xFF00F5D4);
  static const purple = Color(0xFF7B2FFF);
  static const pink = Color(0xFFFF6B9D);
  static const gold = Color(0xFFFFD93D);
  static const deepBg = Color(0xFF0A0A1A);
  static const surfaceBg = Color(0xFF1A1A2E);
  
  static const premiumGradient = LinearGradient(
    colors: [cyan, purple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
