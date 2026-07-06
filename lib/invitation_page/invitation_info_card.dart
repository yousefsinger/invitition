import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:invite/core/app_text_style.dart';

import '../core/app_colors.dart';

class InvitationInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final TextStyle textStyle1;
  final TextStyle textStyle2;

  const InvitationInfoCard({
    super.key,
    required this.icon,
    required this.textStyle1,
    required this.textStyle2,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFE8D7A0)),
        boxShadow: [
          BoxShadow(
            color: AppColors.white90.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: Offset.zero,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 55.w,
            height: 55.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFD4AF37), Color(0xFFF3E29D)],
              ),
            ),
            child: Icon(icon, size: 28.sp, color: const Color(0xFF252525)),
          ),

          SizedBox(width: 18.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title.toUpperCase(),
                  style: textStyle1
                ),

                SizedBox(height: 6.h),

                Text(value, style: textStyle2),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
