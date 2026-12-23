## Base class for audio streams.
class AudioStream extends Resource:

  ## Override this method to return the bar beats of this stream.
  func _get_bar_beats() -> int: pass

  ## Overridable method. Should return the total number of beats of this audio stream. Used by the engine to determine the position of every beat.
  func _get_beat_count() -> int: pass

  ## Overridable method. Should return the tempo of this audio stream, in beats per minute (BPM). Used by the engine to determine the position of every beat.
  func _get_bpm() -> float: pass

  ## Override this method to customize the returned value of `get_length`. Should return the length of this audio stream, in seconds.
  func _get_length() -> float: pass

  ## Return the controllable parameters of this stream. This array contains dictionaries with a property info description format (see `Object.get_property_list`). Additionally, the default value for this parameter must be added tho each dictionary in "default_value" field.
  func _get_parameter_list() -> Dictionary[]: pass

  ## Override this method to customize the name assigned to this audio stream.
  func _get_stream_name() -> String: pass

  ## Override this method to customize the tags for this audio stream. Should return a `Dictionary` of strings with the tag as the key and its content as the value.
  func _get_tags() -> Dictionary: pass

  ## Override this method to return `true` if this stream has a loop.
  func _has_loop() -> bool: pass

  ## Override this method to customize the returned value of `instantiate_playback`. Should return a new `AudioStreamPlayback` created when the stream is played (such as by an `AudioStreamPlayer`).
  func _instantiate_playback() -> AudioStreamPlayback: pass

  ## Override this method to customize the returned value of `is_monophonic`. Should return `true` if this audio stream only supports one channel.
  func _is_monophonic() -> bool: pass

  ## Returns if the current `AudioStream` can be used as a sample. Only static streams can be sampled.
  func can_be_sampled() -> bool: pass

  ## Generates an `AudioSample` based on the current stream.
  func generate_sample() -> AudioSample: pass

  ## Returns the length of the audio stream in seconds. If this stream is an `AudioStreamRandomizer`, returns the length of the last played stream. If this stream has an indefinite length (such as for `AudioStreamGenerator` and `AudioStreamMicrophone`), returns `0.0`.
  func get_length() -> float: pass

  ## Returns a newly created `AudioStreamPlayback` intended to play this audio stream. Useful for when you want to extend `_instantiate_playback` but call `instantiate_playback` from an internally held AudioStream subresource. An example of this can be found in the source code for `AudioStreamRandomPitch::instantiate_playback`.
  func instantiate_playback() -> AudioStreamPlayback: pass

  ## Returns `true` if the stream is a collection of other streams, `false` otherwise.
  func is_meta_stream() -> bool: pass

  ## Returns `true` if this audio stream only supports one channel (monophony), or `false` if the audio stream supports two or more channels (polyphony).
  func is_monophonic() -> bool: pass

  ## Signal to be emitted to notify when the parameter list changed.
  signal parameter_list_changed()
