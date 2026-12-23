## Adds a reverberation audio effect to an audio bus.
class AudioEffectReverb extends AudioEffect:

  ## Defines how reflective the imaginary room's walls are. The more reflective, the more high frequency content the reverb has. Value can range from 0 to 1.
  var damping: float

  ## The volume ratio of the original audio. At 0, only the modified audio is outputted. Value can range from 0 to 1.
  var dry: float

  ## High-pass filter allows frequencies higher than a certain cutoff threshold and attenuates frequencies lower than the cutoff threshold. Value can range from 0 to 1.
  var hipass: float

  ## Gain of early reflection copies. At higher values, early reflection copies are louder and ring out for longer. Value can range from 0 to 1.
  var predelay_feedback: float

  ## Time between the original audio and the early reflections of the reverb signal, in milliseconds. Value can range from 20 to 500.
  var predelay_msec: float

  ## Dimensions of simulated room. Bigger means more echoes. Value can range from 0 to 1.
  var room_size: float

  ## Widens or narrows the stereo image of the reverb tail. At 1, it fully widens. Value can range from 0 to 1.
  var spread: float

  ## The volume ratio of the modified audio. At 0, only the original audio is outputted. Value can range from 0 to 1.
  var wet: float
