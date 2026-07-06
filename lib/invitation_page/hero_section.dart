import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/app_colors.dart';
import '../../../../core/app_text_style.dart';
import '../core/invitation_data.dart';

class HeroSection extends StatelessWidget {
  final InvitationData invitation;

  const HeroSection({super.key, required this.invitation});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1.sh,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(invitation.backgroundImage, fit: BoxFit.cover)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(
                begin: const Offset(1, 1),
                end: const Offset(1.05, 1.05),
                duration: 8.seconds,
              )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(
                begin: const Offset(1, 1),
                end: const Offset(1.06, 1.06),
                duration: 12.seconds,
                curve: Curves.easeInOut,
              ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: .35),
                  Colors.black.withValues(alpha: .65),
                  Colors.black.withValues(alpha: .9),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 35.h),

                  Text(
                        '✦ WEDDING INVITATION ✦',
                        style: AppTextStyles.weddingInvitation,
                      )
                      .animate()
                      .fadeIn(duration: 700.ms)
                      .slideY(begin: -.5, end: 0, curve: Curves.easeOutCubic),

                  SizedBox(height: 30.h),

                  Text(
                    invitation.quoteAr,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.amiri(
                      fontSize: 28.sp,
                      height: 2,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      shadows: [
                        Shadow(
                          color: const Color(
                            0xFFD4AF37,
                          ).withOpacity(.25),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(
                    duration: 1200.ms,
                  )
                      .scale(
                    begin: const Offset(.92, .92),
                    end: const Offset(1, 1),
                    curve: Curves.easeOutBack,
                  ),

                  const Spacer(),

                  Text(
                        invitation.groomName,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.heroTitle,
                      )
                      .animate()
                      .fadeIn(delay: 900.ms, duration: 1200.ms)
                      .slideY(begin: .8, end: 0, curve: Curves.easeOutBack),

                  SizedBox(height: 10.h),

                  Text(
                        "&",
                        style: AppTextStyles.heroTitle.copyWith(
                          fontSize: 48.sp,
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 1200.ms)
                      .scale(
                        begin: const Offset(.3, .3),
                        end: const Offset(1, 1),
                        curve: Curves.elasticOut,
                      ),

                  SizedBox(height: 10.h),

                  Text(
                        invitation.brideName,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.heroTitle,
                      )
                      .animate()
                      .fadeIn(delay: 1500.ms, duration: 1200.ms)
                      .slideY(begin: .8, end: 0, curve: Curves.easeOutBack),

                  SizedBox(height: 30.h),

                  Text(
                    'Join us as we celebrate our love',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.saveDate,
                  ).animate().fadeIn(delay: 2000.ms, duration: 800.ms),

                  SizedBox(height: 14.h),

                  Text(
                    'TOGETHER WITH THEIR FAMILIES',
                    style: AppTextStyles.together,
                  ).animate().fadeIn(delay: 2400.ms).slideY(begin: .3, end: 0),

                  SizedBox(height: 30.h),

                  Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 14.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF171717),
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                            color: Colors.white.withOpacity(.04),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                color: const Color(0xFFD4AF37).withOpacity(.15),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Icon(
                                Icons.calendar_month_outlined,
                                color: const Color(0xFFD4AF37),
                                size: 22.sp,
                              ),
                            ),

                            SizedBox(width: 12.w),

                            Text(
                              DateFormat(
                                'MMMM d, yyyy',
                              ).format(invitation.weddingDate).toUpperCase(),
                              style: AppTextStyles.date.copyWith(
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 2800.ms, duration: 1000.ms)
                      .slideY(begin: .8, end: 0, curve: Curves.easeOutCubic)
                      .scale(
                        begin: const Offset(.8, .8),
                        end: const Offset(1, 1),
                      ),

                  SizedBox(height: 24.h),

                  Text(
                    'Scroll to explore',
                    style: AppTextStyles.together,
                  ).animate().fadeIn(delay: 3500.ms),

                  SizedBox(height: 8.h),

                  Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.offWhite,
                        size: 42.sp,
                      )
                      .animate(
                        delay: 3800.ms,
                        onPlay: (controller) => controller.repeat(),
                      )
                      .moveY(
                        begin: 0,
                        end: 12,
                        duration: 900.ms,
                        curve: Curves.easeInOut,
                      )
                      .then()
                      .moveY(
                        begin: 12,
                        end: 0,
                        duration: 900.ms,
                        curve: Curves.easeInOut,
                      ),

                  SizedBox(height: 25.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
