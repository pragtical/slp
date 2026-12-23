## Meta class for playing back audio.
class AudioStreamPlayback extends RefCounted:

  ## Overridable method. Should return how many times this audio stream has looped. Most built-in playbacks always return `0`.
  func _get_loop_count() -> int: pass

  ## Return the current value of a playback parameter by name (see `AudioStream._get_parameter_list`).
  func _get_parameter(name: StringName) -> Variant: pass

  ## Overridable method. Should return the current progress along the audio stream, in seconds.
  func _get_playback_position() -> float: pass

  ## Overridable method. Should return `true` if this playback is active and playing its audio stream.
  func _is_playing() -> bool: pass

  ## Override this method to customize how the audio stream is mixed. This method is called even if the playback is not active.
  func _mix(buffer: AudioFrame*, rate_scale: float, frames: int) -> int: pass

  ## Override this method to customize what happens when seeking this audio stream at the given `position`, such as by calling `AudioStreamPlayer.seek`.
  func _seek(position: float) -> void: pass

  ## Set the current value of a playback parameter by name (see `AudioStream._get_parameter_list`).
  func _set_parameter(name: StringName, value: Variant) -> void: pass

  ## Override this method to customize what happens when the playback starts at the given position, such as by calling `AudioStreamPlayer.play`.
  func _start(from_pos: float) -> void: pass

  ## Override this method to customize what happens when the playback is stopped, such as by calling `AudioStreamPlayer.stop`.
  func _stop() -> void: pass

  ## Overridable method. Called whenever the audio stream is mixed if the playback is active and `AudioServer.set_enable_tagging_used_audio_streams` has been set to `true`. Editor plugins may use this method to "tag" the current position along the audio stream and display it in a preview.
  func _tag_used_streams() -> void: pass

  ## Returns the number of times the stream has looped.
  func get_loop_count() -> int: pass

  ## Returns the current position in the stream, in seconds.
  func get_playback_position() -> float: pass

  ## Returns the `AudioSamplePlayback` associated with this `AudioStreamPlayback` for playing back the audio sample of this stream.
  func get_sample_playback() -> AudioSamplePlayback: pass

  ## Returns `true` if the stream is playing.
  func is_playing() -> bool: pass

  ## Mixes up to `frames` of audio from the stream from the current position, at a rate of `rate_scale`, advancing the stream.
  func mix_audio(rate_scale: float, frames: int) -> PackedVector2Array: pass

  ## Seeks the stream at the given `time`, in seconds.
  func seek(time: float = 0.0) -> void: pass

  ## Associates `AudioSamplePlayback` to this `AudioStreamPlayback` for playing back the audio sample of this stream.
  func set_sample_playback(playback_sample: AudioSamplePlayback) -> void: pass

  ## Starts the stream from the given `from_pos`, in seconds.
  func start(from_pos: float = 0.0) -> void: pass

  ## Stops the stream.
  func stop() -> void: pass
