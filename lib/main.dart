import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ödev Video Oynatıcı',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const VideoHomework(),
    );
  }
}


class VideoHomework extends StatefulWidget {
  const VideoHomework({super.key});

  @override
  State<VideoHomework> createState() => _VideoHomeworkState();
}

class _VideoHomeworkState extends State<VideoHomework> {

  late VideoPlayerController ctrl;

  bool inited = false;
  bool muted = false;
  bool loopOn=false;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    ctrl = VideoPlayerController.network(
      'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    );

    try {
      await ctrl.initialize();
      ctrl.addListener(() {
        if (mounted) setState(() {});
      });

      setState(()=> inited = true);
    } catch (e) {
      setState(()=> hasError = true);

    }
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }


  void _playPause() {
    if (!inited) return;

    setState(() {
      if (ctrl.value.isPlaying) {
        ctrl.pause();
      } else {
        ctrl.play();
      }
    });
  }


  void _toggleMute() {
    if (!inited) return;

    setState(() {
      muted =!muted;
      ctrl.setVolume(muted ? 0.0 : 1.0);
    });
  }


  void _toggleLoop() {
    if (!inited) return;

    setState(() {
      loopOn = !loopOn;
      ctrl.setLooping(loopOn);
    });
  }


  void _seekBy(int s) {
    if (!inited) return;
    final cur = ctrl.value.position;
    final dur = ctrl.value.duration;

    var t = cur + Duration(seconds: s);

    if (t<Duration.zero) t=Duration.zero;
    if (t> dur) t = dur;

    ctrl.seekTo(t);
  }


  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final mm = two(d.inMinutes.remainder(60));
    final ss = two(d.inSeconds.remainder(60));
    return '$mm:$ss';
  }


  Widget _studentCircleIcon({
    required VoidCallback? onTap,
    required IconData icon,
    required bool active,
    required double s,
  }) {
    return Material(
      color: active? Colors.red[700] : Colors.grey[850],
      shape: const CircleBorder(),
      elevation: 6,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(s*0.3),
          child: Icon(icon, size: s, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text('Ödev - Video Oynatıcı'),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [

              const SizedBox(height: 14),


              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: hasError
                      ? SizedBox(
                    height: 210,
                    child: Center(
                      child: Text('Video yüklenemedi ', style: TextStyle(color: Colors.red[200])),
                    ),
                  )
                      : !inited
                      ? SizedBox(
                      height: 210,
                      child: Center(child: CircularProgressIndicator())
                  )
                      : AspectRatio(
                    aspectRatio: 16 / 9,
                    child: VideoPlayer(ctrl),
                  ),
                ),
              ),

              const SizedBox(height: 12),


              if (inited) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_fmt(ctrl.value.position), style: const TextStyle(color: Colors.white70)),
                      Text(_fmt(ctrl.value.duration), style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Slider(
                    value: ctrl.value.position.inMilliseconds.toDouble().clamp(0.0, ctrl.value.duration.inMilliseconds.toDouble()),
                    min: 0.0,
                    max: (ctrl.value.duration.inMilliseconds > 0) ? ctrl.value.duration.inMilliseconds.toDouble() : 1.0,
                    onChanged: (v) {
                      ctrl.seekTo(Duration(milliseconds: v.toInt()));
                    },
                    activeColor: Colors.red[300],
                    inactiveColor: Colors.white24,
                  ),
                ),

              ] else
                const SizedBox(height: 8),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [

                    // << -10
                    _studentCircleIcon(
                      onTap: inited? ()=> _seekBy(-10) : null,
                      icon: Icons.replay_10,
                      active: false,
                      s: 22,
                    ),


                    // play/pause
                    _studentCircleIcon(
                      onTap: inited ? _playPause : null,
                      icon: inited && ctrl.value.isPlaying ? Icons.pause : Icons.play_arrow,
                      active: inited && ctrl.value.isPlaying,
                      s: 22,
                    ),

                    // mute
                    _studentCircleIcon(
                      onTap: inited? _toggleMute : null,
                      icon: muted ? Icons.volume_off : Icons.volume_up,
                      active: muted,
                      s: 20,
                    ),

                    // loop
                    _studentCircleIcon(
                      onTap: inited ? _toggleLoop : null,
                      icon: loopOn ? Icons.repeat_on : Icons.repeat,
                      active: loopOn,
                      s: 20,
                    ),

                    // >> +10
                    _studentCircleIcon(
                      onTap: inited ? () => _seekBy(10) : null,
                      icon: Icons.forward_10,
                      active: false,
                      s: 22,
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 24),

            ],
          ),
        ),
      ),


    );
  }
}