import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import '../../app/theme/animations.dart';
import '../../app/theme/colors.dart';

class GlassCard extends StatefulWidget {
  final Widget child;
  final double? width;
  final double? height;
  final double borderRadius;
  final double blur;
  final double tint;
  final double borderOpacity;
  final double elevation;
  final Color? shadowColor;
  final bool shimmerOnHover;
  final bool floatAnimation;
  final bool parallaxEffect;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.borderRadius = 24,
    this.blur = 30,
    this.tint = 0.12,
    this.borderOpacity = 0.25,
    this.elevation = 20,
    this.shadowColor,
    this.shimmerOnHover = true,
    this.floatAnimation = false,
    this.parallaxEffect = true,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;
  bool _isPressed = false;
  Offset _parallaxOffset = Offset.zero;
  StreamSubscription? _gyroScopeSubscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    if (widget.floatAnimation) {
      _controller.repeat(reverse: true);
    }

    if (widget.parallaxEffect) {
      _gyroScopeSubscription = gyroscopeEventStream().listen((
        GyroscopeEvent event,
      ) {
        if (mounted) {
          setState(() {
            _parallaxOffset = Offset(
              (_parallaxOffset.dx + event.y * 0.5).clamp(-12.0, 12.0),
              (_parallaxOffset.dy + event.x * 0.5).clamp(-12.0, 12.0),
            );
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _gyroScopeSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget cardBody = AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double floatY =
            widget.floatAnimation
                ? (Curves.easeInOut.transform(_controller.value) * 10 - 5)
                : 0;
        return Transform(
          transform:
              Matrix4.identity()
                ..setEntry(3, 2, 0.0015)
                ..rotateX(_parallaxOffset.dy * 0.01 + (_isHovered ? 0.02 : 0))
                ..rotateY(_parallaxOffset.dx * 0.01 + (_isHovered ? 0.02 : 0))
                ..translate(0.0, floatY, 0.0),
          alignment: Alignment.center,
          child: AnimatedScale(
            scale: _isPressed ? 0.96 : (_isHovered ? 1.02 : 1.0),
            duration: HackZenAnimations.micro,
            child: Container(
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: (widget.shadowColor ?? HackZenColors.violet)
                        .withValues(alpha: _isPressed ? 0.15 : 0.3),
                    blurRadius: _isPressed ? 10 : widget.elevation * 1.5,
                    offset: Offset(
                      -_parallaxOffset.dx * 1.5,
                      12 - _parallaxOffset.dy * 1.5,
                    ),
                    spreadRadius: -4,
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                  if (_isHovered)
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.05),
                      blurRadius: 40,
                      spreadRadius: 2,
                    ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: widget.blur,
                    sigmaY: widget.blur,
                  ),
                  child: Container(
                    padding: widget.padding,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        stops: const [0, 0.4, 1],
                        colors: [
                          Colors.white.withValues(alpha: widget.tint * 1.5),
                          Colors.white.withValues(alpha: widget.tint),
                          Colors.white.withValues(alpha: widget.tint * 0.5),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      border: Border.all(
                        color: Colors.white.withValues(
                          alpha: widget.borderOpacity,
                        ),
                        width: 1.5,
                      ),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        widget.child,
                        Positioned.fill(
                          child: IgnorePointer(
                            child: _GlassHighlight(
                              borderRadius: widget.borderRadius,
                              parallaxX: _parallaxOffset.dx,
                              parallaxY: _parallaxOffset.dy,
                            ),
                          ),
                        ),
                        if (widget.shimmerOnHover)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: _ShimmerEffect(
                                borderRadius: widget.borderRadius,
                                isActive: _isHovered,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child:
          widget.onTap != null
              ? GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTapDown: (_) => setState(() => _isPressed = true),
                onTapUp: (_) => setState(() => _isPressed = false),
                onTapCancel: () => setState(() => _isPressed = false),
                onTap: widget.onTap,
                child: cardBody,
              )
              : cardBody,
    );
  }
}

class _GlassHighlight extends StatelessWidget {
  final double borderRadius;
  final double parallaxX;
  final double parallaxY;

  const _GlassHighlight({
    required this.borderRadius,
    required this.parallaxX,
    required this.parallaxY,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: RadialGradient(
          center: Alignment(
            (-0.5 + parallaxX * 0.05).clamp(-1.0, 1.0),
            (-0.5 + parallaxY * 0.05).clamp(-1.0, 1.0),
          ),
          radius: 1.5,
          colors: [Colors.white.withValues(alpha: 0.1), Colors.transparent],
        ),
      ),
    );
  }
}

class _ShimmerEffect extends StatelessWidget {
  final double borderRadius;
  final bool isActive;
  const _ShimmerEffect({required this.borderRadius, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isActive ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: -2.0, end: 3.0),
        duration: const Duration(milliseconds: 2000),
        builder: (context, value, child) {
          if (!isActive) return const SizedBox.shrink();
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [value - 0.4, value, value + 0.4],
                colors: [
                  Colors.transparent,
                  Colors.white.withValues(alpha: 0.25),
                  Colors.transparent,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
