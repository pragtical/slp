## Audio effect used for recording the sound from an audio bus.
class AudioEffectRecord extends AudioEffect:

  ## Returns the recorded sample.
  func get_recording() -> AudioStreamWAV: pass

  ## Returns whether the recording is active or not.
  func is_recording_active() -> bool: pass

  ## If `true`, the sound will be recorded. Note that restarting the recording will remove the previously recorded sample.
  func set_recording_active(record: bool) -> void: pass

  ## Specifies the format in which the sample will be recorded.
  var format: int
