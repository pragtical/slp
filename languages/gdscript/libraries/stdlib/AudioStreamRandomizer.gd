## Wraps a pool of audio streams with pitch and volume shifting.
class AudioStreamRandomizer extends AudioStream:

  ## Insert a stream at the specified index. If the index is less than zero, the insertion occurs at the end of the underlying pool.
  func add_stream(index: int, stream: AudioStream, weight: float = 1.0) -> void: pass

  ## Returns the stream at the specified index.
  func get_stream(index: int) -> AudioStream: pass

  ## Returns the probability weight associated with the stream at the given index.
  func get_stream_probability_weight(index: int) -> float: pass

  ## Move a stream from one index to another.
  func move_stream(index_from: int, index_to: int) -> void: pass

  ## Remove the stream at the specified index.
  func remove_stream(index: int) -> void: pass

  ## Set the AudioStream at the specified index.
  func set_stream(index: int, stream: AudioStream) -> void: pass

  ## Set the probability weight of the stream at the specified index. The higher this value, the more likely that the randomizer will choose this stream during random playback modes.
  func set_stream_probability_weight(index: int, weight: float) -> void: pass

  ## Controls how this AudioStreamRandomizer picks which AudioStream to play next.
  var playback_mode: int

  ## The largest possible frequency multiplier of the random pitch variation. Pitch will be randomly chosen within a range of [code skip-lint]1.0 / random_pitch[/code] and [code skip-lint]random_pitch[/code]. A value of `1.0` means no variation. A value of `2.0` means pitch will be randomized between double and half.
  var random_pitch: float

  ## The largest possible distance, in semitones, of the random pitch variation. A value of `0.0` means no variation.
  var random_pitch_semitones: float

  ## The intensity of random volume variation. Volume will be increased or decreased by a random value up to [code skip-lint]random_volume_offset_db[/code]. A value of `0.0` means no variation. A value of `3.0` means volume will be randomized between `-3.0 dB` and `+3.0 dB`.
  var random_volume_offset_db: float

  ## The `AudioStream` at `index`.
  var stream_{index}/stream: AudioStream

  ## The probability weight of the `AudioStream` at `index`.
  var stream_{index}/weight: float

  ## The number of streams in the stream pool.
  var streams_count: int

  ## Pick a stream at random according to the probability weights chosen for each stream, but avoid playing the same stream twice in a row whenever possible. If only 1 sound is present in the pool, the same sound will always play, effectively allowing repeats to occur.
  const PLAYBACK_RANDOM_NO_REPEATS = 0

  ## Pick a stream at random according to the probability weights chosen for each stream. If only 1 sound is present in the pool, the same sound will always play.
  const PLAYBACK_RANDOM = 1

  ## Play streams in the order they appear in the stream pool. If only 1 sound is present in the pool, the same sound will always play.
  const PLAYBACK_SEQUENTIAL = 2
