## MP3 audio stream driver.
class AudioStreamMP3 extends AudioStream:

  ## Creates a new `AudioStreamMP3` instance from the given buffer. The buffer must contain MP3 data.
  static func load_from_buffer(stream_data: PackedByteArray) -> AudioStreamMP3: pass

  ## Creates a new `AudioStreamMP3` instance from the given file path. The file must be in MP3 format.
  static func load_from_file(path: String) -> AudioStreamMP3: pass

  ## The number of beats within a single bar in the audio track.
  var bar_beats: int

  ## The length of the audio track, in beats. The actual duration of the audio file might be longer than what is indicated by this property. It defines the end of the audio for looping, `AudioStreamPlaylist`, and `AudioStreamInteractive`.
  var beat_count: int

  ## The tempo of the audio track, measured in beats per minute.
  var bpm: float

  ## Contains the audio data in bytes.
  var data: PackedByteArray

  ## If `true`, the stream will play again from the specified `loop_offset` once it reaches the end of the audio track, or once it reaches the end of the last beat according to the amount specified in `beat_count`. Useful for ambient sounds and background music.
  var loop: bool

  ## Time in seconds at which the stream starts after being looped.
  var loop_offset: float
