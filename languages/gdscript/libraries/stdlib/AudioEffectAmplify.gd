## Adds a volume manipulation audio effect to an audio bus.
class AudioEffectAmplify extends AudioEffect:

  ## Amount of amplification in dB. Positive values make the sound louder, negative values make it quieter. Value can range from -80 to 24.
  var volume_db: float

  ## Amount of amplification as a linear value.
  var volume_linear: float
