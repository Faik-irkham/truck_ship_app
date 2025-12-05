import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:truck_ship_app/home_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  // swipe knob state & controller
  double _dragX = 0.0;
  bool _completed = false;
  late double _maxDrag;
  late final AnimationController _knobController;

  // intro animations
  late final AnimationController _introController;
  late final Animation<double> _imageOpacity;
  late final Animation<Offset> _imageOffset;
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _titleOffset;
  late final Animation<double> _descOpacity;
  late final Animation<Offset> _descOffset;
  late final Animation<double> _pillOpacity;
  late final Animation<Offset> _pillOffset;
  late final Animation<double> _knobIntroScale;

  @override
  void initState() {
    super.initState();

    _knobController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _knobController.addListener(() {
      if (_maxDrag > 0) {
        setState(() {
          _dragX = _knobController.value * _maxDrag;
        });
      }
    });

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    // stagger animations
    _imageOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
      ),
    );
    _imageOffset = Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _introController,
            curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
          ),
        );

    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.35, 0.55, curve: Curves.easeOut),
      ),
    );
    _titleOffset = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _introController,
            curve: const Interval(0.35, 0.55, curve: Curves.easeOut),
          ),
        );

    _descOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.5, 0.7, curve: Curves.easeOut),
      ),
    );
    _descOffset = Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _introController,
            curve: const Interval(0.5, 0.7, curve: Curves.easeOut),
          ),
        );

    _pillOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
      ),
    );
    _pillOffset = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _introController,
            curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
          ),
        );

    _knobIntroScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.78, 1.0, curve: Curves.elasticOut),
      ),
    );

    _introController.forward();
  }

  @override
  void dispose() {
    _knobController.dispose();
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double horizontalPadding = 20.0;
    final double pillWidth = size.width - horizontalPadding * 2;
    _maxDrag = pillWidth - 70;
    if (_maxDrag < 0) _maxDrag = 0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // image area (~75%)
            Expanded(
              flex: 3,
              child: SlideTransition(
                position: _imageOffset,
                child: FadeTransition(
                  opacity: _imageOpacity,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/ship_tr.jpg',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                      // gradient
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 220,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.white.withOpacity(0.95),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // small page indicator
                      Positioned(
                        left: 18,
                        bottom: 28,
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 28,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // bottom content (~25%)
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    // title
                    SlideTransition(
                      position: _titleOffset,
                      child: FadeTransition(
                        opacity: _titleOpacity,
                        child: Text(
                          'Easy Shipping,\nSmarter Business',
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            height: 1.02,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // desc
                    SlideTransition(
                      position: _descOffset,
                      child: FadeTransition(
                        opacity: _descOpacity,
                        child: Text(
                          'Smart shipping saves time, cuts costs, and grows businesses faster.',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey[700],
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    // premium swipe pill
                    SlideTransition(
                      position: _pillOffset,
                      child: FadeTransition(
                        opacity: _pillOpacity,
                        child: _buildPremiumSwipePill(pillWidth),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumSwipePill(double width) {
    final double pillHeight = 64;
    final double knobSize = 56;

    // progress fraction 0..1
    final double progress = (_maxDrag <= 0)
        ? 0.0
        : (_dragX / _maxDrag).clamp(0.0, 1.0);

    // glow intensity when near complete
    final bool glowing = progress >= 0.85;

    return SizedBox(
      width: width,
      height: pillHeight,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // base pill with subtle diagonal gradient
          Container(
            height: pillHeight,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFCBB8FF), // light lavender
                  Color(0xFFA88BFF), // deeper purple
                ],
              ),
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  offset: const Offset(0, 8),
                  blurRadius: 24,
                ),
              ],
            ),
          ),

          // PROGRESS using fixed width (avoid FractionallySizedBox NaN)
          if (progress > 0)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(36),
                child: SizedBox(
                  width: width * progress,
                  height: pillHeight,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color.lerp(
                                const Color(0xFFCBB8FF),
                                const Color(0xFFFFF7FF),
                                progress * 0.8,
                              ) ??
                              const Color(0xFFCBB8FF),
                          Color.lerp(
                                const Color(0xFFA88BFF),
                                const Color(0xFFDBB8FF),
                                progress * 0.8,
                              ) ??
                              const Color(0xFFA88BFF),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // frosted white circle behind icon (left)
          Positioned(
            left: 18,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.all_inbox_rounded,
                size: 20,
                color: Colors.black87,
              ),
            ),
          ),

          // center text & chevrons
          Positioned.fill(
            child: Row(
              children: [
                const SizedBox(
                  width: 18 + 44 + 8,
                ), // space for left icon + padding
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 68.0),
                  child: Text(
                    'Swipe to Start',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 18.0),
                  child: Row(
                    children: const [
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.white70,
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // draggable knob with glass gradient + glow
          Positioned(
            left: 8 + _dragX.clamp(0.0, _maxDrag),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onHorizontalDragUpdate: (details) {
                if (_knobController.isAnimating) _knobController.stop();

                setState(() {
                  _dragX += details.delta.dx;
                  if (_dragX < 0) _dragX = 0;
                  if (_dragX > _maxDrag) _dragX = _maxDrag;
                });

                if (_maxDrag > 0) {
                  _knobController.value = (_dragX / _maxDrag).clamp(0.0, 1.0);
                }
              },
              onHorizontalDragEnd: (details) {
                if (_maxDrag <= 0) return;

                final threshold = 0.85;
                final progressEnd = (_dragX / _maxDrag);

                if (progressEnd > threshold) {
                  _knobController.animateTo(1.0).then((_) {
                    setState(() {
                      _dragX = _maxDrag;
                      _completed = true;
                    });
                    _onComplete();
                  });
                } else {
                  _knobController.animateTo(0.0).then((_) {
                    setState(() {
                      _dragX = 0.0;
                    });
                  });
                }
              },
              child: ScaleTransition(
                scale: _knobIntroScale,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFFFFFFF), Color(0xFFF7F6FF)],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(glowing ? 0.20 : 0.12),
                        blurRadius: glowing ? 28 : 12,
                        offset: const Offset(0, 10),
                      ),
                      if (glowing)
                        BoxShadow(
                          color: const Color(0xFFA88BFF).withOpacity(0.25),
                          blurRadius: 22,
                          spreadRadius: 2,
                        ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      _completed
                          ? Icons.check_rounded
                          : Icons.chevron_right_rounded,
                      size: 28,
                      color: const Color(0xFF6B21A8),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomePage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetAnim = Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut));
          final fade = Tween<double>(begin: 0.0, end: 1.0).animate(animation);
          return SlideTransition(
            position: offsetAnim,
            child: FadeTransition(opacity: fade, child: child),
          );
        },
      ),
    );
  }

  void _onComplete() {
    Future.delayed(const Duration(milliseconds: 120), () {
      _navigateToHome();
    });
  }
}
