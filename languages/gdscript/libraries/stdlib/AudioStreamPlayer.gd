## A node for audio playback.
class AudioStreamPlayer extends Node:

  ## Returns the position in the `AudioStream` of the latest sound, in seconds. Returns `0.0` if no sounds are playing.
  func get_playback_position() -> float: pass

  ## Returns the latest `AudioStreamPlayback` of this node, usually the most recently created by `play`. If no sounds are playing, this method fails and returns an empty playback.
  func get_stream_playback() -> AudioStreamPlayback: pass

  ## Returns `true` if any sound is active, even if `stream_paused` is set to `true`. See also `playing` and `get_stream_playback`.
  func has_stream_playback() -> bool: pass

  ## Plays a sound from the beginning, or the given `from_position` in seconds.
  func play(from_position: float = 0.0) -> void: pass

  ## Restarts all sounds to be played from the given `to_position`, in seconds. Does nothing if no sounds are playing.
  func seek(to_position: float) -> void: pass

  ## Stops all sounds from this node.
  func stop() -> void: pass

  ## Emitted when a sound finishes playing without interruptions. This signal is not emitted when calling `stop`, or when exiting the tree while sounds are playing.
  signal finished()

  ## If `true`, this node calls `play` when entering the tree.
  var autoplay: bool

  ## The target bus name. All sounds from this node will be playing on this bus.
  var bus: StringName

  ## The maximum number of sounds this node can play at the same time. Calling `play` after this value is reached will cut off the oldest sounds.
  var max_polyphony: int

  ## The mix target channels. Has no effect when two speakers or less are detected (see `AudioServer.SpeakerMode`).
  var mix_target: int

  ## The audio's pitch and tempo, as a multiplier of the `stream`'s sample rate. A value of `2.0` doubles the audio's pitch, while a value of `0.5` halves the pitch.
  var pitch_scale: float

  ## The playback type of the stream player. If set other than to the default value, it will force that playback type.
  var playback_type: int

  ## If `true`, this node is playing sounds. Setting this property has the same effect as `play` and `stop`.
  var playing: bool

  ## The `AudioStream` resource to be played. Setting this property stops all currently playing sounds. If left empty, the `AudioStreamPlayer` does not work.
  var stream: AudioStream

  ## If `true`, the sounds are paused. Setting `stream_paused` to `false` resumes all sounds.
  var stream_paused: bool

  ## Volume of sound, in decibels. This is an offset of the `stream`'s volume.
  var volume_db: float

  ## Volume of sound, as a linear value.
  var volume_linear: float

  ## The audio will be played only on the first channel. This is the default.
  const MIX_TARGET_STEREO = 0

  ## The audio will be played on all surround channels.
  const MIX_TARGET_SURROUND = 1

  ## The audio will be played on the second channel, which is usually the center.
  const MIX_TARGET_CENTER = 2
