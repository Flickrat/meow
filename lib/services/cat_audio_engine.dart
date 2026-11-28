import 'dart:collection';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';

import '../models/cat_voice.dart';
import '../models/musical_scale.dart';

/// Polyphonic cat-voice & musical accompaniment audio engine.
///
/// Uses a pool of [AudioPlayer] instances for low-latency polyphony.
/// Synthesizes expressive pitch-accurate cat meow waveforms, kicks, snares,
/// hi-hats, bass, and arpeggios into cached 16-bit PCM WAV buffers so playback
/// works reliably across Android, iOS, macOS, and Web without native codec gaps,
/// and also plays the bundled APK WAV cat voice samples on preview / meme mode.
class CatAudioEngine {
  static final CatAudioEngine instance = CatAudioEngine._();
  CatAudioEngine._();

  static const int _poolSize = 10;
  static const int _sampleRate = 22050;
  static const int _maxCacheEntries = 180;

  final List<AudioPlayer> _pool = [];
  int _nextPlayerIdx = 0;
  bool _initialized = false;
  bool isMuted = false;
  bool useRealSamples = false;

  final LinkedHashMap<String, Uint8List> _wavCache = LinkedHashMap();

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    for (var i = 0; i < _poolSize; i++) {
      final player = AudioPlayer();
      await player.setReleaseMode(ReleaseMode.stop);
      _pool.add(player);
    }
  }

  AudioPlayer? _acquirePlayer() {
    if (_pool.isEmpty) return null;
    final player = _pool[_nextPlayerIdx % _pool.length];
    _nextPlayerIdx = (_nextPlayerIdx + 1) % _pool.length;
    return player;
  }

  /// Plays a cat voice at the given [midi] note.
  Future<void> playCatNote({
    required CatVoice voice,
    required int midi,
    double volume = 0.72,
    double durationSec = 0.24,
  }) async {
    if (isMuted) return;
    if (!_initialized) await init();
    final player = _acquirePlayer();
    if (player == null) return;

    final shiftedMidi = (midi + voice.octaveShift * 12).clamp(36, 96);

    try {
      if (useRealSamples && voice.wavAsset != null) {
        final assetPath = voice.wavAsset!.replaceFirst('assets/', '');
        final rate = MusicalScale.midiToPlaybackRate(shiftedMidi, baseMidi: 60);
        await player.stop();
        await player.setPlaybackRate(rate);
        await player.setVolume(volume.clamp(0.0, 1.0));
        await player.play(AssetSource(assetPath));
      } else {
        final key = 'cat:${voice.timbre.index}:$shiftedMidi:${(durationSec * 100).round()}';
        final wav = _getOrBuildWav(
          key,
          () => _synthesizeCatMeowWav(
            timbre: voice.timbre,
            frequencyHz: MusicalScale.midiToFrequency(shiftedMidi),
            durationSec: durationSec,
          ),
        );
        await player.stop();
        await player.setPlaybackRate(1.0);
        await player.setVolume(volume.clamp(0.0, 1.0));
        await player.play(BytesSource(wav, mimeType: 'audio/wav'));
      }
    } catch (_) {
      // Ignore transient audio device errors during rapid scrubbing/drawing.
    }
  }

  /// Plays a cute voice preview when tapping a cat avatar in the bottom bar.
  Future<void> previewCatVoice(CatVoice voice) async {
    if (isMuted) return;
    if (!_initialized) await init();
    final player = _acquirePlayer();
    if (player == null) return;

    try {
      if (voice.wavAsset != null) {
        final assetPath = voice.wavAsset!.replaceFirst('assets/', '');
        await player.stop();
        await player.setPlaybackRate(1.0);
        await player.setVolume(0.85);
        await player.play(AssetSource(assetPath));
        return;
      }
    } catch (_) {
      // Fall back to synthesized meow below.
    }
    await playCatNote(voice: voice, midi: 64, volume: 0.8, durationSec: 0.30);
  }

  /// Plays a drum hit: 1 = kick, 2 = snare, 3 = hi-hat.
  Future<void> playDrumHit(int drumType, {double volume = 0.55}) async {
    if (isMuted || drumType <= 0) return;
    if (!_initialized) await init();
    final player = _acquirePlayer();
    if (player == null) return;

    final key = 'drum:$drumType';
    final wav = _getOrBuildWav(key, () => _synthesizeDrumWav(drumType));
    try {
      await player.stop();
      await player.setPlaybackRate(1.0);
      await player.setVolume(volume.clamp(0.0, 1.0));
      await player.play(BytesSource(wav, mimeType: 'audio/wav'));
    } catch (_) {}
  }

  /// Plays a warm bass or arpeggio accompaniment note.
  Future<void> playAccompanimentNote({
    required int midi,
    required bool isBass,
    double volume = 0.42,
  }) async {
    if (isMuted) return;
    if (!_initialized) await init();
    final player = _acquirePlayer();
    if (player == null) return;

    final key = '${isBass ? 'bass' : 'arp'}:$midi';
    final wav = _getOrBuildWav(
      key,
      () => _synthesizeAccompanimentWav(
        frequencyHz: MusicalScale.midiToFrequency(midi),
        isBass: isBass,
      ),
    );
    try {
      await player.stop();
      await player.setPlaybackRate(1.0);
      await player.setVolume(volume.clamp(0.0, 1.0));
      await player.play(BytesSource(wav, mimeType: 'audio/wav'));
    } catch (_) {}
  }

  Uint8List _getOrBuildWav(String key, Uint8List Function() builder) {
    final existing = _wavCache.remove(key);
    if (existing != null) {
      _wavCache[key] = existing;
      return existing;
    }
    final built = builder();
    _wavCache[key] = built;
    while (_wavCache.length > _maxCacheEntries) {
      _wavCache.remove(_wavCache.keys.first);
    }
    return built;
  }

  /// Generates a musical cat-meow PCM WAV with formant-like harmonic contour
  /// and gentle "m-ee-ow" pitch glide tailored to [timbre].
  static Uint8List _synthesizeCatMeowWav({
    required CatTimbre timbre,
    required double frequencyHz,
    required double durationSec,
  }) {
    final numSamples = (_sampleRate * durationSec).round();
    final samples = Int16List(numSamples);
    double phase = 0.0;
    double phase2 = 0.0;
    double phase3 = 0.0;

    for (var i = 0; i < numSamples; i++) {
      final t = i / _sampleRate;
      final normT = i / numSamples;

      // Meow pitch envelope: quick rise ("m-ee") then soft downward inflection ("-ow")
      double pitchFactor = 1.0;
      if (timbre == CatTimbre.meowBright || timbre == CatTimbre.kittenHigh) {
        pitchFactor = 0.92 + 0.14 * math.sin(normT * math.pi * 0.85) - 0.06 * normT;
      } else if (timbre == CatTimbre.meowSoft) {
        pitchFactor = 0.96 + 0.08 * math.sin(normT * math.pi) - 0.04 * normT;
      } else if (timbre == CatTimbre.oiiaMeme) {
        pitchFactor = 1.0 + 0.08 * math.sin(normT * math.pi * 4.0);
      } else if (timbre == CatTimbre.purrBass) {
        pitchFactor = 1.0 - 0.03 * normT;
      }

      // Subtle cat vibrato
      final vibrato = 1.0 + 0.012 * math.sin(2.0 * math.pi * 6.5 * t);
      final instFreq = frequencyHz * pitchFactor * vibrato;

      phase += 2.0 * math.pi * instFreq / _sampleRate;
      phase2 += 2.0 * math.pi * (instFreq * 2.0) / _sampleRate;
      phase3 += 2.0 * math.pi * (instFreq * 3.0) / _sampleRate;

      // ADSR envelope
      final attack = (normT / 0.08).clamp(0.0, 1.0);
      final decay = math.pow(1.0 - normT, timbre == CatTimbre.chirpPluck ? 2.2 : 1.15);
      final env = attack * decay;

      double wave;
      switch (timbre) {
        case CatTimbre.meowBright:
          wave = 0.55 * math.sin(phase) +
              0.30 * math.sin(phase2) +
              0.15 * math.sin(phase3);
          break;
        case CatTimbre.kittenHigh:
          wave = 0.45 * math.sin(phase) +
              0.35 * math.sin(phase2) +
              0.20 * math.sin(phase3);
          break;
        case CatTimbre.purrBass:
          final purrMod = 0.78 + 0.22 * math.sin(2.0 * math.pi * 26.0 * t);
          wave = (0.72 * math.sin(phase) + 0.25 * math.sin(phase2)) * purrMod;
          break;
        case CatTimbre.bellMeow:
          wave = 0.65 * math.sin(phase) +
              0.25 * math.sin(phase2 * 1.5) * math.exp(-t * 7.0) +
              0.12 * math.sin(phase3);
          break;
        case CatTimbre.chirpPluck:
          wave = 0.60 * math.sin(phase) +
              0.28 * math.sin(phase2) +
              0.12 * (math.sin(phase) >= 0 ? 0.5 : -0.5);
          break;
        case CatTimbre.synthMeow:
          // Soft 8-bit / saw-ish cat synth
          final saw = 2.0 * ((phase / (2.0 * math.pi)) % 1.0) - 1.0;
          wave = 0.55 * math.sin(phase) + 0.35 * saw;
          break;
        case CatTimbre.oiiaMeme:
          wave = 0.50 * math.sin(phase) +
              0.35 * math.sin(phase2) +
              0.18 * math.sin(phase3);
          break;
        case CatTimbre.meowSoft:
          wave = 0.70 * math.sin(phase) +
              0.22 * math.sin(phase2) +
              0.08 * math.sin(phase3);
          break;
      }

      samples[i] = (wave * env * 24000).round().clamp(-32767, 32767);
    }

    return _encodePcm16Wav(samples, _sampleRate);
  }

  static Uint8List _synthesizeDrumWav(int drumType) {
    final durationSec = drumType == 3 ? 0.06 : 0.14;
    final numSamples = (_sampleRate * durationSec).round();
    final samples = Int16List(numSamples);
    final rng = math.Random(drumType * 1337);
    double phase = 0.0;

    for (var i = 0; i < numSamples; i++) {
      final normT = i / numSamples;
      double val = 0.0;
      if (drumType == 1) {
        // Punchy Kick
        final freq = 140.0 * math.exp(-normT * 6.0) + 42.0;
        phase += 2.0 * math.pi * freq / _sampleRate;
        final env = math.pow(1.0 - normT, 1.8).toDouble();
        val = math.sin(phase) * env;
      } else if (drumType == 2) {
        // Snare (tone + noise burst)
        phase += 2.0 * math.pi * 195.0 / _sampleRate;
        final env = math.pow(1.0 - normT, 2.2).toDouble();
        final noise = rng.nextDouble() * 2.0 - 1.0;
        val = (0.45 * math.sin(phase) + 0.55 * noise) * env;
      } else {
        // Crisp Hi-hat
        final env = math.pow(1.0 - normT, 3.0).toDouble();
        final noise = rng.nextDouble() * 2.0 - 1.0;
        val = noise * env * 0.65;
      }
      samples[i] = (val * 26000).round().clamp(-32767, 32767);
    }

    return _encodePcm16Wav(samples, _sampleRate);
  }

  static Uint8List _synthesizeAccompanimentWav({
    required double frequencyHz,
    required bool isBass,
  }) {
    final durationSec = isBass ? 0.22 : 0.14;
    final numSamples = (_sampleRate * durationSec).round();
    final samples = Int16List(numSamples);
    double phase = 0.0;

    for (var i = 0; i < numSamples; i++) {
      final normT = i / numSamples;
      phase += 2.0 * math.pi * frequencyHz / _sampleRate;
      final attack = (normT / 0.05).clamp(0.0, 1.0);
      final decay = math.pow(1.0 - normT, isBass ? 1.4 : 2.0).toDouble();
      final wave = isBass
          ? (0.75 * math.sin(phase) + 0.25 * math.sin(phase * 2.0))
          : (0.65 * math.sin(phase) + 0.35 * math.sin(phase * 3.0));
      samples[i] = (wave * attack * decay * 21000).round().clamp(-32767, 32767);
    }

    return _encodePcm16Wav(samples, _sampleRate);
  }

  static Uint8List _encodePcm16Wav(Int16List samples, int sampleRate) {
    final dataLength = samples.length * 2;
    final buffer = ByteData(44 + dataLength);

    void writeString(int offset, String s) {
      for (var i = 0; i < s.length; i++) {
        buffer.setUint8(offset + i, s.codeUnitAt(i));
      }
    }

    writeString(0, 'RIFF');
    buffer.setUint32(4, 36 + dataLength, Endian.little);
    writeString(8, 'WAVE');
    writeString(12, 'fmt ');
    buffer.setUint32(16, 16, Endian.little); // PCM chunk size
    buffer.setUint16(20, 1, Endian.little); // PCM format
    buffer.setUint16(22, 1, Endian.little); // Mono
    buffer.setUint32(24, sampleRate, Endian.little);
    buffer.setUint32(28, sampleRate * 2, Endian.little); // Byte rate
    buffer.setUint16(32, 2, Endian.little); // Block align
    buffer.setUint16(34, 16, Endian.little); // Bits per sample
    writeString(36, 'data');
    buffer.setUint32(40, dataLength, Endian.little);

    for (var i = 0; i < samples.length; i++) {
      buffer.setInt16(44 + i * 2, samples[i], Endian.little);
    }

    return buffer.buffer.asUint8List();
  }

  Future<void> dispose() async {
    for (final p in _pool) {
      await p.dispose();
    }
    _pool.clear();
    _initialized = false;
  }
}
