using Microsoft.VisualBasic;

/// <summary>Indicates that a string should be treated as if it were fixed length.</summary>
public class VBFixedStringAttribute : Attribute {

  /// <summary>Gets the length of the string.</summary>
  /// <returns>The length of the string.</returns>
  public int Length { get; }

  /// <summary>Initializes the value of the `SizeConst` field.</summary>
  /// <param name="Length">The length of the fixed string.</param>
  public VBFixedStringAttribute(int Length);
}
