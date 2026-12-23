## A class representing an Ogg Vorbis audio stream.
class AudioStreamOggVorbis extends AudioStream:

  ## Creates a new `AudioStreamOggVorbis` instance from the given buffer. The buffer must contain Ogg Vorbis data.
  static func load_from_buffer(stream_data: PackedByteArray) -> AudioStreamOggVorbis: pass

  ## Creates a new `AudioStreamOggVorbis` instance from the given file path. The file must be in Ogg Vorbis format.
  static func load_from_file(path: String) -> AudioStreamOggVorbis: pass

  ## The number of beats within a single bar in the audio track.
  var bar_beats: int

  ## The length of the audio track, in beats. The actual duration of the audio file might be longer than what is indicated by this property. It defines the end of the audio for looping, `AudioStreamPlaylist`, and `AudioStreamInteractive`.
  var beat_count: int

  ## The tempo of the audio track, measured in beats per minute.
  var bpm: float

  ## If `true`, the stream will play again from the specified `loop_offset` once it reaches the end of the audio track, or once it reaches the end of the last beat according to the amount specified in `beat_count`. Useful for ambient sounds and background music.
  var loop: bool

  ## Time in seconds at which the stream starts after being looped.
  var loop_offset: float

  ## Contains the raw Ogg data for this stream.
  var packet_sequence: OggPacketSequence

  ## Contains user-defined tags if found in the Ogg Vorbis data.
  var tags: Dictionary
