## Adds a limiter audio effect to an audio bus.
class AudioEffectHardLimiter extends AudioEffect:

  ## The waveform's maximum allowed value, in dB. This value can range from -24 to 0.
  var ceiling_db: float

  ## Gain before limiting, in dB. Value can range from -24 to 24.
  var pre_gain_db: float

  ## Time it takes in seconds for the gain reduction to fully release. Value can range from 0.01 to 3.
  var release: float
