## Queryable instance of an `AudioEffectSpectrumAnalyzer`.
class AudioEffectSpectrumAnalyzerInstance extends AudioEffectInstance:

  ## Returns the magnitude of the frequencies from `from_hz` to `to_hz` in linear energy as a Vector2. The `x` component of the return value represents the left stereo channel, and `y` represents the right channel.
  func get_magnitude_for_frequency_range(from_hz: float, to_hz: float, mode: int = 1) -> Vector2: pass

  ## Use the average value across the frequency range as magnitude.
  const MAGNITUDE_AVERAGE = 0

  ## Use the maximum value of the frequency range as magnitude.
  const MAGNITUDE_MAX = 1
