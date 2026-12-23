## Adds a distortion audio effect to an audio bus.
class AudioEffectDistortion extends AudioEffect:

  ## Distortion intensity. Controls how much of the input audio is affected by the distortion curve by moving from a linear function to a nonlinear one. Value can range from 0 to 1.
  var drive: float

  ## High-pass filter, in Hz. Frequencies higher than this value will not be affected by the distortion. Value can range from 1 to 20000.
  var keep_hf_hz: float

  ## Distortion type. Changes the nonlinear function used to distort the waveform. See `Mode`.
  var mode: int

  ## Gain after the effect, in dB. Value can range from -80 to 24.
  var post_gain: float

  ## Gain before the effect, in dB. Value can range from -60 to 60.
  var pre_gain: float

  ## Flattens the waveform at 0 dB in a sharp manner. `drive` increases amplitude of samples exponentially. This mode functions as a hard clipper if `drive` is set to 0, and is the only mode that clips audio signals at 0 dB.
  const MODE_CLIP = 0

  ## Flattens the waveform in a smooth manner, following an arctangent curve. The audio decreases in volume, before flattening peaks to `PI * 4.0` (linear value), if it was normalized beforehand.
  const MODE_ATAN = 1

  ## Decreases audio bit depth to achieve a low-resolution audio signal, going from 16-bit to 2-bit. Can be used to emulate the sound of early digital audio devices.
  const MODE_LOFI = 2

  ## Emulates the warm distortion produced by a field effect transistor, which is commonly used in solid-state musical instrument amplifiers. `drive` has no effect in this mode.
  const MODE_OVERDRIVE = 3

  ## Flattens the waveform in a smooth manner, until it reaches a sharp peak at `drive = 1`, following a generic absolute sigmoid function.
  const MODE_WAVESHAPE = 4
