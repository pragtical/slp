using System.Numerics.Colors;

/// <summary>Use `Argb` from `System.Numerics.Colors.Argb`.</summary>
public class Argb {

  /// <summary>Call `Argb.CreateBigEndian(color)` to obtain a `Argb&lt;byte&gt;` value.</summary>
  public static Argb<byte> CreateBigEndian(uint color);

  /// <summary>Call `Argb.CreateLittleEndian(color)` to obtain a `Argb&lt;byte&gt;` value.</summary>
  public static Argb<byte> CreateLittleEndian(uint color);

  /// <summary>Call `Argb.ToUInt32BigEndian(color)` to obtain a `uint` value.</summary>
  public static uint ToUInt32BigEndian(Argb<byte> color);

  /// <summary>Call `Argb.ToUInt32LittleEndian(color)` to obtain a `uint` value.</summary>
  public static uint ToUInt32LittleEndian(Argb<byte> color);
}
