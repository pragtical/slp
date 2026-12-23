## Plays positional sound in 3D space.
class AudioStreamPlayer3D extends Node3D:

  ## Returns the position in the `AudioStream`.
  func get_playback_position() -> float: pass

  ## Returns the `AudioStreamPlayback` object associated with this `AudioStreamPlayer3D`.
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

  ## Determines which `Area3D` layers affect the sound for reverb and audio bus effects. Areas can be used to redirect `AudioStream`s so that they play in a certain audio bus. An example of how you might use this is making a "water" area so that sounds played in the water are redirected through an audio bus to make them sound like they are being played underwater.
  var area_mask: int

  ## The cutoff frequency of the attenuation low-pass filter, in Hz. A sound above this frequency is attenuated more than a sound below this frequency. To disable this effect, set this to `20500` as this frequency is above the human hearing limit.
  var attenuation_filter_cutoff_hz: float

  ## Amount how much the filter affects the loudness, in decibels.
  var attenuation_filter_db: float

  ## Decides if audio should get quieter with distance linearly, quadratically, logarithmically, or not be affected by distance, effectively disabling attenuation.
  var attenuation_model: int

  ## If `true`, audio plays when the AudioStreamPlayer3D node is added to scene tree.
  var autoplay: bool

  ## The bus on which this audio is playing.
  var bus: StringName

  ## Decides in which step the Doppler effect should be calculated.
  var doppler_tracking: int

  ## The angle in which the audio reaches a listener unattenuated.
  var emission_angle_degrees: float

  ## If `true`, the audio should be attenuated according to the direction of the sound.
  var emission_angle_enabled: bool

  ## Attenuation factor used if listener is outside of `emission_angle_degrees` and `emission_angle_enabled` is set, in decibels.
  var emission_angle_filter_attenuation_db: float

  ## Sets the absolute maximum of the sound level, in decibels.
  var max_db: float

  ## The distance past which the sound can no longer be heard at all. Only has an effect if set to a value greater than `0.0`. `max_distance` works in tandem with `unit_size`. However, unlike `unit_size` whose behavior depends on the `attenuation_model`, `max_distance` always works in a linear fashion. This can be used to prevent the `AudioStreamPlayer3D` from requiring audio mixing when the listener is far away, which saves CPU resources.
  var max_distance: float

  ## The maximum number of sounds this node can play at the same time. Playing additional sounds after this value is reached will cut off the oldest sounds.
  var max_polyphony: int

  ## Scales the panning strength for this node by multiplying the base [member ProjectSettings.audio/general/3d_panning_strength] by this factor. If the product is `0.0` then stereo panning is disabled and the volume is the same for all channels. If the product is `1.0` then one of the channels will be muted when the sound is located exactly to the left (or right) of the listener.
  var panning_strength: float

  ## The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
  var pitch_scale: float

  ## The playback type of the stream player. If set other than to the default value, it will force that playback type.
  var playback_type: int

  ## If `true`, audio is playing or is queued to be played (see `play`).
  var playing: bool

  ## The `AudioStream` resource to be played.
  var stream: AudioStream

  ## If `true`, the playback is paused. You can resume it by setting `stream_paused` to `false`.
  var stream_paused: bool

  ## The factor for the attenuation effect. Higher values make the sound audible over a larger distance.
  var unit_size: float

  ## The base sound level before attenuation, in decibels.
  var volume_db: float

  ## The base sound level before attenuation, as a linear value.
  var volume_linear: float

  ## Attenuation of loudness according to linear distance.
  const ATTENUATION_INVERSE_DISTANCE = 0

  ## Attenuation of loudness according to squared distance.
  const ATTENUATION_INVERSE_SQUARE_DISTANCE = 1

  ## Attenuation of loudness according to logarithmic distance.
  const ATTENUATION_LOGARITHMIC = 2

  ## No attenuation of loudness according to distance. The sound will still be heard positionally, unlike an `AudioStreamPlayer`. `ATTENUATION_DISABLED` can be combined with a `max_distance` value greater than `0.0` to achieve linear attenuation clamped to a sphere of a defined size.
  const ATTENUATION_DISABLED = 3

  ## Disables doppler tracking.
  const DOPPLER_TRACKING_DISABLED = 0

  ## Executes doppler tracking during process frames (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const DOPPLER_TRACKING_IDLE_STEP = 1

  ## Executes doppler tracking during physics frames (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`).
  const DOPPLER_TRACKING_PHYSICS_STEP = 2
