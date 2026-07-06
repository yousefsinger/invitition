import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/invitation_data.dart';

class QuranSection extends StatelessWidget {
  final InvitationData invitation;

  const QuranSection({
    super.key,
    required this.invitation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 24.w,
      ),
      child: Column(
        children: [
          /// Divider
          SizedBox(
            height: 24.h,
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 80.w,
                      height: 1.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          colors: [
                            const Color(0xFFD4AF37),
                            const Color(
                              0xFFD4AF37,
                            ).withOpacity(0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                  ),
                  child: Icon(
                    Icons.favorite,
                    size: 16.sp,
                    color: const Color(
                      0xFFD4AF37,
                    ),
                  ),
                ),

                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 80.w,
                      height: 1.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            const Color(0xFFD4AF37),
                            const Color(
                              0xFFD4AF37,
                            ).withOpacity(0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .scaleX(
            begin: 0,
            end: 1,
            duration: 1.seconds,
            curve: Curves.easeOutCubic,
          ),

          SizedBox(height: 30.h),

          /// Verse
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

          SizedBox(height: 20.h),

          /// Reference
          Text(
            'الروم - ٢١',
            style: GoogleFonts.amiri(
              fontSize: 18.sp,
              color: const Color(
                0xFFD4AF37,
              ),
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          )
              .animate()
              .fadeIn(
            duration: 1.seconds,
          )
              .slideY(
            begin: .3,
            end: 0,
            curve: Curves.easeOutCubic,
          ),
        ],
      ),
    );
  }
}