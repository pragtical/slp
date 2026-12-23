## A control used for video playback.
class VideoStreamPlayer extends Control:

  ## The length of the current stream, in seconds.
  func get_stream_length() -> float: pass

  ## Returns the video stream's name, or `"<No Stream>"` if no video stream is assigned.
  func get_stream_name() -> String: pass

  ## Returns the video playback texture.
  func get_video_texture() -> Texture2D: pass

  ## Returns `true` if the video is playing.
  func is_playing() -> bool: pass

  ## Starts the video playback from the beginning, unless the video is already playing.
  func play() -> void: pass

  ## Stops the video playback and sets the stream position to 0.
  func stop() -> void: pass

  ## Emitted when playback is finished.
  signal finished()

  ## The embedded audio track to play.
  var audio_track: int

  ## If `true`, playback starts when the scene loads.
  var autoplay: bool

  ## Amount of time in milliseconds to store in buffer while playing.
  var buffering_msec: int

  ## Audio bus to use for sound playback.
  var bus: StringName

  ## If `true`, the video scales to the control size. Otherwise, the control minimum size will be automatically adjusted to match the video stream's dimensions.
  var expand: bool

  ## If `true`, the video restarts when it reaches its end.
  var loop: bool

  ## If `true`, the video is paused.
  var paused: bool

  ## The stream's current speed scale. `1.0` is the normal speed, while `2.0` is double speed and `0.5` is half speed. A speed scale of `0.0` pauses the video, similar to setting `paused` to `true`.
  var speed_scale: float

  ## The assigned video stream. See description for supported formats.
  var stream: VideoStream

  ## The current position of the stream, in seconds.
  var stream_position: float

  ## Audio volume as a linear value.
  var volume: float

  ## Audio volume in dB.
  var volume_db: float
