import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------
/// Existing project theme colors (unchanged) — pulled straight out of
/// your original LoginScreen / SignUpScreen so nothing new is invented.
/// ---------------------------------------------------------------------
class AppColors {
  static const primary = Color(0xff2860F5);
  static const primaryDark = Color(0xff1B49C7);
  static const fieldFill = Color(0xffF5F8FF);
  static const chipBg = Color(0xffEDF2FF);
  static const textDark = Color(0xff111827);
  static const textLabel = Color(0xff374151);
  static const textMuted = Colors.grey;
}

/// ---------------------------------------------------------------------
/// Signature element: a curved header that draws a live heartbeat (ECG)
/// line across a medical-cross badge, then settles into the wave-shaped
/// bottom edge — this replaces the flower illustration from the
/// reference design with something that actually belongs to a
/// healthcare app, and gives Login/Signup a shared, recognizable motif.
/// ---------------------------------------------------------------------
class MedicalCurvedHeader extends StatefulWidget {
  final double height;
  final IconData badgeIcon;

  const MedicalCurvedHeader({
    super.key,
    this.height = 260,
    this.badgeIcon = Icons.local_hospital_rounded,
  });

  @override
  State<MedicalCurvedHeader> createState() => _MedicalCurvedHeaderState();
}

class _MedicalCurvedHeaderState extends State<MedicalCurvedHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveBottomClipper(),
      child: Container(
        height: widget.height,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  size: Size.infinite,
                  painter: _HeartbeatPainter(progress: _controller.value),
                );
              },
            ),
            _Badge(icon: widget.badgeIcon),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  const _Badge({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      width: 64,
      margin: const EdgeInsets.only(bottom: 46),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.primary, size: 32),
    );
  }
}

/// Draws a soft ECG line that "beats" across the header, animating in
/// once on load. Purely decorative — no logic depends on it.
class _HeartbeatPainter extends CustomPainter {
  final double progress;
  _HeartbeatPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final baseline = size.height * 0.32;
    final path = Path()..moveTo(0, baseline);

    final segments = <Offset>[
      Offset(size.width * 0.16, baseline),
      Offset(size.width * 0.24, baseline - 18),
      Offset(size.width * 0.30, baseline + 28),
      Offset(size.width * 0.36, baseline - 46),
      Offset(size.width * 0.42, baseline + 10),
      Offset(size.width * 0.50, baseline),
      Offset(size.width, baseline),
    ];

    for (final p in segments) {
      path.lineTo(p.dx, p.dy);
    }

    final metric = path.computeMetrics().first;
    final drawPath = metric.extractPath(0, metric.length * progress);
    canvas.drawPath(drawPath, linePaint);
  }

  @override
  bool shouldRepaint(covariant _HeartbeatPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Recreates the wave-shaped bottom edge from the reference screenshot,
/// keeping it "elegant and modern" per the brief.
class _WaveBottomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height * 0.82);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.52,
      size.height * 0.88,
    );
    path.quadraticBezierTo(
      size.width * 0.78,
      size.height * 0.76,
      size.width,
      size.height * 0.92,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// ---------------------------------------------------------------------
/// Primary button with a small, tasteful press-scale animation.
/// Behavior (onPressed / disabled-while-loading / spinner) is identical
/// to your original ElevatedButton — only the appearance/feel changed.
/// ---------------------------------------------------------------------
class AnimatedPrimaryButton extends StatefulWidget {
  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  const AnimatedPrimaryButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  State<AnimatedPrimaryButton> createState() => _AnimatedPrimaryButtonState();
}

class _AnimatedPrimaryButtonState extends State<AnimatedPrimaryButton> {
  double _scale = 1;

  void _setScale(double s) {
    if (widget.onPressed == null) return;
    setState(() => _scale = s);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setScale(0.97),
      onTapUp: (_) => _setScale(1),
      onTapCancel: () => _setScale(1),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          width: double.infinity,
          height: 54,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.onPressed == null
                ? AppColors.primary.withOpacity(0.6)
                : AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.28),
                blurRadius: 14,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: widget.isLoading
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.4,
                  ),
                )
              : Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// One shared fade + slide transition so Login <-> Signup always
/// navigates the same premium way, in either direction.
/// ---------------------------------------------------------------------
class FadeSlideRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  FadeSlideRoute({required this.page})
    : super(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.06),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      );
}

/// ---------------------------------------------------------------------
/// Wraps a screen's body content with the shared fade + slide-up
/// entrance animation (used once per screen, on first build).
/// ---------------------------------------------------------------------
class EntranceAnimator extends StatefulWidget {
  final Widget child;
  const EntranceAnimator({super.key, required this.child});

  @override
  State<EntranceAnimator> createState() => _EntranceAnimatorState();
}

class _EntranceAnimatorState extends State<EntranceAnimator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _fade = curved;
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(curved);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Reusable labeled input, styled to match the reference card look
/// while keeping the same fill color your original fields already used.
class LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  const LabeledField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textLabel,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 14,
            ),
            filled: true,
            fillColor: AppColors.fieldFill,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
