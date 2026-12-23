## Playback class used for resampled `AudioStream`s.
class AudioStreamPlaybackResampled extends AudioStreamPlayback:

  ## Returns an `AudioStream`'s sample rate, in Hz. Used to perform resampling.
  func _get_stream_sampling_rate() -> float: pass

  ## Called by `begin_resample` to mix an `AudioStream` to `AudioServer.get_mix_rate`. Uses `_get_stream_sampling_rate` as the source sample rate. Returns the number of mixed frames.
  func _mix_resampled(dst_buffer: AudioFrame*, frame_count: int) -> int: pass

  ## Called when an `AudioStream` is played. Clears the cubic interpolation history and starts mixing by calling `_mix_resampled`.
  func begin_resample() -> void: pass
