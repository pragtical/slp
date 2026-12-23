## Adds a delay audio effect to an audio bus.
class AudioEffectDelay extends AudioEffect:

  ## The volume ratio of the original audio. Value can range from 0 to 1.
  var dry: float

  ## If `true`, feedback is enabled, repeating taps after they are played.
  var feedback_active: bool

  ## Feedback delay time in milliseconds. Value can range from 0 to 1500.
  var feedback_delay_ms: float

  ## Gain for feedback, in dB. Value can range from -60 to 0.
  var feedback_level_db: float

  ## Low-pass filter for feedback, in Hz. Frequencies above this value are filtered out. Value can range from 1 to 16000.
  var feedback_lowpass: float

  ## If `true`, the first tap will be enabled.
  var tap1_active: bool

  ## First tap delay time in milliseconds, compared to the original audio. Value can range from 0 to 1500.
  var tap1_delay_ms: float

  ## Gain for the first tap, in dB. Value can range from -60 to 0.
  var tap1_level_db: float

  ## Pan position for the first tap. Negative values pan the sound to the left, positive pan to the right. Value can range from -1 to 1.
  var tap1_pan: float

  ## If `true`, the second tap will be enabled.
  var tap2_active: bool

  ## Second tap delay time in milliseconds, compared to the original audio. Value can range from 0 to 1500.
  var tap2_delay_ms: float

  ## Gain for the second tap, in dB. Value can range from -60 to 0.
  var tap2_level_db: float

  ## Pan position for the second tap. Negative values pan the sound to the left, positive pan to the right. Value can range from -1 to 1.
  var tap2_pan: float
