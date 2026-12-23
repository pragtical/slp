## Stores audio data loaded from WAV files.
class AudioStreamWAV extends AudioStream:

  ## Creates a new `AudioStreamWAV` instance from the given buffer. The buffer must contain WAV data.
  static func load_from_buffer(stream_data: PackedByteArray, options: Dictionary = {}) -> AudioStreamWAV: pass

  ## Creates a new `AudioStreamWAV` instance from the given file path. The file must be in WAV format.
  static func load_from_file(path: String, options: Dictionary = {}) -> AudioStreamWAV: pass

  ## Saves the AudioStreamWAV as a WAV file to `path`. Samples with IMA ADPCM or Quite OK Audio formats can't be saved.
  func save_to_wav(path: String) -> int: pass

  ## Contains the audio data in bytes.
  var data: PackedByteArray

  ## Audio format.
  var format: int

  ## The loop start point (in number of samples, relative to the beginning of the stream).
  var loop_begin: int

  ## The loop end point (in number of samples, relative to the beginning of the stream).
  var loop_end: int

  ## The loop mode.
  var loop_mode: int

  ## The sample rate for mixing this audio. Higher values require more storage space, but result in better quality.
  var mix_rate: int

  ## If `true`, audio is stereo.
  var stereo: bool

  ## Contains user-defined tags if found in the WAV data.
  var tags: Dictionary

  ## 8-bit PCM audio codec.
  const FORMAT_8_BITS = 0

  ## 16-bit PCM audio codec.
  const FORMAT_16_BITS = 1

  ## Audio is lossily compressed as IMA ADPCM.
  const FORMAT_IMA_ADPCM = 2

  ## Audio is lossily compressed as [url=https://qoaformat.org/]Quite OK Audio[/url].
  const FORMAT_QOA = 3

  ## Audio does not loop.
  const LOOP_DISABLED = 0

  ## Audio loops the data between `loop_begin` and `loop_end`, playing forward only.
  const LOOP_FORWARD = 1

  ## Audio loops the data between `loop_begin` and `loop_end`, playing back and forth.
  const LOOP_PINGPONG = 2

  ## Audio loops the data between `loop_begin` and `loop_end`, playing backward only.
  const LOOP_BACKWARD = 3
