## Abstract class for non-real-time video recording encoders.
class MovieWriter extends Object:

  ## Called when the audio sample rate used for recording the audio is requested by the engine. The value returned must be specified in Hz. Defaults to 48000 Hz if `_get_audio_mix_rate` is not overridden.
  func _get_audio_mix_rate() -> int: pass

  ## Called when the audio speaker mode used for recording the audio is requested by the engine. This can affect the number of output channels in the resulting audio file/stream. Defaults to `AudioServer.SPEAKER_MODE_STEREO` if `_get_audio_speaker_mode` is not overridden.
  func _get_audio_speaker_mode() -> int: pass

  ## Returns the list of supported filename extensions for movies written with this `MovieWriter`.
  func _get_supported_extensions() -> PackedStringArray: pass

  ## Called when the engine determines whether this `MovieWriter` is able to handle the file at `path`. Must return `true` if this `MovieWriter` is able to handle the given file path, `false` otherwise. Typically, `_handles_file` is overridden as follows to allow the user to record a file at any path with a given file extension:
  func _handles_file(path: String) -> bool: pass

  ## Called once before the engine starts writing video and audio data. `movie_size` is the width and height of the video to save. `fps` is the number of frames per second specified in the project settings or using the `--fixed-fps <fps>` [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url].
  func _write_begin(movie_size: Vector2i, fps: int, base_path: String) -> int: pass

  ## Called when the engine finishes writing. This occurs when the engine quits by pressing the window manager's close button, or when `SceneTree.quit` is called.
  func _write_end() -> void: pass

  ## Called at the end of every rendered frame. The `frame_image` and `audio_frame_block` function arguments should be written to.
  func _write_frame(frame_image: Image, audio_frame_block: const int32_t*) -> int: pass

  ## Adds a writer to be usable by the engine. The supported file extensions can be set by overriding `_handles_file`.
  static func add_writer(writer: MovieWriter) -> void: pass
