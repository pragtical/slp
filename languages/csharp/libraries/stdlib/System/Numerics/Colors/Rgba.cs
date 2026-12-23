using System.Numerics.Colors;

/// <summary>Use `Rgba` from `System.Numerics.Colors.Rgba`.</summary>
public class Rgba {

  /// <summary>Call `Rgba.CreateBigEndian(color)` to obtain a `Rgba&lt;byte&gt;` value.</summary>
  public static Rgba<byte> CreateBigEndian(uint color);

  /// <summary>Call `Rgba.CreateLittleEndian(color)` to obtain a `Rgba&lt;byte&gt;` value.</summary>
  public static Rgba<byte> CreateLittleEndian(uint color);

  /// <summary>Call `Rgba.ToUInt32BigEndian(color)` to obtain a `uint` value.</summary>
  public static uint ToUInt32BigEndian(Rgba<byte> color);

  /// <summary>Call `Rgba.ToUInt32LittleEndian(color)` to obtain a `uint` value.</summary>
  public static uint ToUInt32LittleEndian(Rgba<byte> color);
}
