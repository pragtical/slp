import std/colors

## This module implements color handling for Nim, namely color mixing and parsing the CSS color names.
module colors

  ## Extracts the red/green/blue components of the color `a`.
  proc extractRGB*(a: Color): tuple[r, g, b: range[0..255]]

  ## Returns `a` with intensity `f`. `f` should be a float from 0.0 (completely dark) to 1.0 (full color intensity).
  proc intensity*(a: Color, f: float): Color

  ## Uses `fn` to mix the colors `a` and `b`.
  template mix*(a, b: Color, fn: untyped): untyped

  ## Parses `name` to a color value.
  proc parseColor*(name: string): Color

  ## Returns true if `name` is a known color name or a hexadecimal color prefixed with `#`. Case insensitive.
  proc isColor*(name: string): bool

  ## Constructs a color from RGB values.
  proc rgb*(r, g, b: range[0..255]): Color
