## Adds a chorus audio effect to an audio bus.
class AudioEffectChorus extends AudioEffect:

  ## Returns the frequency threshold of a given `voice_idx`'s low-pass filter in Hz. Frequencies above this value are removed from the voice.
  func get_voice_cutoff_hz(voice_idx: int) -> float: pass

  ## Returns the delay of a given `voice_idx` in milliseconds, compared to the original audio.
  func get_voice_delay_ms(voice_idx: int) -> float: pass

  ## Returns the depth of a given `voice_idx`'s low-frequency oscillator in milliseconds.
  func get_voice_depth_ms(voice_idx: int) -> float: pass

  ## Returns the gain of a given `voice_idx` in dB.
  func get_voice_level_db(voice_idx: int) -> float: pass

  ## Returns the pan position of a given `voice_idx`. Negative values mean the left channel, positive mean the right.
  func get_voice_pan(voice_idx: int) -> float: pass

  ## Returns the rate of a given `voice_idx`'s low-frequency oscillator in Hz.
  func get_voice_rate_hz(voice_idx: int) -> float: pass

  ## Sets the frequency threshold of a given `voice_idx`'s low-pass filter in Hz. Frequencies above `cutoff_hz` are removed from `voice_idx`. Value can range from 1 to 20500.
  func set_voice_cutoff_hz(voice_idx: int, cutoff_hz: float) -> void: pass

  ## Sets the delay of a given `voice_idx` in milliseconds, compared to the original audio. Value can range from 0 to 50.
  func set_voice_delay_ms(voice_idx: int, delay_ms: float) -> void: pass

  ## Sets the depth of a given `voice_idx`'s low-frequency oscillator in milliseconds. Value can range from 0 to 20.
  func set_voice_depth_ms(voice_idx: int, depth_ms: float) -> void: pass

  ## Sets the gain of a given `voice_idx` in dB. Value can range from -60 to 24.
  func set_voice_level_db(voice_idx: int, level_db: float) -> void: pass

  ## Sets the pan position of a given `voice_idx`. Negative values pan the sound to the left, positive pan to the right. Value can range from -1 to 1.
  func set_voice_pan(voice_idx: int, pan: float) -> void: pass

  ## Sets the rate of a given `voice_idx`'s low-frequency oscillator in Hz. Value can range from 0.1 to 20.
  func set_voice_rate_hz(voice_idx: int, rate_hz: float) -> void: pass

  ## The volume ratio of the original audio. Value can range from 0 to 1.
  var dry: float

  ## The frequency threshold of the voice's low-pass filter in Hz.
  var voice/1/cutoff_hz: float

  ## The delay of the voice in milliseconds, compared to the original audio.
  var voice/1/delay_ms: float

  ## The depth of the voice's low-frequency oscillator in milliseconds.
  var voice/1/depth_ms: float

  ## The gain of the voice in dB.
  var voice/1/level_db: float

  ## The pan position of the voice.
  var voice/1/pan: float

  ## The rate of the voice's low-frequency oscillator in Hz.
  var voice/1/rate_hz: float

  ## The frequency threshold of the voice's low-pass filter in Hz.
  var voice/2/cutoff_hz: float

  ## The delay of the voice in milliseconds, compared to the original audio.
  var voice/2/delay_ms: float

  ## The depth of the voice's low-frequency oscillator in milliseconds.
  var voice/2/depth_ms: float

  ## The gain of the voice in dB.
  var voice/2/level_db: float

  ## The pan position of the voice.
  var voice/2/pan: float

  ## The rate of the voice's low-frequency oscillator in Hz.
  var voice/2/rate_hz: float

  ## The frequency threshold of the voice's low-pass filter in Hz.
  var voice/3/cutoff_hz: float

  ## The delay of the voice in milliseconds, compared to the original audio.
  var voice/3/delay_ms: float

  ## The depth of the voice's low-frequency oscillator in milliseconds.
  var voice/3/depth_ms: float

  ## The gain of the voice in dB.
  var voice/3/level_db: float

  ## The pan position of the voice.
  var voice/3/pan: float

  ## The rate of the voice's low-frequency oscillator in Hz.
  var voice/3/rate_hz: float

  ## The frequency threshold of the voice's low-pass filter in Hz.
  var voice/4/cutoff_hz: float

  ## The delay of the voice in milliseconds, compared to the original audio.
  var voice/4/delay_ms: float

  ## The depth of the voice's low-frequency oscillator in milliseconds.
  var voice/4/depth_ms: float

  ## The gain of the voice in dB.
  var voice/4/level_db: float

  ## The pan position of the voice.
  var voice/4/pan: float

  ## The rate of the voice's low-frequency oscillator in Hz.
  var voice/4/rate_hz: float

  ## The number of voices in the effect. Value can range from 1 to 4.
  var voice_count: int

  ## The volume ratio of all voices. Value can range from 0 to 1.
  var wet: float
