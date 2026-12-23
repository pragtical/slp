import std/formatfloat

## This module implements formatting floats as strings.
module formatfloat

  ## This is the implementation to format floats.
  proc writeFloatToBufferRoundtrip*(buf: var array[65, char]; value: BiggestFloat): int
  ## This is the implementation to format floats.
  proc writeFloatToBufferRoundtrip*(buf: var array[65, char]; value: float32): int

  ## This is the implementation to format floats.
  proc writeFloatToBufferSprintf*(buf: var array[65, char]; value: BiggestFloat): int
  ## Write a decimal floating-point representation into caller-provided storage and return the character count.
  proc writeFloatToBuffer*(buf: var array[65, char]; value: BiggestFloat | float32): int
  ## Append a decimal representation that can be parsed back to the same floating-point value.
  proc addFloatRoundtrip*(result: var string; x: float | float32)
  ## Append the floating-point value using the platform’s formatted-number conversion.
  proc addFloatSprintf*(result: var string; x: float)

  ## Converts float to its string representation and appends it to `result`.
  proc addFloat*(result: var string; x: float | float32)
