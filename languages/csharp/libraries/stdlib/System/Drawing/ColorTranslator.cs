using System.Drawing;

/// <summary>Translates colors to and from GDI+ `System.Drawing.Color` structures. This class cannot be inherited.</summary>
public class ColorTranslator {

  /// <summary>Translates an HTML color representation to a GDI+ `System.Drawing.Color` structure.</summary>
  /// <param name="htmlColor">The string representation of the Html color to translate.</param>
  /// <exception cref="T:System.Exception">`htmlColor` is not a valid HTML color name.</exception>
  /// <returns>The `System.Drawing.Color` structure that represents the translated HTML color or `System.Drawing.Color.Empty` if `htmlColor` is `null`.</returns>
  public static Color FromHtml(string htmlColor);

  /// <summary>Translates an OLE color value to a GDI+ `System.Drawing.Color` structure.</summary>
  /// <param name="oleColor">The OLE color to translate.</param>
  /// <returns>The `System.Drawing.Color` structure that represents the translated OLE color.</returns>
  public static Color FromOle(int oleColor);

  /// <summary>Translates a Windows color value to a GDI+ `System.Drawing.Color` structure.</summary>
  /// <param name="win32Color">The Windows color to translate.</param>
  /// <returns>The `System.Drawing.Color` structure that represents the translated Windows color.</returns>
  public static Color FromWin32(int win32Color);

  /// <summary>Translates the specified `System.Drawing.Color` structure to an HTML string color representation.</summary>
  /// <param name="c">The `System.Drawing.Color` structure to translate.</param>
  /// <returns>The string that represents the HTML color.</returns>
  public static string ToHtml(Color c);

  /// <summary>Translates the specified `System.Drawing.Color` structure to an OLE color.</summary>
  /// <param name="c">The `System.Drawing.Color` structure to translate.</param>
  /// <returns>The OLE color value.</returns>
  public static int ToOle(Color c);

  /// <summary>Translates the specified `System.Drawing.Color` structure to a Windows color.</summary>
  /// <param name="c">The `System.Drawing.Color` structure to translate.</param>
  /// <returns>The Windows color value.</returns>
  public static int ToWin32(Color c);
}
