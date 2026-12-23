## Adds a soft-clip limiter audio effect to an audio bus.
class AudioEffectLimiter extends AudioEffect:

  ## The waveform's maximum allowed value, in dB. Value can range from -20 to -0.1.
  var ceiling_db: float

  ## Modifies the volume of the limited waves, in dB. Value can range from 0 to 6.
  var soft_clip_db: float

  ## This property has no effect on the audio. Use `AudioEffectHardLimiter` instead, as this Limiter effect is deprecated.
  var soft_clip_ratio: float

  ## The volume threshold level from which the limiter begins to be active, in dB. Value can range from -30 to 0.
  var threshold_db: float
