## Playback instance for `AudioStreamPolyphonic`.
class AudioStreamPlaybackPolyphonic extends AudioStreamPlayback:

  ## Returns `true` if the stream associated with the given integer ID is still playing. Check `play_stream` for information on when this ID becomes invalid.
  func is_stream_playing(stream: int) -> bool: pass

  ## Play an `AudioStream` at a given offset, volume, pitch scale, playback type, and bus. Playback starts immediately.
  func play_stream(stream: AudioStream, from_offset: float = 0, volume_db: float = 0, pitch_scale: float = 1.0, playback_type: int = 0, bus: StringName = &"Master") -> int: pass

  ## Change the stream pitch scale. The `stream` argument is an integer ID returned by `play_stream`.
  func set_stream_pitch_scale(stream: int, pitch_scale: float) -> void: pass

  ## Change the stream volume (in db). The `stream` argument is an integer ID returned by `play_stream`.
  func set_stream_volume(stream: int, volume_db: float) -> void: pass

  ## Stop a stream. The `stream` argument is an integer ID returned by `play_stream`, which becomes invalid after calling this function.
  func stop_stream(stream: int) -> void: pass

  ## Returned by `play_stream` in case it could not allocate a stream for playback.
  const INVALID_ID = -1
