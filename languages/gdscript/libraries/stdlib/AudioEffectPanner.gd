## Adds a panner audio effect to an audio bus.
class AudioEffectPanner extends AudioEffect:

  ## Pan position. Negative values pan the sound to the left, positive pan to the right. Value can range from -1 to 1.
  var pan: float
