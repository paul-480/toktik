import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toktik/presentation/widgets/shared/heart.dart';
import 'package:toktik/presentation/widgets/video/fast_forward_feedback.dart';
import 'package:toktik/presentation/widgets/video/video_background.dart';
import 'package:video_player/video_player.dart';

class FullScreenPlayer extends StatefulWidget {
  final String videoUrl;
  final String caption;

  const FullScreenPlayer({
    super.key,
    required this.videoUrl,
    required this.caption,
  });

  @override
  State<FullScreenPlayer> createState() => _FullScreenPlayerState();
}

class _FullScreenPlayerState extends State<FullScreenPlayer> {
  List<Heart> hearts = [];
  int heartCounter = 0;
  TapDownDetails? _tapDetails;
  late VideoPlayerController controller;
  late Future<void> _initializeVideoFuture;
  bool _isFastForwarding = false;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(widget.videoUrl)
      ..setVolume(0)
      ..setLooping(true)
      ..play();

    _initializeVideoFuture = controller.initialize();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }
        return GestureDetector(
          onTapDown: (details) => _tapDetails = details,
          onDoubleTap: () {
            if(_tapDetails == null) return;

            final newHeart = Heart(position: _tapDetails!.globalPosition, id: heartCounter++);

            setState(() {
              hearts.add(newHeart);
            });

            Future.delayed(const Duration(milliseconds: 1000),(){
              setState(() {
               hearts.removeWhere((h)=> h.id == newHeart.id); 
              });
            });
          },
          onTap: () {
            controller.value.isPlaying ? controller.pause() : controller.play();
          },
          onLongPress: () {
            HapticFeedback.mediumImpact();
            _isFastForwarding = true;
            controller.setPlaybackSpeed(2.0);
            setState(() {});
          },
          onLongPressEnd: (details) {
            _isFastForwarding = false;
            controller.setPlaybackSpeed(1.0);
            setState(() {});
          },
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: Stack(
              children: [
                VideoPlayer(controller),
                VideoBackground(),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: _VideoCaption(caption: widget.caption),
                ),
                if (_isFastForwarding)
                  Positioned(
                    top: 50,
                    left: 0,
                    right: 0,
                    child: Center(child: FastForwardFeedback()),
                  ),
                  ...hearts.map((heart){
                    return Positioned(
                      left: heart.position.dx -40,
                      top: heart.position.dy -40,
                      child: _AnimatedHeart());
                  })
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedHeart extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return FadeOutUp(
      duration: const Duration(milliseconds: 1000),
      child: ZoomIn(
        duration: const Duration(milliseconds: 300),
        child: const Icon(Icons.favorite, color: Colors.white, size: 80),
      ),
    );
  }
}

class _VideoCaption extends StatelessWidget {
  final String caption;

  const _VideoCaption({required this.caption});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return SizedBox(
      width: size.width * 0.6,
      child: Text(caption, style: titleStyle),
    );
  }
}
