## An audio stream with utilities for procedural sound generation.
class AudioStreamGenerator extends AudioStream:

  ## The length of the buffer to generate (in seconds). Lower values result in less latency, but require the script to generate audio data faster, resulting in increased CPU usage and more risk for audio cracking if the CPU can't keep up.
  var buffer_length: float

  ## The sample rate to use (in Hz). Higher values are more demanding for the CPU to generate, but result in better quality.
  var mix_rate: float

  ## Mixing rate mode. If set to `MIX_RATE_CUSTOM`, `mix_rate` is used, otherwise current `AudioServer` mixing rate is used.
  var mix_rate_mode: int

  ## Current `AudioServer` output mixing rate.
  const MIX_RATE_OUTPUT = 0

  ## Current `AudioServer` input mixing rate.
  const MIX_RATE_INPUT = 1

  ## Custom mixing rate, specified by `mix_rate`.
  const MIX_RATE_CUSTOM = 2

  ## Maximum value for the mixing rate mode enum.
  const MIX_RATE_MAX = 3
