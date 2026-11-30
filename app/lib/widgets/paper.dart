import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_state.dart';
import '../core/motion.dart';
import '../core/theme.dart';

/// v2.1.0 暖纸手账组件库：纸肌理 / 纸片 / 和纸胶带 / 墨线 / 印章 /
/// 按压反馈 / 弹簧入场 / 微光加载。全部动效走 motionDuration（off/reduced/normal）。

// ---------------- 纸肌理 ----------------

/// 程序化纸纤维肌理（固定种子，无外部资源）。作为覆盖层叠在纸色背景上。
class PaperTexture extends StatelessWidget {
  const PaperTexture({super.key, this.opacity = 1.0});

  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Opacity(
        opacity: opacity,
        child: CustomPaint(painter: _PaperFiberPainter(), size: Size.infinite),
      ),
    );
  }
}

class _PaperFiberPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final math.Random rng = math.Random(20261130);
    final int fibers = math.min(220, (size.width * size.height / 2600).round());
    final Paint fiber = Paint()
      ..color = AppColors.ink.withAlpha(9)
      ..strokeWidth = 0.7
      ..strokeCap = StrokeCap.round;
    final Paint speck = Paint()..color = AppColors.mocha.withAlpha(7);
    for (int i = 0; i < fibers; i++) {
      final double x = rng.nextDouble() * size.width;
      final double y = rng.nextDouble() * size.height;
      final double a = rng.nextDouble() * math.pi;
      final double len = 2 + rng.nextDouble() * 5;
      canvas.drawLine(
        Offset(x, y),
        Offset(x + math.cos(a) * len, y + math.sin(a) * len),
        fiber,
      );
    }
    for (int i = 0; i < fibers ~/ 3; i++) {
      canvas.drawCircle(
        Offset(rng.nextDouble() * size.width, rng.nextDouble() * size.height),
        0.6 + rng.nextDouble() * 0.8,
        speck,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PaperFiberPainter oldDelegate) => false;
}

/// 纸面背景：纸色 + 肌理覆盖，child 叠在其上。
class PaperBackground extends StatelessWidget {
  const PaperBackground({super.key, required this.child, this.color = AppColors.paper});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const PaperTexture(),
          child,
        ],
      ),
    );
  }
}

// ---------------- 纸片 ----------------

/// 手账纸片：小圆角、软阴影、可选微旋转。替代旧圆角卡片。
class PaperSheet extends StatelessWidget {
  const PaperSheet({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin = EdgeInsets.zero,
    this.rotate = 0,
    this.color = AppColors.paperWhite,
    this.elevated = true,
  });

  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final double rotate;
  final Color color;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final Widget sheet = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
        boxShadow: elevated
            ? <BoxShadow>[
                BoxShadow(
                  color: AppColors.ink.withAlpha(22),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: AppColors.ink.withAlpha(10),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: child,
    );
    if (rotate == 0) return sheet;
    return Transform.rotate(angle: rotate, child: sheet);
  }
}

// ---------------- 和纸胶带 ----------------

class WashiTape extends StatelessWidget {
  const WashiTape({
    super.key,
    this.color = AppColors.tapeRose,
    this.width = 62,
    this.height = 17,
    this.angle = -0.06,
  });

  final Color color;
  final double width;
  final double height;
  final double angle;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: CustomPaint(
        size: Size(width, height),
        painter: _TapePainter(color),
      ),
    );
  }
}

class _TapePainter extends CustomPainter {
  _TapePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final math.Random rng = math.Random(color.toARGB32() & 0xFFFF);
    final Path path = Path();
    // 手撕毛边
    path.moveTo(0, 1.5);
    for (double x = 0; x <= size.width; x += 4) {
      path.lineTo(x, rng.nextDouble() * 2.2);
    }
    path.lineTo(size.width, size.height - 1.5);
    for (double x = size.width; x >= 0; x -= 4) {
      path.lineTo(x, size.height - rng.nextDouble() * 2.2);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color.withAlpha(168));
    // 斜纹
    final Paint stripe = Paint()
      ..color = Colors.white.withAlpha(36)
      ..strokeWidth = 2.4;
    canvas.save();
    canvas.clipPath(path);
    for (double x = -size.height; x < size.width + size.height; x += 8) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), stripe);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TapePainter oldDelegate) => oldDelegate.color != color;
}

// ---------------- 墨线 ----------------

/// 手绘感分隔线。
class InkDivider extends StatelessWidget {
  const InkDivider({super.key, this.height = 10, this.color = AppColors.inkFaint});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, height),
      painter: _InkLinePainter(color),
    );
  }
}

