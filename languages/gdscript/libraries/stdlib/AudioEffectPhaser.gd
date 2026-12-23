## Adds a phaser audio effect to an audio bus.
class AudioEffectPhaser extends AudioEffect:

  ## Intensity of the effect. Value can range from 0.1 to 4.0.
  var depth: float

  ## The volume ratio of the filtered audio that is fed back to the all-pass filters. The higher the value, the sharper and louder the peak filters created by the effect. Value can range from 0.1 to 0.9.
  var feedback: float

  ## Determines the maximum frequency affected by the low-frequency oscillator modulations, in Hz. Value can range from 10 to 10000.
  var range_max_hz: float

  ## Determines the minimum frequency affected by the low-frequency oscillator modulations, in Hz. Value can range from 10 to 10000.
  var range_min_hz: float

  ## Adjusts the rate in Hz at which the effect sweeps up and down across the frequency range. Value can range from 0.01 to 20.
  var rate_hz: float
