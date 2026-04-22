import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../domain/ambience.dart';

class PlayerState {
  final Ambience? currentAmbience;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final bool isCompleted;

  PlayerState({
    this.currentAmbience,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.isCompleted = false,
  });

  PlayerState copyWith({
    Ambience? currentAmbience,
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    bool? isCompleted,
  }) {
    return PlayerState(
      currentAmbience: currentAmbience ?? this.currentAmbience,
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

final playerProvider = StateNotifierProvider<PlayerNotifier, PlayerState>((ref) {
  return PlayerNotifier();
});

class PlayerNotifier extends StateNotifier<PlayerState> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  Timer? _timer;

  PlayerNotifier() : super(PlayerState()) {
    _audioPlayer.positionStream.listen((pos) {
      state = state.copyWith(position: pos);
    });
    
    _audioPlayer.playerStateStream.listen((playerState) {
       state = state.copyWith(isPlaying: playerState.playing);
    });
  }

  Future<void> startSession(Ambience ambience) async {
    await _audioPlayer.setAsset(ambience.audioUrl);
    await _audioPlayer.setLoopMode(LoopMode.one);
    
    final totalDuration = Duration(minutes: ambience.duration);
    state = PlayerState(
      currentAmbience: ambience,
      isPlaying: true,
      duration: totalDuration,
      position: Duration.zero,
    );

    await _audioPlayer.play();
    
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.position >= state.duration) {
        completeSession();
      }
    });
  }

  void togglePlay() {
    if (state.isPlaying) {
      _audioPlayer.pause();
    } else {
      _audioPlayer.play();
    }
  }

  void stopSession() {
    _audioPlayer.stop();
    _timer?.cancel();
    state = PlayerState();
  }

  void completeSession() {
    _audioPlayer.stop();
    _timer?.cancel();
    state = state.copyWith(isPlaying: false, isCompleted: true);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _timer?.cancel();
    super.dispose();
  }
}
