## Internal class used by `VideoStream` to manage playback state when played from a `VideoStreamPlayer`.
class VideoStreamPlayback extends Resource:

  ## Returns the number of audio channels.
  func _get_channels() -> int: pass

  ## Returns the video duration in seconds, if known, or 0 if unknown.
  func _get_length() -> float: pass

  ## Returns the audio sample rate used for mixing.
  func _get_mix_rate() -> int: pass

  ## Return the current playback timestamp. Called in response to the `VideoStreamPlayer.stream_position` getter.
  func _get_playback_position() -> float: pass

  ## Allocates a `Texture2D` in which decoded video frames will be drawn.
  func _get_texture() -> Texture2D: pass

  ## Returns the paused status, as set by `_set_paused`.
  func _is_paused() -> bool: pass

  ## Returns the playback state, as determined by calls to `_play` and `_stop`.
  func _is_playing() -> bool: pass

  ## Called in response to `VideoStreamPlayer.autoplay` or `VideoStreamPlayer.play`. Note that manual playback may also invoke `_stop` multiple times before this method is called. `_is_playing` should return `true` once playing.
  func _play() -> void: pass

  ## Seeks to `time` seconds. Called in response to the `VideoStreamPlayer.stream_position` setter.
  func _seek(time: float) -> void: pass

  ## Select the audio track `idx`. Called when playback starts, and in response to the `VideoStreamPlayer.audio_track` setter.
  func _set_audio_track(idx: int) -> void: pass

  ## Set the paused status of video playback. `_is_paused` must return `paused`. Called in response to the `VideoStreamPlayer.paused` setter.
  func _set_paused(paused: bool) -> void: pass

  ## Stops playback. May be called multiple times before `_play`, or in response to `VideoStreamPlayer.stop`. `_is_playing` should return `false` once stopped.
  func _stop() -> void: pass

  ## Ticks video playback for `delta` seconds. Called every frame as long as both `_is_paused` and `_is_playing` return `true`.
  func _update(delta: float) -> void: pass

  ## Render `num_frames` audio frames (of `_get_channels` floats each) from `buffer`, starting from index `offset` in the array. Returns the number of audio frames rendered, or -1 on error.
  func mix_audio(num_frames: int, buffer: PackedFloat32Array = PackedFloat32Array(), offset: int = 0) -> int: pass
