## Base class for filters. Use effects that inherit this class instead of using it directly.
class AudioEffectFilter extends AudioEffect:

  ## Frequency threshold for the filter, in Hz. Value can range from 1 to 20500.
  var cutoff_hz: float

  ## Steepness of the cutoff curve in dB per octave (twice the frequency above `cutoff_hz`, or half the frequency below `cutoff_hz`), also known as the "order" of the filter. Higher orders have a more aggressive cutoff.
  var db: int

  ## Gain of the frequencies affected by the filter. This property is only available for `AudioEffectLowShelfFilter` and `AudioEffectHighShelfFilter`. Value can range from 0 to 4.
  var gain: float

  ## Gain at or directly next to the `cutoff_hz` frequency threshold. Value can range from 0 to 1.
  var resonance: float

  ## Cutting off at 6 dB per octave. One octave is twice the frequency above `cutoff_hz`, or half the frequency below `cutoff_hz`.
  const FILTER_6DB = 0

  ## Cutting off at 12 dB per octave. One octave is twice the frequency above `cutoff_hz`, or half the frequency below `cutoff_hz`.
  const FILTER_12DB = 1

  ## Cutting off at 18 dB per octave. One octave is twice the frequency above `cutoff_hz`, or half the frequency below `cutoff_hz`.
  const FILTER_18DB = 2

  ## Cutting off at 24 dB per octave. One octave is twice the frequency above `cutoff_hz`, or half the frequency below `cutoff_hz`.
  const FILTER_24DB = 3