class _InkLinePainter extends CustomPainter {
  _InkLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final math.Random rng = math.Random(11);
    final Path path = Path()..moveTo(0, size.height / 2);
    for (double x = 0; x <= size.width; x += 6) {
      path.lineTo(x, size.height / 2 + (rng.nextDouble() - 0.5) * 1.6);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withAlpha(120)
        ..strokeWidth = 0.9
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _InkLinePainter oldDelegate) => oldDelegate.color != color;
}

// ---------------- 印章 ----------------

class StampBadge extends StatelessWidget {
  const StampBadge({
    super.key,
    required this.label,
    this.color = AppColors.rose,
    this.rotate = -0.05,
    this.fontSize = 10,
  });

  final String label;
  final Color color;
  final double rotate;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          border: Border.all(color: color.withAlpha(150), width: 1.1),
          borderRadius: BorderRadius.circular(3),
          color: color.withAlpha(14),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: kSerifFamily,
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            color: color,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}

// ---------------- 按压反馈 ----------------

/// 按压缩放 + 触感反馈。替代裸 GestureDetector 卡片。
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 0.975,
    this.haptic = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final bool animate = state.motion != 'off';
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap == null
          ? null
          : () {
              if (widget.haptic && state.motion != 'off') {
                HapticFeedback.selectionClick();
              }
              widget.onTap!();
            },
      onLongPress: widget.onLongPress == null
          ? null
          : () {
              if (widget.haptic && state.motion != 'off') {
                HapticFeedback.mediumImpact();
              }
              widget.onLongPress!();
            },
      child: AnimatedScale(
        scale: _down && animate ? widget.scale : 1,
        duration: motionDuration(state, const Duration(milliseconds: 130)),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

// ---------------- 弹簧入场 ----------------

/// 列表条目入场：淡入 + 上浮 + 微转正，按 index 级联（封顶 6 级）。
/// 以内容 key 区分：只有新出现的条目会播放。
class SpringEntrance extends StatelessWidget {
  const SpringEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.dy = 16,
  });

  final Widget child;
  final int index;
  final double dy;

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    if (state.motion == 'off') return child;
    final double start = math.min(index * 0.09, 0.45);
    final Duration dur = motionDuration(
      state,
      Duration(milliseconds: 420 + (index * 70).clamp(0, 350)),
    );
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: dur,
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
      builder: (BuildContext context, double t, Widget? c) {
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - t) * dy),
            child: Transform.rotate(angle: (1 - t) * 0.012, child: c),
          ),
        );
      },
      child: child,
    );
  }
}

// ---------------- 微光加载 ----------------

/// 纸面微光骨架屏，替代系统进度圈。
class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({super.key, this.lines = 3, this.height = 14});

  final int lines;
  final double height;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    final AppState state = AppScope.read(context);
    _controller = AnimationController(
      vsync: this,
      duration: motionDuration(state, const Duration(milliseconds: 1300)),
    );
    if (state.motion != 'off') _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final List<double> widths = <double>[0.92, 0.78, 0.6, 0.84, 0.5];
    final Widget bars = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List<Widget>.generate(widget.lines, (int i) {
        return Padding(
          padding: EdgeInsets.only(bottom: i == widget.lines - 1 ? 0 : 10),
          child: FractionallySizedBox(
            widthFactor: widths[i % widths.length],
            child: Container(
              height: widget.height,
              decoration: BoxDecoration(
                color: AppColors.paperDeep,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );
      }),
    );
    if (state.motion == 'off') return bars;
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (Rect bounds) {
            final double dx = (_controller.value * 2 - 0.5) * bounds.width;
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: <Color>[
                AppColors.paperDeep,
                AppColors.paperWhite.withAlpha(230),
                AppColors.paperDeep,
              ],
              stops: const <double>[0.3, 0.5, 0.7],
              transform: _SlideGradient(dx),
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: bars,
    );
  }
}

class _SlideGradient extends GradientTransform {
  const _SlideGradient(this.dx);

  final double dx;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(dx, 0, 0);
}

/// 居中的加载视图（骨架屏版）。
class PaperLoading extends StatelessWidget {
  const PaperLoading({super.key, this.text = '加载中…'});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const ShimmerLoading(lines: 3),
            const SizedBox(height: 14),
            Center(
              child: Text(
                text,
                style: serifStyle(size: 12, weight: FontWeight.w400, color: AppColors.inkSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }
}