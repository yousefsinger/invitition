import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:invite/core/app_text_style.dart';
import '../core/app_colors.dart';
import '../core/invitation_data.dart';


class FooterSection extends StatelessWidget {
  final InvitationData invitation;

  const FooterSection({
    super.key,
    required this.invitation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 40.h,
      ),
      child: Column(
        children: [
          Divider(
            color: AppColors.divider,
            indent: 50.w,
            endIndent: 50.w,
          ),

          SizedBox(height: 24.h),

          Text(
            "  ${invitation.groomName} & ${invitation.brideName} ",
            style:
            AppTextStyles.heroTitle
                .copyWith(
              fontSize: 38.sp,
            ),
          ),

          SizedBox(height: 12.h),

          Text(
            "Thank you for celebrating with us",
            style:
            AppTextStyles.bodySmall,
          ),
        ],
      ),
    );

  }
}