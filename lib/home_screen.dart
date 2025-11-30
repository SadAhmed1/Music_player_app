import 'dart:math';

import 'package:audioplayers/audioplayers.dart';

import 'package:flutter/material.dart';

import 'modle/music modle.dart';

class MusicApp extends StatefulWidget {
  const MusicApp({super.key});

  @override
  State<MusicApp> createState() => _MusicAppState();
}

class _MusicAppState extends State<MusicApp> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final List<Song> _playlist = [
    Song(
      Songname: "3-second synth melody",
      Artistname: "Sample MP3 ",
      Songurl: "https://samplelib.com/lib/preview/mp3/sample-3s.mp3",
      duration: 3,
    ),
    Song(
      Songname: "6-second synth melody",
      Artistname: "Sample MP3 ",
      Songurl: "https://samplelib.com/lib/preview/mp3/sample-6s.mp3",
      duration: 6,
    ),
    Song(
      Songname: "9-second melody using background drums",
      Artistname: "Sample MP3 ",
      Songurl: "https://samplelib.com/lib/preview/mp3/sample-9s.mp3",
      duration: 9,
    ),
    Song(
      Songname: "12-second melody using flute and whole drum ensemble",
      Artistname: "Sample MP3 ",
      Songurl: "https://samplelib.com/lib/preview/mp3/sample-12s.mp3",
      duration: 12,
    ),
    Song(
      Songname: "15 seconds of awesome music without using drums",
      Artistname: "Sample MP3 ",
      Songurl: "https://samplelib.com/lib/preview/mp3/sample-15s.mp3",
      duration: 15,
    ),
  ];
  int _currentSongIndex = 0;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  @override
  void initState() {
    // TODO: implement initState
    _listenToPlayer();
    _playSong(_currentSongIndex);
    super.initState();
  }

  void _listenToPlayer() {
    _audioPlayer.onDurationChanged.listen((duration) {
      setState(() => _duration = duration);
    });
    _audioPlayer.onPositionChanged.listen((position) {
      setState(() => _position = position);
    });
    _audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() => _isPlaying = state == PlayerState.playing);
    });
    _audioPlayer.onPlayerComplete.listen((event) {
      _playPause();
    });
  }

  Future<void> _playSong(int index) async {
    _currentSongIndex = index;
    final Song song = _playlist[index];

    setState(() {
      _position = Duration.zero;
      _duration = Duration(seconds: song.duration);
    });
    await _audioPlayer.stop();
    await _audioPlayer.play(UrlSource(song.Songurl));
  }

  Future<void> _playPause() async {
    final int nextIndex = (_currentSongIndex + 1) % _playlist.length;
    await _playSong(nextIndex);
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  Future<void> _previousSong() async {
    final int previousIndex =
        (_currentSongIndex - 1 + _playlist.length) % _playlist.length;
    await _playSong(previousIndex);
  }

  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.resume();
    }
  }

  String formatDuration(Duration duration) {
    final int minutes = duration.inMinutes;
    final int seconds = duration.inSeconds.remainder(60);
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
    ;
  }

  @override
  Widget build(BuildContext context) {
    final Song song = _playlist[_currentSongIndex];
    final double maxSecond = max(_duration.inSeconds.toDouble(), 1);
    final double currentSecond = _position.inSeconds.toDouble(), clamp;
    (0, maxSecond);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Music App"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              color: Colors.grey,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      song.Songname,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      song.Artistname,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Slider(
                      min: 0,
                      max: maxSecond,

                      value: currentSecond,
                      onChanged: (value) async {
                        final position = Duration(seconds: value.toInt());
                        await _audioPlayer.seek(position);
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formatDuration(_position),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          formatDuration(_duration),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: _previousSong,
                          icon: Icon(Icons.skip_previous),
                        ),
                        IconButton(
                          onPressed: _togglePlayPause,
                          icon: Icon(
                            _isPlaying ? Icons.pause : Icons.play_arrow,
                          ),
                        ),
                        IconButton(
                          onPressed: _playPause,
                          icon: Icon(Icons.skip_next),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _playlist.length,
                itemBuilder: (context, index) {
                  final Song song = _playlist[index];
                  final bool isCurrentSong = index == _currentSongIndex;
                  return ListTile(
                    title: Text(
                      song.Songname,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      song.Artistname,
                      style: TextStyle(color: Colors.white70),
                    ),
                    trailing: Icon(
                      isCurrentSong && _isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: Colors.white70,
                    ),
                    //leading: Text('1', style: TextStyle(color: Colors
                    //.white70)),
                    onTap: () {
                      _playSong(index);
                    },
                    selected: isCurrentSong,
                    selectedTileColor: Colors.grey,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
