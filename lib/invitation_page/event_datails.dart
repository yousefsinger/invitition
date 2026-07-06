import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_text_style.dart';
import '../core/invitation_data.dart';
import 'invitation_info_card.dart';

class EventDetailsSection extends StatelessWidget {
  final InvitationData invitation;

  const EventDetailsSection({
    super.key,
    required this.invitation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30.w,
      ),
      child: Column(
        children: [
          /// SECTION TITLE
          Text(
            '✦ Wedding Venue ✦',
            style: AppTextStyles.sectionTitle,
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .slideY(
            begin: -.4,
            end: 0,
            duration: 1.seconds,
          ),

          SizedBox(height: 20.h),

          /// HALL NAME
          Text(
            invitation.venueNameFlower,
            textAlign: TextAlign.center,
            style: AppTextStyles.hall,
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .scale(
            begin: const Offset(.8, .8),
            end: const Offset(1, 1),
            curve: Curves.easeOutBack,
            duration: 1.seconds,
          ),

          SizedBox(height: 32.h),

          /// DATE CARD
          InvitationInfoCard(
            icon: Icons.calendar_month_outlined,
            title: 'Save The Date',
            value: DateFormat(
              'MMMM d, yyyy',
            ).format(
              invitation.weddingDate,
            ),
            textStyle1: AppTextStyles.saveDate2,
            textStyle2: AppTextStyles.invitationCard,
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .slideX(
            begin: -.6,
            end: 0,
            duration: 1.seconds,
            curve: Curves.easeOutCubic,
          ),

          SizedBox(height: 24.h),

          /// DIVIDER
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  color: Colors.white.withOpacity(.12),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                ),
                child: Icon(
                  Icons.favorite,
                  color: const Color(
                    0xFFD4AF37,
                  ),
                  size: 18.sp,
                ),
              ),

              Expanded(
                child: Container(
                  height: 1,
                  color: Colors.white.withOpacity(.12),
                ),
              ),
            ],
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .scaleX(
            begin: 0,
            end: 1,
            duration: 1.seconds,
          ),

          SizedBox(height: 24.h),

          /// LOCATION CARD
          InvitationInfoCard(
            icon: Icons.location_on_outlined,
            title: invitation.venueNameFlower,
            value: invitation.venueAddress,
            textStyle1: AppTextStyles.invitationCard,
            textStyle2: AppTextStyles.saveDate2,
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .slideY(
            begin: .4,
            end: 0,
            duration: 1.seconds,
            curve: Curves.easeOutBack,
          )
              .scale(
            begin: const Offset(.95, .95),
            end: const Offset(1, 1),
            duration: 1.seconds,
          ),
        ],
      ),
    );
  }
}