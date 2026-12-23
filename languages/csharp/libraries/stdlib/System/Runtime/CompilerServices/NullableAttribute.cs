using System.Runtime.CompilerServices;

/// <summary>Reserved for use by a compiler for tracking metadata. This attribute should not be used by developers in source code.</summary>
public class NullableAttribute : Attribute {

  /// <summary>Specifies metadata related to nullable reference types.</summary>
  public byte[] NullableFlags;

  /// <summary>Initializes the attribute.</summary>
  /// <param name="value">The flags value.</param>
  public NullableAttribute(byte value);

  /// <summary>Initializes the attribute.</summary>
  /// <param name="value">The flags value.</param>
  public NullableAttribute(byte[] value);
}
