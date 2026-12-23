## Plays positional sound in 2D space.
class AudioStreamPlayer2D extends Node2D:

  ## Returns the position in the `AudioStream`.
  func get_playback_position() -> float: pass

  ## Returns the `AudioStreamPlayback` object associated with this `AudioStreamPlayer2D`.
  func get_stream_playback() -> AudioStreamPlayback: pass

  ## Returns whether the `AudioStreamPlayer` can return the `AudioStreamPlayback` object or not.
  func has_stream_playback() -> bool: pass

  ## Queues the audio to play on the next physics frame, from the given position `from_position`, in seconds.
  func play(from_position: float = 0.0) -> void: pass

  ## Sets the position from which audio will be played, in seconds.
  func seek(to_position: float) -> void: pass

  ## Stops the audio.
  func stop() -> void: pass

  ## Emitted when the audio stops playing.
  signal finished()

  ## Determines which `Area2D` layers affect the sound for reverb and audio bus effects. Areas can be used to redirect `AudioStream`s so that they play in a certain audio bus. An example of how you might use this is making a "water" area so that sounds played in the water are redirected through an audio bus to make them sound like they are being played underwater.
  var area_mask: int

  ## The volume is attenuated over distance with this as an exponent.
  var attenuation: float

  ## If `true`, audio plays when added to scene tree.
  var autoplay: bool

  ## Bus on which this audio is playing.
  var bus: StringName

  ## Maximum distance from which audio is still hearable.
  var max_distance: float

  ## The maximum number of sounds this node can play at the same time. Playing additional sounds after this value is reached will cut off the oldest sounds.
  var max_polyphony: int

  ## Scales the panning strength for this node by multiplying the base [member ProjectSettings.audio/general/2d_panning_strength] with this factor. Higher values will pan audio from left to right more dramatically than lower values.
  var panning_strength: float

  ## The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
  var pitch_scale: float

  ## The playback type of the stream player. If set other than to the default value, it will force that playback type.
  var playback_type: int

  ## If `true`, audio is playing or is queued to be played (see `play`).
  var playing: bool

  ## The `AudioStream` object to be played.
  var stream: AudioStream

  ## If `true`, the playback is paused. You can resume it by setting `stream_paused` to `false`.
  var stream_paused: bool

  ## Base volume before attenuation, in decibels.
  var volume_db: float

  ## Base volume before attenuation, as a linear value.
  var volume_linear: float
