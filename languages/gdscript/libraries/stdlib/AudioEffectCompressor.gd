## Adds a downward compressor audio effect to an audio bus.
class AudioEffectCompressor extends AudioEffect:

  ## Compressor's reaction time when the audio exceeds the volume threshold level, in microseconds. Value can range from 20 to 2000.
  var attack_us: float

  ## Gain of the audio signal, in dB. Value can range from -20 to 20.
  var gain: float

  ## Balance between the original audio and the compressed audio. Value can range from 0 (totally dry) to 1 (totally wet).
  var mix: float

  ## Amount of compression applied to the audio once it passes the volume threshold level. The higher the ratio, the stronger the compression applied to audio signals that pass the volume threshold level. Value can range from 1 to 48.
  var ratio: float

  ## Compressor's delay time to stop decreasing the volume after the it falls below the volume threshold level, in milliseconds. Value can range from 20 to 2000.
  var release_ms: float

  ## Audio bus to use for the volume threshold detection.
  var sidechain: StringName

  ## The volume level above which compression is applied to the audio, in dB. Value can range from -60 to 0.
  var threshold: float
