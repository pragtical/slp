// Use `import encoding.utf8.east_asian` for east asian support. The module provides `EastAsianWidthProperty`, `display_width` and `east_asian_width_property_at`.
module east_asian

  // EastAsianWidthType represents East_Asian_Width informative prorperty
  pub enum EastAsianWidthProperty

  // display_width return the display width as number of unicode chars from a string.
  pub fn display_width(s string, ambiguous_width int) int

  // width_property_at returns the East Asian Width properties at string[index]
  pub fn east_asian_width_property_at(s string, index int) EastAsianWidthProperty
