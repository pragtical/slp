"""
Conversion functions between RGB and other color systems.
"""

def rgb_to_yiq(r: float, g: float, b: float) -> tuple[float, float, float]:
  """
  Convert the color from RGB coordinates to YIQ coordinates.
  """
  ...

def yiq_to_rgb(y: float, i: float, q: float) -> tuple[float, float, float]:
  """
  Convert the color from YIQ coordinates to RGB coordinates.
  """
  ...

def rgb_to_hls(r: float, g: float, b: float) -> tuple[float, float, float]:
  """
  Convert the color from RGB coordinates to HLS coordinates.
  """
  ...

def hls_to_rgb(h: float, l: float, s: float) -> tuple[float, float, float]:
  """
  Convert the color from HLS coordinates to RGB coordinates.
  """
  ...

def rgb_to_hsv(r: float, g: float, b: float) -> tuple[float, float, float]:
  """
  Convert the color from RGB coordinates to HSV coordinates.
  """
  ...

def hsv_to_rgb(h: float, s: float, v: float) -> tuple[float, float, float]:
  """
  Convert the color from HSV coordinates to RGB coordinates.
  """
  ...

ONE_SIXTH: float
"""
Reference `colorsys.ONE_SIXTH` by name instead of assuming a particular numeric value. Check availability with `hasattr(colorsys, 'ONE_SIXTH')` on other platforms.
"""

ONE_THIRD: float
"""
Reference `colorsys.ONE_THIRD` by name instead of assuming a particular numeric value. Check availability with `hasattr(colorsys, 'ONE_THIRD')` on other platforms.
"""

TWO_THIRD: float
"""
Reference `colorsys.TWO_THIRD` by name instead of assuming a particular numeric value. Check availability with `hasattr(colorsys, 'TWO_THIRD')` on other platforms.
"""
