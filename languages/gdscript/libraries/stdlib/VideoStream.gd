## Base resource for video streams.
class VideoStream extends Resource:

  ## Called when the video starts playing, to initialize and return a subclass of `VideoStreamPlayback`.
  func _instantiate_playback() -> VideoStreamPlayback: pass

  ## The video file path or URI that this `VideoStream` resource handles.
  var file: String
