## `AudioStream` that includes sub-streams and plays them back like a playlist.
class AudioStreamPlaylist extends AudioStream:

  ## Returns the BPM of the playlist, which can vary depending on the clip being played.
  func get_bpm() -> float: pass

  ## Returns the stream at playback position index.
  func get_list_stream(stream_index: int) -> AudioStream: pass

  ## Sets the stream at playback position index.
  func set_list_stream(stream_index: int, audio_stream: AudioStream) -> void: pass

  ## Fade time used when a stream ends, when going to the next one. Streams are expected to have an extra bit of audio after the end to help with fading.
  var fade_time: float

  ## If `true`, the playlist will loop, otherwise the playlist will end when the last stream is finished.
  var loop: bool

  ## If `true`, the playlist will shuffle each time playback starts and each time it loops.
  var shuffle: bool

  ## Amount of streams in the playlist.
  var stream_count: int

  ## Maximum amount of streams supported in the playlist.
  const MAX_STREAMS = 64
