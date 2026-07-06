import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/invitation_data.dart';
import 'golden_leaves_effect.dart';
import 'invitation_page.dart';

class SplashPage extends StatefulWidget {
   SplashPage({super.key});

  static const Color _gold = Color(0xFFD4AF37);
  static const AssetImage _image =
  AssetImage('assets/images/ashraf.png');

  final invitation = InvitationData.data;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController glowController;
  late final Timer _timer;

  bool _imageLoaded = false;
  bool _minTimePassed = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _timer = Timer(const Duration(seconds: 4), () {
      _minTimePassed = true;
      _tryNavigate();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    precacheImage(
      SplashPage._image,
      context,
    ).then((_) {
      if (!mounted) return;

      _imageLoaded = true;
      _tryNavigate();
    });
  }

  void _tryNavigate() {
    if (!mounted || _navigated) return;

    if (_imageLoaded && _minTimePassed) {
      _navigated = true;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 900),
          pageBuilder: (_, __, ___) => const InvitationPage(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3A2E22),
              Color(0xFF1A1715),
              Color(0xFF0B0B0B),
            ],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(
              child: IgnorePointer(
                child: GoldenLeavesEffect(),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: glowController,
                    builder: (_, child) {
                      return Container(
                        width: 180.w,
                        height: 180.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: SplashPage._gold,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: SplashPage._gold.withOpacity(
                                0.25 + (glowController.value * 0.25),
                              ),
                              blurRadius:
                              20 + (glowController.value * 25),
                              spreadRadius:
                              glowController.value * 5,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image(
                            image: SplashPage._image,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            gaplessPlayback: true,
                          ),
                        ),
                      );
                    },
                  )
                      .animate()
                      .fadeIn(duration: 1200.ms)
                      .scale(
                    begin: const Offset(.7, .7),
                    end: const Offset(1, 1),
                    curve: Curves.easeOutBack,
                  ),

                  SizedBox(height: 35.h),

                  Text(
                    '${widget.invitation.groomName} & ${widget.invitation.brideName}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: SplashPage._gold,
                      fontSize: 34.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 500.ms)
                      .slideY(begin: .3, end: 0),

                  SizedBox(height: 12.h),

                  Text(
                    'Wedding Invitation',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16.sp,
                      letterSpacing: 3,
                    ),
                  ).animate().fadeIn(delay: 900.ms),

                  SizedBox(height: 30.h),

                  Container(
                    width: 120.w,
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          SplashPage._gold,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: 1200.ms).scaleX(),

                  SizedBox(height: 25.h),

                  SizedBox(
                    width: 26.w,
                    height: 26.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: SplashPage._gold,
                    ),
                  ).animate().fadeIn(delay: 1500.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}