## Adds a pitch-shifting audio effect to an audio bus.
class AudioEffectPitchShift extends AudioEffect:

  ## The size of the [url=https://en.wikipedia.org/wiki/Fast_Fourier_transform]Fast Fourier transform[/url] buffer. Higher values smooth out the effect over time, but have greater latency. The effects of this higher latency are especially noticeable on audio signals that have sudden amplitude changes.
  var fft_size: int

  ## The oversampling factor to use. Higher values result in better quality, but are more demanding on the CPU and may cause audio cracking if the CPU can't keep up.
  var oversampling: int

  ## The pitch scale to use. `1.0` is the default pitch and plays sounds unaffected. `pitch_scale` can range from 0 (infinitely low pitch, inaudible) to 16 (16 times higher than the initial pitch).
  var pitch_scale: float

  ## Use a buffer of 256 samples for the Fast Fourier transform. Lowest latency, but least stable over time.
  const FFT_SIZE_256 = 0

  ## Use a buffer of 512 samples for the Fast Fourier transform. Low latency, but less stable over time.
  const FFT_SIZE_512 = 1

  ## Use a buffer of 1024 samples for the Fast Fourier transform. This is a compromise between latency and stability over time.
  const FFT_SIZE_1024 = 2

  ## Use a buffer of 2048 samples for the Fast Fourier transform. High latency, but stable over time.
  const FFT_SIZE_2048 = 3

  ## Use a buffer of 4096 samples for the Fast Fourier transform. Highest latency, but most stable over time.
  const FFT_SIZE_4096 = 4

  ## Represents the size of the `FFTSize` enum.
  const FFT_SIZE_MAX = 5
