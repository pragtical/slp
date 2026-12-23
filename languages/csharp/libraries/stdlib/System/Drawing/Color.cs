using System.Drawing;

/// <summary>Represents an ARGB (alpha, red, green, blue) color.</summary>
public struct Color {

  /// <summary>Represents a color that is `null`.</summary>
  public static Color Empty;

  /// <summary>Gets the alpha component value of this `System.Drawing.Color` structure.</summary>
  /// <returns>The alpha component value of this `System.Drawing.Color`.</returns>
  public byte A { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF0F8FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color AliceBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFAEBD7`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color AntiqueWhite { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00FFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Aqua { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF7FFFD4`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Aquamarine { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF0FFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Azure { get; }

  /// <summary>Gets the blue component value of this `System.Drawing.Color` structure.</summary>
  /// <returns>The blue component value of this `System.Drawing.Color`.</returns>
  public byte B { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF5F5DC`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Beige { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFE4C4`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Bisque { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF000000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Black { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFEBCD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color BlanchedAlmond { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF0000FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Blue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF8A2BE2`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color BlueViolet { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFA52A2A`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Brown { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDEB887`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color BurlyWood { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF5F9EA0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color CadetBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF7FFF00`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Chartreuse { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFD2691E`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Chocolate { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF7F50`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Coral { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF6495ED`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color CornflowerBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFF8DC`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Cornsilk { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDC143C`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Crimson { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00FFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Cyan { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00008B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF008B8B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkCyan { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFB8860B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkGoldenrod { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFA9A9A9`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF006400`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFBDB76B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkKhaki { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF8B008B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkMagenta { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF556B2F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkOliveGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF8C00`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkOrange { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF9932CC`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkOrchid { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF8B0000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkRed { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFE9967A`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkSalmon { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF8FBC8F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkSeaGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF483D8B`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkSlateBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF2F4F4F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkSlateGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00CED1`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkTurquoise { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF9400D3`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DarkViolet { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF1493`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DeepPink { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00BFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DeepSkyBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF696969`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DimGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF1E90FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color DodgerBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFB22222`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Firebrick { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFAF0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color FloralWhite { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF228B22`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color ForestGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF00FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Fuchsia { get; }

  /// <summary>Gets the green component value of this `System.Drawing.Color` structure.</summary>
  /// <returns>The green component value of this `System.Drawing.Color`.</returns>
  public byte G { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDCDCDC`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Gainsboro { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF8F8FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color GhostWhite { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFD700`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Gold { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDAA520`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Goldenrod { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF808080`.</summary>
  /// <returns>A `System.Drawing.Color` structure representing a system-defined color.</returns>
  public static Color Gray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF008000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Green { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFADFF2F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color GreenYellow { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF0FFF0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Honeydew { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF69B4`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color HotPink { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFCD5C5C`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color IndianRed { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF4B0082`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Indigo { get; }

  /// <summary>Specifies whether this `System.Drawing.Color` structure is uninitialized.</summary>
  /// <returns>This property returns `true` if this color is uninitialized; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets a value indicating whether this `System.Drawing.Color` structure is a predefined color. Predefined colors are represented by the elements of the `System.Drawing.KnownColor` enumeration.</summary>
  /// <returns>`true` if this `System.Drawing.Color` was created from a predefined color by using either the `System.Drawing.Color.FromName(System.String)` method or the `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)` method; otherwise, `false`.</returns>
  public bool IsKnownColor { get; }

  /// <summary>Gets a value indicating whether this `System.Drawing.Color` structure is a named color or a member of the `System.Drawing.KnownColor` enumeration.</summary>
  /// <returns>`true` if this `System.Drawing.Color` was created by using either the `System.Drawing.Color.FromName(System.String)` method or the `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)` method; otherwise, `false`.</returns>
  public bool IsNamedColor { get; }

  /// <summary>Gets a value indicating whether this `System.Drawing.Color` structure is a system color. A system color is a color that is used in a Windows display element. System colors are represented by elements of the `System.Drawing.KnownColor` enumeration.</summary>
  /// <returns>`true` if this `System.Drawing.Color` was created from a system color by using either the `System.Drawing.Color.FromName(System.String)` method or the `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)` method; otherwise, `false`.</returns>
  public bool IsSystemColor { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFFF0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Ivory { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF0E68C`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Khaki { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFE6E6FA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Lavender { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFF0F5`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LavenderBlush { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF7CFC00`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LawnGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFACD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LemonChiffon { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFADD8E6`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF08080`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightCoral { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFE0FFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightCyan { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFAFAD2`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightGoldenrodYellow { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFD3D3D3`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF90EE90`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFB6C1`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightPink { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFA07A`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightSalmon { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF20B2AA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightSeaGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF87CEFA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightSkyBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF778899`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightSlateGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFB0C4DE`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightSteelBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFFE0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LightYellow { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00FF00`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Lime { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF32CD32`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color LimeGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFAF0E6`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Linen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF00FF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Magenta { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF800000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Maroon { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF66CDAA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumAquamarine { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF0000CD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFBA55D3`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumOrchid { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF9370DB`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumPurple { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF3CB371`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumSeaGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF7B68EE`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumSlateBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00FA9A`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumSpringGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF48D1CC`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumTurquoise { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFC71585`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MediumVioletRed { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF191970`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MidnightBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF5FFFA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MintCream { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFE4E1`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color MistyRose { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFE4B5`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Moccasin { get; }

  /// <summary>Gets the name of this `System.Drawing.Color`.</summary>
  /// <returns>The name of this `System.Drawing.Color`.</returns>
  public string Name { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFDEAD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color NavajoWhite { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF000080`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Navy { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFDF5E6`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color OldLace { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF808000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Olive { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF6B8E23`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color OliveDrab { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFA500`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Orange { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF4500`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color OrangeRed { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDA70D6`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Orchid { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFEEE8AA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PaleGoldenrod { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF98FB98`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PaleGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFAFEEEE`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PaleTurquoise { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDB7093`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PaleVioletRed { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFEFD5`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PapayaWhip { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFDAB9`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PeachPuff { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFCD853F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Peru { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFC0CB`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Pink { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFDDA0DD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Plum { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFB0E0E6`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color PowderBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF800080`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Purple { get; }

  /// <summary>Gets the red component value of this `System.Drawing.Color` structure.</summary>
  /// <returns>The red component value of this `System.Drawing.Color`.</returns>
  public byte R { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#663399`.</summary>
  /// <returns>A system-defined color.</returns>
  public static Color RebeccaPurple { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF0000`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Red { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFBC8F8F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color RosyBrown { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF4169E1`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color RoyalBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF8B4513`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SaddleBrown { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFA8072`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Salmon { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF4A460`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SandyBrown { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF2E8B57`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SeaGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFF5EE`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SeaShell { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFA0522D`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Sienna { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFC0C0C0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Silver { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF87CEEB`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SkyBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF6A5ACD`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SlateBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF708090`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SlateGray { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFAFA`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Snow { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF00FF7F`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SpringGreen { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF4682B4`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color SteelBlue { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFD2B48C`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Tan { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF008080`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Teal { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFD8BFD8`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Thistle { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFF6347`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Tomato { get; }

  /// <summary>Gets a system-defined color.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Transparent { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF40E0D0`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Turquoise { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFEE82EE`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Violet { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF5DEB3`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Wheat { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFFFF`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color White { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFF5F5F5`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color WhiteSmoke { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FFFFFF00`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color Yellow { get; }

  /// <summary>Gets a system-defined color that has an ARGB value of `#FF9ACD32`.</summary>
  /// <returns>A `System.Drawing.Color` representing a system-defined color.</returns>
  public static Color YellowGreen { get; }

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(Color other);

  /// <summary>Tests whether the specified object is a `System.Drawing.Color` structure and is equivalent to this `System.Drawing.Color` structure.</summary>
  /// <param name="obj">The object to test.</param>
  /// <returns>`true` if `obj` is a `System.Drawing.Color` structure equivalent to this `System.Drawing.Color` structure; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Creates a `System.Drawing.Color` structure from a 32-bit ARGB value.</summary>
  /// <param name="argb">A value specifying the 32-bit ARGB value.</param>
  /// <returns>The `System.Drawing.Color` structure that this method creates.</returns>
  public static Color FromArgb(int argb);

  /// <summary>Call `Color.FromArgb(argb)` to obtain a `Color` value.</summary>
  public static Color FromArgb(Argb<byte> argb);

  /// <summary>Creates a `System.Drawing.Color` structure from the specified `System.Drawing.Color` structure, but with the new specified alpha value. Although this method allows a 32-bit value to be passed for the alpha value, the value is limited to 8 bits.</summary>
  /// <param name="alpha">The alpha value for the new `System.Drawing.Color`. Valid values are 0 through 255.</param>
  /// <param name="baseColor">The `System.Drawing.Color` from which to create the new `System.Drawing.Color`.</param>
  /// <exception cref="T:System.ArgumentException">`alpha` is less than 0 or greater than 255.</exception>
  /// <returns>The `System.Drawing.Color` that this method creates.</returns>
  public static Color FromArgb(int alpha, Color baseColor);

  /// <summary>Creates a `System.Drawing.Color` structure from the specified 8-bit color values (red, green, and blue). The alpha value is implicitly 255 (fully opaque). Although this method allows a 32-bit value to be passed for each color component, the value of each component is limited to 8 bits.</summary>
  /// <param name="red">The red component value for the new `System.Drawing.Color`. Valid values are 0 through 255.</param>
  /// <param name="green">The green component value for the new `System.Drawing.Color`. Valid values are 0 through 255.</param>
  /// <param name="blue">The blue component value for the new `System.Drawing.Color`. Valid values are 0 through 255.</param>
  /// <exception cref="T:System.ArgumentException">`red`, `green`, or `blue` is less than 0 or greater than 255.</exception>
  /// <returns>The `System.Drawing.Color` that this method creates.</returns>
  public static Color FromArgb(int red, int green, int blue);

  /// <summary>Creates a `System.Drawing.Color` structure from the four ARGB component (alpha, red, green, and blue) values. Although this method allows a 32-bit value to be passed for each component, the value of each component is limited to 8 bits.</summary>
  /// <param name="alpha">The alpha component. Valid values are 0 through 255.</param>
  /// <param name="red">The red component. Valid values are 0 through 255.</param>
  /// <param name="green">The green component. Valid values are 0 through 255.</param>
  /// <param name="blue">The blue component. Valid values are 0 through 255.</param>
  /// <exception cref="T:System.ArgumentException">`alpha`, `red`, `green`, or `blue` is less than 0 or greater than 255.</exception>
  /// <returns>The `System.Drawing.Color` that this method creates.</returns>
  public static Color FromArgb(int alpha, int red, int green, int blue);

  /// <summary>Creates a `System.Drawing.Color` structure from the specified predefined color.</summary>
  /// <param name="color">An element of the `System.Drawing.KnownColor` enumeration.</param>
  /// <returns>The `System.Drawing.Color` that this method creates.</returns>
  public static Color FromKnownColor(KnownColor color);

  /// <summary>Creates a `System.Drawing.Color` structure from the specified name of a predefined color.</summary>
  /// <param name="name">A string that is the name of a predefined color. Valid names are the same as the names of the elements of the `System.Drawing.KnownColor` enumeration.</param>
  /// <returns>The `System.Drawing.Color` that this method creates.</returns>
  public static Color FromName(string name);

  /// <summary>Gets the hue-saturation-lightness (HSL) lightness value for this `System.Drawing.Color` structure.</summary>
  /// <returns>The lightness of this `System.Drawing.Color`. The lightness ranges from 0.0 through 1.0, where 0.0 represents black and 1.0 represents white.</returns>
  public float GetBrightness();

  /// <summary>Returns a hash code for this `System.Drawing.Color` structure.</summary>
  /// <returns>An integer value that specifies the hash code for this `System.Drawing.Color`.</returns>
  public int GetHashCode();

  /// <summary>Gets the hue-saturation-lightness (HSL) hue value, in degrees, for this `System.Drawing.Color` structure.</summary>
  /// <returns>The hue, in degrees, of this `System.Drawing.Color`. The hue is measured in degrees, ranging from 0.0 through 360.0, in HSL color space.</returns>
  public float GetHue();

  /// <summary>Gets the hue-saturation-lightness (HSL) saturation value for this `System.Drawing.Color` structure.</summary>
  /// <returns>The saturation of this `System.Drawing.Color`. The saturation ranges from 0.0 through 1.0, where 0.0 is grayscale and 1.0 is the most saturated.</returns>
  public float GetSaturation();

  /// <summary>Gets the 32-bit ARGB value of this `System.Drawing.Color` structure.</summary>
  /// <returns>The 32-bit ARGB value of this `System.Drawing.Color`.</returns>
  public int ToArgb();

  /// <summary>Call `ToArgbValue()` to obtain a `Argb&lt;byte&gt;` value.</summary>
  public Argb<byte> ToArgbValue();

  /// <summary>Gets the `System.Drawing.KnownColor` value of this `System.Drawing.Color` structure.</summary>
  /// <returns>An element of the `System.Drawing.KnownColor` enumeration, if the `System.Drawing.Color` is created from a predefined color by using either the `System.Drawing.Color.FromName(System.String)` method or the `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)` method; otherwise, 0.</returns>
  public KnownColor ToKnownColor();

  /// <summary>Converts this `System.Drawing.Color` structure to a human-readable string.</summary>
  /// <returns>A string that is the name of this `System.Drawing.Color`, if the `System.Drawing.Color` is created from a predefined color by using either the `System.Drawing.Color.FromName(System.String)` method or the `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)` method; otherwise, a string that consists of the ARGB component names and their values.</returns>
  public string ToString();
}
