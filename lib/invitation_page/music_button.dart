import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MusicButton extends StatefulWidget {
  const MusicButton({super.key});

  @override
  MusicButtonState createState() => MusicButtonState();
}

class MusicButtonState extends State<MusicButton>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AudioPlayer player;
  late final AnimationController controller;

  bool isPlaying = false;
  bool _started = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    player = AudioPlayer();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        isPlaying = state == PlayerState.playing;
      });

      if (state == PlayerState.playing) {
        controller.repeat();
      } else {
        controller.stop();
      }
    });
  }

  Future<void> playIfNeeded() async {
    if (_started) return;

    _started = true;

    await _playMusic();
  }

  Future<void> _playMusic() async {
    try {
      await player.setReleaseMode(ReleaseMode.loop);

      await player.play(
        AssetSource('audio/wedding_music.mp3'),
      );

      controller.repeat();

      if (mounted) {
        setState(() {
          isPlaying = true;
        });
      }
    } catch (e) {
      debugPrint('PLAY ERROR => $e');
    }
  }

  Future<void> _toggleMusic() async {
    try {
      if (!_started) {
        await playIfNeeded();
        return;
      }

      if (isPlaying) {
        await player.pause();

        controller.stop();

        if (mounted) {
          setState(() {
            isPlaying = false;
          });
        }
      } else {
        await player.resume();

        controller.repeat();

        if (mounted) {
          setState(() {
            isPlaying = true;
          });
        }
      }
    } catch (e) {
      debugPrint('TOGGLE ERROR => $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (!_started) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.inactive) {
      await player.pause();

      controller.stop();

      if (mounted) {
        setState(() {
          isPlaying = false;
        });
      }
    }

    if (state == AppLifecycleState.resumed) {
      await player.resume();

      controller.repeat();

      if (mounted) {
        setState(() {
          isPlaying = true;
        });
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    controller.dispose();
    player.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleMusic,
      child: RotationTransition(
        turns: controller,
        child: Container(
          width: 58.w,
          height: 58.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withOpacity(.25),
            border: Border.all(
              color: const Color(0xFFD4AF37),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD4AF37).withOpacity(.25),
                blurRadius: 20,
              ),
            ],
          ),
          child: Icon(
            isPlaying
                ? Icons.music_note_rounded
                : Icons.play_arrow_rounded,
            color: const Color(0xFFD4AF37),
            size: 28.sp,
          ),
        ),
      ),
    );
  }
}