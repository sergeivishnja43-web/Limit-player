import 'package:flutter/material.dart';

void main() {
  runApp(const LimitPlayerApp());
}

class LimitPlayerApp extends StatelessWidget {
  const LimitPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Limit.A Player',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0E14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          surface: Color(0xFF131824),
        ),
      ),
      home: const PlaylistScreen(),
    );
  }
}

class TrackItem {
  final String id;
  final String title;
  final String artist;
  final String? badge;

  const TrackItem({
    required this.id,
    required this.title,
    this.artist = 'Limit.A',
    this.badge,
  });
}

class PlaylistScreen extends StatefulWidget {
  const PlaylistScreen({super.key});

  @override
  State<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends State<PlaylistScreen> {
  final List<TrackItem> _tracks = const [
    TrackItem(id: '1', title: 'Как все', badge: 'АКУСТИКА'),
    TrackItem(id: '2', title: 'Облака'),
    TrackItem(id: '3', title: 'Разрешите, прекрасные дамы'),
    TrackItem(id: '4', title: 'Врёзка', badge: 'АКУСТИКА'),
    TrackItem(id: '5', title: 'Она одна такая'),
    TrackItem(id: '6', title: 'Первое свидание (трек)'),
    TrackItem(id: '7', title: 'По завету Ильича', badge: 'АКУСТИКА'),
    TrackItem(id: '8', title: 'Я просто мечтаю'),
  ];

  int _currentIndex = 0;
  bool _isPlaying = false;

  void _toggleTrack(int index) {
    setState(() {
      if (_currentIndex == index) {
        _isPlaying = !_isPlaying;
      } else {
        _currentIndex = index;
        _isPlaying = true;
      }
    });
  }

  void _toggleMiniPlayerPlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentTrack = _tracks[_currentIndex];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Шапка профиля и баннер сверху
            SizedBox(
              height: 170,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF162B4D),
                          Color(0xFF0D1526),
                          Color(0xFF1A1033),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.black.withValues(alpha: 0.35),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF0F172A),
                            border: Border.all(
                              color: const Color(0xFF38BDF8),
                              width: 2,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'LIMIT',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              letterSpacing: 0.8,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Limit.A',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                '@ilimit',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            setState(() {
                              _isPlaying = !_isPlaying;
                            });
                          },
                          icon: Icon(
                            _isPlaying ? Icons.pause : Icons.play_arrow,
                          ),
                          label: Text(_isPlaying ? 'Пауза' : 'Играть'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Вертикальный список треков в один столбец
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: _tracks.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  indent: 14,
                  endIndent: 14,
                  color: Color(0xFF1E2636),
                ),
                itemBuilder: (context, index) {
                  final track = _tracks[index];
                  final isCurrent = index == _currentIndex;
                  final rowPlaying = isCurrent && _isPlaying;

                  return ListTile(
                    onTap: () => _toggleTrack(index),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    leading: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isCurrent
                            ? const Color(0xFF1D4ED8)
                            : const Color(0xFF1A2234),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        track.badge ?? 'LIMIT',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    title: Text(
                      track.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                        color: isCurrent ? const Color(0xFF38BDF8) : Colors.white,
                      ),
                    ),
                    subtitle: Text(
                      track.artist,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white54,
                      ),
                    ),
                    trailing: IconButton(
                      iconSize: 28,
                      icon: Icon(
                        rowPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                        color: isCurrent
                            ? const Color(0xFF38BDF8)
                            : Colors.white70,
                      ),
                      onPressed: () => _toggleTrack(index),
                    ),
                  );
                },
              ),
            ),

            // Нижняя панель мини-плеера с понятной кнопкой Play / Pause
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: const BoxDecoration(
                color: Color(0xFF131926),
                border: Border(
                  top: BorderSide(color: Color(0xFF232C3F)),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0xFF1D4ED8),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.music_note, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          currentTrack.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          _isPlaying ? 'Сейчас играет' : 'На паузе',
                          style: TextStyle(
                            fontSize: 12,
                            color: _isPlaying
                                ? const Color(0xFF38BDF8)
                                : Colors.white60,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: _toggleMiniPlayerPlayPause,
                    icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                    label: Text(_isPlaying ? 'Пауза' : 'Play'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}