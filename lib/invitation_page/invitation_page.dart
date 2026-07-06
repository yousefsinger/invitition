import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/invitation_data.dart';
import 'animated_on_visable.dart';
import 'countdown_section.dart';
import 'event_datails.dart';
import 'footer_section.dart';
import 'golden_leaves_effect.dart';
import 'hero_section.dart';
import 'music_button.dart';
import 'quran_section.dart';
import 'venue_section.dart';

class InvitationPage extends StatefulWidget {
  const InvitationPage({super.key});

  @override
  State<InvitationPage> createState() => _InvitationPageState();
}

class _InvitationPageState extends State<InvitationPage> {
  final GlobalKey<MusicButtonState> musicKey =
  GlobalKey<MusicButtonState>();

  bool _musicStarted = false;

  void _startMusic() {
    if (_musicStarted) return;

    _musicStarted = true;

    musicKey.currentState?.playIfNeeded();
  }

  @override
  Widget build(BuildContext context) {
    final invitation = InvitationData.data;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _startMusic,
      onPanDown: (_) => _startMusic(),
      child: Scaffold(
        body: Container(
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
              NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  _startMusic();
                  return false;
                },
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      HeroSection(
                        invitation: invitation,
                      ),

                      SizedBox(height: 60.h),

                      AnimateOnVisible(
                        child: CountdownSection(
                          invitation: invitation,
                        ),
                      ),

                      SizedBox(height: 80.h),

                      AnimateOnVisible(
                        child: EventDetailsSection(
                          invitation: invitation,
                        ),
                      ),

                      SizedBox(height: 80.h),

                      AnimateOnVisible(
                        child: VenueSection(
                          invitation: invitation,
                        ),
                      ),

                      SizedBox(height: 80.h),

                      AnimateOnVisible(
                        child: QuranSection(
                          invitation: invitation,
                        ),
                      ),

                      SizedBox(height: 70.h),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                        ),
                        child: SizedBox(
                          height: 24.h,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    width: 90.w,
                                    height: 1.5,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerRight,
                                        end: Alignment.centerLeft,
                                        colors: [
                                          const Color(0xFFD4AF37),
                                          const Color(0xFFD4AF37)
                                              .withOpacity(0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                ),
                                child: Icon(
                                  Icons.favorite,
                                  color: const Color(0xFFD4AF37),
                                  size: 18.sp,
                                ),
                              ),

                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Container(
                                    width: 90.w,
                                    height: 1.5,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          const Color(0xFFD4AF37),
                                          const Color(0xFFD4AF37)
                                              .withOpacity(0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 70.h),

                      AnimateOnVisible(
                        child: FooterSection(
                          invitation: invitation,
                        ),
                      ),

                      SizedBox(height: 120.h),
                    ],
                  ),
                ),
              ),

              const Positioned.fill(
                child: IgnorePointer(
                  child: GoldenLeavesEffect(),
                ),
              ),

              Positioned(
                right: 20.w,
                bottom: 30.h,
                child: SafeArea(
                  child: MusicButton(
                    key: musicKey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}