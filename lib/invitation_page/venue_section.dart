import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_colors.dart';
import '../core/app_text_style.dart';
import '../core/invitation_data.dart';

class VenueSection extends StatelessWidget {
  final InvitationData invitation;

  const VenueSection({
    super.key,
    required this.invitation,
  });

  Future<void> _openMap() async {
    final uri = Uri.parse(invitation.mapUrl);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(28.w),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: AppColors.primary.withOpacity(.35),
          ),
        ),
        child: Column(
          children: [
            /// LOCATION ICON
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 70.w,
                  height: 70.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(
                      0xFFD4AF37,
                    ).withOpacity(.25),
                  ),
                )
                    .animate(
                  onPlay: (c) => c.repeat(),
                )
                    .scale(
                  begin: const Offset(.5, .5),
                  end: const Offset(2.2, 2.2),
                  duration: 1600.ms,
                )
                    .fadeOut(
                  begin: .9,
                  duration: 1600.ms,
                ),

                Container(
                  width: 55.w,
                  height: 55.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(
                      0xFFD4AF37,
                    ).withOpacity(.18),
                  ),
                )
                    .animate(
                  onPlay: (c) => c.repeat(),
                )
                    .scale(
                  begin: const Offset(.5, .5),
                  end: const Offset(1.8, 1.8),
                  duration: 1600.ms,
                  delay: 600.ms,
                )
                    .fadeOut(
                  begin: .9,
                  duration: 1600.ms,
                ),

                Container(
                  width: 78.w,
                  height: 78.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(
                      .12,
                    ),
                    borderRadius:
                    BorderRadius.circular(
                      24.r,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withOpacity(.25),
                        blurRadius: 18,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.location_on_rounded,
                    color: AppColors.primary,
                    size: 38.sp,
                  ),
                )
                    .animate()
                    .fadeIn()
                    .scale(
                  begin: const Offset(.2, .2),
                  end: const Offset(1, 1),
                  curve: Curves.elasticOut,
                  duration: 900.ms,
                ),
              ],
            ),

            SizedBox(height: 34.h),

            Text(
              'Wedding Venue',
              style: AppTextStyles.sectionTitle,
            )
                .animate()
                .fadeIn()
                .slideY(
              begin: -.3,
              end: 0,
            ),

            SizedBox(height: 24.h),

            Text(
              invitation.venueName,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLarge,
            )
                .animate()
                .fadeIn(
              delay: 300.ms,
            )
                .slideX(
              begin: -.5,
              end: 0,
            ),

            SizedBox(height: 12.h),

            Text(
              invitation.venueAddress,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            )
                .animate()
                .fadeIn(
              delay: 500.ms,
            )
                .slideX(
              begin: .5,
              end: 0,
            ),

            SizedBox(height: 28.h),

            Container(
              width: 120.w,
              height: 1,
              color: AppColors.primary.withOpacity(
                .3,
              ),
            )
                .animate()
                .fadeIn(
              delay: 700.ms,
            )
                .scaleX(),

            SizedBox(height: 28.h),

            GestureDetector(
              onTap: _openMap,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 14.h,
                ),
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(
                    30.r,
                  ),
                  border: Border.all(
                    color: AppColors.primary,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.map_outlined,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),

                    SizedBox(width: 10.w),

                    Text(
                      'Open Location',
                      style:
                      AppTextStyles.bodyMedium
                          .copyWith(
                        color:
                        AppColors.primary,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    SizedBox(width: 8.w),

                    Icon(
                      Icons.arrow_forward,
                      color: AppColors.primary,
                      size: 18.sp,
                    ),
                  ],
                ),
              ),
            )
                .animate()
                .fadeIn(
              delay: 900.ms,
            )
                .slideY(
              begin: .6,
              end: 0,
            )
                .scale(
              begin: const Offset(.8, .8),
              end: const Offset(1, 1),
            ),
          ],
        ),
      ),
    );
  }
}