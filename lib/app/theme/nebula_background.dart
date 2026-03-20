import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/colors.dart';

class NebulaBackground extends StatefulWidget {
  final Widget? child;
  const NebulaBackground({super.key, this.child});

  @override
  State<NebulaBackground> createState() => _NebulaBackgroundState();
}

class _NebulaBackgroundState extends State<NebulaBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        children: [
          Container(color: HackZenColors.background),

          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Stack(
                children: [
                  _NebulaOrb(
                    color: HackZenColors.violet,
                    size: 600,
                    offset: Offset(
                      70 * sin(_controller.value * 2 * pi),
                      50 * cos(_controller.value * 2 * pi),
                    ),
                    alignment: Alignment.topLeft,
                  ),
                  _NebulaOrb(
                    color: HackZenColors.cyan,
                    size: 500,
                    offset: Offset(
                      -60 * cos(_controller.value * 2 * pi),
                      70 * sin(_controller.value * 2 * pi),
                    ),
                    alignment: Alignment.topRight,
                  ),
                  _NebulaOrb(
                    color: HackZenColors.pink,
                    size: 550,
                    offset: Offset(
                      50 * sin(_controller.value * 2 * pi + pi / 2),
                      -60 * cos(_controller.value * 2 * pi + pi / 2),
                    ),
                    alignment: Alignment.bottomLeft,
                  ),
                  _NebulaOrb(
                    color: HackZenColors.amber,
                    size: 480,
                    offset: Offset(
                      -55 * cos(_controller.value * 2 * pi + pi / 3),
                      40 * sin(_controller.value * 2 * pi + pi / 3),
                    ),
                    alignment: Alignment.bottomRight,
                  ),
                ],
              );
            },
          ),

          const _StarField(starCount: 200),

          const _ParticleSystem(particleCount: 60),

          const _GridOverlay(),

          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.2,
                colors: [
                  Colors.transparent,
                  HackZenColors.background.withValues(alpha: 0.7),
                ],
                stops: const [0.3, 1.0],
              ),
            ),
          ),

          if (widget.child != null) widget.child!,
        ],
      ),
    );
  }
}

class _NebulaOrb extends StatelessWidget {
  final Color color;
  final double size;
  final Offset offset;
  final Alignment alignment;

  const _NebulaOrb({
    required this.color,
    required this.size,
    required this.offset,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Transform.translate(
        offset: offset,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                color.withValues(alpha: 0.22),
                color.withValues(alpha: 0.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StarField extends StatelessWidget {
  final int starCount;
  const _StarField({required this.starCount});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _StarPainter(starCount), size: Size.infinite);
  }
}

class _StarPainter extends CustomPainter {
  final int starCount;
  final List<Offset> stars = [];
  final List<double> sizes = [];

  _StarPainter(this.starCount) {
    final random = Random(42);
    for (int i = 0; i < starCount; i++) {
      stars.add(Offset(random.nextDouble(), random.nextDouble()));
      sizes.add(random.nextDouble() * 2 + 1);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    for (int i = 0; i < stars.length; i++) {
      final pos = Offset(stars[i].dx * size.width, stars[i].dy * size.height);
      canvas.drawCircle(
        pos,
        sizes[i] * 0.5,
        paint..color = Colors.white.withValues(alpha: 0.5),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ParticleSystem extends StatefulWidget {
  final int particleCount;
  const _ParticleSystem({required this.particleCount});

  @override
  State<_ParticleSystem> createState() => _ParticleSystemState();
}

class _ParticleSystemState extends State<_ParticleSystem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    final random = Random();
    for (int i = 0; i < widget.particleCount; i++) {
      particles.add(
        _Particle(
          random.nextDouble(),
          random.nextDouble(),
          random.nextDouble() * 2 + 1,
          random.nextDouble() * 2 * pi,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlePainter(particles, _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  final double x;
  final double y;
  final double size;
  final double angle;
  _Particle(this.x, this.y, this.size, this.angle);
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;

  _ParticlePainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = HackZenColors.violet.withValues(alpha: 0.3);
    for (final p in particles) {
      final yPos = ((p.y - progress) % 1.0) * size.height;
      final xPos = (p.x * size.width) + sin(progress * 2 * pi + p.angle) * 20;
      canvas.drawCircle(Offset(xPos, yPos), p.size * 0.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _GridOverlay extends StatelessWidget {
  const _GridOverlay();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter(), size: Size.infinite);
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.white.withValues(alpha: 0.05)
          ..strokeWidth = 1.0;

    const double step = 80.0;
    for (double i = 0; i < size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += step) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
