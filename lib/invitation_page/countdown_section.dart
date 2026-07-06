import 'dart:async';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_text_style.dart';
import '../core/invitation_data.dart';

class CountdownSection extends StatefulWidget {
  final InvitationData invitation;

  const CountdownSection({super.key, required this.invitation});

  @override
  State<CountdownSection> createState() => _CountdownSectionState();
}

class _CountdownSectionState extends State<CountdownSection> {
  late Duration remainingTime;

  Timer? timer;

  @override
  void initState() {
    super.initState();

    remainingTime = widget.invitation.weddingDate.difference(DateTime.now());

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      setState(() {
        remainingTime = widget.invitation.weddingDate.difference(
          DateTime.now(),
        );
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (remainingTime.isNegative) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Text("🎉 We're Married 🎉", style: AppTextStyles.sectionTitle),
      );
    }

    final days = remainingTime.inDays;
    final hours = remainingTime.inHours.remainder(24);
    final minutes = remainingTime.inMinutes.remainder(60);
    final seconds = remainingTime.inSeconds.remainder(60);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
                width: 240.w,
                height: 240.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFD4AF37).withOpacity(.04),
                ),
              )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scaleXY(begin: 1, end: 1.15, duration: 4.seconds),

          Column(
            children: [
              Text(
                '✦ Counting down to forever ✦',
                style: AppTextStyles.sectionTitle,
              ).animate().fadeIn().slideY(begin: .3, end: 0),

              SizedBox(height: 24.h),

              Text(
                DateFormat(
                  'MMMM d, yyyy',
                ).format(widget.invitation.weddingDate),
                style: AppTextStyles.date,
              ).animate().fadeIn(delay: 300.ms).slideX(begin: -.5, end: 0),

              SizedBox(height: 12.h),

              Text(
                '${DateFormat('h:mm a').format(widget.invitation.weddingDate)} • ${widget.invitation.venueName}',
                style: AppTextStyles.saveDate,
              ).animate().fadeIn(delay: 600.ms).slideX(begin: .5, end: 0),

              SizedBox(height: 32.h),

              Row(
                children: [
                  Expanded(
                    child: TimeCard(
                      value: days.toString().padLeft(2, '0'),
                      label: 'Days',
                    ).animate().fadeIn(delay: 800.ms).scale(),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: TimeCard(
                      value: hours.toString().padLeft(2, '0'),
                      label: 'Hours',
                    ).animate().fadeIn(delay: 1000.ms).scale(),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: TimeCard(
                      value: minutes.toString().padLeft(2, '0'),
                      label: 'Minutes',
                    ).animate().fadeIn(delay: 1200.ms).scale(),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: TimeCard(
                      value: seconds.toString().padLeft(2, '0'),
                      label: 'Seconds',
                    ).animate().fadeIn(delay: 1400.ms).scale(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TimeCard extends StatelessWidget {
  final String value;
  final String label;

  const TimeCard({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 82.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(
              color: Colors.white.withOpacity(.25),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.35),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22.r),
            child: Stack(
              children: [
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(),
                ),

                Positioned.fill(
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF2A2620), Color(0xFF211E19)],
                            ),
                          ),
                        ),
                      ),

                      Container(
                        height: 1,
                        color: Colors.white.withOpacity(.12),
                      ),

                      Expanded(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF1A1815), Color(0xFF121212)],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: Text(
                      value,
                      key: ValueKey(value),
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 42.sp,
                        fontWeight: FontWeight.w600,
                        foreground: Paint()
                          ..shader = const LinearGradient(
                            colors: [
                              Color(0xFFF4DE8B),
                              Color(0xFFD4AF37),
                              Color(0xFF8D6B1D),
                            ],
                          ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 12.h),

        Text(label.toUpperCase(), style: AppTextStyles.countdownLabel),
      ],
    );
  }
}
